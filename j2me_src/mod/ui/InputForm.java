package mod.ui;

import mod.XAccess;
import mod.core.ModLog;

public final class InputForm {
    public static Object[] open(int fieldCount, String title, FormAction action) throws Exception {
        Object input = XAccess.callGetInput();
        if (input == null) return null;
        XAccess.callShowInput(input, fieldCount, title);
        Object okCmd = XAccess.getInputOk(input);
        if (okCmd != null) XAccess.setCmdListener(okCmd, action);
        Object cancelCmd = XAccess.getInputCancel(input);
        if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, action);
        Object[] fields = XAccess.getInputFields(input);
        return fields != null && fields.length >= fieldCount ? fields : null;
    }

    public static void setField(Object field, String label, int maxLength, String text) throws Exception {
        if (field == null) return;
        XAccess.setTfName(field, label);
        XAccess.callTfSetType(field, 0);
        XAccess.callTfSetMax(field, maxLength);
        XAccess.callTfSetText(field, text);
    }

    public static String[] readFields(int fieldCount) throws Exception {
        Object input = XAccess.callGetInput();
        if (input == null) return null;
        Object[] fields = XAccess.getInputFields(input);
        if (fields == null || fields.length < fieldCount) return null;
        String[] values = new String[fieldCount];
        for (int i = 0; i < fieldCount; i++) {
            String text = fields[i] != null ? XAccess.callTfGetText(fields[i]) : null;
            values[i] = text == null ? "" : text.trim();
        }
        return values;
    }

    public static void returnToGame() {
        try {
            Object gameScreen = XAccess.getGameScr();
            if (gameScreen != null) XAccess.callSwitchToMe(gameScreen);
        } catch (Throwable t) {
            ModLog.logError("InputForm.returnToGame", t);
        }
    }

    private InputForm() {}
}
