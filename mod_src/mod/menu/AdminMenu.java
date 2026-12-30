package mod.menu;

import static mod.core.GameRefs.*;

import java.util.ArrayList;
import mod.boss.BossPanel;
import mod.core.GameClock;
import mod.core.ModPrefs;
import mod.item.DragonBalls;
import mod.npc.LyTieuNuong;
import mod.ui.Dialogs;
import mod.ui.MenuAction;
import x.xab6;
import x.xav5;
import x.xfi1;

public final class AdminMenu {
    private static final String CHEAT_MENU_TAG = "offline cheat";
    private static final String ADMIN_LABEL = "Admin";
    private static final String GAME_SPEED_LABEL = "Tốc độ game";

    private static final int OPEN_MAIN = 1;
    private static final int GIVE_DRAGON_BALLS = 2;
    private static final int OPEN_PETS = 3;
    private static final int OPEN_GET_ITEM = 4;
    private static final int OPEN_GAME_SPEED = 5;
    private static final int OPEN_WORLD_BOSSES = 6;
    private static final int OPEN_MINI_BOSSES = 7;
    private static final int OPEN_TNSM_GROUP = 8;
    private static final int OPEN_TASK_GROUP = 9;
    private static final int OPEN_BOSS_GROUP = 10;
    private static final int OPEN_MISC_GROUP = 11;
    private static final int OPEN_LY_TIEU_NUONG = 12;
    private static final int DISABLE_CHEAT = 13;
    private static final int KEEP_CHEAT = 14;

    private static final ArrayList<Object> tnsmCommands = new ArrayList<Object>();
    private static final ArrayList<Object> taskCommands = new ArrayList<Object>();
    private static final ArrayList<Object> bossCommands = new ArrayList<Object>();
    private static final ArrayList<Object> miscCommands = new ArrayList<Object>();

    private static final MenuAction ACTION = new MenuAction() {
        @Override
        protected void select(int id) throws Exception {
            switch (id) {
                case OPEN_MAIN: openMain(); break;
                case GIVE_DRAGON_BALLS: DragonBalls.giveSet(); break;
                case OPEN_PETS: PetMenu.open(); break;
                case OPEN_GET_ITEM: GetItemForm.open(); break;
                case OPEN_GAME_SPEED: GameSpeedForm.open(); break;
                case OPEN_WORLD_BOSSES: BossPanel.openWorldBosses(); break;
                case OPEN_MINI_BOSSES: BossPanel.openMiniBosses(); break;
                case OPEN_TNSM_GROUP: openGroup("admin_tnsm", tnsmCommands, "Chưa có mục TNSM"); break;
                case OPEN_TASK_GROUP: openGroup("admin_task", taskCommands, "Chưa có mục Nhiệm vụ"); break;
                case OPEN_BOSS_GROUP: openBossGroup(); break;
                case OPEN_MISC_GROUP: openMiscGroup(); break;
                case OPEN_LY_TIEU_NUONG: LyTieuNuong.open(); break;
                case DISABLE_CHEAT: disableCheat(); break;
                case KEEP_CHEAT: Dialogs.closeDialog(); break;
            }
        }
    };

    public static boolean replaceCheatMenu(xfi1 items) throws Exception {
        if (!CHEAT_MENU_TAG.equals((String) fVecName.get(items))) return false;
        Object first = items.elementAt(0);
        if (first instanceof xav5) {
            String caption = (String) fCmdCaption.get(first);
            if (ADMIN_LABEL.equals(caption) || GAME_SPEED_LABEL.equals(caption)) return true;
        }
        Dialogs.openMenu(ModPrefs.isCheatUnlocked() ? groupCommands(items) : restrictedMenu());
        return true;
    }

    private static xfi1 restrictedMenu() {
        xfi1 items = new xfi1(CHEAT_MENU_TAG);
        items.addElement(command(GAME_SPEED_LABEL, OPEN_GAME_SPEED));
        items.addElement(command("Boss", OPEN_WORLD_BOSSES));
        items.addElement(command("Mini Boss", OPEN_MINI_BOSSES));
        return items;
    }

    private static xfi1 groupCommands(xfi1 items) throws Exception {
        tnsmCommands.clear();
        taskCommands.clear();
        bossCommands.clear();
        miscCommands.clear();
        xfi1 grouped = new xfi1(CHEAT_MENU_TAG);
        grouped.addElement(command(ADMIN_LABEL, OPEN_MAIN));
        boolean hasBossGroup = false;
        boolean hasGameSpeed = false;
        for (int i = 0; i < items.size(); i++) {
            Object item = items.elementAt(i);
            String caption = item instanceof xav5 ? (String) fCmdCaption.get(item) : null;
            if (caption == null) {
                grouped.addElement(item);
            } else if (isTnsmCommand(caption)) {
                if (tnsmCommands.isEmpty()) grouped.addElement(command("Menu TNSM", OPEN_TNSM_GROUP));
                tnsmCommands.add(item);
            } else if (isTaskCommand(caption)) {
                if (taskCommands.isEmpty()) grouped.addElement(command("Nhiệm vụ", OPEN_TASK_GROUP));
                taskCommands.add(item);
            } else if (isBossCommand(caption)) {
                if (!hasBossGroup) grouped.addElement(command("Boss", OPEN_BOSS_GROUP));
                hasBossGroup = true;
                if (!isBossSchedule(caption)) bossCommands.add(item);
            } else if (isMiscCommand(caption)) {
                if (miscCommands.isEmpty()) {
                    grouped.addElement(command("Linh tinh", OPEN_MISC_GROUP));
                    if (!hasGameSpeed) grouped.addElement(command(GAME_SPEED_LABEL, OPEN_GAME_SPEED));
                    hasGameSpeed = true;
                }
                miscCommands.add(isReceivePetCommand(caption) ? command("Nhận đệ tử", OPEN_PETS) : item);
            } else {
                if (isFreeShopCommand(caption) && !hasGameSpeed) {
                    grouped.addElement(command(GAME_SPEED_LABEL, OPEN_GAME_SPEED));
                    hasGameSpeed = true;
                }
                grouped.addElement(item);
            }
        }
        if (!hasGameSpeed) grouped.addElement(command(GAME_SPEED_LABEL, OPEN_GAME_SPEED));
        return grouped;
    }

