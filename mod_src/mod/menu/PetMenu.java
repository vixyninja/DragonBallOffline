package mod.menu;

import static mod.core.GameRefs.*;

import mod.core.ModLog;
import mod.ui.Dialogs;
import x.xab6;
import x.xav5;
import x.xfi1;
import x.xvdb;

public final class PetMenu {
    public static final String[] PET_TYPE_NAMES = {
        "Đệ tử thường",
        "Mabư",
        "Uub",
        "Kid Beer",
        "Kid Jiren"
    };

    public static void open() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_pet_select");
        for (int i = 0; i < PET_TYPE_NAMES.length; i++) {
            items.addElement(new xav5(PET_TYPE_NAMES[i], AdminMenu.ADMIN_LISTENER, 200 + i, null));
        }
        items.addElement(new xav5("Đóng", AdminMenu.ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        Dialogs.showInfoPopup("|0|CẢNH BÁO: Hãy tháo hết đồ đệ tử ra trước khi đổi!\n(Đổi đệ tử sẽ xoá toàn bộ đồ đang mặc và túi đồ của đệ tử!)");
    }

    private static boolean hasEquippedItem(Object arrObj) {
        if (!(arrObj instanceof Object[])) return false;
        Object[] arr = (Object[]) arrObj;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            try {
                if (!((Boolean) mItemIsNull.invoke(it)).booleanValue()) return true;
            } catch (Throwable ignored) {
                return true;
            }
        }
        return false;
    }

    public static void givePet(int petType) throws Exception {
        if (petType < 0 || petType >= PET_TYPE_NAMES.length) return;
        Object save = mGetSave.invoke(null);
        Object player = (save != null) ? fSavePlayer.get(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        boolean hasPet = fPlayerHasPet.getBoolean(player);
        if (hasPet) {
            byte fusion = fPlayerFusion.getByte(player);
            if (fusion != 0) {
                xab6.x3u4("Vui lòng tách hợp thể trước khi đổi đệ tử!");
                return;
            }
            if (hasEquippedItem(fPetBody.get(player))) {
                xab6.x3u4("Vui lòng tháo hết đồ đệ tử ra trước khi đổi!");
                return;
            }
        }
        byte gender = 0;
        byte g = fPlayerGender.getByte(player);
        if (g >= 0 && g <= 2) gender = g;
        if (petType == 2) gender = 0;
        else if (petType == 3) gender = 2;
        else if (petType == 4) gender = 1;
        mCreatePetType.invoke(null, player, Byte.valueOf((byte) petType), Byte.valueOf(gender));
        if (save != null) mSaveNow.invoke(save);
        ModLog.log("Created pet type=" + petType + " (" + PET_TYPE_NAMES[petType] + ") gender=" + gender);
        xab6.x3u4("Đã nhận " + PET_TYPE_NAMES[petType] + "! (Nhớ tháo đồ trước khi đổi)");
    }

    private PetMenu() {}
}
