package mod.core;

import java.util.Calendar;
import java.util.Date;
import mod.XAccess;

public final class GameClock {
    private static String startTime;

    public static void markStart() {
        startTime = formatStartTime();
    }

    public static String getStartTime() {
        return startTime;
    }

    public static long now() {
        try {
            return XAccess.callGameClock();
        } catch (Throwable ignored) {}
        return System.currentTimeMillis();
    }

    private static String pad2(int v) {
        return v < 10 ? ("0" + v) : String.valueOf(v);
    }

    private static String formatStartTime() {
        Calendar c = Calendar.getInstance();
        c.setTime(new Date());
        return pad2(c.get(Calendar.HOUR_OF_DAY)) + ":" + pad2(c.get(Calendar.MINUTE)) + ":" + pad2(c.get(Calendar.SECOND))
                + " " + pad2(c.get(Calendar.DAY_OF_MONTH)) + "/" + pad2(c.get(Calendar.MONTH) + 1) + "/" + c.get(Calendar.YEAR);
    }

    private GameClock() {}
}
