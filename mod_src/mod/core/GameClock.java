package mod.core;

import static mod.core.GameRefs.*;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public final class GameClock {
    private static String startTime;

    public static void markStart() {
        startTime = new SimpleDateFormat("HH:mm:ss dd/MM/yyyy", Locale.US).format(new Date());
    }

    public static String getStartTime() {
        return startTime;
    }

    public static long now() {
        try {
            return ((Long) mGameClock.invoke(null)).longValue();
        } catch (Throwable ignored) {}
        return System.currentTimeMillis();
    }

    private GameClock() {}
}
