package mod.menu;

import mod.J2meBridge;
import mod.XAccess;
import mod.core.ModLog;
import mod.ui.InputForm;
import x.x5j3;
import x.xab6;

public final class GameSpeedForm {
    private static final x5j3 LISTENER = new x5j3() {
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
        int q = J2meBridge.getMultiplierQuarterUnits();
        String curLabel = (q % 4 == 0) ? String.valueOf(q / 4) : String.valueOf(q / 4.0f);

        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        XAccess.callShowInput(ci, 1, "Tốc độ game (1 - 10, hiện tại x" + curLabel + ")");

        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields != null && fields.length > 0 && fields[0] != null) {
            Object tf = fields[0];
            XAccess.setTfName(tf, "Nhập số cheat (vd: 2 hoặc 2.5)");
            XAccess.callTfSetType(tf, 0);
            XAccess.callTfSetMax(tf, 5);
            XAccess.callTfSetText(tf, curLabel);
        }
        Object okCmd = XAccess.getInputOk(ci);
        if (okCmd != null) XAccess.setCmdListener(okCmd, LISTENER);
        Object cancelCmd = XAccess.getInputCancel(ci);
        if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, LISTENER);
    }

    private static void submit() throws Exception {
        Object ci = XAccess.callGetInput();
        if (ci == null) {
            InputForm.returnToGame();
            return;
        }
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        String raw = (fields != null && fields.length > 0) ? InputForm.readText(fields[0]) : "";
        InputForm.returnToGame();
        if ((raw.length() == 0)) {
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
        int quarterUnits = (int) (speed * 4.0 + 0.5);
        if (quarterUnits < 4) quarterUnits = 4;
        if (quarterUnits > 40) quarterUnits = 40;
        J2meBridge.setMultiplierQuarterUnits(quarterUnits);
        String disp = (quarterUnits % 4 == 0) ? String.valueOf(quarterUnits / 4) : String.valueOf(quarterUnits / 4.0f);
        ModLog.log("Set GameSpeed x" + disp + " (quarterUnits=" + quarterUnits + ")");
        xab6.x3u4("Đã chỉnh tốc độ game: x" + disp);
    }

    private GameSpeedForm() {}
}
