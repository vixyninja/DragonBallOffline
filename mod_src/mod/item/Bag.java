package mod.item;

import static mod.core.GameRefs.*;

public final class Bag {
    public static boolean isEmpty(Object item) throws Exception {
        return item == null || (Boolean) mItemIsNull.invoke(item);
    }

    public static boolean add(Object[] bag, Object item, int quantity) throws Exception {
        int slot = (Integer) mFindSlot.invoke(null, bag, item);
        if (slot < 0 || slot >= bag.length) return false;
        Object existing = bag[slot];
        if (isEmpty(existing)) {
            bag[slot] = item;
        } else {
            long total = (long) fItemQty.getInt(existing) + quantity;
            fItemQty.setInt(existing, (int) Math.min(total, Integer.MAX_VALUE));
        }
        return true;
    }

    public static boolean takeOne(Object[] bag, int itemId) throws Exception {
        for (int i = 0; i < bag.length; i++) {
            Object item = bag[i];
            if (item == null || fItemId.getInt(item) != itemId || isEmpty(item)) continue;
            int left = fItemQty.getInt(item) - 1;
            fItemQty.setInt(item, Math.max(left, 0));
            if (left <= 0) fItemId.setInt(item, -1);
            return true;
        }
        return false;
    }

    private Bag() {}
}
