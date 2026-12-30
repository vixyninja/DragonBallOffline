package mod.item;

import static mod.core.GameRefs.*;

import java.util.Vector;
import mod.core.GameClock;
import mod.core.ModLog;
import mod.core.PlayerSave;
import x.x5j3;
import x.xab6;

public final class FoodBuffs {
    private static final int CRAB = 880;
    private static final int OCTOPUS = 881;
    private static final int SHRIMP = 882;

    static final int[] MEAL_IDS = {CRAB, OCTOPUS, SHRIMP};
    static final String[] MEAL_NAMES = {
        "Cua rang me",
        "Bạch tuộc nướng",
        "Tôm tẩm bột chiên xù"
    };
    private static final int[] MEAL_ICON_IDS = {8060, 8061, 8062};
    private static final int MEAL_DURATION_MS = 600000;

    private static final int[] CAKE_IDS = {752, 753};
    private static final int[] CAKE_ICON_IDS = {7079, 7080};
    private static final int[] CAKE_BONUS_PCT = {20, 30};
    private static final int CAKE_DURATION_MS = 2700000;

    private static int ticks = 0;
    private static int appliedMealId = -1;
    private static int appliedCakeId = -1;
    private static int expectedHp = -1;
    private static int expectedKi = -1;
    private static int expectedDmg = -1;
    private static int expectedCrit = -1;

    static final x5j3 USE_LISTENER = new x5j3() {
        @Override
        public void x3u4(int itemId, Object payload) {
            try {
                use(itemId);
            } catch (Throwable t) {
                ModLog.logError("FoodBuffs.use(" + itemId + ")", t);
                xab6.x3u4("Lỗi dùng vật phẩm: " + t.getMessage());
            }
        }
    };

    static int mealIndex(int itemId) {
        return indexOf(MEAL_IDS, itemId);
    }

    static int cakeIndex(int itemId) {
        return indexOf(CAKE_IDS, itemId);
    }

    private static int indexOf(int[] ids, int id) {
        for (int i = 0; i < ids.length; i++) {
            if (ids[i] == id) return i;
        }
        return -1;
    }

    public static void sync() {
        ticks++;
        if (ticks % 10 == 0) syncNow();
    }

    private static void syncNow() {
        try {
            Object player = PlayerSave.getPlayer();
            Vector icons = (Vector) fMyCharItemTime.get(null);
            if (player == null || icons == null || !hasTimers(player)) return;

            long now = GameClock.now();
            int meal = syncIcons(player, MEAL_IDS, MEAL_ICON_IDS, icons, now);
            int cake = syncIcons(player, CAKE_IDS, CAKE_ICON_IDS, icons, now);
            int mealId = meal >= 0 ? MEAL_IDS[meal] : -1;
            int cakeId = cake >= 0 ? CAKE_IDS[cake] : -1;
            boolean active = meal >= 0 || cake >= 0;
            if (mealId != appliedMealId || cakeId != appliedCakeId || (active && statsChanged(player))) {
                applyBonuses(player, mealId, cake);
            }
        } catch (Throwable ignored) {}
    }

    private static int syncIcons(Object player, int[] itemIds, int[] iconIds, Vector icons, long now) throws Exception {
        int active = -1;
        for (int i = 0; i < itemIds.length; i++) {
            int seconds = remainingSeconds(player, itemIds[i], now);
            if (seconds > 0 && active < 0) active = i;
            Object icon = mFindItemTime.invoke(null, iconIds[i]);
            if (seconds <= 0 && icon != null) {
                icons.removeElement(icon);
            } else if (seconds > 0 && icon == null) {
                icons.addElement(ctorItemTime.newInstance((short) iconIds[i], seconds));
            }
        }
        return active;
    }

    private static boolean hasTimers(Object player) throws Exception {
        return (int[]) fBuffIds.get(player) != null && (long[]) fBuffStarts.get(player) != null
                && (int[]) fBuffDurs.get(player) != null;
    }

