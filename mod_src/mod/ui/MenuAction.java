package mod.ui;

import mod.core.ModLog;
import x.x5j3;
import x.xab6;

public abstract class MenuAction implements x5j3 {
    public static final int CLOSE = 99;

    public final void x3u4(int id, Object payload) {
        try {
            ModLog.log("Menu click id=" + id);
            Dialogs.closeInfoPopup();
            if (id == CLOSE) {
                Dialogs.clearPanelPopup();
            } else {
                select(id);
            }
        } catch (Throwable t) {
            ModLog.logError("MenuAction(" + id + ")", t);
            xab6.x3u4("Lỗi Admin Menu: " + t.getMessage());
        }
    }

    protected abstract void select(int id) throws Exception;
}
