package mod.ui;

import mod.XAccess;
import mod.core.ModLog;

public final class InputForm {
    public static String readText(Object tf) throws Exception {
        if (tf == null) return "";
        Object val = XAccess.callTfGetText(tf);
        return val == null ? "" : ((String) val).trim();
    }

    public static void returnToGame() {
        try {
            Object gs = XAccess.getGameScr();
            if (gs != null) XAccess.callSwitchToMe(gs);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.returnToGameScr", t);
        }
    }

    private InputForm() {}
}
