package mod.npc;

import mod.XAccess;
import mod.core.ModLog;

public final class ConsignmentShop {
    private static final int[] BUFF_ITEM_IDS = {1150, 1151, 1152, 1153, 752, 753};
    private static final int[] QUANTITIES = {50, 50, 50, 50, 20, 20};
    private static final long[] FALLBACK_PRICES = {1000000L, 1000000L, 1000000L, 1000000L, 1000000L, 2000000L};

    private static int ticks = 0;

    public static void sync() {
        ticks++;
        if (ticks % 45 != 0) return;
        try {
            Object[] listings = XAccess.getKyGuiListings();
            if (listings == null) return;
            int maxId = -1;
            boolean[] present = new boolean[BUFF_ITEM_IDS.length];
            for (int i = 0; i < listings.length; i++) {
                if (listings[i] == null) continue;
                maxId = Math.max(maxId, XAccess.getXns7Id(listings[i]));
                Object item = XAccess.getXns7Item(listings[i]);
                if (item == null) continue;
                int itemId = XAccess.getItemId(item);
                for (int k = 0; k < BUFF_ITEM_IDS.length; k++) {
                    if (itemId == BUFF_ITEM_IDS[k]) present[k] = true;
                }
            }
            addMissing(listings, present, Math.max(maxId + 1, listings.length));
        } catch (Throwable ignored) {}
    }

    private static void addMissing(Object[] listings, boolean[] present, int nextId) throws Exception {
        Object[] added = new Object[present.length];
        int count = 0;
        for (int k = 0; k < present.length; k++) {
            if (present[k]) continue;
            long price = XAccess.callKyGuiBuffPrice(BUFF_ITEM_IDS[k]);
            if (price <= 0L) price = FALLBACK_PRICES[k];
            Object listing = XAccess.callMakeKyGuiBuff(nextId++, BUFF_ITEM_IDS[k], QUANTITIES[k], price);
            if (listing != null) added[count++] = listing;
        }
        if (count == 0) return;
        Object[] next = XAccess.newXns7Array(listings.length + count);
        System.arraycopy(listings, 0, next, 0, listings.length);
        System.arraycopy(added, 0, next, listings.length, count);
        XAccess.setKyGuiListings(next);
        ModLog.log("Added " + count + " buff items to the consignment shop");
    }

    private ConsignmentShop() {}
}
