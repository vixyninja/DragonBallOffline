package mod.ui;

import java.util.Vector;
import mod.XAccess;
import mod.core.ModLog;
import x.xfi1;
import x.xvdb;

public final class Dialogs {
    private static final int POPUP_LIFETIME = 100000;

    private static Object popupSpeaker;
    private static Object infoPopup;

    public static void openMenu(xfi1 items) throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    public static void showInfoPopup(String text) {
        try {
            closeInfoPopup();
            if (popupSpeaker == null) {
                popupSpeaker = XAccess.newNpc(-1, 0, 0, 0, 0, 0);
            }
            infoPopup = XAccess.callAddPopup(text, POPUP_LIFETIME, popupSpeaker);
        } catch (Throwable t) {
            ModLog.logError("Dialogs.showInfoPopup", t);
        }
    }

    public static void closeInfoPopup() {
        try {
            Object popup = infoPopup;
            if (popup == null) return;
            infoPopup = null;
            Vector effects = XAccess.getEff2V();
            if (effects != null) effects.removeElement(popup);
            Vector outsideEffects = XAccess.getEff2A();
            if (outsideEffects != null) outsideEffects.removeElement(popup);
            if (XAccess.getCurrPopup() == popup) XAccess.setCurrPopup(null);
            if (XAccess.getServerPopup() == popup) XAccess.setServerPopup(null);
            if (XAccess.getCharPopup() == popup) XAccess.setCharPopup(null);
        } catch (Throwable ignored) {}
    }

    public static void clearPanelPopup() {
        try {
            Object panel = XAccess.getPanel();
            if (panel != null) XAccess.setPanelPopup(panel, null);
        } catch (Throwable ignored) {}
    }

    public static void closeDialog() {
        try {
            XAccess.callCloseDialog();
        } catch (Throwable ignored) {}
    }

    private Dialogs() {}
}