    private static int remainingSeconds(Object player, int itemId, long now) throws Exception {
        int[] ids = (int[]) fBuffIds.get(player);
        int slot = indexOf(ids, itemId);
        if (slot < 0) return 0;
        long[] starts = (long[]) fBuffStarts.get(player);
        int[] durations = (int[]) fBuffDurs.get(player);
        long left = starts[slot] + durations[slot] - now;
        if (left > 0L) return (int) ((left + 999L) / 1000L);
        ids[slot] = -1;
        starts[slot] = 0L;
        durations[slot] = 0;
        return 0;
    }

    private static boolean statsChanged(Object player) throws Exception {
        return fPlayerMaxHp.getInt(player) != expectedHp
                || fPlayerMaxKi.getInt(player) != expectedKi
                || fPlayerDmg.getInt(player) != expectedDmg
                || fPlayerCrit.getInt(player) != expectedCrit;
    }

    private static int addPercent(int base, int pct) {
        long boosted = base + Math.max(1L, (long) base * pct / 100L);
        return (int) Math.min(Integer.MAX_VALUE, boosted);
    }

    private static void applyBonuses(Object player, int mealId, int cake) throws Exception {
        mSyncBag.invoke(null, player, true);
        int hp = fPlayerMaxHp.getInt(player);
        int ki = fPlayerMaxKi.getInt(player);
        int dmg = fPlayerDmg.getInt(player);
        int crit = fPlayerCrit.getInt(player);
        if (mealId == CRAB) {
            dmg = addPercent(dmg, 5);
        } else if (mealId == OCTOPUS) {
            crit += 5;
        } else if (mealId == SHRIMP) {
            hp = addPercent(hp, 5);
        }
        if (cake >= 0) {
            int pct = CAKE_BONUS_PCT[cake];
            hp = addPercent(hp, pct);
            ki = addPercent(ki, pct);
            dmg = addPercent(dmg, pct);
        }
        fPlayerMaxHp.setInt(player, hp);
        fPlayerMaxKi.setInt(player, ki);
        fPlayerDmg.setInt(player, dmg);
        fPlayerCrit.setInt(player, crit);
        mSyncMyCharStats.invoke(null);
        expectedHp = hp;
        expectedKi = ki;
        expectedDmg = dmg;
        expectedCrit = crit;
        appliedMealId = mealId;
        appliedCakeId = cake >= 0 ? CAKE_IDS[cake] : -1;
    }

    private static void use(int itemId) throws Exception {
        int meal = mealIndex(itemId);
        if (meal >= 0) {
            use(itemId, MEAL_IDS, MEAL_ICON_IDS[meal], MEAL_DURATION_MS, "Chỉ được sử dụng 1 cái");
        } else {
            use(itemId, CAKE_IDS, CAKE_ICON_IDS[cakeIndex(itemId)], CAKE_DURATION_MS, "Chỉ được dùng 1 bánh cùng lúc");
        }
    }

    private static void use(int itemId, int[] exclusiveIds, int iconId, int durationMs, String busyMessage) throws Exception {
        Object save = mGetSave.invoke(null);
        Object player = save != null ? fSavePlayer.get(save) : null;
        if (player == null) return;
        if (hasTimers(player)) {
            long now = GameClock.now();
            for (int i = 0; i < exclusiveIds.length; i++) {
                if (remainingSeconds(player, exclusiveIds[i], now) > 0) {
                    xab6.x3u4(busyMessage);
                    return;
                }
            }
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null || !Bag.takeOne(bag, itemId)) return;

        mSetBuffTimer.invoke(null, player, itemId, durationMs);
        Vector icons = (Vector) fMyCharItemTime.get(null);
        Object expiredIcon = mFindItemTime.invoke(null, iconId);
        if (icons != null && expiredIcon != null) icons.removeElement(expiredIcon);
        mSyncBag.invoke(null, player, true);
        mSaveNow.invoke(save);
        syncNow();
        ModLog.log("Used food id=" + itemId + " for " + durationMs / 1000 + "s");
    }

    private FoodBuffs() {}
}
