package mod.boss;

import static mod.core.GameRefs.*;

import mod.core.ModLog;

final class BossState {
    final int mapId;
    final int x;
    final int y;
    final long hp;
    final long maxHp;
    final boolean alive;

    private BossState(int mapId, int x, int y, long hp, long maxHp, boolean alive) {
        this.mapId = mapId;
        this.x = x;
        this.y = y;
        this.hp = hp;
        this.maxHp = maxHp;
        this.alive = alive;
    }

    static BossState read(Object b, Object player) throws Exception {
        int slot = fBSlot.getInt(b);
        int mapId = fBMapId.getInt(b);
        int currX = fBCurrX.getInt(b);
        int spawnX = fBSpawnX.getInt(b);
        int currY = fBCurrY.getInt(b);
        int tx = currX > 0 ? currX : (spawnX > 0 ? spawnX : 200);
        int ty = currY > 0 ? currY : 336;
        long maxHp = fBMaxHp.getLong(b);

        boolean canSpawn = false;
        if (mapId >= 0) {
            if (player != null) {
                try {
                    canSpawn = (Boolean) mBossCanSpawn.invoke(null, b, player, mapId);
                } catch (Throwable t) {
                    ModLog.logError("BossState.canSpawn", t);
                }
            } else {
                canSpawn = true;
            }
        }

        // Each boss family keeps its HP in its own field; the order follows the game's own lookup in xm4j.
        long hp = maxHp;
        if (getBool(fBFlagXfxq, b) && getLong(fBHpXf2c, b) > 0L) {
            hp = getLong(fBHpXf2c, b);
        } else if (getBool(fBFlagX1uf, b) && getLong(fBHpXku6, b) > 0L) {
            hp = getLong(fBHpXku6, b);
        } else if (getBool(fBFlagX1dy, b) && getLong(fBHpXuhh, b) > 0L) {
            hp = getLong(fBHpXuhh, b);
        } else if ((getBool(fBFlagXrzw, b) || getBool(fBFlagXku6, b)) && getLong(fBHpXv43, b) > 0L) {
            hp = getLong(fBHpXv43, b);
        } else if (getBool(fBFlagXuhh, b)) {
            hp = getLong(fBHpXfi1, b);
        } else if (getBool(fBFlagX4j7, b) && getLong(fBHpXeul, b) > 0L) {
            hp = getLong(fBHpXeul, b);
        } else if (getBool(fBFlagX5x9, b) && getLong(fBHpX9oi, b) > 0L) {
            hp = getLong(fBHpX9oi, b);
        } else if (getBool(fBFlagXv43, b)) {
            hp = getLong(fBHpX7p7, b);
        } else if ((getBool(fBFlagXh52, b) || getBool(fBFlagXma4, b)) && getLong(fBHpXwro, b) > 0L) {
            hp = getLong(fBHpXwro, b);
        } else if (getBool(fBFlagXss0, b)) {
            hp = getLong(fBossBlackHp, null);
        } else if (getBool(fBFlagXpwz, b)) {
            hp = getLong(fBHpX8g2, b);
        } else if (getBool(fBFlagXqdt, b)) {
            hp = getLong(fBHpXi3g, b);
        } else if (getBool(fBFlagXm61, b) || getBool(fBFlagXfi1, b)) {
            hp = getLong(fBHpXjjh, b);
        } else if (getBool(fBFlagXaqf, b) && getLong(fBHpX652, b) > 0L) {
            hp = getLong(fBHpX652, b);
        }

        boolean alive = mapId >= 0 && canSpawn && hp > 0L;
        if (slot >= 0) {
            try {
                Object live = mBossLiveChar.invoke(null, slot);
                if (live != null) {
                    long liveHp = fCharHp.getLong(live);
                    long liveMax = fCharMaxHp.getLong(live);
                    int liveStatus = fCharStatus.getInt(live);
                    boolean liveActive = fCharActive.getBoolean(live);
                    hp = liveHp;
                    if (liveMax > 0L) maxHp = liveMax;
                    if (liveHp <= 0L || liveStatus == 5 || liveStatus == 14 || !liveActive) {
                        alive = false;
                    } else if (canSpawn && mapId >= 0) {
                        alive = true;
                        int lx = fCharX.getInt(live);
                        int ly = fCharY.getInt(live);
                        if (lx > 0) tx = lx;
                        if (ly > 0) ty = ly;
                    }
                }
            } catch (Throwable ignored) {}
        }

        return new BossState(alive ? mapId : -1, tx, ty, hp, maxHp, alive);
    }
}
