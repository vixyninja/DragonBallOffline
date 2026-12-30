package mod.boss;

import java.util.Random;
import mod.XAccess;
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
            XAccess.callBossEnsureInit();
            Object[] groups = (Object[]) XAccess.getBossGroups();
            if (groups == null || groups.length == 0) return;
            long now = GameClock.now();
            if (wasActive == null || wasActive.length != groups.length) {
                wasActive = new boolean[groups.length];
                spawnAt = new long[groups.length];
                for (int i = 0; i < groups.length; i++) {
                    Object g = groups[i];
                    if (g == null) continue;
                    boolean active = XAccess.getGroupActive(g);
                    wasActive[i] = active;
                    if (!active) {
                        // Initial wave: schedule all world boss groups randomly within 1-5 minutes
                        spawnAt[i] = now + 60000L + RNG.nextInt(240001);
                    }
                }
                return;
            }
            Object save = XAccess.callGetSave();
            Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
            for (int i = 0; i < groups.length; i++) {
                Object g = groups[i];
                if (g == null) continue;
                boolean active = XAccess.getGroupActive(g);
                if (!active && wasActive[i]) {
                    // Boss group just died -> respawn in fixed 10 minutes & clear daily kill bit
                    spawnAt[i] = now + 600000L;
                    if (player != null) {
                        int mask = XAccess.getPlayerDailyBoss(player);
                        XAccess.setPlayerDailyBoss(player, mask & ~(1 << i));
                    }
                }
                if (!active && spawnAt[i] > 0L && now >= spawnAt[i]) {
                    boolean spawned = XAccess.callSpawnBossGroup(g);
                    if (spawned) {
                        XAccess.setGroupActive(g, true);
                        XAccess.setGroupIsTest(g, false);
                        XAccess.setGroupDespawnTs(g, 0L);
                        spawnAt[i] = 0L;
                        active = true;
                        int gid = XAccess.getGroupId(g);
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
