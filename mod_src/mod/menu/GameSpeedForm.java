package mod.menu;

import static mod.core.GameRefs.*;

import mod.core.ModLog;
import mod.ui.InputForm;
import x.x5j3;
import x.xab6;

public final class GameSpeedForm {
    private static final x5j3 LISTENER = new x5j3() {
        @Override
        public void x3u4(int id, Object p) {
            try {
                if (id == 1) {
                    InputForm.returnToGame();
                } else if (id == 2) {
                    submit();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.gameSpeed(" + id + ")", t);
                xab6.x3u4("Lỗi Tốc độ game: " + t.getMessage());
                InputForm.returnToGame();
            }
        }
    };

    public static void open() throws Exception {
        String curLabel = "1";
        try {
            Class<?> gs = Class.forName("javax.microedition.shell.GameSpeed");
            int q = ((Integer) gs.getMethod("getMultiplierQuarterUnits").invoke(null)).intValue();
            if (q % 4 == 0) {
                curLabel = String.valueOf(q / 4);
            } else {
                curLabel = String.valueOf(q / 4.0f);
            }
        } catch (Throwable ignored) {}

        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        mShowInput.invoke(ci, Integer.valueOf(1), "Tốc độ game (1 - 10, hiện tại x" + curLabel + ")");

        Object[] fields = (Object[]) fInputFields.get(ci);
        if (fields != null && fields.length > 0 && fields[0] != null) {
            Object tf = fields[0];
            fTfName.set(tf, "Nhập số cheat (vd: 2 hoặc 2.5)");
            mTfSetType.invoke(tf, Integer.valueOf(0));
            mTfSetMax.invoke(tf, Integer.valueOf(5));
            mTfSetText.invoke(tf, curLabel);
        }
        Object okCmd = fInputOk.get(ci);
        if (okCmd != null) fCmdListener.set(okCmd, LISTENER);
        Object cancelCmd = fInputCancel.get(ci);
        if (cancelCmd != null) fCmdListener.set(cancelCmd, LISTENER);
    }

    private static void submit() throws Exception {
        Object ci = mGetInput.invoke(null);
        if (ci == null) {
            InputForm.returnToGame();
            return;
        }
        Object[] fields = (Object[]) fInputFields.get(ci);
        String raw = (fields != null && fields.length > 0) ? InputForm.readText(fields[0]) : "";
        InputForm.returnToGame();
        if (raw.isEmpty()) {
            xab6.x3u4("Vui lòng nhập số tốc độ (1 - 10)");
            return;
        }
        String norm = raw.replace(',', '.');
        double speed;
        try {
            speed = Double.parseDouble(norm);
        } catch (NumberFormatException e) {
            xab6.x3u4("Số không hợp lệ! Nhập từ 1 đến 10 (vd: 2 hoặc 2.5)");
            return;
        }
        if (speed < 1.0 || speed > 10.0) {
            xab6.x3u4("Tốc độ game chỉ hỗ trợ từ 1x đến 10x!");
            return;
        }
        int quarterUnits = (int) Math.round(speed * 4.0);
        if (quarterUnits < 4) quarterUnits = 4;
        if (quarterUnits > 40) quarterUnits = 40;
        Class<?> gs = Class.forName("javax.microedition.shell.GameSpeed");
        gs.getMethod("setMultiplierQuarterUnits", int.class).invoke(null, Integer.valueOf(quarterUnits));
        String disp = (quarterUnits % 4 == 0) ? String.valueOf(quarterUnits / 4) : String.valueOf(quarterUnits / 4.0f);
        ModLog.log("Set GameSpeed x" + disp + " (quarterUnits=" + quarterUnits + ")");
        xab6.x3u4("Đã chỉnh tốc độ game: x" + disp);
    }

    private GameSpeedForm() {}
}
