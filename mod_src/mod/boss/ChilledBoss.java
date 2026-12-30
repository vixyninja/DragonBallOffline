package mod.boss;

import static mod.core.GameRefs.*;

import java.util.Random;
import mod.core.GameClock;
import x.xfi1;

public final class ChilledBoss {
    private static final Random RNG = new Random();
    private static final String[] CHAT = {
        "Trận địa pháo mini",
        "Trận địa pháo mini!",
        "Ta là Chilled, tổ tiên của dòng họ Fide!",
        "Các ngươi định cản đường ta sao?",
        "Làng Plant này sẽ thuộc về ta!",
        "Nhãi ranh, chuẩn bị đón nhận cơn thịnh nộ đi!",
        "Sức mạnh này chỉ mới là khởi đầu thôi!"
    };
    private static volatile boolean alive = true;
    private static int form = 1;
    private static int slot = -1;
    private static Object boss = null;
    private static boolean spawnedOnMap = false;
    private static long respawnAt = 0L;
    private static boolean seenAlive = false;
    private static int ticks = 0;
    private static long nextChatAt = 0L;
    private static boolean pendingTransformChat = false;
    private static long currentHp = 0L;
    private static int currentX = 804;

    public static boolean isAlive() {
        return alive;
    }

    public static void sync() {
        ticks++;
        if (ticks % 10 != 0) return;
        try {
            ensureRegistered();
            if (boss == null) return;
            long now = GameClock.now();
            if (!alive) {
                if (respawnAt > 0L && now >= respawnAt) {
                    form = 1;
                    alive = true;
                    spawnedOnMap = false;
                    pendingTransformChat = false;
                    respawnAt = 0L;
                    configureForm(1, 804, true);
                }
                return;
            }
            int mapId = fMapId.getInt(null);
            if (mapId != 163) {
                spawnedOnMap = false;
                seenAlive = false;
                return;
            }
            xfi1 chars = (xfi1) fMapChars.get(null);
            if (chars == null) return;
            int targetCid = -20000 - slot;
            Object live = null;
            for (int i = 0; i < chars.size(); i++) {
                Object c = chars.elementAt(i);
                if (c != null && fCharId.getInt(c) == targetCid) {
                    live = c;
                    break;
                }
            }
            if (!spawnedOnMap) {
                if (live == null) {
                    configureForm(form, currentX, false);
                    mBossSpawnChar.invoke(null, boss);
                    if (currentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && fCharId.getInt(c) == targetCid) {
                                if (fCharHp.getLong(c) > currentHp) {
                                    fCharHp.setLong(c, currentHp);
                                }
                                break;
                            }
                        }
                    }
                }
                spawnedOnMap = true;
                seenAlive = false;
                return;
            }
            if (live != null) {
                long hp = fCharHp.getLong(live);
                int st = fCharStatus.getInt(live);
                if (hp > 0L && st != 5 && st != 14) {
                    seenAlive = true;
                    currentHp = hp;
                    currentX = fCharX.getInt(live);
                    fBHpXf2c.setLong(boss, hp);
                    if (pendingTransformChat) {
                        pendingTransformChat = false;
                        try { mCharChat.invoke(live, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
                        nextChatAt = now + 5000L;
                    } else if (now >= nextChatAt) {
                        String q = CHAT[RNG.nextInt(CHAT.length)];
                        try { mCharChat.invoke(live, q); } catch (Throwable ignored) {}
                        nextChatAt = now + 4500L + RNG.nextInt(3000);
                    }
                    return;
                }
            }
            if (!seenAlive) {
                if (live == null) {
                    configureForm(form, currentX, false);
                    mBossSpawnChar.invoke(null, boss);
                    if (currentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && fCharId.getInt(c) == targetCid) {
                                if (fCharHp.getLong(c) > currentHp) {
                                    fCharHp.setLong(c, currentHp);
                                }
                                break;
                            }
                        }
                    }
                }
                return;
            }

            int dx = currentX;
            int dy = 744;
            if (live != null) {
                dx = fCharX.getInt(live);
                dy = fCharY.getInt(live);
                chars.removeElement(live);
            }
            int killedForm = form;
            dropRewards(killedForm, dx, dy);

