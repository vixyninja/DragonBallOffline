package mod.boss;

import static mod.core.GameRefs.*;

import java.util.Random;
import mod.core.GameClock;
import mod.core.ModLog;

public final class BossRespawn {
    private static final Random RNG = new Random();
    private static int ticks = 0;
    private static boolean[] wasActive;
    private static long[] spawnAt;

    public static void sync() {
        ticks++;
        if (ticks % 30 != 0) return;
        try {
            mBossEnsureInit.invoke(null);
            Object[] groups = (Object[]) fBossGroups.get(null);
            if (groups == null || groups.length == 0) return;
            long now = GameClock.now();
            if (wasActive == null || wasActive.length != groups.length) {
                wasActive = new boolean[groups.length];
                spawnAt = new long[groups.length];
                for (int i = 0; i < groups.length; i++) {
                    Object g = groups[i];
                    if (g == null) continue;
                    boolean active = fGroupActive.getBoolean(g);
                    wasActive[i] = active;
                    if (!active) {
                        // Initial wave: schedule all world boss groups randomly within 1-5 minutes
                        spawnAt[i] = now + 60000L + RNG.nextInt(240001);
                    }
                }
                return;
            }
            Object save = mGetSave.invoke(null);
            Object player = (save != null) ? fSavePlayer.get(save) : null;
            for (int i = 0; i < groups.length; i++) {
                Object g = groups[i];
                if (g == null) continue;
                boolean active = fGroupActive.getBoolean(g);
                if (!active && wasActive[i]) {
                    // Boss group just died -> respawn in fixed 10 minutes & clear daily kill bit
                    spawnAt[i] = now + 600000L;
                    if (player != null) {
                        int mask = fPlayerDailyBoss.getInt(player);
                        fPlayerDailyBoss.setInt(player, mask & ~(1 << i));
                    }
                }
                if (!active && spawnAt[i] > 0L && now >= spawnAt[i]) {
                    boolean spawned = ((Boolean) mSpawnBossGroup.invoke(null, g)).booleanValue();
                    if (spawned) {
                        fGroupActive.setBoolean(g, true);
                        fGroupIsTest.setBoolean(g, false);
                        fGroupDespawnTs.setLong(g, 0L);
                        spawnAt[i] = 0L;
                        active = true;
                        int gid = fGroupId.getInt(g);
                        ModLog.log("Auto-spawned world boss group id=" + gid);
                    } else {
                        // Retry in 15s if map was busy
                        spawnAt[i] = now + 15000L;
                    }
                }
                wasActive[i] = active;
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.syncBossRespawn", t);
        }
    }

    private BossRespawn() {}
}
