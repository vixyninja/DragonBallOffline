package mod.item;

import static mod.core.GameRefs.*;

import x.xab6;

public final class DragonBalls {
    public static void giveSet() throws Exception {
        Object save = mGetSave.invoke(null);
        if (save == null) return;
        Object player = fSavePlayer.get(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null) return;

        int added = 0;
        for (int itemId = 14; itemId <= 20; itemId++) {
            Object item = mCreateItem.invoke(null,
                    Integer.valueOf(itemId), Integer.valueOf(1), Integer.valueOf(-1), Integer.valueOf(0));
            if (item == null) continue;
            int slot = ((Integer) mFindSlot.invoke(null, bag, item)).intValue();
            if (slot < 0 || slot >= bag.length) {
                break;
            }
            Object existing = bag[slot];
            boolean isEmpty = (existing == null) || ((Boolean) mItemIsNull.invoke(existing)).booleanValue();
            if (isEmpty) {
                bag[slot] = item;
            } else {
                fItemQty.setInt(existing, fItemQty.getInt(existing) + 1);
            }
            added++;
        }
        if (added > 0) {
            mSyncBag.invoke(null, player, Boolean.TRUE);
            mSaveNow.invoke(save);
            xab6.x3u4("Đã thêm " + added + " viên Ngọc Rồng (1-7 sao)!");
        } else {
            xab6.x3u4("Hành trang đã đầy!");
        }
    }

    private DragonBalls() {}
}
