package mod.item;

import static mod.core.GameRefs.*;

import mod.core.ModLog;
import x.x5j3;
import x.xab6;

public final class OsinShop {
    private static final boolean[] PRICED_IN_GEMS = {true, true, false};
    private static final long[] COSTS = {10L, 10L, 500000L};

    public static final x5j3 BUY_LISTENER = new x5j3() {
        @Override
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
        Object myChar = mGetMyChar.invoke(null);
        Object panel = fPanel.get(null);
        if (myChar == null || panel == null) return;

        // Build exact native xo5j[1][3] shop array (mirrors xzri.java:2116-2225)
        Object shopArr = java.lang.reflect.Array.newInstance(cShopItem, 1, FoodBuffs.MEAL_IDS.length);
        Object tab0 = java.lang.reflect.Array.get(shopArr, 0);
        Object emptyOpts = java.lang.reflect.Array.newInstance(cShopOption, 0);
        for (int i = 0; i < FoodBuffs.MEAL_IDS.length; i++) {
            Object tpl = mItemTemplate.invoke(null, Short.valueOf((short) FoodBuffs.MEAL_IDS[i]));
            if (tpl == null) continue;
            Object shopItem = cShopItem.getDeclaredConstructor().newInstance();
            fShopItemTemplate.set(shopItem, tpl);
            if (PRICED_IN_GEMS[i]) {
                fShopItemGold.setInt(shopItem, 0);
                fShopItemGem.setInt(shopItem, (int) COSTS[i]);
            } else {
                fShopItemGold.setInt(shopItem, (int) COSTS[i]);
                fShopItemGem.setInt(shopItem, 0);
            }
            fShopItemOptions.set(shopItem, emptyOpts);
            java.lang.reflect.Array.set(tab0, i, shopItem);
        }

        fMyCharShop.set(myChar, shopArr);
        fShopId.setInt(null, 14);
        String[][] tabs = new String[][]{new String[]{"Cửa", "hàng"}};
        fPanelTabNames.set(panel, tabs);
        try { mOpenShopBg.invoke(null, Integer.valueOf(0)); } catch (Throwable ignored) {}
        String[][][] allTabs = (String[][][]) fPanelAllTabs.get(panel);
        if (allTabs != null && allTabs.length > 1) {
            allTabs[1] = tabs;
        }
        mPanelSetType.invoke(panel, Integer.valueOf(0));
        mPanelShow.invoke(panel);
        ModLog.log("Opened native OSIN shop panel (shop_id=14, 3 items)");
    }

    public static void buy(int idx) throws Exception {
        if (idx < 0 || idx >= FoodBuffs.MEAL_IDS.length) return;
        Object save = mGetSave.invoke(null);
        Object player = (save != null) ? fSavePlayer.get(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null) return;

        int itemId = FoodBuffs.MEAL_IDS[idx];
        String name = FoodBuffs.MEAL_NAMES[idx];
        boolean isGem = PRICED_IN_GEMS[idx];
        long cost = COSTS[idx];

        if (isGem) {
            int curGem = fPlayerGem.getInt(player);
            if (curGem < cost) {
                xab6.x3u4("Không đủ ngọc! Cần " + cost + " ngọc.");
                return;
            }
        } else {
            long curGold = fPlayerGold.getLong(player);
            if (curGold < cost) {
                xab6.x3u4("Không đủ vàng! Cần " + cost + " vàng.");
                return;
            }
        }

        Object item = mCreateItem.invoke(null,
                Integer.valueOf(itemId), Integer.valueOf(1), Integer.valueOf(-1), Integer.valueOf(0));
        if (item == null) {
            xab6.x3u4("Không tạo được " + name);
            return;
        }
        int slot = ((Integer) mFindSlot.invoke(null, bag, item)).intValue();
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }

        // Deduct currency and sync HUD
        Object myChar = mGetMyChar.invoke(null);
        if (isGem) {
            int nextGem = fPlayerGem.getInt(player) - (int) cost;
            fPlayerGem.setInt(player, nextGem);
            if (myChar != null) {
                fMyCharGem.setInt(myChar, nextGem);
                fMyCharGemStr.set(myChar, mFmtGem.invoke(null, Long.valueOf(nextGem)));
            }
        } else if (!isGem) {
            long nextGold = fPlayerGold.getLong(player) - cost;
            fPlayerGold.setLong(player, nextGold);
            if (myChar != null) {
                fMyCharGold.setLong(myChar, nextGold);
                fMyCharGoldStr.set(myChar, String.valueOf(nextGold));
            }
        }

        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || ((Boolean) mItemIsNull.invoke(existing)).booleanValue();
        if (isEmpty) {
            bag[slot] = item;
        } else {
            fItemQty.setInt(existing, fItemQty.getInt(existing) + 1);
        }

        mSyncBag.invoke(null, player, Boolean.TRUE);
        mSaveNow.invoke(save);
        ModLog.log("OsinShop bought id=" + itemId + " (" + name + ") cost=" + cost + (isGem ? " gem" : " gold") + " slot=" + slot);
        xab6.x3u4("Đã mua 1 " + name + "!");
    }

    private OsinShop() {}
}
