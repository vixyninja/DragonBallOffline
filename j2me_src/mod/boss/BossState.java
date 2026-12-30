package mod.boss;

import mod.XAccess;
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
        int slot = XAccess.getBSlot(b);
        int mapId = XAccess.getBMapId(b);
        int currX = XAccess.getBCurrX(b);
        int spawnX = XAccess.getBSpawnX(b);
        int currY = XAccess.getBCurrY(b);
        int tx = currX > 0 ? currX : (spawnX > 0 ? spawnX : 200);
        int ty = currY > 0 ? currY : 336;
        long maxHp = XAccess.getBMaxHp(b);

        boolean canSpawn = false;
        if (mapId >= 0) {
            if (player != null) {
                try {
                    canSpawn = XAccess.callBossCanSpawn(b, player, mapId);
                } catch (Throwable t) {
                    ModLog.logError("BossState.canSpawn", t);
                }
            } else {
                canSpawn = true;
            }
        }

        // Each boss family keeps its HP in its own field; the order follows the game's own lookup in xm4j.
        long hp = maxHp;
        if (XAccess.getBFlagXfxq(b) && XAccess.getBHpXf2c(b) > 0L) {
            hp = XAccess.getBHpXf2c(b);
        } else if (XAccess.getBFlagX1uf(b) && XAccess.getBHpXku6(b) > 0L) {
            hp = XAccess.getBHpXku6(b);
        } else if (XAccess.getBFlagX1dy(b) && XAccess.getBHpXuhh(b) > 0L) {
            hp = XAccess.getBHpXuhh(b);
        } else if ((XAccess.getBFlagXrzw(b) || XAccess.getBFlagXku6(b)) && XAccess.getBHpXv43(b) > 0L) {
            hp = XAccess.getBHpXv43(b);
        } else if (XAccess.getBFlagXuhh(b)) {
            hp = XAccess.getBHpXfi1(b);
        } else if (XAccess.getBFlagX4j7(b) && XAccess.getBHpXeul(b) > 0L) {
            hp = XAccess.getBHpXeul(b);
        } else if (XAccess.getBFlagX5x9(b) && XAccess.getBHpX9oi(b) > 0L) {
            hp = XAccess.getBHpX9oi(b);
        } else if (XAccess.getBFlagXv43(b)) {
            hp = XAccess.getBHpX7p7(b);
        } else if ((XAccess.getBFlagXh52(b) || XAccess.getBFlagXma4(b)) && XAccess.getBHpXwro(b) > 0L) {
            hp = XAccess.getBHpXwro(b);
        } else if (XAccess.getBFlagXss0(b)) {
            hp = XAccess.getBossBlackHp();
        } else if (XAccess.getBFlagXpwz(b)) {
            hp = XAccess.getBHpX8g2(b);
        } else if (XAccess.getBFlagXqdt(b)) {
            hp = XAccess.getBHpXi3g(b);
        } else if (XAccess.getBFlagXm61(b) || XAccess.getBFlagXfi1(b)) {
            hp = XAccess.getBHpXjjh(b);
        } else if (XAccess.getBFlagXaqf(b) && XAccess.getBHpX652(b) > 0L) {
            hp = XAccess.getBHpX652(b);
        }

        boolean alive = mapId >= 0 && canSpawn && hp > 0L;
        if (slot >= 0) {
            try {
                Object live = XAccess.callBossLiveChar(slot);
                if (live != null) {
                    long liveHp = XAccess.getCharHp(live);
                    long liveMax = XAccess.getCharMaxHp(live);
                    int liveStatus = XAccess.getCharStatus(live);
                    boolean liveActive = XAccess.getCharActive(live);
                    hp = liveHp;
                    if (liveMax > 0L) maxHp = liveMax;
                    if (liveHp <= 0L || liveStatus == 5 || liveStatus == 14 || !liveActive) {
                        alive = false;
                    } else if (canSpawn && mapId >= 0) {
                        alive = true;
                        int lx = XAccess.getCharX(live);
                        int ly = XAccess.getCharY(live);
                        if (lx > 0) tx = lx;
                        if (ly > 0) ty = ly;
                    }
                }
            } catch (Throwable ignored) {}
        }

        return new BossState(alive ? mapId : -1, tx, ty, hp, maxHp, alive);
    }
}
