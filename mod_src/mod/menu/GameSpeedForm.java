package mod.menu;

import mod.core.ModLog;
import mod.ui.FormAction;
import mod.ui.InputForm;
import x.xab6;

public final class GameSpeedForm {
    private static final String SPEED_CLASS = "javax.microedition.shell.GameSpeed";

    private static final FormAction ACTION = new FormAction("Tốc độ game") {
        @Override
        protected void submit() throws Exception {
            applySpeed();
        }
    };

    public static void open() throws Exception {
        String current = format((Integer) Class.forName(SPEED_CLASS).getMethod("getMultiplierQuarterUnits").invoke(null));
        Object[] fields = InputForm.open(1, "Tốc độ game (1 - 10, hiện tại x" + current + ")", ACTION);
        if (fields == null) return;
        InputForm.setField(fields[0], "Nhập số cheat (vd: 2 hoặc 2.5)", 5, current);
    }

    private static void applySpeed() throws Exception {
        String[] values = InputForm.readFields(1);
        InputForm.returnToGame();
        if (values == null) return;
        if (values[0].isEmpty()) {
            xab6.x3u4("Vui lòng nhập số tốc độ (1 - 10)");
            return;
        }
        String norm = values[0].replace(',', '.');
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
        Class.forName(SPEED_CLASS).getMethod("setMultiplierQuarterUnits", int.class).invoke(null, quarterUnits);
        String applied = format(quarterUnits);
        ModLog.log("Set GameSpeed x" + applied);
        xab6.x3u4("Đã chỉnh tốc độ game: x" + applied);
    }

    private static String format(int quarterUnits) {
        return quarterUnits % 4 == 0 ? String.valueOf(quarterUnits / 4) : String.valueOf(quarterUnits / 4.0f);
    }

    private GameSpeedForm() {}
}