            if (killedForm == 1) {
                form = 2;
                seenAlive = false;
                pendingTransformChat = true;
                nextChatAt = now + 5000L;
                configureForm(2, dx, true);
                mBossSpawnChar.invoke(null, boss);
                for (int i = 0; i < chars.size(); i++) {
                    Object c = chars.elementAt(i);
                    if (c != null && fCharId.getInt(c) == targetCid) {
                        try { mCharChat.invoke(c, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
                        pendingTransformChat = false;
                        break;
                    }
                }
            } else {
                alive = false;
                spawnedOnMap = false;
                seenAlive = false;
                pendingTransformChat = false;
                form = 1;
                currentHp = 0L;
                currentX = 804;
                respawnAt = now + 600000L;
                fBHpXf2c.setLong(boss, 0L);
                fBFlagXfxq.setBoolean(boss, false);
                fBFlagXe1a.setBoolean(boss, false);
                fBExpireX8mt.setLong(boss, 0L);
            }
        } catch (Throwable ignored) {}
    }

    private static void ensureRegistered() throws Exception {
        if (boss != null) return;
        mBossEnsureInit.invoke(null);
        Object[] arr = (Object[]) fBossArr.get(null);
        int cnt = fBossCount.getInt(null);
        if (arr == null || cnt >= arr.length) return;
        boss = ctorBoss.newInstance(
                Integer.valueOf(-1), Integer.valueOf(-1), Integer.valueOf(-926), Integer.valueOf(0),
                Integer.valueOf(163), Integer.valueOf(2), "Chilled",
                Integer.valueOf(1024), Integer.valueOf(1025), Integer.valueOf(1026),
                Long.valueOf(150000000L), Integer.valueOf(35000), Integer.valueOf(804));
        slot = cnt;
        fBSlot.setInt(boss, slot);
        configureForm(1, 804, true);
        arr[cnt] = boss;
        fBossCount.setInt(null, cnt + 1);
    }

    private static void configureForm(int form, int spawnX, boolean resetHp) throws Exception {
        if (boss == null) return;
        String name;
        int head, body, leg;
        long hp;
        int dmg;
        if (form == 1) {
            name = "Chilled";
            head = 1024; body = 1025; leg = 1026;
            hp = 150000000L; dmg = 35000;
        } else {
            name = "Chilled 2";
            head = 1021; body = 1022; leg = 1023;
            hp = 300000000L; dmg = 50000;
        }
        long useHp = hp;
        if (resetHp || currentHp <= 0L || currentHp > hp) {
            currentHp = hp;
            currentX = spawnX;
        } else {
            useHp = currentHp;
        }
        fBName.set(boss, name);
        fBHead.setInt(boss, head);
        fBBody.setInt(boss, body);
        fBLeg.setInt(boss, leg);
        fBMaxHp.setLong(boss, hp);
        fBHpXf2c.setLong(boss, useHp);
        fBFlagXfxq.setBoolean(boss, true);
        fBFlagXe1a.setBoolean(boss, true);
        fBExpireX8mt.setLong(boss, Long.MAX_VALUE);
        fBDmg.setInt(boss, dmg);
        fBMapId.setInt(boss, 163);
        fBSpawnX.setInt(boss, spawnX);
    }

    private static void dropRewards(int form, int dx, int dy) {
        try {
            mDropItemPlain.invoke(null, Integer.valueOf(190), Integer.valueOf(32000),
                    Integer.valueOf(dx - 20), Integer.valueOf(dy));
            int costumeId = (form == 1) ? 985 : 986;
            int atkPct = (form == 1) ? 12 : 15;
            int[] optIds = {50, 106, 154, 93};
            int[] optParams = {atkPct, 0, 0, 7};
            mDropItemOpts.invoke(null, Integer.valueOf(costumeId), Integer.valueOf(1),
                    optIds, optParams, Integer.valueOf(dx + 20), Integer.valueOf(dy));
        } catch (Throwable ignored) {}
    }

    private ChilledBoss() {}
}
