package mod.core;

import java.util.Random;
import mod.XAccess;

public final class PlayerSave {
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
            long g = XAccess.getPlayerGold(player);
            XAccess.setMyCharGold(myChar, g);
            XAccess.setMyCharGoldStr(myChar, String.valueOf(g));
            int ng = XAccess.getPlayerGem(player);
            XAccess.setMyCharGem(myChar, ng);
            XAccess.setMyCharGemStr(myChar, XAccess.callFmtGem(ng));
        } catch (Throwable ignored) {}
    }

    public static long capAfkPower(long power) {
        long max = 69000000000L;
        if (power <= max) return power;
        long min = 10000000000L;
        long span = (max - min) + 1L;
        long r = (RNG.nextLong() & 0x7fffffffffffffffL) % span;
        return min + r;
    }

    private PlayerSave() {}
}
