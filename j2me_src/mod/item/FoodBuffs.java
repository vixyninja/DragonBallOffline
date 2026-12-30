package mod.item;

import java.util.Vector;
import mod.XAccess;
import mod.core.GameClock;
import mod.core.ModLog;
import x.x5j3;
import x.xab6;

public final class FoodBuffs {
    public static final int[] MEAL_IDS = {880, 881, 882};
    private static final int[] MEAL_ICON_IDS = {8060, 8061, 8062};

    public static final String[] MEAL_NAMES = {
        "Cua rang me",
        "Bạch tuộc nướng",
        "Tôm tẩm bột chiên xù"
    };
    private static final int MEAL_DURATION_MS = 600000;
    private static final int[] CAKE_IDS = {752, 753};
    private static final int[] CAKE_ICON_IDS = {7079, 7080};
    private static final int[] CAKE_BONUS_PCT = {20, 30};
    private static final int CAKE_DURATION_MS = 2700000; // 45 minutes       // Lx/x7cd;.x4f0:I       // Lx/xyhq;.x4qd:J
    private static int ticks = 0;
    private static int appliedMealId = -1;
    private static int appliedCakeId = -1;
    private static int expectedHp = -1;
    private static int expectedKi = -1;
    private static int expectedDmg = -1;
    private static int expectedCrit = -1;      // Lx/xb73;.x1oh:[I     // Lx/xb73;.x3u4:[Lx/xns7;          // Lx/xns7;.x3u4:Lx/xe73;            // Lx/xns7;.x3u4:I    // Lx/xb73;.x3u4:(IIIJ)Lx/xns7;   // Lx/x6wb;.x3u4:(I)J

