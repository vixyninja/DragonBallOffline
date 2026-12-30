package mod.boss;

import static mod.core.GameRefs.*;

import java.util.Random;
import mod.core.GameClock;
import mod.core.ModLog;
import mod.core.PlayerSave;

public final class BossRespawn {
    private static final long FIRST_SPAWN_MIN_MS = 60000L;
    private static final int FIRST_SPAWN_SPREAD_MS = 240000;
    private static final long RESPAWN_MS = 600000L;
    private static final long RETRY_MS = 15000L;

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
                scheduleFirstWave(groups, now);
                return;
            }
            Object player = PlayerSave.getPlayer();
            for (int i = 0; i < groups.length; i++) {
                if (groups[i] != null) syncGroup(groups[i], i, player, now);
            }
        } catch (Throwable t) {
            ModLog.logError("BossRespawn.sync", t);
        }
    }

    private static void scheduleFirstWave(Object[] groups, long now) throws Exception {
        wasActive = new boolean[groups.length];
        spawnAt = new long[groups.length];
        for (int i = 0; i < groups.length; i++) {
            if (groups[i] == null) continue;
            wasActive[i] = fGroupActive.getBoolean(groups[i]);
            if (!wasActive[i]) spawnAt[i] = now + FIRST_SPAWN_MIN_MS + RNG.nextInt(FIRST_SPAWN_SPREAD_MS + 1);
        }
    }

    private static void syncGroup(Object group, int index, Object player, long now) throws Exception {
        boolean active = fGroupActive.getBoolean(group);
        if (!active && wasActive[index]) {
            spawnAt[index] = now + RESPAWN_MS;
            if (player != null) {
                int killedToday = fPlayerDailyBoss.getInt(player);
                fPlayerDailyBoss.setInt(player, killedToday & ~(1 << index));
            }
        }
        if (!active && spawnAt[index] > 0L && now >= spawnAt[index]) {
            if ((Boolean) mSpawnBossGroup.invoke(null, group)) {
                fGroupActive.setBoolean(group, true);
                fGroupIsTest.setBoolean(group, false);
                fGroupDespawnTs.setLong(group, 0L);
                spawnAt[index] = 0L;
                active = true;
                ModLog.log("Auto-spawned world boss group id=" + fGroupId.getInt(group));
            } else {
                spawnAt[index] = now + RETRY_MS;
            }
        }
        wasActive[index] = active;
    }

    private BossRespawn() {}
}