    private static boolean isTnsmCommand(String caption) {
        String lower = caption.toLowerCase();
        return lower.indexOf("tnsm") >= 0
                || lower.indexOf("sức mạnh") >= 0
                || lower.indexOf("mở 1 bậc") >= 0;
    }

    private static boolean isTaskCommand(String caption) {
        String lower = caption.toLowerCase();
        return lower.indexOf("chọn nhiệm vụ") >= 0
                || lower.indexOf("skip bước") >= 0
                || lower.indexOf("tìm boss") >= 0;
    }

    private static boolean isBossSchedule(String caption) {
        String lower = caption.toLowerCase();
        return lower.indexOf("xem lịch") >= 0 && lower.indexOf("world boss") >= 0;
    }

    private static boolean isBossCommand(String caption) {
        String lower = caption.toLowerCase();
        return isBossSchedule(caption)
                || (lower.indexOf("spawn") >= 0 && lower.indexOf("boss") >= 0)
                || lower.indexOf("one hit") >= 0;
    }

    private static boolean isReceivePetCommand(String caption) {
        return caption.toLowerCase().indexOf("nhận đệ tử") >= 0;
    }

    private static boolean isFreeShopCommand(String caption) {
        return caption.toLowerCase().indexOf("cửa hàng") >= 0;
    }

    private static boolean isMiscCommand(String caption) {
        if (isFreeShopCommand(caption)) return false;
        String lower = caption.toLowerCase();
        return lower.indexOf("dungeon key") >= 0
                || lower.indexOf("rồng thần") >= 0
                || lower.indexOf("bất tử") >= 0
                || lower.indexOf("thêm vàng") >= 0
                || lower.indexOf("thêm ngọc") >= 0
                || isReceivePetCommand(caption)
                || lower.indexOf("đầy bình") >= 0
                || lower.indexOf("học tuyệt kỹ") >= 0
                || lower.indexOf("thêm bot") >= 0
                || lower.indexOf("hồi hp") >= 0;
    }

    private static void openMain() throws Exception {
        xfi1 items = new xfi1("admin_menu");
        items.addElement(command("Ngọc rồng", GIVE_DRAGON_BALLS));
        items.addElement(command("Đệ tử", OPEN_PETS));
        items.addElement(command("Lấy item", OPEN_GET_ITEM));
        items.addElement(command("Boss", OPEN_WORLD_BOSSES));
        items.addElement(command("Mini-Boss", OPEN_MINI_BOSSES));
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
        showGameStats();
    }

    private static void openGroup(String tag, ArrayList<Object> commands, String emptyMessage) throws Exception {
        if (commands.isEmpty()) {
            xab6.x3u4(emptyMessage);
            return;
        }
        xfi1 items = new xfi1(tag);
        addAll(items, commands);
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
    }

    private static void openBossGroup() throws Exception {
        xfi1 items = new xfi1("admin_boss_group");
        items.addElement(command("Danh sách Boss", OPEN_WORLD_BOSSES));
        addAll(items, bossCommands);
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
    }

    private static void openMiscGroup() throws Exception {
        xfi1 items = new xfi1("admin_misc_group");
        addAll(items, miscCommands);
        items.addElement(command("Lý Tiểu Nương", OPEN_LY_TIEU_NUONG));
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
    }

    private static void addAll(xfi1 items, ArrayList<Object> commands) {
        for (Object command : commands) {
            items.addElement(command);
        }
    }

    private static xav5 command(String caption, int id) {
        return new xav5(caption, ACTION, id, null);
    }

    private static void showGameStats() throws Exception {
        Runtime rt = Runtime.getRuntime();
        long usedMb = (rt.totalMemory() - rt.freeMemory()) / (1024L * 1024L);
        long maxMb = rt.maxMemory() / (1024L * 1024L);
        long ramPct = maxMb > 0 ? (usedMb * 100L) / maxMb : 0L;

        int botAlive = 0;
        int botMax = 0;
        Object[] bots = (Object[]) fBotArr.get(null);
        if (bots != null) {
            botMax = bots.length;
            int count = Math.min(fBotCount.getInt(null), bots.length);
            for (int i = 0; i < count; i++) {
                if (bots[i] != null) botAlive++;
            }
        }

        Dialogs.showInfoPopup("|0|Time start: " + GameClock.getStartTime()
                + "\nClients: 1"
                + "\nSessions: 1"
                + "\nThreads: " + Thread.activeCount() + " luồng"
                + "\nRAM: " + usedMb + "/" + maxMb + " MB (" + ramPct + "%)"
                + "\nBot player: " + botAlive + "/" + botMax);
    }

    public static void openDisableCheatConfirm() {
        try {
            mShowDialog.invoke(null, "Cheat chán rồi hả con!", command("Tắt cheat", DISABLE_CHEAT), command("Từ chối", KEEP_CHEAT));
        } catch (Throwable ignored) {}
    }

    private static void disableCheat() {
        Dialogs.closeDialog();
        ModPrefs.setCheatUnlocked(false);
        xab6.x3u4("Đã tắt menu cheat đầy đủ");
    }

    private AdminMenu() {}
}
