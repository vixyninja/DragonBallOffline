package mod.npc;

import mod.XAccess;
import mod.core.PlayerSave;

public final class ThienSuUnlock {
    private static int ticks = 0;       // Lx/x7cd;.xyhq:[Lx/xe73; // Lx/x7cd;.x102:I

    private static boolean hasThienSuItem(Object[] arr) {
        if (arr == null) return false;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            try {
                if (XAccess.callItemIsNull(it)) continue;
                    int id = XAccess.getItemId(it);
                if (id >= 1048 && id <= 1062) return true;
            } catch (Throwable ignored) {}
        }
        return false;
    }

    public static void sync() {
        ticks++;
        if (ticks % 15 != 0) return;
        try {
            Object player = PlayerSave.getPlayer();
            if (player == null) return;
            boolean has = false;
            if (hasThienSuItem((Object[]) XAccess.getPlayerBody(player))) {
                has = true;
            } else if (hasThienSuItem((Object[]) XAccess.getPlayerBag(player))) {
                has = true;
            }
            int mask = XAccess.getPlayerUnlockMask(player);
            int next = has ? (mask | 2) : (mask & ~2);
            if (next != mask) {
                XAccess.setPlayerUnlockMask(player, next);
            }
        } catch (Throwable ignored) {}
    }

    private ThienSuUnlock() {}
}
