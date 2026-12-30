package mod.item;

import mod.XAccess;

public final class Bag {
    public static boolean isEmpty(Object item) throws Exception {
        return item == null || XAccess.callItemIsNull(item);
    }

    public static boolean add(Object[] bag, Object item, int quantity) throws Exception {
        int slot = XAccess.callFindSlot(bag, item);
        if (slot < 0 || slot >= bag.length) return false;
        Object existing = bag[slot];
        if (isEmpty(existing)) {
            bag[slot] = item;
        } else {
            long total = (long) XAccess.getItemQty(existing) + quantity;
            XAccess.setItemQty(existing, (int) Math.min(total, Integer.MAX_VALUE));
        }
        return true;
    }

    public static boolean takeOne(Object[] bag, int itemId) throws Exception {
        for (int i = 0; i < bag.length; i++) {
            Object item = bag[i];
            if (item == null || XAccess.getItemId(item) != itemId || isEmpty(item)) continue;
            int left = XAccess.getItemQty(item) - 1;
            XAccess.setItemQty(item, Math.max(left, 0));
            if (left <= 0) XAccess.setItemId(item, -1);
            return true;
        }
        return false;
    }

    private Bag() {}
}
