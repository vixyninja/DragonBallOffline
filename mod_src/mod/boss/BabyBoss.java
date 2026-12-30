package mod.boss;

import static mod.core.GameRefs.*;

import mod.core.ModLog;

public final class BabyBoss extends MapBoss {
    private static final int OPT_STARS = 107;

    private static final Form[] FORMS = {
        new Form("Baby", 1715, 1716, 1717, 200000000L, 50000, new String[] {
            "Hôm nay sẽ là ngày đáng nhớ đây!",
            "Ta sẽ kí sinh vào người Vegeta để đạt dạng hoàn hảo!",
            "Đến lúc ta hấp thu ngươi rồi!",
            "Ngươi không thể thắng nổi ta! Từ bỏ đi!!",
            "Hê hê hê, ngươi sẽ trở thành một phần của ta thôi!"
        }),
        new Form("Super Baby", 1718, 1719, 1720, 300000000L, 62500, new String[] {
            "Các ngươi nghĩ có thể chạy được sao!?",
            "Ta cũng ngạc nhiên với tốc độ của mình sau khi kí sinh Vegeta!",
            "Sức mạnh này đã tăng lên gấp bội!",
            "Đã đến lúc ta đạt đến trạng thái hoàn hảo!"
        }),
        new Form("Baby Khỉ", 1721, 1722, 1723, 500000000L, 75000, new String[] {
            "Baby đã đạt đến dạng hoàn hảo rồi!",
            "Ngươi có thể giúp ta làm nóng cơ thể lên không!?",
            "Thì ta đã bảo đây chỉ là làm nóng cơ thể mà!!",
            "Giờ ngươi chỉ là rác rưởi mà thôi!"
        })
    };

    private static final int[] COSTUMES = {1785, 1786, 1788};
    private static final int[] COMMON_GEAR = {230, 231, 232, 234, 235, 236, 238, 239, 240, 242, 243, 244, 246, 247, 248, 250, 251, 252, 266, 267, 268, 270, 271, 272, 274, 275, 276};
    private static final int[] RARE_GEAR = {254, 255, 256, 258, 259, 260, 262, 263, 264, 278, 279, 280};
    private static final int[] DRAGON_BALLS = {15, 16, 17, 18, 19, 20};

    private static final BabyBoss INSTANCE = new BabyBoss();

    private BabyBoss() {
        super(-925, 179, 840, 336, null, FORMS);
    }

    public static boolean isAlive() {
        return INSTANCE.alive;
    }

    public static void sync() {
        INSTANCE.tick();
    }

    void dropRewards(int formIndex, int x, int y) {
        try {
            int roll = RNG.nextInt(100);
            if (roll < 40) {
                mDropGodGear.invoke(null, x, y);
            } else if (roll < 71) {
                dropCostume(x, y);
            } else if (roll < 85) {
                dropStarGear(x, y);
            } else {
                mDropItemPlain.invoke(null, pick(DRAGON_BALLS), 1 + RNG.nextInt(3), x, y);
            }
        } catch (Throwable t) {
            ModLog.logError("BabyBoss.dropRewards", t);
        }
    }

    private static void dropCostume(int x, int y) throws Exception {
        int itemId = pick(COSTUMES);
        int[] optIds = {50, 77, 103, 94, 5, 93};
        int[] optParams = {
            20 + RNG.nextInt(11),
            20 + RNG.nextInt(11),
            20 + RNG.nextInt(11),
            10 + RNG.nextInt(11),
            10 + RNG.nextInt(11),
            1
        };
        mDropItemOpts.invoke(null, itemId, 1, optIds, optParams, x, y);
    }

    private static void dropStarGear(int x, int y) throws Exception {
        int itemId = pick(RNG.nextInt(100) < 70 ? COMMON_GEAR : RARE_GEAR);
        int[] baseIds = {};
        int[] baseParams = {};
        int baseCount = 0;
        Object template = mShopItem.invoke(null, itemId);
        if (template != null && (int[]) fItemOptIds.get(template) != null && (int[]) fItemOptParams.get(template) != null) {
            baseIds = (int[]) fItemOptIds.get(template);
            baseParams = (int[]) fItemOptParams.get(template);
            baseCount = Math.max(0, Math.min(fItemOptCount.getInt(template), 5));
        }
        int[] optIds = new int[baseCount + 1];
        int[] optParams = new int[baseCount + 1];
        System.arraycopy(baseIds, 0, optIds, 0, baseCount);
        System.arraycopy(baseParams, 0, optParams, 0, baseCount);
        optIds[baseCount] = OPT_STARS;
        optParams[baseCount] = rollStars();
        mDropItemOpts.invoke(null, itemId, 1, optIds, optParams, x, y);
    }

    private static int rollStars() {
        int roll = RNG.nextInt(100);
        if (roll < 80) return 1 + RNG.nextInt(3);
        if (roll < 97) return 4 + RNG.nextInt(2);
        return 6;
    }

    private static int pick(int[] ids) {
        return ids[RNG.nextInt(ids.length)];
    }
}
