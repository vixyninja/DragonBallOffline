package mod.item;

import mod.XAccess;
import x.xab6;

public final class DragonBalls {
    public static void giveSet() throws Exception {
        Object save = XAccess.callGetSave();
        if (save == null) return;
        Object player = XAccess.getSavePlayer(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;

        int added = 0;
        for (int itemId = 14; itemId <= 20; itemId++) {
            Object item = XAccess.callCreateItem(itemId, 1, -1, 0);
            if (item == null) continue;
            int slot = XAccess.callFindSlot(bag, item);
            if (slot < 0 || slot >= bag.length) {
                break;
            }
            Object existing = bag[slot];
            boolean isEmpty = (existing == null) || XAccess.callItemIsNull(existing);
            if (isEmpty) {
                bag[slot] = item;
            } else {
                XAccess.setItemQty(existing, XAccess.getItemQty(existing) + 1);
            }
            added++;
        }
        if (added > 0) {
            XAccess.callSyncBag(player, true);
            XAccess.callSaveNow(save);
            xab6.x3u4("Đã thêm " + added + " viên Ngọc Rồng (1-7 sao)!");
        } else {
            xab6.x3u4("Hành trang đã đầy!");
        }
    }

    private DragonBalls() {}
}
