package mod;

import static mod.core.GameRefs.*;

import android.app.Activity;
import javax.microedition.util.ContextHolder;
import mod.boss.BabyBoss;
import mod.boss.BossPanel;
import mod.boss.BossRespawn;
import mod.boss.ChilledBoss;
import mod.bot.BotNames;
import mod.core.AutoUpdater;
import mod.core.GameClock;
import mod.core.ModLog;
import mod.core.ModPrefs;
import mod.item.FoodBuffs;
import mod.item.OsinShop;
import mod.map.MapTeleport;
import mod.menu.AdminMenu;
import mod.npc.ConsignmentShop;
import mod.npc.LyTieuNuong;
import mod.npc.ThienSuUnlock;
import mod.ui.Dialogs;
import x.xav5;
import x.xfi1;
import x.xvdb;

public final class ModLoop {
    private static int ticks = 0;

    public static void onGameTick() {
        ticks++;
        if (ticks == 1) {
            GameClock.markStart();
            Activity activity = ContextHolder.getActivity();
            ModLog.installCrashHandler(activity);
            ModLog.registerLauncherShortcut(activity);
            AutoUpdater.checkAsync(activity);
        }
        if (ticks >= 40 && (ticks & 1) == 0) {
            syncWorld();
        }
    }

    private static void syncWorld() {
        try {
            Object cur = fCurrScr.get(null);
            if (cur == null || !"x.x1at".equals(cur.getClass().getName())) return;
            BotNames.sync();
            BossRespawn.sync();
            ConsignmentShop.sync();
            FoodBuffs.sync();
            LyTieuNuong.sync();
            ThienSuUnlock.sync();
            BabyBoss.sync();
            ChilledBoss.sync();
            MapTeleport.processPending();
            xvdb menu = (xvdb) fMenu.get(null);
            if (menu == null) return;

            boolean isMenuOpen = fMenuShow.getBoolean(menu);
            if (!isMenuOpen) {
                if (Dialogs.infoPopup != null) {
                    Dialogs.closeInfoPopup();
                }
                return;
            }

            xfi1 items = (xfi1) fMenuItems.get(menu);
            if (items == null || items.isEmpty()) return;

            // 1. Inject "Admin", "Menu TNSM", and "Nhiệm vụ" inside "offline cheat" menu
            String vecTag = (String) fVecName.get(items);
            if (AdminMenu.CHEAT_MENU_TAG.equals(vecTag)) {
                Object first = items.elementAt(0);
                if (first instanceof xav5) {
                    String cap = (String) fCmdCaption.get(first);
                    if (AdminMenu.ADMIN_LABEL.equals(cap) || "Tốc độ game".equals(cap)) return;
                }
                if (!ModPrefs.isCheatUnlocked()) {
                    xfi1 restricted = new xfi1(AdminMenu.CHEAT_MENU_TAG);
                    restricted.addElement(new xav5("Tốc độ game", AdminMenu.ADMIN_LISTENER, 11, null));
                    restricted.addElement(new xav5("Boss", AdminMenu.ADMIN_LISTENER, 3, null));
                    restricted.addElement(new xav5("Mini Boss", AdminMenu.ADMIN_LISTENER, 4, null));
                    fMenuShow.setBoolean(menu, false);
                    menu.x3u4(restricted);
                    return;
                }
                AdminMenu.tnsmCommands.clear();
                AdminMenu.taskCommands.clear();
                AdminMenu.bossCommands.clear();
                AdminMenu.miscCommands.clear();
                xfi1 rebuilt = new xfi1(AdminMenu.CHEAT_MENU_TAG);
                rebuilt.addElement(new xav5(AdminMenu.ADMIN_LABEL, AdminMenu.ADMIN_LISTENER, 50, null));
                boolean addedTnsm = false;
                boolean addedTask = false;
                boolean addedBoss = false;
                boolean addedMisc = false;
                boolean addedSpeed = false;
                for (int i = 0; i < items.size(); i++) {
                    Object el = items.elementAt(i);
                    if (el instanceof xav5) {
                        xav5 cmd = (xav5) el;
                        String cap = (String) fCmdCaption.get(cmd);
                        if (AdminMenu.isTnsmCommand(cap)) {
                            AdminMenu.tnsmCommands.add(cmd);
                            if (!addedTnsm) {
                                rebuilt.addElement(new xav5("Menu TNSM", AdminMenu.ADMIN_LISTENER, 7, null));
                                addedTnsm = true;
                            }
                            continue;
                        }
                        if (AdminMenu.isTaskCommand(cap)) {
                            AdminMenu.taskCommands.add(cmd);
                            if (!addedTask) {
                                rebuilt.addElement(new xav5("Nhiệm vụ", AdminMenu.ADMIN_LISTENER, 8, null));
                                addedTask = true;
                            }
                            continue;
                        }
                        if (AdminMenu.isBossCheatCommand(cap)) {
                            // Replace "Xem lịch world boss" with Admin's Boss list panel inside grouped Boss menu
                            if (!AdminMenu.isWorldBossScheduleCommand(cap)) {
                                AdminMenu.bossCommands.add(cmd);
                            }
                            if (!addedBoss) {
                                rebuilt.addElement(new xav5("Boss", AdminMenu.ADMIN_LISTENER, 9, null));
                                addedBoss = true;
                            }
                            continue;
                        }
                        if (AdminMenu.isMiscCheatCommand(cap)) {
                            // Replace "Nhận đệ tử" with Admin's 5-pet selector + warning popup
                            if (AdminMenu.isReceivePetCommand(cap)) {
                                AdminMenu.miscCommands.add(new xav5("Nhận đệ tử", AdminMenu.ADMIN_LISTENER, 2, null));
                            } else {
                                AdminMenu.miscCommands.add(cmd);
                            }
                            if (!addedMisc) {
                                rebuilt.addElement(new xav5("Linh tinh", AdminMenu.ADMIN_LISTENER, 10, null));
                                addedMisc = true;
                                if (!addedSpeed) {
                                    rebuilt.addElement(new xav5("Tốc độ game", AdminMenu.ADMIN_LISTENER, 11, null));
                                    addedSpeed = true;
                                }
                            }
                            continue;
                        }
                        if (AdminMenu.isFreeShopCommand(cap) && !addedSpeed) {
                            rebuilt.addElement(new xav5("Tốc độ game", AdminMenu.ADMIN_LISTENER, 11, null));
                            addedSpeed = true;
                        }
                    }
                    rebuilt.addElement(el);
                }
                if (!addedSpeed) {
                    rebuilt.addElement(new xav5("Tốc độ game", AdminMenu.ADMIN_LISTENER, 11, null));
                }
                fMenuShow.setBoolean(menu, false);
                menu.x3u4(rebuilt);
                return;
            }

            // 1.5 Replace "Về thánh địa" with "Cửa hàng" IN PLACE inside NPC Ôsin menu at map 154 (Hành tinh Bill)
            //     Mutating xav5 in place preserves the NPC's ChatPopup speech bubble without flashing/closing it!
            if (items.size() == 3 && !AdminMenu.CHEAT_MENU_TAG.equals(vecTag)) {
                Object e0 = items.elementAt(0);
                Object e1 = items.elementAt(1);
                if (e0 instanceof xav5 && e1 instanceof xav5) {
                    String c0 = (String) fCmdCaption.get(e0);
                    String c1 = (String) fCmdCaption.get(e1);
                    if (c0 != null && c1 != null) {
                        String l0 = c0.toLowerCase();
                        String l1 = c1.toLowerCase();
                        if (l0.indexOf("thánh địa") >= 0 && l1.indexOf("ngục tù") >= 0) {
                            fCmdCaption.set(e0, "Cửa hàng");
                            fCmdSubCaption.set(e0, new String[]{"Cửa", "hàng"});
                            fCmdListener.set(e0, AdminMenu.ADMIN_LISTENER);
                            fCmdId.setInt(e0, 300);
                            return;
                        }
                    }
                }
            }

            // 1.6 Intercept native shop "Mua" button for OSIN shop items (880, 881, 882)
            //     and native bag "Sử dụng" button for OSIN meal buffs (880, 881, 882)
            int shopId = -1;
            try {
                shopId = fShopId.getInt(null);
            } catch (Throwable ignored) {}
            for (int i = 0; i < items.size(); i++) {
                Object el = items.elementAt(i);
                if (!(el instanceof xav5)) continue;
                Object obj = fCmdObj.get(el);
                if (obj == null || !cShopItem.isInstance(obj)) continue;
                Object tpl = fShopItemTemplate.get(obj);
                if (tpl == null) continue;
                int tid = fItemTplId.getShort(tpl);
                int osinIdx = FoodBuffs.mealIndex(tid);
                int cakeIdx = FoodBuffs.cakeIndex(tid);
                if (osinIdx < 0 && cakeIdx < 0) continue;
                String cap = (String) fCmdCaption.get(el);
                if (cap == null) continue;
                String low = cap.toLowerCase();
                if (osinIdx >= 0 && shopId == 14 && (low.indexOf("mua") >= 0 || low.indexOf("ngọc") >= 0 || low.indexOf("vàng") >= 0)) {
                    Object curLis = fCmdListener.get(el);
                    if (curLis != OsinShop.BUY_LISTENER) {
                        fCmdListener.set(el, OsinShop.BUY_LISTENER);
                        fCmdId.setInt(el, osinIdx + 1);
                    }
                } else if (low.indexOf("sử dụng") >= 0 || low.indexOf("dùng") >= 0 || low.indexOf("use") >= 0) {
                    Object curLis = fCmdListener.get(el);
                    if (curLis != FoodBuffs.USE_LISTENER) {
                        fCmdListener.set(el, FoodBuffs.USE_LISTENER);
                        fCmdId.setInt(el, osinIdx >= 0 ? (osinIdx + 1) : (101 + cakeIdx));
                    }
                }
            }

            // 2. Intercept click on a Boss row in Panel (x9jw):
            //    Keep the 100% NATIVE Panel, white popup (head/body/leg), and native "Thách đấu" button!
            //    Only swap the listener/id (exact parity with src-25-06 Controller case 3).
            if (items.size() == 1) {
                Object panel = fPanel.get(null);
                if (panel == null) return;
                String title = (String) fPanelTitle.get(panel);
                if (title == null || !(title.equals(BossPanel.WORLD_TITLE) || title.startsWith(BossPanel.MINI_TITLE))) {
                    return;
                }
                Object btn = items.elementAt(0);
                if (!(btn instanceof xav5)) return;
                int btnId = fCmdId.getInt(btn);
                if (btnId != 9999) return;
                Object pObj = fCmdObj.get(btn);
                if (pObj == null || !cTopRow.isInstance(pObj)) return;
                int topId = fTopId.getInt(pObj);
                BossPanel.BossTarget bt = BossPanel.targets.get(Integer.valueOf(topId));
                if (bt == null) return;

                fCmdListener.set(btn, BossPanel.TELEPORT_LISTENER);
                fCmdId.setInt(btn, topId);
                ModLog.log("Hooked native Thách đấu btn: " + bt.name + " map=" + bt.mapId + " topId=" + topId);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.onTick", t);
        }
    }

    private ModLoop() {}
}
