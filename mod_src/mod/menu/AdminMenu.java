package mod.menu;

import static mod.core.GameRefs.*;

import java.util.ArrayList;
import mod.boss.BossPanel;
import mod.core.GameClock;
import mod.core.ModLog;
import mod.core.ModPrefs;
import mod.item.DragonBalls;
import mod.item.FoodBuffs;
import mod.item.OsinShop;
import mod.npc.LyTieuNuong;
import mod.ui.Dialogs;
import x.x5j3;
import x.xab6;
import x.xav5;
import x.xfi1;
import x.xvdb;

public final class AdminMenu {
    public static final String CHEAT_MENU_TAG = "offline cheat";
    public static final String ADMIN_LABEL = "Admin";
    public static final ArrayList<xav5> tnsmCommands = new ArrayList<xav5>();
    public static final ArrayList<xav5> taskCommands = new ArrayList<xav5>();
    public static final ArrayList<xav5> bossCommands = new ArrayList<xav5>();
    public static final ArrayList<xav5> miscCommands = new ArrayList<xav5>();

    public static final x5j3 ADMIN_LISTENER = new x5j3() {
        @Override
        public void x3u4(int id, Object p) {
            try {
                ModLog.log("AdminMenu click id=" + id);
                Dialogs.closeInfoPopup();
                if (id == 50) {
                    openMain();
                } else if (id == 1) {
                    DragonBalls.giveSet();
                } else if (id == 2) {
                    PetMenu.open();
                } else if (id == 3) {
                    BossPanel.open(BossPanel.WORLD_TITLE, -1);
                } else if (id == 4) {
                    BossPanel.open(BossPanel.MINI_TITLE, BossPanel.ALL_MINI_BOSS);
                } else if (id == 5) {
                    BossPanel.open(BossPanel.lastBossTitle, BossPanel.lastBossMiniIdx);
                } else if (id == 6) {
                    GetItemForm.open();
                } else if (id == 7) {
                    openGroup("admin_tnsm", tnsmCommands, "Chưa có mục TNSM");
                } else if (id == 8) {
                    openGroup("admin_task", taskCommands, "Chưa có mục Nhiệm vụ");
                } else if (id == 9) {
                    openBossGroup();
                } else if (id == 10) {
                    openMiscGroup();
                } else if (id == 11) {
                    GameSpeedForm.open();
                } else if (id == 99) {
                    Dialogs.clearPanelPopup();
                } else if (id >= 100 && id < 100 + BossPanel.MINI_BOSS_NAMES.length) {
                    int idx = id - 100;
                    BossPanel.open(BossPanel.MINI_TITLE + ": " + BossPanel.MINI_BOSS_NAMES[idx], idx);
                } else if (id >= 200 && id < 200 + PetMenu.PET_TYPE_NAMES.length) {
                    PetMenu.givePet(id - 200);
                } else if (id == 300) {
                    OsinShop.open();
                } else if (id >= 301 && id < 301 + FoodBuffs.MEAL_IDS.length) {
                    OsinShop.buy(id - 301);
                } else if (id == 400) {
                    LyTieuNuong.open();
                } else if (id == 401) {
                    LyTieuNuong.openRpsBets();
                } else if (id == 402) {
                    LyTieuNuong.openNumberForm();
                } else if (id == 403) {
                    LyTieuNuong.openCoinFlip();
                } else if (id >= 410 && id <= 412) {
                    long[] bets = {10000000L, 50000000L, 100000000L};
                    LyTieuNuong.betGold = bets[id - 410];
                    LyTieuNuong.openRpsRound("Mức vàng cược: " + LyTieuNuong.formatGold(LyTieuNuong.betGold) + "\nHãy chọn Kéo, Búa hoặc Bao!");
                } else if (id >= 420 && id <= 422) {
                    LyTieuNuong.playRps(id - 420);
                } else if (id == 430) {
                    xab6.x3u4("Chọn ai đây: chọn 1 lượt Vàng (10Tr) hoặc Ngọc (10) để quay thưởng ngẫu nhiên 50/50!");
                } else if (id == 431) {
                    LyTieuNuong.flipCoin(false);
                } else if (id == 432) {
                    LyTieuNuong.flipCoin(true);
                } else if (id == 450) {
                    Dialogs.closeDialog();
                    ModPrefs.setCheatUnlocked(false);
                    xab6.x3u4("Đã tắt menu cheat đầy đủ");
                } else if (id == 451) {
                    Dialogs.closeDialog();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.action(" + id + ")", t);
                xab6.x3u4("Lỗi Admin Menu: " + t.getMessage());
            }
        }
    };

    public static boolean isTnsmCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("tnsm") >= 0
                || lower.indexOf("sức mạnh") >= 0
                || lower.indexOf("mở 1 bậc") >= 0;
    }

