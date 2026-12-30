package mod.item;

import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Vector;
import mod.XAccess;

public final class CostumeEffects {
    private static final int OPT_XEN_DRAIN = 8;
    private static final int OPT_MABU_SLOW = 24;
    private static final int OPT_MABU_INVIS = 25;
    private static final int OPT_MABU_STONE = 26;

    private static final int MABU_12H_1 = -0x155;
    private static final int MABU_12H_2 = -0x156;
    private static final int MABU_12H_3 = -0x157;

    private static final long XEN_INTERVAL_MS = 5000L;
    private static final long INVIS_INTERVAL_MS = 5000L;
    private static final long INVIS_DURATION_MS = 2500L;
    private static final long STONE_INTERVAL_MS = 30000L;
    private static final long STONE_DURATION_MS = 4000L;

    private static final long BOSS_STONE_INTERVAL_MS = 25000L;
    private static final long BOSS_STONE_DURATION_MS = 3000L;
    private static final long BOSS_SLOW_INTERVAL_MS = 12000L;
    private static final long BOSS_SLOW_DURATION_MS = 4000L;
    private static final long BOSS_INVIS_INTERVAL_MS = 18000L;
    private static final long BOSS_INVIS_DURATION_MS = 3000L;

    private static final int RANGE_XEN = 220;
    private static final int RANGE_MABU = 240;

    private static final Hashtable blindedChars = new Hashtable();
    private static final String[] TDHS_CHATS = new String[] {
        "Chói mắt quá",
        "Mù mắt ta rồi",
        "Đui mắt rồi"
    };

    private static int lastMapId = -1;

    private static long nextXenAt = 0L;
    private static long nextInvisAt = 0L;
    private static long invisUntil = 0L;
    private static long nextStoneAt = 0L;
    private static long stoneUntil = 0L;

    private static long nextBossStoneAt = 0L;
    private static long bossStoneUntil = 0L;
    private static long nextBossSlowAt = 0L;
    private static long bossSlowUntil = 0L;
    private static long nextBossInvisAt = 0L;
    private static long bossInvisUntil = 0L;
    private static boolean playerStonedByBoss = false;
    private static int playerPrevX = -1;
    private static int playerPrevY = -1;
    private static boolean hasPlayerPrev = false;

    private static final Hashtable stonedBots = new Hashtable();
    private static final Hashtable stonedMobs = new Hashtable();
    private static final Hashtable slowedBotsLastPos = new Hashtable();

    private CostumeEffects() {}

    public static void tick(int mapId, long now) {
        try {
            Object me = XAccess.callGetMyChar();
            if (me == null) return;

            if (mapId != lastMapId) {
                clearAllStates(me);
                lastMapId = mapId;
                hasPlayerPrev = false;
                blindedChars.clear();
                return;
            }

            Vector chars = (Vector) XAccess.getMapChars();

            checkBlindedChat(me, now, 0);
            if (chars != null) {
                int n = chars.size();
                for (int i = 0; i < n; i++) {
                    Object ch = chars.elementAt(i);
                    if (ch != null && ch != me) {
                        checkBlindedChat(ch, now, i + 1);
                    }
                }
            }

            if (isDead(me)) {
                clearAllStates(me);
                return;
            }

            Vector mobs = (Vector) XAccess.getMapMobs();
            int px = XAccess.getCharX(me);
            int py = XAccess.getCharY(me);

            int xenPct = 0;
            boolean hasSlow = false;
            boolean hasInvis = false;
            boolean hasStone = false;

            Object save = XAccess.callGetSave();
            if (save != null) {
                Object player = XAccess.getSavePlayer(save);
                if (player != null) {
                    Object[] body = XAccess.getPlayerBody(player);
                    if (body != null && body.length > 5 && body[5] != null) {
                        Object ct = body[5];
                        int[] optIds = XAccess.getItemOptIds(ct);
                        int[] optParams = XAccess.getItemOptParams(ct);
                        int count = XAccess.getItemOptCount(ct);
                        if (optIds != null && optParams != null) {
                            if (count > optIds.length) count = optIds.length;
                            if (count > optParams.length) count = optParams.length;
                            for (int i = 0; i < count; i++) {
                                int oid = optIds[i];
                                if (oid == OPT_XEN_DRAIN) {
                                    int p = optParams[i];
                                    if (p > xenPct) xenPct = p;
                                } else if (oid == OPT_MABU_SLOW) {
                                    hasSlow = true;
                                } else if (oid == OPT_MABU_INVIS) {
                                    hasInvis = true;
                                } else if (oid == OPT_MABU_STONE) {
                                    hasStone = true;
                                }
                            }
                        }
                    }
                }
            }

            if (xenPct > 0 && now >= nextXenAt) {
                nextXenAt = now + XEN_INTERVAL_MS;
                applyXenDrain(me, px, py, xenPct, mobs, chars);
            }

            if (hasSlow && chars != null) {
                applySlowToNearbyBots(me, px, py, chars);
            } else if (!slowedBotsLastPos.isEmpty()) {
                slowedBotsLastPos.clear();
            }

            if (hasInvis) {
                if (now >= nextInvisAt) {
                    nextInvisAt = now + INVIS_INTERVAL_MS;
                    invisUntil = now + INVIS_DURATION_MS;
                }
                if (now < invisUntil) {
                    clearEnemyLocksOn(me, chars, mobs);
                }
            } else {
                invisUntil = 0L;
            }

            if (hasStone) {
                if (now >= nextStoneAt) {
                    nextStoneAt = now + STONE_INTERVAL_MS;
                    stoneUntil = now + STONE_DURATION_MS;
                    captureStoneTargets(me, px, py, chars, mobs);
                }
                if (now < stoneUntil) {
                    holdStonedTargets();
                } else if (!stonedBots.isEmpty() || !stonedMobs.isEmpty()) {
                    releaseStonedTargets();
                }
            } else if (!stonedBots.isEmpty() || !stonedMobs.isEmpty()) {
                stoneUntil = 0L;
                releaseStonedTargets();
            }

            Object mabuBoss = findLiveMabu12hBoss(chars);
            if (mabuBoss != null) {
                tickBossMabu12h(me, mabuBoss, px, py, now);
            } else {
                clearBossMabuStates(me);
            }

            playerPrevX = XAccess.getCharX(me);
            playerPrevY = XAccess.getCharY(me);
            hasPlayerPrev = true;
        } catch (Throwable ignored) {}
    }

