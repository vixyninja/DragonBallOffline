package mod.ui;

import mod.core.ModLog;
import x.x5j3;
import x.xab6;

public abstract class FormAction implements x5j3 {
    private static final int CANCEL = 1;
    private static final int OK = 2;

    private final String formName;

    protected FormAction(String formName) {
        this.formName = formName;
    }

    public final void x3u4(int id, Object payload) {
        try {
            if (id == CANCEL) {
                InputForm.returnToGame();
            } else if (id == OK) {
                submit();
            }
        } catch (Throwable t) {
            ModLog.logError("FormAction(" + formName + ")", t);
            xab6.x3u4("Lỗi " + formName + ": " + t.getMessage());
            InputForm.returnToGame();
        }
    }

    protected abstract void submit() throws Exception;
}
