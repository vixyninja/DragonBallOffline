package mod.npc;

import static mod.core.GameRefs.*;

import mod.core.ModLog;

public final class ConsignmentShop {
    private static final int[] BUFF_ITEM_IDS = {1150, 1151, 1152, 1153, 752, 753};
    private static int ticks = 0;

    public static void sync() {
        ticks++;
        if (ticks % 45 != 0) return;
        try {
            Object[] cur = (Object[]) fListings.get(null);
            if (cur == null) return;
            int maxId = -1;
            boolean[] present = new boolean[BUFF_ITEM_IDS.length];
            for (int i = 0; i < cur.length; i++) {
                Object l = cur[i];
                if (l == null) continue;
                int lid = fListingId.getInt(l);
                if (lid > maxId) maxId = lid;
                Object it = fListingItem.get(l);
                if (it == null) continue;
                int tid = fItemId.getInt(it);
                for (int k = 0; k < BUFF_ITEM_IDS.length; k++) {
                    if (tid == BUFF_ITEM_IDS[k]) present[k] = true;
                }
            }
            int missing = 0;
            for (int k = 0; k < present.length; k++) {
                if (!present[k]) missing++;
            }
            if (missing == 0) return;
            Object[] next = (Object[]) java.lang.reflect.Array.newInstance(cListing, cur.length + missing);
            System.arraycopy(cur, 0, next, 0, cur.length);
            int pos = cur.length;
            int nextId = Math.max(maxId + 1, cur.length);
            for (int k = 0; k < BUFF_ITEM_IDS.length; k++) {
                if (present[k]) continue;
                int itemId = BUFF_ITEM_IDS[k];
                long price = ((Long) mListingPrice.invoke(null, Integer.valueOf(itemId))).longValue();
                if (price <= 0L) {
                    price = (itemId == 753) ? 2000000L : 1000000L;
                }
                int qty = (itemId == 752 || itemId == 753) ? 20 : 50;
                Object listing = mCreateListing.invoke(null,
                        Integer.valueOf(nextId++), Integer.valueOf(itemId), Integer.valueOf(qty), Long.valueOf(price));
                if (listing != null) {
                    next[pos++] = listing;
                }
            }
            if (pos < next.length) {
                Object[] trimmed = (Object[]) java.lang.reflect.Array.newInstance(cListing, pos);
                System.arraycopy(next, 0, trimmed, 0, pos);
                next = trimmed;
            }
            fListings.set(null, next);
            ModLog.log("Added " + missing + " level-2 buff items (1150-1153) to NPC Ky Gui");
        } catch (Throwable ignored) {}
    }

    private ConsignmentShop() {}
}