    private static void checkBlindedChat(Object ch, long now, int salt) {
        if (ch == null) return;
        if (isDead(ch)) {
            blindedChars.remove(ch);
            return;
        }
        boolean blinded = XAccess.getCharBlinded(ch);
        if (blinded) {
            if (!blindedChars.containsKey(ch)) {
                blindedChars.put(ch, Boolean.TRUE);
                int idx = (int) ((now ^ (now >>> 16) ^ (salt * 31L)) & 0x7fffffffL) % TDHS_CHATS.length;
                XAccess.callCharChat(ch, TDHS_CHATS[idx]);
            }
        } else {
            blindedChars.remove(ch);
        }
    }

    private static boolean isDead(Object ch) {
        if (XAccess.getCharHp(ch) <= 0L) return true;
        return XAccess.getCharStatus(ch) == 5;
    }

    private static int distSq(int x1, int y1, int x2, int y2) {
        int dx = x1 - x2;
        int dy = y1 - y2;
        return dx * dx + dy * dy;
    }

    private static void applyXenDrain(Object me, int px, int py, int pct, Vector mobs, Vector chars) {
        Object pet = XAccess.getMyPet();
        if (pct > 50) pct = 50;
        long totalHpHeal = 0L;
        long totalMpHeal = 0L;
        int r2 = RANGE_XEN * RANGE_XEN;

        if (mobs != null) {
            for (int i = 0; i < mobs.size(); i++) {
                Object mob = mobs.elementAt(i);
                if (mob == null) continue;
                if (XAccess.getMobStatus(mob) == 1) continue;
                long hp = XAccess.getMobHp(mob);
                if (hp <= 1L) continue;
                int mx = XAccess.getMobX(mob);
                int my = XAccess.getMobY(mob);
                if (distSq(px, py, mx, my) > r2) continue;
                long drain = (hp * pct) / 100L;
                if (drain <= 0L) drain = 1L;
                if (drain >= hp) drain = hp - 1L;
                if (drain > 0L) {
                    XAccess.setMobHp(mob, hp - drain);
                    totalHpHeal += drain;
                    totalMpHeal += drain;
                }
            }
        }

        if (chars != null) {
            for (int i = 0; i < chars.size(); i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == me || ch == pet) continue;
                if (isDead(ch)) continue;
                int cx = XAccess.getCharX(ch);
                int cy = XAccess.getCharY(ch);
                if (distSq(px, py, cx, cy) > r2) continue;
                long hp = XAccess.getCharHp(ch);
                if (hp > 1L) {
                    long drainHp = (hp * pct) / 100L;
                    if (drainHp <= 0L) drainHp = 1L;
                    if (drainHp >= hp) drainHp = hp - 1L;
                    if (drainHp > 0L) {
                        XAccess.setCharHp(ch, hp - drainHp);
                        totalHpHeal += drainHp;
                    }
                }
                long mp = XAccess.getCharMp(ch);
                if (mp > 1L) {
                    long drainMp = (mp * pct) / 100L;
                    if (drainMp <= 0L) drainMp = 1L;
                    if (drainMp >= mp) drainMp = mp - 1L;
                    if (drainMp > 0L) {
                        XAccess.setCharMp(ch, mp - drainMp);
                        totalMpHeal += drainMp;
                    }
                }
            }
        }

