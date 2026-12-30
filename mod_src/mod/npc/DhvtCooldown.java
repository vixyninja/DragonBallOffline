package mod.npc;

import mod.core.ModPrefs;

public final class DhvtCooldown {
    private static final long COOLDOWN_MS = 3600000L;

    public static String getMessage() {
        long last = ModPrefs.getDhvtRegisteredAt();
        if (last <= 0L) return null;
        long elapsed = System.currentTimeMillis() - last;
        if (elapsed < 0L || elapsed >= COOLDOWN_MS) return null;
        long minutes = (COOLDOWN_MS - elapsed + 59999L) / 60000L;
        return "Bạn vừa tham gia giải đấu, vui lòng đợi " + minutes + " phút nữa.";
    }

    public static void markRegistered() {
        ModPrefs.setDhvtRegisteredAt(System.currentTimeMillis());
    }

    private DhvtCooldown() {}
}
