package mod.ui;

import static mod.core.GameRefs.*;

import java.util.Vector;
import mod.core.ModLog;

public final class Dialogs {
    public static Object popupSpeaker;
    public static Object infoPopup;

    public static void closeInfoPopup() {
        try {
            Object pop = infoPopup;
            if (pop == null) return;
            infoPopup = null;
            Vector effects = (Vector) fEff2V.get(null);
            if (effects != null) effects.removeElement(pop);
            Vector outsideEffects = (Vector) fEff2A.get(null);
            if (outsideEffects != null) outsideEffects.removeElement(pop);
            if (fCurrPopup.get(null) == pop) fCurrPopup.set(null, null);
            if (fServerPopup.get(null) == pop) fServerPopup.set(null, null);
            if (fCharPopup.get(null) == pop) fCharPopup.set(null, null);
        } catch (Throwable ignored) {}
    }

    public static void showInfoPopup(String text) {
        try {
            closeInfoPopup();
            if (popupSpeaker == null) {
                popupSpeaker = ctorNpc.newInstance(
                        Integer.valueOf(-1), Integer.valueOf(0), Integer.valueOf(0),
                        Integer.valueOf(0), Integer.valueOf(0), Integer.valueOf(0));
            }
            infoPopup = mAddPopup.invoke(null, text, Integer.valueOf(100000), popupSpeaker);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showWarningPopup", t);
        }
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
