package mod.item;

import mod.XAccess;
import x.xab6;

public final class DragonBalls {
    private static final int FIRST_ID = 14;
    private static final int LAST_ID = 20;

    public static void giveSet() throws Exception {
        Object save = XAccess.callGetSave();
        if (save == null) return;
        Object player = XAccess.getSavePlayer(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = XAccess.getPlayerBag(player);
        if (bag == null) return;

        int added = 0;
        for (int itemId = FIRST_ID; itemId <= LAST_ID; itemId++) {
            Object item = XAccess.callCreateItem(itemId, 1, -1, 0);
            if (item == null) continue;
            if (!Bag.add(bag, item, 1)) break;
            added++;
        }
        if (added == 0) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        xab6.x3u4("Đã thêm " + added + " viên Ngọc Rồng (1-7 sao)!");
    }

    private DragonBalls() {}
}
