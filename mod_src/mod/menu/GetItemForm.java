package mod.menu;

import static mod.core.GameRefs.*;

import mod.core.ModLog;
import mod.ui.InputForm;
import x.x5j3;
import x.xab6;

public final class GetItemForm {
    private static final x5j3 LISTENER = new x5j3() {
        @Override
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
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        mShowInput.invoke(ci, Integer.valueOf(4), "Lấy item");

        Object[] fields = (Object[]) fInputFields.get(ci);
        if (fields == null || fields.length < 4) return;

        String[] labels = {"Id Item", "ID OPTION", "PARAM", "Số lượng"};
        String[] defaults = {"", "", "", ""};
        int[] maxLens = {6, 6, 10, 9};
        for (int i = 0; i < 4; i++) {
            Object tf = fields[i];
            if (tf == null) continue;
            fTfName.set(tf, labels[i]);
            mTfSetType.invoke(tf, Integer.valueOf(0));
            mTfSetMax.invoke(tf, Integer.valueOf(maxLens[i]));
            mTfSetText.invoke(tf, defaults[i]);
        }

        Object okCmd = fInputOk.get(ci);
        if (okCmd != null) fCmdListener.set(okCmd, LISTENER);
        Object cancelCmd = fInputCancel.get(ci);
        if (cancelCmd != null) fCmdListener.set(cancelCmd, LISTENER);
        ModLog.log("Opened GetItem form (xy1y)");
    }

    private static void submit() throws Exception {
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        Object[] fields = (Object[]) fInputFields.get(ci);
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
        Object tpl = mItemTemplate.invoke(null, Short.valueOf((short) itemId));
        if (tpl == null) {
            xab6.x3u4("Không tìm thấy item ID: " + itemId);
            return;
        }
        String n = (String) fItemTplName.get(tpl);
        if (n != null && n.length() > 0) itemName = n;

        Object save = mGetSave.invoke(null);
        if (save == null) return;
        Object player = fSavePlayer.get(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null) return;

        // Reuse shop default options when available (parity with Input.java GET_IT)
        Object item = null;
        try {
            item = mShopItem.invoke(null, Integer.valueOf(itemId));
        } catch (Throwable ignored) {}
        if (item == null) {
            item = mCreateItem.invoke(null,
                    Integer.valueOf(itemId), Integer.valueOf(qty), Integer.valueOf(-1), Integer.valueOf(0));
        } else {
            fItemQty.setInt(item, qty);
        }
        if (item == null) {
            xab6.x3u4("Không tạo được item ID: " + itemId);
            return;
        }
        if (optId >= 0) {
            mItemAddOpt.invoke(item, Integer.valueOf(optId), Integer.valueOf(param));
        }

        int slot = ((Integer) mFindSlot.invoke(null, bag, item)).intValue();
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || ((Boolean) mItemIsNull.invoke(existing)).booleanValue();
        if (isEmpty) {
            bag[slot] = item;
        } else {
            long total = ((long) fItemQty.getInt(existing)) + ((long) qty);
            fItemQty.setInt(existing, total > Integer.MAX_VALUE ? Integer.MAX_VALUE : (int) total);
        }

        mSyncBag.invoke(null, player, Boolean.TRUE);
        mSaveNow.invoke(save);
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
