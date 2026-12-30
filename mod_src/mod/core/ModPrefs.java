package mod.core;

import android.content.Context;
import android.content.SharedPreferences;
import javax.microedition.util.ContextHolder;

public final class ModPrefs {
    private static final String PREFS_NAME = "nro_mod_prefs";
    private static final String CHEAT_UNLOCKED = "cheat_unlocked";
    private static final String DHVT_REGISTERED_AT = "dhvt_last_reg_ms";
    private static boolean cheatUnlocked = false;
    private static long dhvtRegisteredAt = 0L;

    private static SharedPreferences open() {
        try {
            Context ctx = ContextHolder.getAppContext();
            if (ctx != null) {
                return ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static boolean isCheatUnlocked() {
        try {
            SharedPreferences sp = open();
            if (sp != null) return sp.getBoolean(CHEAT_UNLOCKED, false);
        } catch (Throwable ignored) {}
        return cheatUnlocked;
    }

    public static void setCheatUnlocked(boolean unlocked) {
        cheatUnlocked = unlocked;
        try {
            SharedPreferences sp = open();
            if (sp != null) sp.edit().putBoolean(CHEAT_UNLOCKED, unlocked).apply();
        } catch (Throwable ignored) {}
    }

    public static long getDhvtRegisteredAt() {
        try {
            SharedPreferences sp = open();
            if (sp != null) return sp.getLong(DHVT_REGISTERED_AT, 0L);
        } catch (Throwable ignored) {}
        return dhvtRegisteredAt;
    }

    public static void setDhvtRegisteredAt(long time) {
        dhvtRegisteredAt = time;
        try {
            SharedPreferences sp = open();
            if (sp != null) sp.edit().putLong(DHVT_REGISTERED_AT, time).apply();
        } catch (Throwable ignored) {}
    }

    private ModPrefs() {}
}
