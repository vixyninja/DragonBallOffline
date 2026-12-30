package mod.boss;

import java.util.Random;
import mod.XAccess;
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
            int mapId = XAccess.getMapIdStatic();
            if (mapId != 163) {
                spawnedOnMap = false;
                seenAlive = false;
                return;
            }
            xfi1 chars = XAccess.getMapChars();
            if (chars == null) return;
            int targetCid = -20000 - slot;
            Object live = null;
            for (int i = 0; i < chars.size(); i++) {
                Object c = chars.elementAt(i);
                if (c != null && XAccess.getCharId(c) == targetCid) {
                    live = c;
                    break;
                }
            }
            if (!spawnedOnMap) {
                if (live == null) {
                    configureForm(form, currentX, false);
                    XAccess.callBossSpawnChar(boss);
                    if (currentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && XAccess.getCharId(c) == targetCid) {
                                if (XAccess.getCharHp(c) > currentHp) {
                                    XAccess.setCharHp(c, currentHp);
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
                long hp = XAccess.getCharHp(live);
                int st = XAccess.getCharStatus(live);
                if (hp > 0L && st != 5 && st != 14) {
                    seenAlive = true;
                    currentHp = hp;
                    currentX = XAccess.getCharX(live);
                    XAccess.setBHpXf2c(boss, hp);
                    if (pendingTransformChat) {
                        pendingTransformChat = false;
                        try { XAccess.callCharChat(live, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
                        nextChatAt = now + 5000L;
                    } else if (now >= nextChatAt) {
                        String q = CHAT[RNG.nextInt(CHAT.length)];
                        try { XAccess.callCharChat(live, q); } catch (Throwable ignored) {}
                        nextChatAt = now + 4500L + RNG.nextInt(3000);
                    }
                    return;
                }
            }
            if (!seenAlive) {
                if (live == null) {
                    configureForm(form, currentX, false);
                    XAccess.callBossSpawnChar(boss);
                    if (currentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && XAccess.getCharId(c) == targetCid) {
                                if (XAccess.getCharHp(c) > currentHp) {
                                    XAccess.setCharHp(c, currentHp);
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
                dx = XAccess.getCharX(live);
                dy = XAccess.getCharY(live);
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
                XAccess.callBossSpawnChar(boss);
                for (int i = 0; i < chars.size(); i++) {
                    Object c = chars.elementAt(i);
                    if (c != null && XAccess.getCharId(c) == targetCid) {
                        try { XAccess.callCharChat(c, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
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
                XAccess.setBHpXf2c(boss, 0L);
                XAccess.setBFlagXfxq(boss, false);
                XAccess.setBFlagXe1a(boss, false);
                XAccess.setBExpireX8mt(boss, 0L);
            }
        } catch (Throwable ignored) {}
    }

    private static void ensureRegistered() throws Exception {
        if (boss != null) return;
        XAccess.callBossEnsureInit();
        Object[] arr = (Object[]) XAccess.getBossArr();
        int cnt = XAccess.getBossCount();
        if (arr == null || cnt >= arr.length) return;
        boss = XAccess.newXzs3(
                -1, -1, -926, 0,
                163, 2, "Chilled",
                1024, 1025, 1026,
                150000000L, 35000, 804);
        slot = cnt;
        XAccess.setBSlot(boss, slot);
        configureForm(1, 804, true);
        arr[cnt] = boss;
        XAccess.setBossCount(cnt + 1);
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
        XAccess.setBName(boss, name);
        XAccess.setBHead(boss, head);
        XAccess.setBBody(boss, body);
        XAccess.setBLeg(boss, leg);
        XAccess.setBMaxHp(boss, hp);
        XAccess.setBHpXf2c(boss, useHp);
        XAccess.setBFlagXfxq(boss, true);
        XAccess.setBFlagXe1a(boss, true);
        XAccess.setBExpireX8mt(boss, Long.MAX_VALUE);
        XAccess.setBDmg(boss, dmg);
        XAccess.setBMapId(boss, 163);
        XAccess.setBSpawnX(boss, spawnX);
    }

    private static void dropRewards(int form, int dx, int dy) {
        try {
            XAccess.callDropItemPlain(190, 32000,
                    dx - 20, dy);
            int costumeId = (form == 1) ? 985 : 986;
            int atkPct = (form == 1) ? 12 : 15;
            int[] optIds = {50, 106, 154, 93};
            int[] optParams = {atkPct, 0, 0, 7};
            XAccess.callDropItemOpts(costumeId, 1,
                    optIds, optParams, dx + 20, dy);
        } catch (Throwable ignored) {}
    }

    private ChilledBoss() {}
}
