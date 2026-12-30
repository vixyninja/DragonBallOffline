package mod.npc;

import static mod.core.GameRefs.*;

import mod.core.PlayerSave;
import mod.item.Bag;

public final class ThienSuUnlock {
    private static final int FIRST_ITEM_ID = 1048;
    private static final int LAST_ITEM_ID = 1062;
    private static final int UNLOCK_BIT = 2;

    private static int ticks = 0;

    public static void sync() {
        ticks++;
        if (ticks % 15 != 0) return;
        try {
            Object player = PlayerSave.getPlayer();
            if (player == null) return;
            boolean unlocked = hasThienSuItem((Object[]) fPlayerBody.get(player)) || hasThienSuItem((Object[]) fPlayerBag.get(player));
            int mask = fPlayerUnlockMask.getInt(player);
            int next = unlocked ? (mask | UNLOCK_BIT) : (mask & ~UNLOCK_BIT);
            if (next != mask) fPlayerUnlockMask.setInt(player, next);
        } catch (Throwable ignored) {}
    }

    private static boolean hasThienSuItem(Object[] items) throws Exception {
        if (items == null) return false;
        for (int i = 0; i < items.length; i++) {
            if (Bag.isEmpty(items[i])) continue;
            int id = fItemId.getInt(items[i]);
            if (id >= FIRST_ITEM_ID && id <= LAST_ITEM_ID) return true;
        }
        return false;
    }

    private ThienSuUnlock() {}
}
