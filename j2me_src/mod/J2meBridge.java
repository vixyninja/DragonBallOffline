package mod;

import java.io.InputStream;
import javax.microedition.lcdui.TextBox;

public final class J2meBridge {
    private static int tickCount = 0;
    private static volatile int quarterUnits = 4;
    private static long baseRealMs = System.currentTimeMillis();
    private static long baseGameMs = baseRealMs;

    private J2meBridge() {}

    public static Class cls(String name) {
        try {
            return Class.forName(name);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError(e.getMessage());
        }
    }

    public static InputStream getResourceAsStream(Class c, String name) {
        if (name == null) {
            return null;
        }
        String norm = name.replace('\\', '/');
        if (!norm.startsWith("/")) {
            norm = "/" + norm;
        }
        return c.getResourceAsStream(norm);
    }

    public static synchronized long currentTimeMillis() {
        long now = System.currentTimeMillis();
        long dt = now - baseRealMs;
        if (dt < 0L) {
            dt = 0L;
        }
        return baseGameMs + (dt * (long) quarterUnits) / 4L;
    }

    public static synchronized int getMultiplierQuarterUnits() {
        return quarterUnits;
    }

    public static synchronized void setMultiplierQuarterUnits(int q) {
        if (q < 4) {
            q = 4;
        } else if (q > 40) {
            q = 40;
        }
        long now = System.currentTimeMillis();
        long dt = now - baseRealMs;
        if (dt < 0L) {
            dt = 0L;
        }
        baseGameMs = baseGameMs + (dt * (long) quarterUnits) / 4L;
        baseRealMs = now;
        quarterUnits = q;
    }

    public static void sleep(long ms) throws InterruptedException {
        if (ms <= 0L) {
            // The "cheat<n>" chat command encodes a speed change as sleep(-4 * n).
            if (ms >= -40L && ms <= -4L) {
                setMultiplierQuarterUnits((int) -ms);
            }
            return;
        }
        int q = quarterUnits;
        long realMs = (ms * 4L) / (long) q;
        if (realMs < 1L) {
            realMs = 1L;
        }
        Thread.sleep(realMs);
    }

    public static String filterTextBoxString(TextBox tb) {
        if (tb == null) {
            return "";
        }
        String s = tb.getString();
        if (AdminMenu.handleChatMapCommand(s)) {
            return "";
        }
        return s;
    }

    public static String filterChatFieldText(Object tf) {
        if (tf == null) {
            return "";
        }
        String s = XAccess.callTfGetText(tf);
        if (AdminMenu.handleChatMapCommand(s)) {
            return "";
        }
        return s;
    }

    public static void onGameTick() {
        tickCount++;
        if (tickCount >= 40 && (tickCount & 1) == 0) {
            AdminMenu.onTick();
        }
    }
}
