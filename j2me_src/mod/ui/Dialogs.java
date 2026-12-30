package mod.ui;

import java.util.Vector;
import mod.XAccess;
import mod.core.ModLog;

public final class Dialogs {
    public static Object popupSpeaker;
    public static Object infoPopup;

    public static void closeInfoPopup() {
        try {
            Object pop = infoPopup;
            if (pop == null) return;
            infoPopup = null;
            Vector effects = (Vector) XAccess.getEff2V();
            if (effects != null) effects.removeElement(pop);
            Vector outsideEffects = (Vector) XAccess.getEff2A();
            if (outsideEffects != null) outsideEffects.removeElement(pop);
            if (XAccess.getCurrPopup() == pop) XAccess.setCurrPopup(null);
            if (XAccess.getServerPopup() == pop) XAccess.setServerPopup(null);
            if (XAccess.getCharPopup() == pop) XAccess.setCharPopup(null);
        } catch (Throwable ignored) {}
    }

    public static void showInfoPopup(String text) {
        try {
            closeInfoPopup();
            if (popupSpeaker == null) {
                popupSpeaker = XAccess.newNpc(
                        -1, 0, 0,
                        0, 0, 0);
            }
            infoPopup = XAccess.callAddPopup(text, 100000, popupSpeaker);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showWarningPopup", t);
        }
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
