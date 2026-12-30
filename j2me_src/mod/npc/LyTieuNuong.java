package mod.npc;

import java.util.Random;
import mod.XAccess;
import mod.core.ModLog;
import mod.core.PlayerSave;
import mod.ui.Dialogs;
import mod.ui.FormAction;
import mod.ui.InputForm;
import mod.ui.MenuAction;
import x.xab6;
import x.xav5;
import x.xfi1;

public final class LyTieuNuong {
    private static final int NPC_TEMPLATE_ID = 54;
    private static final int NPC_ICON_ID = 3049;
    private static final int KAME_ISLAND_MAP_ID = 5;

    private static final int OPEN_RPS_BETS = 1;
    private static final int OPEN_NUMBER_FORM = 2;
    private static final int OPEN_COIN_FLIP = 3;
    private static final int FIRST_BET = 10;
    private static final int FIRST_HAND = 20;
    private static final int SHOW_COIN_FLIP_RULES = 30;
    private static final int FLIP_FOR_GOLD = 31;
    private static final int FLIP_FOR_GEMS = 32;

    private static final long[] BETS = {10000000L, 50000000L, 100000000L};
    private static final String[] HANDS = {"Kéo", "Búa", "Bao"};
    private static final int MAX_REPEATED_HANDS = 5;
    private static final int NUMBER_PRICE = 10;
    private static final int NUMBER_PRIZE = 500;
    private static final long FLIP_GOLD = 10000000L;
    private static final int FLIP_GEMS = 10;

    private static final Random RNG = new Random();

    private static int ticks = 0;
    private static long betGold = BETS[0];
    private static int repeatCount = 0;
    private static int lastHand = -1;

    private static final MenuAction ACTION = new MenuAction() {
        protected void select(int id) throws Exception {
            switch (id) {
                case OPEN_RPS_BETS: openRpsBets(); break;
                case OPEN_NUMBER_FORM: openNumberForm(); break;
                case OPEN_COIN_FLIP: openCoinFlip(); break;
                case SHOW_COIN_FLIP_RULES:
                    xab6.x3u4("Chọn ai đây: chọn 1 lượt Vàng (10Tr) hoặc Ngọc (10) để quay thưởng ngẫu nhiên 50/50!");
                    break;
                case FLIP_FOR_GOLD: flipForGold(); break;
                case FLIP_FOR_GEMS: flipForGems(); break;
                default:
                    if (id >= FIRST_HAND) {
                        playRps(id - FIRST_HAND);
                    } else {
                        betGold = BETS[id - FIRST_BET];
                        openRpsRound("Mức vàng cược: " + formatGold(betGold) + "\nHãy chọn Kéo, Búa hoặc Bao!");
                    }
            }
        }
    };

    private static final FormAction NUMBER_ACTION = new FormAction("Con số may mắn") {
        protected void submit() throws Exception {
            playNumber();
        }
    };

    public static void sync() {
        ticks++;
        if (ticks % 30 != 0) return;
        try {
            if (XAccess.getMapIdStatic() != KAME_ISLAND_MAP_ID) return;
            xfi1 npcs = XAccess.getMapNpcs();
            if (npcs == null) return;
            for (int i = 0; i < npcs.size(); i++) {
                Object npc = npcs.elementAt(i);
                Object template = npc != null ? XAccess.getNpcTplObj(npc) : null;
                if (template != null && XAccess.getNpcTplId(template) == NPC_TEMPLATE_ID) return;
            }
            npcs.addElement(XAccess.newNpc(NPC_TEMPLATE_ID, 1, 1304, 408, NPC_TEMPLATE_ID, NPC_ICON_ID));
            ModLog.log("Spawned NPC Lý Tiểu Nương");
        } catch (Throwable ignored) {}
    }

    public static void open() throws Exception {
        xfi1 items = new xfi1("ltn_base");
        items.addElement(command("Kéo\nBúa\nBao", OPEN_RPS_BETS));
        items.addElement(command("Con số\nmay mắn\nngọc xanh", OPEN_NUMBER_FORM));
        items.addElement(command("Chọn ai đây", OPEN_COIN_FLIP));
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
        Dialogs.showInfoPopup("|0|Mini game Lý Tiểu Nương!\nChọn trò chơi bên dưới.");
    }

    private static void openRpsBets() throws Exception {
        xfi1 items = new xfi1("ltn_kbb_bet");
        for (int i = 0; i < BETS.length; i++) {
            items.addElement(command(formatGold(BETS[i]) + " vàng", FIRST_BET + i));
        }
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
    }

    private static void openRpsRound(String message) throws Exception {
        xfi1 items = new xfi1("ltn_kbb_play");
        for (int i = 0; i < HANDS.length; i++) {
            items.addElement(command(HANDS[i], FIRST_HAND + i));
        }
        items.addElement(command("Đổi\nmức cược", OPEN_RPS_BETS));
        items.addElement(command("Nghỉ chơi", MenuAction.CLOSE));
        Dialogs.openMenu(items);
        Dialogs.showInfoPopup("|0|" + message);
    }

