package mod.boss;

import static mod.core.GameRefs.*;

import mod.core.ModLog;

public final class ChilledBoss extends MapBoss {
    private static final String[] QUOTES = {
        "Trận địa pháo mini",
        "Trận địa pháo mini!",
        "Ta là Chilled, tổ tiên của dòng họ Fide!",
        "Các ngươi định cản đường ta sao?",
        "Làng Plant này sẽ thuộc về ta!",
        "Nhãi ranh, chuẩn bị đón nhận cơn thịnh nộ đi!",
        "Sức mạnh này chỉ mới là khởi đầu thôi!"
    };

    private static final Form[] FORMS = {
        new Form("Chilled", 1024, 1025, 1026, 150000000L, 35000, QUOTES),
        new Form("Chilled 2", 1021, 1022, 1023, 300000000L, 50000, QUOTES)
    };

    private static final int[] COSTUME_IDS = {985, 986};
    private static final int[] COSTUME_ATTACK_PCT = {12, 15};

    private static final ChilledBoss INSTANCE = new ChilledBoss();

    private ChilledBoss() {
        super(-926, 163, 804, 744, "Ác quỷ biến hình, hãy aaa...", FORMS);
    }

    public static boolean isAlive() {
        return INSTANCE.alive;
    }

    public static void sync() {
        INSTANCE.tick();
    }

    void dropRewards(int formIndex, int x, int y) {
        try {
            mDropItemPlain.invoke(null, 190, 32000, x - 20, y);
            int[] optIds = {50, 106, 154, 93};
            int[] optParams = {COSTUME_ATTACK_PCT[formIndex], 0, 0, 7};
            mDropItemOpts.invoke(null, COSTUME_IDS[formIndex], 1, optIds, optParams, x + 20, y);
        } catch (Throwable t) {
            ModLog.logError("ChilledBoss.dropRewards", t);
        }
    }
}
