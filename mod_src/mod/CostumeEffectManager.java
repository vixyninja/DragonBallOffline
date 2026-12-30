package mod;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Vector;

public final class CostumeEffectManager {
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

    private static boolean initAttempted = false;
    private static boolean resolved = false;

    private static Method mGetSave;
    private static Field fSavePlayer;
    private static Field fPlayerBody;

    private static Field fItemId;
    private static Field fItemOptIds;
    private static Field fItemOptParams;
    private static Field fItemOptCount;

    private static Method mMyChar;
    private static Field fMyPet;
    private static Field fCharId;
    private static Field fCharX;
    private static Field fCharY;
    private static Field fCharHp;
    private static Field fCharMaxHp;
    private static Field fCharMp;
    private static Field fCharMaxMp;
    private static Field fCharStatus;
    private static Field fCharTargetChar;
    private static Field fCharFlagRzw;
    private static Field fCharFlag99k;
    private static Field fCharBlinded;
    private static Method mCharChat;

    private static final HashSet<Object> blindedChars = new HashSet<Object>();
    private static final String[] TDHS_CHATS = new String[] {
        "Chói mắt quá",
        "Mù mắt ta rồi",
        "Đui mắt rồi"
    };

    private static Field fMapChars;
    private static Field fMapMobs;

    private static Field fMobHp;
    private static Field fMobStatus;
    private static Field fMobX;
    private static Field fMobY;
    private static Field fMobTargetChar;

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

    private static final HashMap<Object, int[]> stonedBots = new HashMap<Object, int[]>();
    private static final HashMap<Object, int[]> stonedMobs = new HashMap<Object, int[]>();
    private static final HashMap<Object, int[]> slowedBotsLastPos = new HashMap<Object, int[]>();

    private CostumeEffectManager() {}

    private static void ensureInit() {
        if (initAttempted) return;
        initAttempted = true;
        try {
            ClassLoader cl = CostumeEffectManager.class.getClassLoader();
            Class<?> cX15f = Class.forName("x.x15f", false, cl);
            Class<?> cX7cd = Class.forName("x.x7cd", false, cl);
            Class<?> cXe73 = Class.forName("x.xe73", false, cl);
            Class<?> cXe73Arr = Class.forName("[Lx.xe73;", false, cl);
            Class<?> cXyhq = Class.forName("x.xyhq", false, cl);
            Class<?> cX1at = Class.forName("x.x1at", false, cl);
            Class<?> cXfi1 = Class.forName("x.xfi1", false, cl);
            Class<?> cX9io = Class.forName("x.x9io", false, cl);

            mGetSave = findMethod(cX15f, "x3u4", cX15f, true);
            fSavePlayer = findField(cX15f, "x3u4", cX7cd, false);
            fPlayerBody = findField(cX7cd, "xyhq", cXe73Arr, false);

            fItemId = findField(cXe73, "x3u4", int.class, false);
            fItemOptIds = findField(cXe73, "x3u4", int[].class, false);
            fItemOptParams = findField(cXe73, "xvkd", int[].class, false);
            fItemOptCount = findField(cXe73, "x4qd", int.class, false);

            mMyChar = findMethod(cXyhq, "x3u4", cXyhq, true);
            fMyPet = findField(cXyhq, "xyhq", cXyhq, true);
            fCharId = findField(cXyhq, "x652", int.class, false);
            fCharX = findField(cXyhq, "xvkd", int.class, false);
            fCharY = findField(cXyhq, "xyhq", int.class, false);
            fCharHp = findField(cXyhq, "xyhq", long.class, false);
            fCharMaxHp = findField(cXyhq, "x004", long.class, false);
            fCharMp = findField(cXyhq, "xvkd", long.class, false);
            fCharMaxMp = findField(cXyhq, "x4qd", long.class, false);
            fCharStatus = findField(cXyhq, "x1oh", int.class, false);
            fCharTargetChar = findField(cXyhq, "x3u4", cXyhq, false);
            fCharFlagRzw = findField(cXyhq, "xrzw", boolean.class, false);
            fCharFlag99k = findField(cXyhq, "x99k", boolean.class, false);
            fCharBlinded = findField(cXyhq, "x5p9", boolean.class, false);
            mCharChat = findMethod(cXyhq, "x3u4", void.class, false, String.class);

            fMapChars = findField(cX1at, "x004", cXfi1, true);
            fMapMobs = findField(cX1at, "xz82", cXfi1, true);

            fMobHp = findField(cX9io, "xvkd", long.class, false);
            fMobStatus = findField(cX9io, "xaqf", int.class, false);
            fMobX = findField(cX9io, "x1oh", int.class, false);
            fMobY = findField(cX9io, "xv4z", int.class, false);
            fMobTargetChar = findField(cX9io, "x3u4", cXyhq, false);

            resolved = mGetSave != null && fSavePlayer != null && fPlayerBody != null
                    && fItemOptIds != null && fItemOptParams != null && fItemOptCount != null
                    && mMyChar != null && fMyPet != null && fCharX != null && fCharY != null
                    && fCharHp != null && fCharMaxHp != null && fCharMp != null && fCharMaxMp != null
                    && fMapChars != null && fMapMobs != null;
        } catch (Throwable ignored) {
            resolved = false;
        }
    }

