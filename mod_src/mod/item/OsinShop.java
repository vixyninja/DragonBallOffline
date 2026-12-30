package mod.item;

import static mod.core.GameRefs.*;

import java.lang.reflect.Array;
import mod.core.ModLog;
import mod.core.PlayerSave;
import mod.ui.MenuAction;
import x.x5j3;
import x.xab6;
import x.xav5;
import x.xfi1;

public final class OsinShop {
    private static final int SHOP_ID = 14;
    private static final boolean[] PRICED_IN_GEMS = {true, true, false};
    private static final int[] COSTS = {10, 10, 500000};

    private static final MenuAction OPEN_ACTION = new MenuAction() {
        @Override
        protected void select(int id) throws Exception {
            open();
        }
    };

    private static final x5j3 BUY_LISTENER = new x5j3() {
        @Override
        public void x3u4(int itemId, Object payload) {
            try {
                buy(FoodBuffs.mealIndex(itemId));
            } catch (Throwable t) {
                ModLog.logError("OsinShop.buy(" + itemId + ")", t);
                xab6.x3u4("Lỗi mua hàng: " + t.getMessage());
            }
        }
    };

    // Mutates the option in place: rebuilding the menu would close the NPC's speech bubble.
    public static boolean replaceNpcOption(xfi1 items) throws Exception {
        if (items.size() != 3) return false;
        Object first = items.elementAt(0);
        Object second = items.elementAt(1);
        if (!(first instanceof xav5) || !(second instanceof xav5)) return false;
        String firstCaption = (String) fCmdCaption.get(first);
        String secondCaption = (String) fCmdCaption.get(second);
        if (firstCaption == null || secondCaption == null
                || firstCaption.toLowerCase().indexOf("thánh địa") < 0
                || secondCaption.toLowerCase().indexOf("ngục tù") < 0) {
            return false;
        }
        fCmdCaption.set(first, "Cửa hàng");
        fCmdSubCaption.set(first, new String[]{"Cửa", "hàng"});
        fCmdListener.set(first, OPEN_ACTION);
        fCmdId.setInt(first, 0);
        return true;
    }

    public static void hookItemButtons(xfi1 items) throws Exception {
        boolean inShop = fShopId.getInt(null) == SHOP_ID;
        for (int i = 0; i < items.size(); i++) {
            Object button = items.elementAt(i);
            if (!(button instanceof xav5)) continue;
            int itemId = shopItemId(fCmdObj.get(button));
            boolean isMeal = FoodBuffs.mealIndex(itemId) >= 0;
            if (!isMeal && FoodBuffs.cakeIndex(itemId) < 0) continue;
            String caption = (String) fCmdCaption.get(button);
            if (caption == null) continue;
            String lower = caption.toLowerCase();
            if (isMeal && inShop && (lower.indexOf("mua") >= 0 || lower.indexOf("ngọc") >= 0 || lower.indexOf("vàng") >= 0)) {
                fCmdListener.set(button, BUY_LISTENER);
                fCmdId.setInt(button, itemId);
            } else if (lower.indexOf("sử dụng") >= 0 || lower.indexOf("dùng") >= 0 || lower.indexOf("use") >= 0) {
                fCmdListener.set(button, FoodBuffs.USE_LISTENER);
                fCmdId.setInt(button, itemId);
            }
        }
    }

    private static int shopItemId(Object payload) throws Exception {
        if (!cShopItem.isInstance(payload)) return -1;
        Object template = fShopItemTemplate.get(payload);
        return template != null ? fItemTplId.getShort(template) : -1;
    }

    private static void open() throws Exception {
        Object myChar = mGetMyChar.invoke(null);
        Object panel = fPanel.get(null);
        if (myChar == null || panel == null) return;

        Object grid = Array.newInstance(cShopItem, 1, FoodBuffs.MEAL_IDS.length);
        Object noOptions = Array.newInstance(cShopOption, 0);
        for (int i = 0; i < FoodBuffs.MEAL_IDS.length; i++) {
            Object template = mItemTemplate.invoke(null, (short) FoodBuffs.MEAL_IDS[i]);
            if (template == null) continue;
            Object shopItem = ctorShopItem.newInstance();
            fShopItemTemplate.set(shopItem, template);
            fShopItemGold.setInt(shopItem, PRICED_IN_GEMS[i] ? 0 : COSTS[i]);
            fShopItemGem.setInt(shopItem, PRICED_IN_GEMS[i] ? COSTS[i] : 0);
            fShopItemOptions.set(shopItem, noOptions);
            ((Object[][]) grid)[0][i] = shopItem;
        }

        fMyCharShop.set(myChar, grid);
        fShopId.setInt(null, SHOP_ID);
        String[][] tabs = {{"Cửa", "hàng"}};
        fPanelTabNames.set(panel, tabs);
        try { mOpenShopBg.invoke(null, 0); } catch (Throwable ignored) {}
        String[][][] allTabs = (String[][][]) fPanelAllTabs.get(panel);
        if (allTabs != null && allTabs.length > 1) {
            allTabs[1] = tabs;
        }
        mPanelSetType.invoke(panel, 0);
        mPanelShow.invoke(panel);
    }

    private static void buy(int index) throws Exception {
        Object save = mGetSave.invoke(null);
        Object player = save != null ? fSavePlayer.get(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null) return;

        String name = FoodBuffs.MEAL_NAMES[index];
        int cost = COSTS[index];
        boolean inGems = PRICED_IN_GEMS[index];
        if (inGems && fPlayerGem.getInt(player) < cost) {
            xab6.x3u4("Không đủ ngọc! Cần " + cost + " ngọc.");
            return;
        }
        if (!inGems && fPlayerGold.getLong(player) < cost) {
            xab6.x3u4("Không đủ vàng! Cần " + cost + " vàng.");
            return;
        }

        Object item = mCreateItem.invoke(null, FoodBuffs.MEAL_IDS[index], 1, -1, 0);
        if (item == null) {
            xab6.x3u4("Không tạo được " + name);
            return;
        }
        if (!Bag.add(bag, item, 1)) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        if (inGems) {
            fPlayerGem.setInt(player, fPlayerGem.getInt(player) - cost);
        } else {
            fPlayerGold.setLong(player, fPlayerGold.getLong(player) - cost);
        }
        PlayerSave.refreshHudMoney(player);
        mSyncBag.invoke(null, player, true);
        mSaveNow.invoke(save);
        ModLog.log("OsinShop sold " + name + " for " + cost + (inGems ? " gems" : " gold"));
        xab6.x3u4("Đã mua 1 " + name + "!");
    }

    private OsinShop() {}
}