    private static void playRps(int hand) throws Exception {
        Object save = XAccess.callGetSave();
        Object player = save != null ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        long gold = XAccess.getPlayerGold(player);
        if (gold < betGold) {
            xab6.x3u4("Bạn không đủ vàng để chơi!");
            return;
        }
        repeatCount = lastHand == hand ? repeatCount + 1 : 1;
        lastHand = hand;
        int npcHand = repeatCount > MAX_REPEATED_HANDS ? (hand + 1) % 3 : RNG.nextInt(3);
        String message = "Bạn ra <" + HANDS[hand] + ">\nTôi ra <" + HANDS[npcHand] + ">\n";
        if (hand == npcHand) {
            openRpsRound(message + "Hòa nhau nhé haha!");
            return;
        }
        boolean win = npcHand == (hand + 2) % 3;
        XAccess.setPlayerGold(player, win ? gold + betGold : gold - betGold);
        PlayerSave.refreshHudMoney(player);
        XAccess.callSaveNow(save);
        openRpsRound(message + (win ? "Bạn thắng +" : "Bạn thua -") + formatGold(betGold) + " vàng!");
    }

    private static void openNumberForm() throws Exception {
        Object[] fields = InputForm.open(1, "Con số may mắn (10 ngọc)", NUMBER_ACTION);
        if (fields != null) InputForm.setField(fields[0], "Chọn số (0-99)", 2, "");
    }

    private static void playNumber() throws Exception {
        String[] values = InputForm.readFields(1);
        if (values == null) return;
        int pick;
        try {
            pick = Integer.parseInt(values[0]);
        } catch (NumberFormatException e) {
            xab6.x3u4("Vui lòng nhập số từ 0 đến 99!");
            return;
        }
        if (pick < 0 || pick > 99) {
            xab6.x3u4("Số phải từ 0 đến 99!");
            return;
        }
        Object save = XAccess.callGetSave();
        Object player = save != null ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        int gems = XAccess.getPlayerGem(player);
        if (gems < NUMBER_PRICE) {
            xab6.x3u4("Bạn không đủ 10 ngọc xanh!");
            InputForm.returnToGame();
            return;
        }
        int draw = RNG.nextInt(100);
        boolean win = pick == draw;
        XAccess.setPlayerGem(player, win ? gems + NUMBER_PRIZE : gems - NUMBER_PRICE);
        PlayerSave.refreshHudMoney(player);
        XAccess.callSaveNow(save);
        InputForm.returnToGame();
        xab6.x3u4(win
                ? "TRÚNG LỚN! Số " + draw + " (+500 ngọc xanh)"
                : "Trượt rồi! Ra số " + draw + " (bạn chọn " + pick + ", -10 ngọc)");
    }

    private static void openCoinFlip() throws Exception {
        xfi1 items = new xfi1("ltn_cad");
        items.addElement(command("Thể lệ", SHOW_COIN_FLIP_RULES));
        items.addElement(command("Chọn\nVàng (10Tr)", FLIP_FOR_GOLD));
        items.addElement(command("Chọn\nNgọc (10)", FLIP_FOR_GEMS));
        items.addElement(command("Đóng", MenuAction.CLOSE));
        Dialogs.openMenu(items);
    }

    private static void flipForGold() throws Exception {
        Object save = XAccess.callGetSave();
        Object player = save != null ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        long gold = XAccess.getPlayerGold(player);
        if (gold < FLIP_GOLD) {
            xab6.x3u4("Bạn không đủ 10 Tr vàng!");
            return;
        }
        boolean win = RNG.nextInt(2) == 0;
        XAccess.setPlayerGold(player, win ? gold + FLIP_GOLD : gold - FLIP_GOLD);
        PlayerSave.refreshHudMoney(player);
        XAccess.callSaveNow(save);
        xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 Tr vàng!" : "Chọn ai đây: Bạn THUA -10 Tr vàng!");
    }

    private static void flipForGems() throws Exception {
        Object save = XAccess.callGetSave();
        Object player = save != null ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        int gems = XAccess.getPlayerGem(player);
        if (gems < FLIP_GEMS) {
            xab6.x3u4("Bạn không đủ 10 ngọc!");
            return;
        }
        boolean win = RNG.nextInt(2) == 0;
        XAccess.setPlayerGem(player, win ? gems + FLIP_GEMS : gems - FLIP_GEMS);
        PlayerSave.refreshHudMoney(player);
        XAccess.callSaveNow(save);
        xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 ngọc!" : "Chọn ai đây: Bạn THUA -10 ngọc!");
    }

    private static xav5 command(String caption, int id) {
        return new xav5(caption, ACTION, id, null);
    }

    private static String formatGold(long gold) {
        if (gold >= 1000000000L) return (gold / 1000000000L) + " Tỷ";
        if (gold >= 1000000L) return (gold / 1000000L) + " Tr";
        if (gold >= 1000L) return (gold / 1000L) + "K";
        return String.valueOf(gold);
    }

    private LyTieuNuong() {}
}
