package mod.item;

import mod.XAccess;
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
        protected void select(int id) throws Exception {
            open();
        }
    };

    private static final x5j3 BUY_LISTENER = new x5j3() {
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
        String firstCaption = XAccess.getCmdCaption(first);
        String secondCaption = XAccess.getCmdCaption(second);
        if (firstCaption == null || secondCaption == null
                || firstCaption.toLowerCase().indexOf("thánh địa") < 0
                || secondCaption.toLowerCase().indexOf("ngục tù") < 0) {
            return false;
        }
        XAccess.setCmdCaption(first, "Cửa hàng");
        XAccess.setCmdSubCaption(first, new String[]{"Cửa", "hàng"});
        XAccess.setCmdListener(first, OPEN_ACTION);
        XAccess.setCmdId(first, 0);
        return true;
    }

    public static void hookItemButtons(xfi1 items) throws Exception {
        boolean inShop = XAccess.getShopId() == SHOP_ID;
        for (int i = 0; i < items.size(); i++) {
            Object button = items.elementAt(i);
            if (!(button instanceof xav5)) continue;
            int itemId = shopItemId(XAccess.getCmdObj(button));
            boolean isMeal = FoodBuffs.mealIndex(itemId) >= 0;
            if (!isMeal && FoodBuffs.cakeIndex(itemId) < 0) continue;
            String caption = XAccess.getCmdCaption(button);
            if (caption == null) continue;
            String lower = caption.toLowerCase();
            if (isMeal && inShop && (lower.indexOf("mua") >= 0 || lower.indexOf("ngọc") >= 0 || lower.indexOf("vàng") >= 0)) {
                XAccess.setCmdListener(button, BUY_LISTENER);
                XAccess.setCmdId(button, itemId);
            } else if (lower.indexOf("sử dụng") >= 0 || lower.indexOf("dùng") >= 0 || lower.indexOf("use") >= 0) {
                XAccess.setCmdListener(button, FoodBuffs.USE_LISTENER);
                XAccess.setCmdId(button, itemId);
            }
        }
    }

    private static int shopItemId(Object payload) throws Exception {
        if (!(payload instanceof x.xo5j)) return -1;
        Object template = XAccess.getXo5jTpl(payload);
        return template != null ? XAccess.getItemTplId(template) : -1;
    }

    private static void open() throws Exception {
        Object myChar = XAccess.callGetMyChar();
        Object panel = XAccess.getPanel();
        if (myChar == null || panel == null) return;

        Object grid = XAccess.newXo5jGrid(1, FoodBuffs.MEAL_IDS.length);
        Object noOptions = XAccess.newX5x9Array(0);
        for (int i = 0; i < FoodBuffs.MEAL_IDS.length; i++) {
            Object template = XAccess.callItemTemplate((short) FoodBuffs.MEAL_IDS[i]);
            if (template == null) continue;
            Object shopItem = XAccess.newXo5j();
            XAccess.setXo5jTpl(shopItem, template);
            XAccess.setXo5jGold(shopItem, PRICED_IN_GEMS[i] ? 0 : COSTS[i]);
            XAccess.setXo5jGem(shopItem, PRICED_IN_GEMS[i] ? COSTS[i] : 0);
            XAccess.setXo5jOpts(shopItem, noOptions);
            XAccess.setXo5jGrid(grid, 0, i, shopItem);
        }

        XAccess.setMyCharShop(myChar, grid);
        XAccess.setShopId(SHOP_ID);
        String[][] tabs = {{"Cửa", "hàng"}};
        XAccess.setPanelTabNames(panel, tabs);
        try { XAccess.callOpenShopBg(0); } catch (Throwable ignored) {}
        String[][][] allTabs = XAccess.getPanelAllTabs(panel);
        if (allTabs != null && allTabs.length > 1) {
            allTabs[1] = tabs;
        }
        XAccess.callPanelSetType(panel, 0);
        XAccess.callPanelShow(panel);
    }

    private static void buy(int index) throws Exception {
        Object save = XAccess.callGetSave();
        Object player = save != null ? XAccess.getSavePlayer(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = XAccess.getPlayerBag(player);
        if (bag == null) return;

        String name = FoodBuffs.MEAL_NAMES[index];
        int cost = COSTS[index];
        boolean inGems = PRICED_IN_GEMS[index];
        if (inGems && XAccess.getPlayerGem(player) < cost) {
            xab6.x3u4("Không đủ ngọc! Cần " + cost + " ngọc.");
            return;
        }
        if (!inGems && XAccess.getPlayerGold(player) < cost) {
            xab6.x3u4("Không đủ vàng! Cần " + cost + " vàng.");
            return;
        }

        Object item = XAccess.callCreateItem(FoodBuffs.MEAL_IDS[index], 1, -1, 0);
        if (item == null) {
            xab6.x3u4("Không tạo được " + name);
            return;
        }
        if (!Bag.add(bag, item, 1)) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        if (inGems) {
            XAccess.setPlayerGem(player, XAccess.getPlayerGem(player) - cost);
        } else {
            XAccess.setPlayerGold(player, XAccess.getPlayerGold(player) - cost);
        }
        PlayerSave.refreshHudMoney(player);
        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        ModLog.log("OsinShop sold " + name + " for " + cost + (inGems ? " gems" : " gold"));
        xab6.x3u4("Đã mua 1 " + name + "!");
    }

    private OsinShop() {}
}