    private static Field findField(Class<?> cls, String name, Class<?> type, boolean isStatic) {
        Field[] fields = cls.getDeclaredFields();
        for (int i = 0; i < fields.length; i++) {
            Field f = fields[i];
            if (!f.getName().equals(name)) continue;
            if (f.getType() != type) continue;
            if (Modifier.isStatic(f.getModifiers()) != isStatic) continue;
            f.setAccessible(true);
            return f;
        }
        return null;
    }

    private static Method findMethod(Class<?> cls, String name, Class<?> ret, boolean isStatic, Class<?>... params) {
        Method[] methods = cls.getDeclaredMethods();
        for (int i = 0; i < methods.length; i++) {
            Method m = methods[i];
            if (!m.getName().equals(name)) continue;
            if (m.getReturnType() != ret) continue;
            if (Modifier.isStatic(m.getModifiers()) != isStatic) continue;
            Class<?>[] pt = m.getParameterTypes();
            if (pt.length != params.length) continue;
            boolean ok = true;
            for (int j = 0; j < pt.length; j++) {
                if (pt[j] != params[j]) {
                    ok = false;
                    break;
                }
            }
            if (ok) {
                m.setAccessible(true);
                return m;
            }
        }
        return null;
    }

    public static void tick(int mapId, long now) {
        ensureInit();
        if (!resolved) return;
        try {
            Object me = mMyChar.invoke(null);
            if (me == null) return;

            if (mapId != lastMapId) {
                clearAllStates(me);
                lastMapId = mapId;
                hasPlayerPrev = false;
                blindedChars.clear();
                return;
            }

            Vector chars = (Vector) fMapChars.get(null);

            // Player, bot player, mini-boss, boss bị choáng / Thái Dương Hạ San
            if (fCharBlinded != null && mCharChat != null) {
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
            }

            if (isDead(me)) {
                clearAllStates(me);
                return;
            }

            Vector mobs = (Vector) fMapMobs.get(null);
            int px = fCharX.getInt(me);
            int py = fCharY.getInt(me);

            int xenPct = 0;
            boolean hasSlow = false;
            boolean hasInvis = false;
            boolean hasStone = false;

            Object save = mGetSave.invoke(null);
            if (save != null) {
                Object player = fSavePlayer.get(save);
                if (player != null) {
                    Object[] body = (Object[]) fPlayerBody.get(player);
                    if (body != null && body.length > 5 && body[5] != null) {
                        Object ct = body[5];
                        int[] optIds = (int[]) fItemOptIds.get(ct);
                        int[] optParams = (int[]) fItemOptParams.get(ct);
                        int count = fItemOptCount.getInt(ct);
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

            // 1. Cải trang Xên Bọ Hung (Option 8): hút % HP/KI xung quanh mỗi 5s
            if (xenPct > 0 && now >= nextXenAt) {
                nextXenAt = now + XEN_INTERVAL_MS;
                applyXenDrain(me, px, py, xenPct, mobs, chars);
            }

            // 2. Cải trang Mabư trọng lực chậm (Option 24)
            if (hasSlow && chars != null) {
                applySlowToNearbyBots(me, px, py, chars);
            } else if (!slowedBotsLastPos.isEmpty()) {
                slowedBotsLastPos.clear();
            }

            // 3. Cải trang Mabư tàng hình mỗi 5s (Option 25)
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

            // 4. Cải trang Mabư hóa đá xung quanh mỗi 30s (Option 26)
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

            // 5. Boss Mabư 12h (-0x155, -0x156, -0x157): hóa đá, làm chậm, tàng hình
            Object mabuBoss = findLiveMabu12hBoss(chars);
            if (mabuBoss != null) {
                tickBossMabu12h(me, mabuBoss, px, py, now);
            } else {
                clearBossMabuStates(me);
            }

            playerPrevX = fCharX.getInt(me);
            playerPrevY = fCharY.getInt(me);
            hasPlayerPrev = true;
        } catch (Throwable ignored) {}
    }

    private static void checkBlindedChat(Object ch, long now, int salt) throws Exception {
        if (ch == null) return;
        if (isDead(ch)) {
            blindedChars.remove(ch);
            return;
        }
        boolean blinded = fCharBlinded.getBoolean(ch);
        if (blinded) {
            if (blindedChars.add(ch)) {
                int idx = (int) ((now ^ (now >>> 16) ^ (salt * 31L)) & 0x7fffffffL) % TDHS_CHATS.length;
                mCharChat.invoke(ch, TDHS_CHATS[idx]);
            }
        } else {
            blindedChars.remove(ch);
        }
    }

    private static boolean isDead(Object ch) throws IllegalAccessException {
        if (fCharHp.getLong(ch) <= 0L) return true;
        return fCharStatus != null && fCharStatus.getInt(ch) == 5;
    }

    private static int distSq(int x1, int y1, int x2, int y2) {
        int dx = x1 - x2;
        int dy = y1 - y2;
        return dx * dx + dy * dy;
    }

    private static void applyXenDrain(Object me, int px, int py, int pct, Vector mobs, Vector chars) throws IllegalAccessException {
        Object pet = fMyPet.get(null);
        if (pct > 50) pct = 50;
        long totalHpHeal = 0L;
        long totalMpHeal = 0L;
        int r2 = RANGE_XEN * RANGE_XEN;

        if (mobs != null && fMobHp != null && fMobX != null && fMobY != null) {
            for (int i = 0; i < mobs.size(); i++) {
                Object mob = mobs.elementAt(i);
                if (mob == null) continue;
                if (fMobStatus != null && fMobStatus.getInt(mob) == 1) continue;
                long hp = fMobHp.getLong(mob);
                if (hp <= 1L) continue;
                int mx = fMobX.getInt(mob);
                int my = fMobY.getInt(mob);
                if (distSq(px, py, mx, my) > r2) continue;
                long drain = (hp * pct) / 100L;
                if (drain <= 0L) drain = 1L;
                if (drain >= hp) drain = hp - 1L;
                if (drain > 0L) {
                    fMobHp.setLong(mob, hp - drain);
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
                int cx = fCharX.getInt(ch);
                int cy = fCharY.getInt(ch);
                if (distSq(px, py, cx, cy) > r2) continue;
                long hp = fCharHp.getLong(ch);
                if (hp > 1L) {
                    long drainHp = (hp * pct) / 100L;
                    if (drainHp <= 0L) drainHp = 1L;
                    if (drainHp >= hp) drainHp = hp - 1L;
                    if (drainHp > 0L) {
                        fCharHp.setLong(ch, hp - drainHp);
                        totalHpHeal += drainHp;
                    }
                }
                long mp = fCharMp.getLong(ch);
                if (mp > 1L) {
                    long drainMp = (mp * pct) / 100L;
                    if (drainMp <= 0L) drainMp = 1L;
                    if (drainMp >= mp) drainMp = mp - 1L;
                    if (drainMp > 0L) {
                        fCharMp.setLong(ch, mp - drainMp);
                        totalMpHeal += drainMp;
                    }
                }
            }
        }

        if (totalHpHeal > 0L) {
            long curHp = fCharHp.getLong(me);
            long maxHp = fCharMaxHp.getLong(me);
            long newHp = curHp + totalHpHeal;
            if (newHp > maxHp) newHp = maxHp;
            fCharHp.setLong(me, newHp);
        }
        if (totalMpHeal > 0L) {
            long curMp = fCharMp.getLong(me);
            long maxMp = fCharMaxMp.getLong(me);
            long newMp = curMp + totalMpHeal;
            if (newMp > maxMp) newMp = maxMp;
            fCharMp.setLong(me, newMp);
        }
    }

    private static void applySlowToNearbyBots(Object me, int px, int py, Vector chars) throws IllegalAccessException {
        Object pet = fMyPet.get(null);
        int r2 = RANGE_MABU * RANGE_MABU;
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null || ch == me || ch == pet || isDead(ch)) continue;
            int cx = fCharX.getInt(ch);
            int cy = fCharY.getInt(ch);
            if (distSq(px, py, cx, cy) > r2) {
                slowedBotsLastPos.remove(ch);
                continue;
            }
            int[] prev = slowedBotsLastPos.get(ch);
            if (prev == null) {
                slowedBotsLastPos.put(ch, new int[]{cx, cy});
            } else {
                int dx = cx - prev[0];
                int dy = cy - prev[1];
                if (Math.abs(dx) > 1 || Math.abs(dy) > 1) {
                    int nx = prev[0] + dx / 2;
                    int ny = prev[1] + dy / 2;
                    fCharX.setInt(ch, nx);
                    fCharY.setInt(ch, ny);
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

    private static void clearEnemyLocksOn(Object me, Vector chars, Vector mobs) throws IllegalAccessException {
        if (chars != null && fCharTargetChar != null) {
            for (int i = 0; i < chars.size(); i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == me) continue;
                if (fCharTargetChar.get(ch) == me) {
                    fCharTargetChar.set(ch, null);
                }
            }
        }
        if (mobs != null && fMobTargetChar != null) {
            for (int i = 0; i < mobs.size(); i++) {
                Object mob = mobs.elementAt(i);
                if (mob == null) continue;
                if (fMobTargetChar.get(mob) == me) {
                    fMobTargetChar.set(mob, null);
                }
            }
        }
    }

    private static void captureStoneTargets(Object me, int px, int py, Vector chars, Vector mobs) throws IllegalAccessException {
        Object pet = fMyPet.get(null);
        releaseStonedTargets();
        int r2 = RANGE_MABU * RANGE_MABU;
        if (chars != null) {
            for (int i = 0; i < chars.size(); i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == me || ch == pet || isDead(ch)) continue;
                int cx = fCharX.getInt(ch);
                int cy = fCharY.getInt(ch);
                if (distSq(px, py, cx, cy) <= r2) {
                    stonedBots.put(ch, new int[]{cx, cy});
                    if (fCharFlagRzw != null) fCharFlagRzw.setBoolean(ch, true);
                    if (fCharFlag99k != null) fCharFlag99k.setBoolean(ch, true);
                }
            }
        }
        if (mobs != null && fMobX != null && fMobY != null) {
            for (int i = 0; i < mobs.size(); i++) {
                Object mob = mobs.elementAt(i);
                if (mob == null) continue;
                if (fMobStatus != null && fMobStatus.getInt(mob) == 1) continue;
                int mx = fMobX.getInt(mob);
                int my = fMobY.getInt(mob);
                if (distSq(px, py, mx, my) <= r2) {
                    stonedMobs.put(mob, new int[]{mx, my});
                }
            }
        }
    }

    private static void holdStonedTargets() throws IllegalAccessException {
        for (Iterator<Map.Entry<Object, int[]>> it = stonedBots.entrySet().iterator(); it.hasNext();) {
            Map.Entry<Object, int[]> e = it.next();
            Object ch = e.getKey();
            int[] pos = e.getValue();
            if (ch == null || isDead(ch)) {
                if (ch != null) {
                    if (fCharFlagRzw != null) fCharFlagRzw.setBoolean(ch, false);
                    if (fCharFlag99k != null) fCharFlag99k.setBoolean(ch, false);
                }
                it.remove();
                continue;
            }
            fCharX.setInt(ch, pos[0]);
            fCharY.setInt(ch, pos[1]);
        }
        for (Iterator<Map.Entry<Object, int[]>> it = stonedMobs.entrySet().iterator(); it.hasNext();) {
            Map.Entry<Object, int[]> e = it.next();
            Object mob = e.getKey();
            int[] pos = e.getValue();
            if (mob == null || (fMobStatus != null && fMobStatus.getInt(mob) == 1)) {
                it.remove();
                continue;
            }
            fMobX.setInt(mob, pos[0]);
            fMobY.setInt(mob, pos[1]);
        }
    }

    private static void releaseStonedTargets() {
        try {
            for (Object ch : stonedBots.keySet()) {
                if (ch == null) continue;
                if (fCharFlagRzw != null) fCharFlagRzw.setBoolean(ch, false);
                if (fCharFlag99k != null) fCharFlag99k.setBoolean(ch, false);
            }
        } catch (Throwable ignored) {}
        stonedBots.clear();
        stonedMobs.clear();
    }

    private static Object findLiveMabu12hBoss(Vector chars) throws IllegalAccessException {
        if (chars == null || fCharId == null) return null;
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null || isDead(ch)) continue;
            int id = fCharId.getInt(ch);
            if (id == MABU_12H_1 || id == MABU_12H_2 || id == MABU_12H_3) {
                return ch;
            }
        }
        return null;
    }

    private static void tickBossMabu12h(Object me, Object boss, int px, int py, long now) throws IllegalAccessException {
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
            if (fCharFlagRzw != null) fCharFlagRzw.setBoolean(me, true);
            if (fCharFlag99k != null) fCharFlag99k.setBoolean(me, true);
            if (hasPlayerPrev) {
                fCharX.setInt(me, playerPrevX);
                fCharY.setInt(me, playerPrevY);
            }
        } else if (playerStonedByBoss) {
            playerStonedByBoss = false;
            if (fCharFlagRzw != null) fCharFlagRzw.setBoolean(me, false);
            if (fCharFlag99k != null) fCharFlag99k.setBoolean(me, false);
        }

        if (now >= nextBossSlowAt) {
            nextBossSlowAt = now + BOSS_SLOW_INTERVAL_MS;
            bossSlowUntil = now + BOSS_SLOW_DURATION_MS;
        }
        if (!playerStonedByBoss && now < bossSlowUntil && hasPlayerPrev) {
            int dx = px - playerPrevX;
            int dy = py - playerPrevY;
            if (Math.abs(dx) > 1 || Math.abs(dy) > 1) {
                fCharX.setInt(me, playerPrevX + dx / 2);
                fCharY.setInt(me, playerPrevY + dy / 2);
            }
        }

        if (now >= nextBossInvisAt) {
            nextBossInvisAt = now + BOSS_INVIS_INTERVAL_MS;
            bossInvisUntil = now + BOSS_INVIS_DURATION_MS;
        }
        if (now < bossInvisUntil && fCharTargetChar != null && fCharTargetChar.get(me) == boss) {
            fCharTargetChar.set(me, null);
        }
    }

    private static void clearBossMabuStates(Object me) {
        if (playerStonedByBoss) {
            playerStonedByBoss = false;
            try {
                if (fCharFlagRzw != null) fCharFlagRzw.setBoolean(me, false);
                if (fCharFlag99k != null) fCharFlag99k.setBoolean(me, false);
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
