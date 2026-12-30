package mod.core;

import java.util.Random;
import mod.XAccess;

public final class PlayerSave {
    private static final long MIN_CAPPED_POWER = 10000000000L;
    private static final long MAX_POWER = 69000000000L;

    private static final Random RNG = new Random();

    public static Object getPlayer() {
        try {
            Object save = XAccess.callGetSave();
            return save != null ? XAccess.getSavePlayer(save) : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static void refreshHudMoney(Object player) {
        try {
            Object myChar = XAccess.callGetMyChar();
            if (myChar == null || player == null) return;
            long gold = XAccess.getPlayerGold(player);
            XAccess.setMyCharGold(myChar, gold);
            XAccess.setMyCharGoldStr(myChar, String.valueOf(gold));
            int gems = XAccess.getPlayerGem(player);
            XAccess.setMyCharGem(myChar, gems);
            XAccess.setMyCharGemStr(myChar, XAccess.callFmtGem(gems));
        } catch (Throwable ignored) {}
    }

    public static long capAfkPower(long power) {
        if (power <= MAX_POWER) return power;
        long span = MAX_POWER - MIN_CAPPED_POWER + 1L;
        return MIN_CAPPED_POWER + (RNG.nextLong() & Long.MAX_VALUE) % span;
    }

    private PlayerSave() {}
}
