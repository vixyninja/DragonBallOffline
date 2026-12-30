package mod.menu;

import mod.XAccess;
import mod.core.ModLog;
import mod.ui.InputForm;
import x.x5j3;
import x.xab6;

public final class GetItemForm {
    private static final x5j3 LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id == 1) {
                    InputForm.returnToGame();
                } else if (id == 2) {
                    submit();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.getItem(" + id + ")", t);
                xab6.x3u4("Lỗi Lấy item: " + t.getMessage());
                InputForm.returnToGame();
            }
        }
    };

    public static void open() throws Exception {
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        XAccess.callShowInput(ci, 4, "Lấy item");

        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 4) return;

        String[] labels = {"Id Item", "ID OPTION", "PARAM", "Số lượng"};
        String[] defaults = {"", "", "", ""};
        int[] maxLens = {6, 6, 10, 9};
        for (int i = 0; i < 4; i++) {
            Object tf = fields[i];
            if (tf == null) continue;
            XAccess.setTfName(tf, labels[i]);
            XAccess.callTfSetType(tf, 0);
            XAccess.callTfSetMax(tf, maxLens[i]);
            XAccess.callTfSetText(tf, defaults[i]);
        }

        Object okCmd = XAccess.getInputOk(ci);
        if (okCmd != null) XAccess.setCmdListener(okCmd, LISTENER);
        Object cancelCmd = XAccess.getInputCancel(ci);
        if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, LISTENER);
        ModLog.log("Opened GetItem form (xy1y)");
    }

    private static void submit() throws Exception {
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 4) return;

        String sId = InputForm.readText(fields[0]);
        String sOp = InputForm.readText(fields[1]);
        String sPr = InputForm.readText(fields[2]);
        String sQty = InputForm.readText(fields[3]);

        if (sId.length() == 0) {
            xab6.x3u4("Vui lòng nhập Id Item!");
            return;
        }

        int itemId;
        int optId = -1;
        int param = 0;
        int qty = 1;
        try {
            itemId = Integer.parseInt(sId);
        } catch (NumberFormatException e) {
            xab6.x3u4("Id Item không hợp lệ!");
            return;
        }
        if (sOp.length() > 0) {
            try {
                optId = Integer.parseInt(sOp);
            } catch (NumberFormatException e) {
                xab6.x3u4("ID OPTION không hợp lệ!");
                return;
            }
        }
        if (sPr.length() > 0) {
            try {
                param = Integer.parseInt(sPr);
            } catch (NumberFormatException e) {
                xab6.x3u4("PARAM không hợp lệ!");
                return;
            }
        }
        if (sQty.length() > 0) {
            try {
                qty = Integer.parseInt(sQty);
            } catch (NumberFormatException e) {
                xab6.x3u4("Số lượng không hợp lệ!");
                return;
            }
        }
        if (qty <= 0) {
            xab6.x3u4("Số lượng phải lớn hơn 0!");
            return;
        }

        String itemName = "Item #" + itemId;
        if (itemId < 0 || itemId > Short.MAX_VALUE) {
            xab6.x3u4("Id Item không hợp lệ: " + itemId);
            return;
        }
        Object tpl = XAccess.callItemTemplate((short) itemId);
        if (tpl == null) {
            xab6.x3u4("Không tìm thấy item ID: " + itemId);
            return;
        }
        String n = (String) XAccess.getItemTplName(tpl);
        if (n != null && n.length() > 0) itemName = n;

        Object save = XAccess.callGetSave();
        if (save == null) return;
        Object player = XAccess.getSavePlayer(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;

        // Reuse shop default options when available (parity with Input.java GET_IT)
        Object item = null;
        try {
            item = XAccess.callShopItem(itemId);
        } catch (Throwable ignored) {}
        if (item == null) {
            item = XAccess.callCreateItem(itemId, qty, -1, 0);
        } else {
            XAccess.setItemQty(item, qty);
        }
        if (item == null) {
            xab6.x3u4("Không tạo được item ID: " + itemId);
            return;
        }
        if (optId >= 0) {
            XAccess.callItemAddOpt(item, optId, param);
        }

        int slot = XAccess.callFindSlot(bag, item);
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || XAccess.callItemIsNull(existing);
        if (isEmpty) {
            bag[slot] = item;
        } else {
            long total = ((long) XAccess.getItemQty(existing)) + ((long) qty);
            XAccess.setItemQty(existing, total > Integer.MAX_VALUE ? Integer.MAX_VALUE : (int) total);
        }

        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        InputForm.returnToGame();

        String msg = "Đã nhận x" + qty + " " + itemName;
        if (optId >= 0) {
            msg += " (op " + optId + ": " + param + ")";
        }
        ModLog.log("GetItem OK id=" + itemId + " op=" + optId + " pr=" + param + " qty=" + qty + " slot=" + slot);
        xab6.x3u4(msg);
    }

    private GetItemForm() {}
}
