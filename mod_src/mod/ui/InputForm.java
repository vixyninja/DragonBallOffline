package mod.ui;

import static mod.core.GameRefs.*;

import mod.core.ModLog;

public final class InputForm {
    public static Object[] open(int fieldCount, String title, FormAction action) throws Exception {
        Object input = mGetInput.invoke(null);
        if (input == null) return null;
        mShowInput.invoke(input, fieldCount, title);
        Object okCmd = fInputOk.get(input);
        if (okCmd != null) fCmdListener.set(okCmd, action);
        Object cancelCmd = fInputCancel.get(input);
        if (cancelCmd != null) fCmdListener.set(cancelCmd, action);
        Object[] fields = (Object[]) fInputFields.get(input);
        return fields != null && fields.length >= fieldCount ? fields : null;
    }

    public static void setField(Object field, String label, int maxLength, String text) throws Exception {
        if (field == null) return;
        fTfName.set(field, label);
        mTfSetType.invoke(field, 0);
        mTfSetMax.invoke(field, maxLength);
        mTfSetText.invoke(field, text);
    }

    public static String[] readFields(int fieldCount) throws Exception {
        Object input = mGetInput.invoke(null);
        if (input == null) return null;
        Object[] fields = (Object[]) fInputFields.get(input);
        if (fields == null || fields.length < fieldCount) return null;
        String[] values = new String[fieldCount];
        for (int i = 0; i < fieldCount; i++) {
            String text = fields[i] != null ? (String) mTfGetText.invoke(fields[i]) : null;
            values[i] = text == null ? "" : text.trim();
        }
        return values;
    }

    public static void returnToGame() {
        try {
            Object gameScreen = fGameScr.get(null);
            if (gameScreen != null) mSwitchToMe.invoke(gameScreen);
        } catch (Throwable t) {
            ModLog.logError("InputForm.returnToGame", t);
        }
    }

    private InputForm() {}
}