    public static boolean isTaskCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("chọn nhiệm vụ") >= 0
                || lower.indexOf("skip bước") >= 0
                || lower.indexOf("tìm boss") >= 0;
    }

    public static boolean isWorldBossScheduleCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("xem lịch") >= 0 && lower.indexOf("world boss") >= 0;
    }

    public static boolean isBossCheatCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return isWorldBossScheduleCommand(cap)
                || (lower.indexOf("spawn") >= 0 && lower.indexOf("boss") >= 0)
                || lower.indexOf("one hit") >= 0;
    }

    public static boolean isReceivePetCommand(String cap) {
        if (cap == null) return false;
        return cap.toLowerCase().indexOf("nhận đệ tử") >= 0;
    }

    public static boolean isFreeShopCommand(String cap) {
        if (cap == null) return false;
        return cap.toLowerCase().indexOf("cửa hàng") >= 0;
    }

    public static boolean isMiscCheatCommand(String cap) {
        if (cap == null) return false;
        if (isFreeShopCommand(cap)) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("dungeon key") >= 0
                || lower.indexOf("rồng thần") >= 0
                || lower.indexOf("bất tử") >= 0
                || lower.indexOf("thêm vàng") >= 0
                || lower.indexOf("thêm ngọc") >= 0
                || lower.indexOf("nhận đệ tử") >= 0
                || lower.indexOf("đầy bình") >= 0
                || lower.indexOf("học tuyệt kỹ") >= 0
                || lower.indexOf("thêm bot") >= 0
                || lower.indexOf("hồi hp") >= 0;
    }

    private static void openMain() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_menu");
        items.addElement(new xav5("Ngọc rồng", ADMIN_LISTENER, 1, null));
        items.addElement(new xav5("Đệ tử", ADMIN_LISTENER, 2, null));
        items.addElement(new xav5("Lấy item", ADMIN_LISTENER, 6, null));
        items.addElement(new xav5("Boss", ADMIN_LISTENER, 3, null));
        items.addElement(new xav5("Mini-Boss", ADMIN_LISTENER, 4, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        showGameStats();
    }

    private static void openGroup(String tag, ArrayList<xav5> cmds, String emptyMsg) throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        if (cmds.isEmpty()) {
            xab6.x3u4(emptyMsg);
            return;
        }
        xfi1 items = new xfi1(tag);
        for (int i = 0; i < cmds.size(); i++) {
            items.addElement(cmds.get(i));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void openBossGroup() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_boss_group");
        items.addElement(new xav5("Danh sách Boss", ADMIN_LISTENER, 3, null));
        for (int i = 0; i < bossCommands.size(); i++) {
            items.addElement(bossCommands.get(i));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void openMiscGroup() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_misc_group");
        for (int i = 0; i < miscCommands.size(); i++) {
            items.addElement(miscCommands.get(i));
        }
        items.addElement(new xav5("Lý Tiểu Nương", ADMIN_LISTENER, 400, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void showGameStats() {
        try {
            Dialogs.closeInfoPopup();
            if (Dialogs.popupSpeaker == null) {
                Dialogs.popupSpeaker = ctorNpc.newInstance(
                        Integer.valueOf(-1), Integer.valueOf(0), Integer.valueOf(0),
                        Integer.valueOf(0), Integer.valueOf(0), Integer.valueOf(0));
            }
            Runtime rt = Runtime.getRuntime();
            long usedMb = (rt.totalMemory() - rt.freeMemory()) / (1024L * 1024L);
            long maxMb = rt.maxMemory() / (1024L * 1024L);
            long ramPct = maxMb > 0 ? (usedMb * 100L) / maxMb : 0L;

            int botAlive = 0;
            int botMax = 0;
            try {
                Object[] barr = (Object[]) fBotArr.get(null);
                if (barr != null) {
                    botMax = barr.length;
                    int lim = Math.min(fBotCount.getInt(null), barr.length);
                    for (int i = 0; i < lim; i++) {
                        if (barr[i] != null) botAlive++;
                    }
                }
            } catch (Throwable ignored) {}

            String info = "|0|Time start: " + GameClock.getStartTime()
                    + "\nClients: 1"
                    + "\nSessions: 1"
                    + "\nThreads: " + Thread.activeCount() + " luồng"
                    + "\nRAM: " + usedMb + "/" + maxMb + " MB (" + ramPct + "%)"
                    + "\nBot player: " + botAlive + "/" + botMax;

            Dialogs.infoPopup = mAddPopup.invoke(null, info, Integer.valueOf(100000), Dialogs.popupSpeaker);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showStats", t);
        }
    }

    public static void openDisableCheatConfirm() {
        try {
            xav5 yes = new xav5("Tắt cheat", ADMIN_LISTENER, 450, null);
            xav5 no = new xav5("Từ chối", ADMIN_LISTENER, 451, null);
            mShowDialog.invoke(null, "Cheat chán rồi hả con!", yes, no);
        } catch (Throwable ignored) {}
    }

    private AdminMenu() {}
}
