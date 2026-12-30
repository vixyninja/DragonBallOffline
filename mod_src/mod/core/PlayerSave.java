package mod.core;

import static mod.core.GameRefs.*;

import java.util.Random;

public final class PlayerSave {
    private static final long MIN_CAPPED_POWER = 10000000000L;
    private static final long MAX_POWER = 69000000000L;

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
            long gold = fPlayerGold.getLong(player);
            fMyCharGold.setLong(myChar, gold);
            fMyCharGoldStr.set(myChar, String.valueOf(gold));
            int gems = fPlayerGem.getInt(player);
            fMyCharGem.setInt(myChar, gems);
            fMyCharGemStr.set(myChar, ((String) mFmtGem.invoke(null, (long) gems)));
        } catch (Throwable ignored) {}
    }

    public static long capAfkPower(long power) {
        if (power <= MAX_POWER) return power;
        long span = MAX_POWER - MIN_CAPPED_POWER + 1L;
        return MIN_CAPPED_POWER + (RNG.nextLong() & Long.MAX_VALUE) % span;
    }

    private PlayerSave() {}
}