        if (totalHpHeal > 0L) {
            long curHp = XAccess.getCharHp(me);
            long maxHp = XAccess.getCharMaxHp(me);
            long newHp = curHp + totalHpHeal;
            if (newHp > maxHp) newHp = maxHp;
            XAccess.setCharHp(me, newHp);
        }
        if (totalMpHeal > 0L) {
            long curMp = XAccess.getCharMp(me);
            long maxMp = XAccess.getCharMaxMp(me);
            long newMp = curMp + totalMpHeal;
            if (newMp > maxMp) newMp = maxMp;
            XAccess.setCharMp(me, newMp);
        }
    }

    private static void applySlowToNearbyBots(Object me, int px, int py, Vector chars) {
        Object pet = XAccess.getMyPet();
        int r2 = RANGE_MABU * RANGE_MABU;
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null || ch == me || ch == pet || isDead(ch)) continue;
            int cx = XAccess.getCharX(ch);
            int cy = XAccess.getCharY(ch);
            if (distSq(px, py, cx, cy) > r2) {
                slowedBotsLastPos.remove(ch);
                continue;
            }
            int[] prev = (int[]) slowedBotsLastPos.get(ch);
            if (prev == null) {
                slowedBotsLastPos.put(ch, new int[]{cx, cy});
            } else {
                int dx = cx - prev[0];
                int dy = cy - prev[1];
                if (Math.abs(dx) > 1 || Math.abs(dy) > 1) {
                    int nx = prev[0] + dx / 2;
                    int ny = prev[1] + dy / 2;
                    XAccess.setCharX(ch, nx);
                    XAccess.setCharY(ch, ny);
                    prev[0] = nx;
                    prev[1] = ny;
                } else {
                    prev[0] = cx;
                    prev[1] = cy;
                }
            }
        }
        if (slowedBotsLastPos.size() > 64) {
            slowedBotsLastPos.clear();
        }
    }

    private static void clearEnemyLocksOn(Object me, Vector chars, Vector mobs) {
        if (chars != null) {
            for (int i = 0; i < chars.size(); i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == me) continue;
                if (XAccess.getCharFocus(ch) == me) {
                    XAccess.setCharFocus(ch, null);
                }
            }
        }
        if (mobs != null) {
            for (int i = 0; i < mobs.size(); i++) {
                Object mob = mobs.elementAt(i);
                if (mob == null) continue;
                if (XAccess.getMobTargetChar(mob) == me) {
                    XAccess.setMobTargetChar(mob, null);
                }
            }
        }
    }

    private static void captureStoneTargets(Object me, int px, int py, Vector chars, Vector mobs) {
        Object pet = XAccess.getMyPet();
        releaseStonedTargets();
        int r2 = RANGE_MABU * RANGE_MABU;
        if (chars != null) {
            for (int i = 0; i < chars.size(); i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == me || ch == pet || isDead(ch)) continue;
                int cx = XAccess.getCharX(ch);
                int cy = XAccess.getCharY(ch);
                if (distSq(px, py, cx, cy) <= r2) {
                    stonedBots.put(ch, new int[]{cx, cy});
                    XAccess.setCharFlagRzw(ch, true);
                    XAccess.setCharFlag99k(ch, true);
                }
            }
        }
        if (mobs != null) {
            for (int i = 0; i < mobs.size(); i++) {
                Object mob = mobs.elementAt(i);
                if (mob == null) continue;
                if (XAccess.getMobStatus(mob) == 1) continue;
                int mx = XAccess.getMobX(mob);
                int my = XAccess.getMobY(mob);
                if (distSq(px, py, mx, my) <= r2) {
                    stonedMobs.put(mob, new int[]{mx, my});
                }
            }
        }
    }

    private static void holdStonedTargets() {
        Vector toRemoveBots = null;
        Enumeration eBots = stonedBots.keys();
        while (eBots.hasMoreElements()) {
            Object ch = eBots.nextElement();
            int[] pos = (int[]) stonedBots.get(ch);
            if (ch == null || isDead(ch)) {
                if (ch != null) {
                    XAccess.setCharFlagRzw(ch, false);
                    XAccess.setCharFlag99k(ch, false);
                }
                if (toRemoveBots == null) toRemoveBots = new Vector();
                toRemoveBots.addElement(ch);
                continue;
            }
            XAccess.setCharX(ch, pos[0]);
            XAccess.setCharY(ch, pos[1]);
        }
        if (toRemoveBots != null) {
            for (int i = 0; i < toRemoveBots.size(); i++) {
                stonedBots.remove(toRemoveBots.elementAt(i));
            }
        }

        Vector toRemoveMobs = null;
        Enumeration eMobs = stonedMobs.keys();
        while (eMobs.hasMoreElements()) {
            Object mob = eMobs.nextElement();
            int[] pos = (int[]) stonedMobs.get(mob);
            if (mob == null || XAccess.getMobStatus(mob) == 1) {
                if (toRemoveMobs == null) toRemoveMobs = new Vector();
                toRemoveMobs.addElement(mob);
                continue;
            }
            XAccess.setMobX(mob, pos[0]);
            XAccess.setMobY(mob, pos[1]);
        }
        if (toRemoveMobs != null) {
            for (int i = 0; i < toRemoveMobs.size(); i++) {
                stonedMobs.remove(toRemoveMobs.elementAt(i));
            }
        }
    }

    private static void releaseStonedTargets() {
        try {
            Enumeration en = stonedBots.keys();
            while (en.hasMoreElements()) {
                Object ch = en.nextElement();
                if (ch == null) continue;
                XAccess.setCharFlagRzw(ch, false);
                XAccess.setCharFlag99k(ch, false);
            }
        } catch (Throwable ignored) {}
        stonedBots.clear();
        stonedMobs.clear();
    }

    private static Object findLiveMabu12hBoss(Vector chars) {
        if (chars == null) return null;
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null || isDead(ch)) continue;
            int id = XAccess.getCharId(ch);
            if (id == MABU_12H_1 || id == MABU_12H_2 || id == MABU_12H_3) {
                return ch;
            }
        }
        return null;
    }

    private static void tickBossMabu12h(Object me, Object boss, int px, int py, long now) {
        if (nextBossStoneAt == 0L) {
            nextBossStoneAt = now + BOSS_STONE_INTERVAL_MS;
            nextBossSlowAt = now + BOSS_SLOW_INTERVAL_MS;
            nextBossInvisAt = now + BOSS_INVIS_INTERVAL_MS;
        }
        if (now >= nextBossStoneAt) {
            nextBossStoneAt = now + BOSS_STONE_INTERVAL_MS;
            bossStoneUntil = now + BOSS_STONE_DURATION_MS;
        }
        if (now < bossStoneUntil) {
            playerStonedByBoss = true;
            XAccess.setCharFlagRzw(me, true);
            XAccess.setCharFlag99k(me, true);
            if (hasPlayerPrev) {
                XAccess.setCharX(me, playerPrevX);
                XAccess.setCharY(me, playerPrevY);
            }
        } else if (playerStonedByBoss) {
            playerStonedByBoss = false;
            XAccess.setCharFlagRzw(me, false);
            XAccess.setCharFlag99k(me, false);
        }

        if (now >= nextBossSlowAt) {
            nextBossSlowAt = now + BOSS_SLOW_INTERVAL_MS;
            bossSlowUntil = now + BOSS_SLOW_DURATION_MS;
        }
        if (!playerStonedByBoss && now < bossSlowUntil && hasPlayerPrev) {
            int dx = px - playerPrevX;
            int dy = py - playerPrevY;
            if (Math.abs(dx) > 1 || Math.abs(dy) > 1) {
                XAccess.setCharX(me, playerPrevX + dx / 2);
                XAccess.setCharY(me, playerPrevY + dy / 2);
            }
        }

        if (now >= nextBossInvisAt) {
            nextBossInvisAt = now + BOSS_INVIS_INTERVAL_MS;
            bossInvisUntil = now + BOSS_INVIS_DURATION_MS;
        }
        if (now < bossInvisUntil && XAccess.getCharFocus(me) == boss) {
            XAccess.setCharFocus(me, null);
        }
    }

    private static void clearBossMabuStates(Object me) {
        if (playerStonedByBoss) {
            playerStonedByBoss = false;
            try {
                XAccess.setCharFlagRzw(me, false);
                XAccess.setCharFlag99k(me, false);
            } catch (Throwable ignored) {}
        }
        nextBossStoneAt = 0L;
        bossStoneUntil = 0L;
        nextBossSlowAt = 0L;
        bossSlowUntil = 0L;
        nextBossInvisAt = 0L;
        bossInvisUntil = 0L;
    }

    private static void clearAllStates(Object me) {
        releaseStonedTargets();
        slowedBotsLastPos.clear();
        clearBossMabuStates(me);
        invisUntil = 0L;
        stoneUntil = 0L;
    }
}
