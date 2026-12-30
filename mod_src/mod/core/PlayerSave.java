package mod.core;

import static mod.core.GameRefs.*;

import java.util.Random;

public final class PlayerSave {
    private static final Random RNG = new Random();
    public static Object getPlayer() {
        try {
            Object save = mGetSave.invoke(null);
            return save != null ? fSavePlayer.get(save) : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static void refreshHudMoney(Object player) {
        try {
            Object myChar = mGetMyChar.invoke(null);
            if (myChar == null || player == null) return;
            long g = fPlayerGold.getLong(player);
            fMyCharGold.setLong(myChar, g);
            fMyCharGoldStr.set(myChar, String.valueOf(g));
            int ng = fPlayerGem.getInt(player);
            fMyCharGem.setInt(myChar, ng);
            fMyCharGemStr.set(myChar, mFmtGem.invoke(null, Long.valueOf(ng)));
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