    public static final x5j3 USE_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id >= 101) {
                    useCake(id - 101);
                } else {
                    useMeal(id - 1);
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.osinUse(" + id + ")", t);
                xab6.x3u4("Lỗi dùng vật phẩm: " + t.getMessage());
            }
        }
    };

    public static int mealIndex(int itemId) {
        for (int i = 0; i < MEAL_IDS.length; i++) {
            if (MEAL_IDS[i] == itemId) return i;
        }
        return -1;
    }

    public static int cakeIndex(int itemId) {
        for (int i = 0; i < CAKE_IDS.length; i++) {
            if (CAKE_IDS[i] == itemId) return i;
        }
        return -1;
    }

    public static void sync() {
        ticks++;
        if (ticks % 10 != 0) return;
        syncNow();
    }

    private static void syncNow() {
        try {
            Object save = XAccess.callGetSave();
            Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
            if (player == null) return;
            Vector vTime = (Vector) XAccess.getMyCharItemTime();
            if (vTime == null) return;

            int[] ids = (int[]) XAccess.getBuffIds(player);
            long[] starts = (long[]) XAccess.getBuffStarts(player);
            int[] durs = (int[]) XAccess.getBuffDurs(player);
            if (ids == null || starts == null || durs == null) return;

            long now = GameClock.now();
            int activeMealId = -1;
            for (int m = 0; m < MEAL_IDS.length; m++) {
                int itemId = MEAL_IDS[m];
                short iconId = (short) MEAL_ICON_IDS[m];
                int remSec = 0;
                for (int i = 0; i < ids.length; i++) {
                    if (ids[i] == itemId) {
                        long left = (starts[i] + (long) durs[i]) - now;
                        if (left > 0L) {
                            remSec = (int) ((left + 999L) / 1000L);
                        } else {
                            ids[i] = -1;
                            starts[i] = 0L;
                            durs[i] = 0;
                        }
                        break;
                    }
                }
                if (remSec > 0 && activeMealId < 0) {
                    activeMealId = itemId;
                }
                Object existingIcon = XAccess.callFindItemTime(iconId);
                if (remSec <= 0) {
                    if (existingIcon != null) {
                        vTime.removeElement(existingIcon);
                    }
                } else if (existingIcon == null) {
                    Object newIcon = XAccess.newItemTime(iconId, remSec);
                    vTime.addElement(newIcon);
                }
            }

            // Sync Bánh tét (752: +20%) & Bánh chưng (753: +30%) icons & stats (45 min)
            int activeCakeIdx = -1;
            for (int c = 0; c < CAKE_IDS.length; c++) {
                int itemId = CAKE_IDS[c];
                short iconId = (short) CAKE_ICON_IDS[c];
                int remSec = 0;
                for (int i = 0; i < ids.length; i++) {
                    if (ids[i] == itemId) {
                        long left = (starts[i] + (long) durs[i]) - now;
                        if (left > 0L) {
                            remSec = (int) ((left + 999L) / 1000L);
                        } else {
                            ids[i] = -1;
                            starts[i] = 0L;
                            durs[i] = 0;
                        }
                        break;
                    }
                }
                if (remSec > 0 && activeCakeIdx < 0) activeCakeIdx = c;
                Object existingIcon = XAccess.callFindItemTime(iconId);
                if (remSec <= 0) {
                    if (existingIcon != null) vTime.removeElement(existingIcon);
                } else if (existingIcon == null) {
                    vTime.addElement(XAccess.newItemTime(iconId, remSec));
                }
            }
            int activeCakeId = activeCakeIdx >= 0 ? CAKE_IDS[activeCakeIdx] : -1;
            boolean buffActive = activeMealId > 0 || activeCakeId > 0;
            if (activeMealId != appliedMealId || activeCakeId != appliedCakeId
                    || (buffActive && statsChanged(player))) {
                applyBonuses(player, activeMealId, activeCakeIdx);
            }
        } catch (Throwable ignored) {}
    }

    private static boolean statsChanged(Object player) {
        return XAccess.getPlayerMaxHp(player) != expectedHp
                || XAccess.getPlayerMaxKi(player) != expectedKi
                || XAccess.getPlayerDmg(player) != expectedDmg
                || XAccess.getPlayerCrit(player) != expectedCrit;
    }

    private static int addPercent(int base, int pct) {
        long boosted = base + Math.max(1L, (long) base * pct / 100L);
        return (int) Math.min(Integer.MAX_VALUE, boosted);
    }

    private static void applyBonuses(Object player, int mealId, int cakeIdx) {
        XAccess.callSyncBag(player, true);
        int hp = XAccess.getPlayerMaxHp(player);
        int ki = XAccess.getPlayerMaxKi(player);
        int dmg = XAccess.getPlayerDmg(player);
        int crit = XAccess.getPlayerCrit(player);
        if (mealId == 880) {
            dmg = addPercent(dmg, 5);
        } else if (mealId == 881) {
            crit += 5;
        } else if (mealId == 882) {
            hp = addPercent(hp, 5);
        }
        if (cakeIdx >= 0) {
            int pct = CAKE_BONUS_PCT[cakeIdx];
            hp = addPercent(hp, pct);
            ki = addPercent(ki, pct);
            dmg = addPercent(dmg, pct);
        }
        XAccess.setPlayerMaxHp(player, hp);
        XAccess.setPlayerMaxKi(player, ki);
        XAccess.setPlayerDmg(player, dmg);
        XAccess.setPlayerCrit(player, crit);
        XAccess.callSyncMyCharStats();
        expectedHp = hp;
        expectedKi = ki;
        expectedDmg = dmg;
        expectedCrit = crit;
        appliedMealId = mealId;
        appliedCakeId = cakeIdx >= 0 ? CAKE_IDS[cakeIdx] : -1;
    }

    private static void useCake(int idx) throws Exception {
        if (idx < 0 || idx >= CAKE_IDS.length) return;
        Object save = XAccess.callGetSave();
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        int[] ids = (int[]) XAccess.getBuffIds(player);
        long[] starts = (long[]) XAccess.getBuffStarts(player);
        int[] durs = (int[]) XAccess.getBuffDurs(player);
        long now = GameClock.now();
        if (ids != null && starts != null && durs != null) {
            for (int i = 0; i < ids.length; i++) {
                if (cakeIndex(ids[i]) >= 0) {
                    long left = (starts[i] + (long) durs[i]) - now;
                    if (left > 0L) {
                        xab6.x3u4("Chỉ được dùng 1 bánh cùng lúc");
                        return;
                    }
                }
            }
        }
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;
        int itemId = CAKE_IDS[idx];
        int foundSlot = -1;
        for (int i = 0; i < bag.length; i++) {
            Object it = bag[i];
            if (it == null) continue;
            if (XAccess.getItemId(it) == itemId) {
                boolean empty = XAccess.callItemIsNull(it);
                if (!empty) {
                    foundSlot = i;
                    break;
                }
            }
        }
        if (foundSlot < 0) return;
        Object bagItem = bag[foundSlot];
        int q = XAccess.getItemQty(bagItem) - 1;
        if (q <= 0) {
            XAccess.setItemQty(bagItem, 0);
            XAccess.setItemId(bagItem, -1);
        } else {
            XAccess.setItemQty(bagItem, q);
        }
        XAccess.callSetBuffTimer(player, itemId, CAKE_DURATION_MS);
        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        syncNow();
        ModLog.log("Used Cake id=" + itemId + " (+" + CAKE_BONUS_PCT[idx] + "% stats, 45m)");
    }

    private static void useMeal(int idx) throws Exception {
        if (idx < 0 || idx >= MEAL_IDS.length) return;
        Object save = XAccess.callGetSave();
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;

        // Enforce isEatMeal2 rule (src-25-06 UseItem.java:804-807): only 1 of 880/881/882 active at once
        int[] ids = (int[]) XAccess.getBuffIds(player);
        long[] starts = (long[]) XAccess.getBuffStarts(player);
        int[] durs = (int[]) XAccess.getBuffDurs(player);
        long now = GameClock.now();
        if (ids != null && starts != null && durs != null) {
            for (int i = 0; i < ids.length; i++) {
                if (mealIndex(ids[i]) >= 0) {
                    long left = (starts[i] + (long) durs[i]) - now;
                    if (left > 0L) {
                        xab6.x3u4("Chỉ được sử dụng 1 cái");
                        return;
                    }
                }
            }
        }

        // Find and consume 1 item from bag
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;
        int itemId = MEAL_IDS[idx];
        int foundSlot = -1;
        for (int i = 0; i < bag.length; i++) {
            Object it = bag[i];
            if (it == null) continue;
            if (XAccess.getItemId(it) == itemId) {
                boolean empty = XAccess.callItemIsNull(it);
                if (!empty) {
                    foundSlot = i;
                    break;
                }
            }
        }
        if (foundSlot < 0) return;

        Object bagItem = bag[foundSlot];
        int q = XAccess.getItemQty(bagItem) - 1;
        if (q <= 0) {
            XAccess.setItemQty(bagItem, 0);
            XAccess.setItemId(bagItem, -1);
        } else {
            XAccess.setItemQty(bagItem, q);
        }

        // Apply persistent 10-minute timer (x6gh.x4qd using x92o.x3u4 clock) + native countdown icon (xuq7: 10p -> 9p -> ...)
        XAccess.callSetBuffTimer(player, itemId, MEAL_DURATION_MS);
        Vector vTime = (Vector) XAccess.getMyCharItemTime();
        if (vTime != null) {
            short iconId = (short) MEAL_ICON_IDS[idx];
            Object old = XAccess.callFindItemTime(iconId);
            if (old != null) vTime.removeElement(old);
            vTime.addElement(XAccess.newItemTime(iconId, 600));
        }

        XAccess.callSyncBag(player, true);
        XAccess.callSaveNow(save);
        syncNow();
        ModLog.log("Used OSIN meal id=" + itemId + " (" + MEAL_NAMES[idx] + ") 600s icon=" + MEAL_ICON_IDS[idx]);
    }

    private FoodBuffs() {}
}
