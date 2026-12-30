package mod.npc;

import java.util.Random;
import mod.XAccess;
import mod.core.ModLog;
import mod.core.PlayerSave;
import mod.menu.AdminMenu;
import mod.ui.Dialogs;
import mod.ui.InputForm;
import x.x5j3;
import x.xab6;
import x.xav5;
import x.xfi1;
import x.xvdb;

public final class LyTieuNuong {
    private static int ticks = 0;
    public static long betGold = 10000000L;
    private static int repeatCount = 0;
    private static int lastChoice = -1;
    private static final Random RNG = new Random();

    private static final x5j3 NUMBER_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id == 1) {
                    InputForm.returnToGame();
                } else if (id == 2) {
                    submitNumber();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.ltnNum(" + id + ")", t);
                xab6.x3u4("Lỗi Con số may mắn: " + t.getMessage());
                InputForm.returnToGame();
            }
        }
    };

    public static void sync() {
        ticks++;
        if (ticks % 30 != 0) return;
        try {
            int mapId = XAccess.getMapIdStatic();
            if (mapId != 5) return; // Đảo Kamê
            xfi1 npcs = XAccess.getMapNpcs();
            if (npcs == null) return;
            for (int i = 0; i < npcs.size(); i++) {
                Object npc = npcs.elementAt(i);
                if (npc == null) continue;
                Object tpl = XAccess.getNpcTplObj(npc);
                if (tpl != null && XAccess.getNpcTplId(tpl) == 54) {
                    return; // Already spawned
                }
            }
            Object ltn = XAccess.newNpc(
                    54, 1,
                    1304, 408,
                    54, 3049);
            npcs.addElement(ltn);
            ModLog.log("Spawned NPC Lý Tiểu Nương (54) at map 5 (1304, 408)");
        } catch (Throwable ignored) {}
    }

    public static void open() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_base");
        items.addElement(new xav5("Kéo\nBúa\nBao", AdminMenu.ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Con số\nmay mắn\nngọc xanh", AdminMenu.ADMIN_LISTENER, 402, null));
        items.addElement(new xav5("Chọn ai đây", AdminMenu.ADMIN_LISTENER, 403, null));
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
        Dialogs.showInfoPopup("|0|Mini game Lý Tiểu Nương!\nChọn trò chơi bên dưới.");
    }

    public static void openRpsBets() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_bet");
        items.addElement(new xav5("10 Tr vàng", AdminMenu.ADMIN_LISTENER, 410, null));
        items.addElement(new xav5("50 Tr vàng", AdminMenu.ADMIN_LISTENER, 411, null));
        items.addElement(new xav5("100 Tr vàng", AdminMenu.ADMIN_LISTENER, 412, null));
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    public static void openRpsRound(String msg) throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_play");
        items.addElement(new xav5("Kéo", AdminMenu.ADMIN_LISTENER, 420, null));
        items.addElement(new xav5("Búa", AdminMenu.ADMIN_LISTENER, 421, null));
        items.addElement(new xav5("Bao", AdminMenu.ADMIN_LISTENER, 422, null));
        items.addElement(new xav5("Đổi\nmức cược", AdminMenu.ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Nghỉ chơi", AdminMenu.ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
        Dialogs.showInfoPopup("|0|" + msg);
    }

    public static void playRps(int choice) throws Exception {
        Object save = XAccess.callGetSave();
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        long curGold = XAccess.getPlayerGold(player);
        if (curGold < betGold) {
            xab6.x3u4("Bạn không đủ vàng để chơi!");
            return;
        }
        String[] opts = {"Kéo", "Búa", "Bao"};
        if (lastChoice == choice) {
            repeatCount++;
        } else {
            lastChoice = choice;
            repeatCount = 1;
        }
        int bot = repeatCount > 5 ? (choice + 1) % 3 : RNG.nextInt(3);
        String msg;
        if (choice == bot) {
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nHòa nhau nhé haha!";
        } else if ((choice == 0 && bot == 2) || (choice == 1 && bot == 0) || (choice == 2 && bot == 1)) {
            XAccess.setPlayerGold(player, curGold + betGold);
            PlayerSave.refreshHudMoney(player);
            XAccess.callSaveNow(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thắng +" + formatGold(betGold) + " vàng!";
        } else {
            XAccess.setPlayerGold(player, curGold - betGold);
            PlayerSave.refreshHudMoney(player);
            XAccess.callSaveNow(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thua -" + formatGold(betGold) + " vàng!";
        }
        openRpsRound(msg);
    }

    public static void openNumberForm() throws Exception {
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        XAccess.callShowInput(ci, 1, "Con số may mắn (10 ngọc)");
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 1) return;
        Object tf = fields[0];
        if (tf != null) {
            XAccess.setTfName(tf, "Chọn số (0-99)");
            XAccess.callTfSetType(tf, 0);
            XAccess.callTfSetMax(tf, 2);
            XAccess.callTfSetText(tf, "");
        }
        Object okCmd = XAccess.getInputOk(ci);
        if (okCmd != null) XAccess.setCmdListener(okCmd, NUMBER_LISTENER);
        Object cancelCmd = XAccess.getInputCancel(ci);
        if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, NUMBER_LISTENER);
    }

    private static void submitNumber() throws Exception {
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 1) return;
        String s = InputForm.readText(fields[0]);
        int pick;
        try {
            pick = Integer.parseInt(s);
        } catch (NumberFormatException e) {
            xab6.x3u4("Vui lòng nhập số từ 0 đến 99!");
            return;
        }
        if (pick < 0 || pick > 99) {
            xab6.x3u4("Số phải từ 0 đến 99!");
            return;
        }
        Object save = XAccess.callGetSave();
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        int curGem = XAccess.getPlayerGem(player);
        if (curGem < 10) {
            xab6.x3u4("Bạn không đủ 10 ngọc xanh!");
            InputForm.returnToGame();
            return;
        }
        int draw = RNG.nextInt(100);
        if (pick == draw) {
            XAccess.setPlayerGem(player, curGem + 500);
            PlayerSave.refreshHudMoney(player);
            XAccess.callSaveNow(save);
            InputForm.returnToGame();
            xab6.x3u4("TRÚNG LỚN! Số " + draw + " (+500 ngọc xanh)");
        } else {
            XAccess.setPlayerGem(player, curGem - 10);
            PlayerSave.refreshHudMoney(player);
            XAccess.callSaveNow(save);
            InputForm.returnToGame();
            xab6.x3u4("Trượt rồi! Ra số " + draw + " (bạn chọn " + pick + ", -10 ngọc)");
        }
    }

    public static void openCoinFlip() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_cad");
        items.addElement(new xav5("Thể lệ", AdminMenu.ADMIN_LISTENER, 430, null));
        items.addElement(new xav5("Chọn\nVàng (10Tr)", AdminMenu.ADMIN_LISTENER, 431, null));
        items.addElement(new xav5("Chọn\nNgọc (10)", AdminMenu.ADMIN_LISTENER, 432, null));
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    public static void flipCoin(boolean isGem) throws Exception {
        Object save = XAccess.callGetSave();
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        boolean win = ((RNG.nextInt() & 1) == 0);
        if (isGem) {
            int cur = XAccess.getPlayerGem(player);
            if (cur < 10) {
                xab6.x3u4("Bạn không đủ 10 ngọc!");
                return;
            }
            XAccess.setPlayerGem(player, win ? cur + 10 : cur - 10);
            PlayerSave.refreshHudMoney(player);
            XAccess.callSaveNow(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 ngọc!" : "Chọn ai đây: Bạn THUA -10 ngọc!");
        } else if (!isGem) {
            long cur = XAccess.getPlayerGold(player);
            if (cur < 10000000L) {
                xab6.x3u4("Bạn không đủ 10 Tr vàng!");
                return;
            }
            XAccess.setPlayerGold(player, win ? cur + 10000000L : cur - 10000000L);
            PlayerSave.refreshHudMoney(player);
            XAccess.callSaveNow(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 Tr vàng!" : "Chọn ai đây: Bạn THUA -10 Tr vàng!");
        }
    }

    public static String formatGold(long v) {
        if (v >= 1000000000L) return (v / 1000000000L) + " Tỷ";
        if (v >= 1000000L) return (v / 1000000L) + " Tr";
        if (v >= 1000L) return (v / 1000L) + "K";
        return String.valueOf(v);
    }

    private LyTieuNuong() {}
}
