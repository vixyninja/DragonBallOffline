package mod.item;

import mod.XAccess;
import mod.core.ModLog;
import x.x5j3;
import x.xab6;

public final class OsinShop {
    private static final boolean[] PRICED_IN_GEMS = {true, true, false};
    private static final long[] COSTS = {10L, 10L, 500000L};

    public static final x5j3 BUY_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                buy(id - 1);
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.osinBuy(" + id + ")", t);
                xab6.x3u4("Lỗi mua hàng: " + t.getMessage());
            }
        }
    };

    public static void open() throws Exception {
        Object myChar = XAccess.callGetMyChar();
        Object panel = XAccess.getPanel();
        if (myChar == null || panel == null) return;

        // Build exact native xo5j[1][3] shop array (mirrors xzri.java:2116-2225)
        Object shopArr = XAccess.newXo5jGrid(1, FoodBuffs.MEAL_IDS.length);
        Object emptyOpts = XAccess.newX5x9Array(0);
        for (int i = 0; i < FoodBuffs.MEAL_IDS.length; i++) {
            Object tpl = XAccess.callItemTemplate((short) FoodBuffs.MEAL_IDS[i]);
            if (tpl == null) continue;
            Object shopItem = XAccess.newXo5j();
            XAccess.setXo5jTpl(shopItem, tpl);
            if (PRICED_IN_GEMS[i]) {
                XAccess.setXo5jGold(shopItem, 0);
                XAccess.setXo5jGem(shopItem, (int) COSTS[i]);
            } else {
                XAccess.setXo5jGold(shopItem, (int) COSTS[i]);
                XAccess.setXo5jGem(shopItem, 0);
            }
            XAccess.setXo5jOpts(shopItem, emptyOpts);
            XAccess.setXo5jGrid(shopArr, 0, i, shopItem);
        }

        XAccess.setMyCharShop(myChar, shopArr);
        XAccess.setShopId(14);
        String[][] tabs = new String[][]{new String[]{"Cửa", "hàng"}};
        XAccess.setPanelTabNames(panel, tabs);
        try { XAccess.callOpenShopBg(0); } catch (Throwable ignored) {}
        String[][][] allTabs = XAccess.getPanelAllTabs(panel);
        if (allTabs != null && allTabs.length > 1) {
            allTabs[1] = tabs;
        }
        XAccess.callPanelSetType(panel, 0);
        XAccess.callPanelShow(panel);
        ModLog.log("Opened native OSIN shop panel (shop_id=14, 3 items)");
    }

    public static void buy(int idx) throws Exception {
        if (idx < 0 || idx >= FoodBuffs.MEAL_IDS.length) return;
        Object save = XAccess.callGetSave();
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;

        int itemId = FoodBuffs.MEAL_IDS[idx];
        String name = FoodBuffs.MEAL_NAMES[idx];
        boolean isGem = PRICED_IN_GEMS[idx];
        long cost = COSTS[idx];

        if (isGem) {
            int curGem = XAccess.getPlayerGem(player);
            if (curGem < cost) {
                xab6.x3u4("Không đủ ngọc! Cần " + cost + " ngọc.");
                return;
            }
        } else {
            long curGold = XAccess.getPlayerGold(player);
            if (curGold < cost) {
                xab6.x3u4("Không đủ vàng! Cần " + cost + " vàng.");
                return;
            }
        }

        Object item = XAccess.callCreateItem(itemId, 1, -1, 0);
        if (item == null) {
            xab6.x3u4("Không tạo được " + name);
            return;
        }
        int slot = XAccess.callFindSlot(bag, item);
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }

        // Deduct currency and sync HUD
        Object myChar = XAccess.callGetMyChar();
        if (isGem) {
            int nextGem = XAccess.getPlayerGem(player) - (int) cost;
            XAccess.setPlayerGem(player, nextGem);
            if (myChar != null) {
                XAccess.setMyCharGem(myChar, nextGem);
                XAccess.setMyCharGemStr(myChar, XAccess.callFmtGem(nextGem));
            }
        } else if (!isGem) {
            long nextGold = XAccess.getPlayerGold(player) - cost;
            XAccess.setPlayerGold(player, nextGold);
            if (myChar != null) {
                XAccess.setMyCharGold(myChar, nextGold);
                XAccess.setMyCharGoldStr(myChar, String.valueOf(nextGold));
            }
        }

        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || XAccess.callItemIsNull(existing);
        if (isEmpty) {
            bag[slot] = item;
        } else {
            XAccess.setItemQty(existing, XAccess.getItemQty(existing) + 1);
        }

        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        ModLog.log("OsinShop bought id=" + itemId + " (" + name + ") cost=" + cost + (isGem ? " gem" : " gold") + " slot=" + slot);
        xab6.x3u4("Đã mua 1 " + name + "!");
    }

    private OsinShop() {}
}
