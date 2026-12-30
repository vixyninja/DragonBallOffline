package mod.menu;

import static mod.core.GameRefs.*;

import mod.core.ModLog;
import mod.item.Bag;
import mod.ui.Dialogs;
import mod.ui.MenuAction;
import x.xab6;
import x.xav5;
import x.xfi1;

public final class PetMenu {
    private static final String[] PET_TYPE_NAMES = {
        "Đệ tử thường",
        "Mabư",
        "Uub",
        "Kid Beer",
        "Kid Jiren"
    };

    private static final MenuAction ACTION = new MenuAction() {
        @Override
        protected void select(int id) throws Exception {
            givePet(id);
        }
    };

    public static void open() throws Exception {
        xfi1 items = new xfi1("admin_pet_select");
        for (int i = 0; i < PET_TYPE_NAMES.length; i++) {
            items.addElement(new xav5(PET_TYPE_NAMES[i], ACTION, i, null));
        }
        items.addElement(new xav5("Đóng", ACTION, MenuAction.CLOSE, null));
        Dialogs.openMenu(items);
        Dialogs.showInfoPopup("|0|CẢNH BÁO: Hãy tháo hết đồ đệ tử ra trước khi đổi!\n(Đổi đệ tử sẽ xoá toàn bộ đồ đang mặc và túi đồ của đệ tử!)");
    }

    private static boolean hasEquippedItem(Object[] body) throws Exception {
        if (body == null) return false;
        for (int i = 0; i < body.length; i++) {
            if (!Bag.isEmpty(body[i])) return true;
        }
        return false;
    }

    private static void givePet(int petType) throws Exception {
        Object save = mGetSave.invoke(null);
        Object player = save != null ? fSavePlayer.get(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        if (fPlayerHasPet.getBoolean(player)) {
            if (fPlayerFusion.getByte(player) != 0) {
                xab6.x3u4("Vui lòng tách hợp thể trước khi đổi đệ tử!");
                return;
            }
            if (hasEquippedItem((Object[]) fPetBody.get(player))) {
                xab6.x3u4("Vui lòng tháo hết đồ đệ tử ra trước khi đổi!");
                return;
            }
        }
        byte gender = petGender(petType, fPlayerGender.getByte(player));
        mCreatePetType.invoke(null, player, (byte) petType, gender);
        mSaveNow.invoke(save);
        ModLog.log("Created pet type=" + petType + " (" + PET_TYPE_NAMES[petType] + ") gender=" + gender);
        xab6.x3u4("Đã nhận " + PET_TYPE_NAMES[petType] + "! (Nhớ tháo đồ trước khi đổi)");
    }

    private static byte petGender(int petType, byte playerGender) {
        switch (petType) {
            case 2: return 0;
            case 3: return 2;
            case 4: return 1;
            default: return playerGender >= 0 && playerGender <= 2 ? playerGender : 0;
        }
    }

    private PetMenu() {}
}
