package mod.ui;

import static mod.core.GameRefs.*;

import mod.core.ModLog;

public final class InputForm {
    public static String readText(Object tf) throws Exception {
        if (tf == null) return "";
        Object val = mTfGetText.invoke(tf);
        return val == null ? "" : ((String) val).trim();
    }

    public static void returnToGame() {
        try {
            Object gs = fGameScr.get(null);
            if (gs != null) mSwitchToMe.invoke(gs);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.returnToGameScr", t);
        }
    }

    private InputForm() {}
}
