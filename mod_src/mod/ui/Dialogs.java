package mod.ui;

import static mod.core.GameRefs.*;

import java.util.Vector;
import mod.core.ModLog;
import x.xfi1;
import x.xvdb;

public final class Dialogs {
    private static final int POPUP_LIFETIME = 100000;

    private static Object popupSpeaker;
    private static Object infoPopup;

    public static void openMenu(xfi1 items) throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    public static void showInfoPopup(String text) {
        try {
            closeInfoPopup();
            if (popupSpeaker == null) {
                popupSpeaker = ctorNpc.newInstance(-1, 0, 0, 0, 0, 0);
            }
            infoPopup = mAddPopup.invoke(null, text, POPUP_LIFETIME, popupSpeaker);
        } catch (Throwable t) {
            ModLog.logError("Dialogs.showInfoPopup", t);
        }
    }

    public static void closeInfoPopup() {
        try {
            Object popup = infoPopup;
            if (popup == null) return;
            infoPopup = null;
            Vector effects = (Vector) fEff2V.get(null);
            if (effects != null) effects.removeElement(popup);
            Vector outsideEffects = (Vector) fEff2A.get(null);
            if (outsideEffects != null) outsideEffects.removeElement(popup);
            if (fCurrPopup.get(null) == popup) fCurrPopup.set(null, null);
            if (fServerPopup.get(null) == popup) fServerPopup.set(null, null);
            if (fCharPopup.get(null) == popup) fCharPopup.set(null, null);
        } catch (Throwable ignored) {}
    }

    public static void clearPanelPopup() {
        try {
            Object panel = fPanel.get(null);
            if (panel != null) fPanelPopup.set(panel, null);
        } catch (Throwable ignored) {}
    }

    public static void closeDialog() {
        try {
            mCloseDialog.invoke(null);
        } catch (Throwable ignored) {}
    }

    private Dialogs() {}
}
