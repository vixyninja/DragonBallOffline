package mod.menu;

import mod.XAccess;
import mod.core.ModLog;
import mod.item.Bag;
import mod.ui.FormAction;
import mod.ui.InputForm;
import x.xab6;

public final class GetItemForm {
    private static final int FIELD_COUNT = 4;

    private static final FormAction ACTION = new FormAction("Lấy item") {
        protected void submit() throws Exception {
            giveItem();
        }
    };

    public static void open() throws Exception {
        Object[] fields = InputForm.open(FIELD_COUNT, "Lấy item", ACTION);
        if (fields == null) return;
        InputForm.setField(fields[0], "Id Item", 6, "");
        InputForm.setField(fields[1], "ID OPTION", 6, "");
        InputForm.setField(fields[2], "PARAM", 10, "");
        InputForm.setField(fields[3], "Số lượng", 9, "");
    }

    private static void giveItem() throws Exception {
        String[] values = InputForm.readFields(FIELD_COUNT);
        if (values == null) return;
        if (values[0].length() == 0) {
            xab6.x3u4("Vui lòng nhập Id Item!");
            return;
        }
        Integer itemId = parse(values[0], 0, "Id Item");
        if (itemId == null) return;
        Integer optionId = parse(values[1], -1, "ID OPTION");
        if (optionId == null) return;
        Integer param = parse(values[2], 0, "PARAM");
        if (param == null) return;
        Integer quantity = parse(values[3], 1, "Số lượng");
        if (quantity == null) return;
        giveItem(itemId.intValue(), optionId.intValue(), param.intValue(), quantity.intValue());
    }

    private static Integer parse(String text, int emptyValue, String label) {
        if (text.length() == 0) return new Integer(emptyValue);
        try {
            return new Integer(Integer.parseInt(text));
        } catch (NumberFormatException e) {
            xab6.x3u4(label + " không hợp lệ!");
            return null;
        }
    }

    private static void giveItem(int itemId, int optionId, int param, int quantity) throws Exception {
        if (quantity <= 0) {
            xab6.x3u4("Số lượng phải lớn hơn 0!");
            return;
        }
        if (itemId < 0 || itemId > Short.MAX_VALUE) {
            xab6.x3u4("Id Item không hợp lệ: " + itemId);
            return;
        }
        Object template = XAccess.callItemTemplate((short) itemId);
        if (template == null) {
            xab6.x3u4("Không tìm thấy item ID: " + itemId);
            return;
        }
        Object save = XAccess.callGetSave();
        if (save == null) return;
        Object player = XAccess.getSavePlayer(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = XAccess.getPlayerBag(player);
        if (bag == null) return;

        Object item = createItem(itemId, quantity);
        if (item == null) {
            xab6.x3u4("Không tạo được item ID: " + itemId);
            return;
        }
        if (optionId >= 0) XAccess.callItemAddOpt(item, optionId, param);
        if (!Bag.add(bag, item, quantity)) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }

        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        InputForm.returnToGame();
        ModLog.log("GetItem OK id=" + itemId + " op=" + optionId + " pr=" + param + " qty=" + quantity);

        String name = XAccess.getItemTplName(template);
        if (name == null || name.length() == 0) name = "Item #" + itemId;
        xab6.x3u4("Đã nhận x" + quantity + " " + name
                + (optionId >= 0 ? " (op " + optionId + ": " + param + ")" : ""));
    }

    // The shop's copy carries the item's default options; items it does not sell start without any.
    private static Object createItem(int itemId, int quantity) throws Exception {
        Object item = null;
        try {
            item = XAccess.callShopItem(itemId);
        } catch (Throwable ignored) {}
        if (item == null) return XAccess.callCreateItem(itemId, quantity, -1, 0);
        XAccess.setItemQty(item, quantity);
        return item;
    }

    private GetItemForm() {}
}
