package mod.npc;

import static mod.core.GameRefs.*;

import java.util.Random;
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
        @Override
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
            int mapId = fMapId.getInt(null);
            if (mapId != 5) return; // Đảo Kamê
            xfi1 npcs = (xfi1) fMapNpcs.get(null);
            if (npcs == null) return;
            for (int i = 0; i < npcs.size(); i++) {
                Object npc = npcs.elementAt(i);
                if (npc == null) continue;
                Object tpl = fNpcTemplate.get(npc);
                if (tpl != null && fNpcTemplateId.getInt(tpl) == 54) {
                    return; // Already spawned
                }
            }
            Object ltn = ctorNpc.newInstance(
                    Integer.valueOf(54), Integer.valueOf(1),
                    Integer.valueOf(1304), Integer.valueOf(408),
                    Integer.valueOf(54), Integer.valueOf(3049));
            npcs.addElement(ltn);
            ModLog.log("Spawned NPC Lý Tiểu Nương (54) at map 5 (1304, 408)");
        } catch (Throwable ignored) {}
    }

    public static void open() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_base");
        items.addElement(new xav5("Kéo\nBúa\nBao", AdminMenu.ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Con số\nmay mắn\nngọc xanh", AdminMenu.ADMIN_LISTENER, 402, null));
        items.addElement(new xav5("Chọn ai đây", AdminMenu.ADMIN_LISTENER, 403, null));
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        Dialogs.showInfoPopup("|0|Mini game Lý Tiểu Nương!\nChọn trò chơi bên dưới.");
    }

    public static void openRpsBets() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_bet");
        items.addElement(new xav5("10 Tr vàng", AdminMenu.ADMIN_LISTENER, 410, null));
        items.addElement(new xav5("50 Tr vàng", AdminMenu.ADMIN_LISTENER, 411, null));
        items.addElement(new xav5("100 Tr vàng", AdminMenu.ADMIN_LISTENER, 412, null));
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    public static void openRpsRound(String msg) throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_play");
        items.addElement(new xav5("Kéo", AdminMenu.ADMIN_LISTENER, 420, null));
        items.addElement(new xav5("Búa", AdminMenu.ADMIN_LISTENER, 421, null));
        items.addElement(new xav5("Bao", AdminMenu.ADMIN_LISTENER, 422, null));
        items.addElement(new xav5("Đổi\nmức cược", AdminMenu.ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Nghỉ chơi", AdminMenu.ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        Dialogs.showInfoPopup("|0|" + msg);
    }

    public static void playRps(int choice) throws Exception {
        Object save = mGetSave.invoke(null);
        Object player = (save != null) ? fSavePlayer.get(save) : null;
        if (player == null) return;
        long curGold = fPlayerGold.getLong(player);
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
            fPlayerGold.setLong(player, curGold + betGold);
            PlayerSave.refreshHudMoney(player);
            mSaveNow.invoke(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thắng +" + formatGold(betGold) + " vàng!";
        } else {
            fPlayerGold.setLong(player, curGold - betGold);
            PlayerSave.refreshHudMoney(player);
            mSaveNow.invoke(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thua -" + formatGold(betGold) + " vàng!";
        }
        openRpsRound(msg);
    }

    public static void openNumberForm() throws Exception {
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        mShowInput.invoke(ci, Integer.valueOf(1), "Con số may mắn (10 ngọc)");
        Object[] fields = (Object[]) fInputFields.get(ci);
        if (fields == null || fields.length < 1) return;
        Object tf = fields[0];
        if (tf != null) {
            fTfName.set(tf, "Chọn số (0-99)");
            mTfSetType.invoke(tf, Integer.valueOf(0));
            mTfSetMax.invoke(tf, Integer.valueOf(2));
            mTfSetText.invoke(tf, "");
        }
        Object okCmd = fInputOk.get(ci);
        if (okCmd != null) fCmdListener.set(okCmd, NUMBER_LISTENER);
        Object cancelCmd = fInputCancel.get(ci);
        if (cancelCmd != null) fCmdListener.set(cancelCmd, NUMBER_LISTENER);
    }

    private static void submitNumber() throws Exception {
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        Object[] fields = (Object[]) fInputFields.get(ci);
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
        Object save = mGetSave.invoke(null);
        Object player = (save != null) ? fSavePlayer.get(save) : null;
        if (player == null) return;
        int curGem = fPlayerGem.getInt(player);
        if (curGem < 10) {
            xab6.x3u4("Bạn không đủ 10 ngọc xanh!");
            InputForm.returnToGame();
            return;
        }
        int draw = RNG.nextInt(100);
        if (pick == draw) {
            fPlayerGem.setInt(player, curGem + 500);
            PlayerSave.refreshHudMoney(player);
            mSaveNow.invoke(save);
            InputForm.returnToGame();
            xab6.x3u4("TRÚNG LỚN! Số " + draw + " (+500 ngọc xanh)");
        } else {
            fPlayerGem.setInt(player, curGem - 10);
            PlayerSave.refreshHudMoney(player);
            mSaveNow.invoke(save);
            InputForm.returnToGame();
            xab6.x3u4("Trượt rồi! Ra số " + draw + " (bạn chọn " + pick + ", -10 ngọc)");
        }
    }

    public static void openCoinFlip() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_cad");
        items.addElement(new xav5("Thể lệ", AdminMenu.ADMIN_LISTENER, 430, null));
        items.addElement(new xav5("Chọn\nVàng (10Tr)", AdminMenu.ADMIN_LISTENER, 431, null));
        items.addElement(new xav5("Chọn\nNgọc (10)", AdminMenu.ADMIN_LISTENER, 432, null));
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    public static void flipCoin(boolean isGem) throws Exception {
        Object save = mGetSave.invoke(null);
        Object player = (save != null) ? fSavePlayer.get(save) : null;
        if (player == null) return;
        boolean win = RNG.nextBoolean();
        if (isGem) {
            int cur = fPlayerGem.getInt(player);
            if (cur < 10) {
                xab6.x3u4("Bạn không đủ 10 ngọc!");
                return;
            }
            fPlayerGem.setInt(player, win ? cur + 10 : cur - 10);
            PlayerSave.refreshHudMoney(player);
            mSaveNow.invoke(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 ngọc!" : "Chọn ai đây: Bạn THUA -10 ngọc!");
        } else if (!isGem) {
            long cur = fPlayerGold.getLong(player);
            if (cur < 10000000L) {
                xab6.x3u4("Bạn không đủ 10 Tr vàng!");
                return;
            }
            fPlayerGold.setLong(player, win ? cur + 10000000L : cur - 10000000L);
            PlayerSave.refreshHudMoney(player);
            mSaveNow.invoke(save);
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
