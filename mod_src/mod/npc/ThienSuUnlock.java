package mod.npc;

import static mod.core.GameRefs.*;

import mod.core.PlayerSave;

public final class ThienSuUnlock {
    private static int ticks = 0;

    private static boolean hasThienSuItem(Object[] arr) {
        if (arr == null) return false;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            try {
                if (((Boolean) mItemIsNull.invoke(it)).booleanValue()) continue;
                int id = fItemId.getInt(it);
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
            if (hasThienSuItem((Object[]) fPlayerBody.get(player))) {
                has = true;
            } else if (hasThienSuItem((Object[]) fPlayerBag.get(player))) {
                has = true;
            }
            int mask = fPlayerUnlockMask.getInt(player);
            int next = has ? (mask | 2) : (mask & ~2);
            if (next != mask) {
                fPlayerUnlockMask.setInt(player, next);
            }
        } catch (Throwable ignored) {}
    }

    private ThienSuUnlock() {}
}
