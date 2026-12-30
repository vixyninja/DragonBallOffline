package mod.npc;

import mod.XAccess;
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
            boolean unlocked = hasThienSuItem(XAccess.getPlayerBody(player)) || hasThienSuItem(XAccess.getPlayerBag(player));
            int mask = XAccess.getPlayerUnlockMask(player);
            int next = unlocked ? (mask | UNLOCK_BIT) : (mask & ~UNLOCK_BIT);
            if (next != mask) XAccess.setPlayerUnlockMask(player, next);
        } catch (Throwable ignored) {}
    }

    private static boolean hasThienSuItem(Object[] items) throws Exception {
        if (items == null) return false;
        for (int i = 0; i < items.length; i++) {
            if (Bag.isEmpty(items[i])) continue;
            int id = XAccess.getItemId(items[i]);
            if (id >= FIRST_ITEM_ID && id <= LAST_ITEM_ID) return true;
        }
        return false;
    }

    private ThienSuUnlock() {}
}
