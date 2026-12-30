package mod.boss;

import java.util.Random;
import mod.XAccess;
import mod.core.GameClock;
import mod.core.ModLog;
import x.xfi1;

public final class BabyBoss {
    private static final Random RNG = new Random();
    private static final String[] CHAT_FORM_1 = {
        "Hôm nay sẽ là ngày đáng nhớ đây!",
        "Ta sẽ kí sinh vào người Vegeta để đạt dạng hoàn hảo!",
        "Đến lúc ta hấp thu ngươi rồi!",
        "Ngươi không thể thắng nổi ta! Từ bỏ đi!!",
        "Hê hê hê, ngươi sẽ trở thành một phần của ta thôi!"
    };

    private static final String[] CHAT_FORM_2 = {
        "Các ngươi nghĩ có thể chạy được sao!?",
        "Ta cũng ngạc nhiên với tốc độ của mình sau khi kí sinh Vegeta!",
        "Sức mạnh này đã tăng lên gấp bội!",
        "Đã đến lúc ta đạt đến trạng thái hoàn hảo!"
    };

    private static final String[] CHAT_FORM_3 = {
        "Baby đã đạt đến dạng hoàn hảo rồi!",
        "Ngươi có thể giúp ta làm nóng cơ thể lên không!?",
        "Thì ta đã bảo đây chỉ là làm nóng cơ thể mà!!",
        "Giờ ngươi chỉ là rác rưởi mà thôi!"
    };
    private static volatile boolean alive = true;
    private static int form = 1;
    private static int slot = -1;
    private static Object boss = null;
    private static boolean spawnedOnMap = false;
    private static long respawnAt = 0L;      // Lx/xzs3;.xe1a:Z    // Lx/xzs3;.x8mt:J
    private static boolean seenAlive = false;
    private static int ticks = 0;
    private static long nextChatAt = 0L;
    private static long currentHp = 0L;
    private static int currentX = 840;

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
                    respawnAt = 0L;
                    configureForm(1, 840, true);
                    ModLog.log("Boss Baby respawned in map 179");
                }
                return;
            }
            int mapId = XAccess.getMapIdStatic();
            if (mapId != 179) {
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
                    if (now >= nextChatAt) {
                        String[] quotes = (form == 1) ? CHAT_FORM_1 : (form == 2 ? CHAT_FORM_2 : CHAT_FORM_3);
                        String q = quotes[RNG.nextInt(quotes.length)];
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
            int dy = 336;
            if (live != null) {
                dx = XAccess.getCharX(live);
                dy = XAccess.getCharY(live);
                chars.removeElement(live);
            }
            dropRewards(dx, dy);

            if (form < 3) {
                form++;
                seenAlive = false;
                nextChatAt = 0L;
                configureForm(form, dx, true);
                XAccess.callBossSpawnChar(boss);
            } else {
                alive = false;
                spawnedOnMap = false;
                seenAlive = false;
                form = 1;
                currentHp = 0L;
                currentX = 840;
                respawnAt = now + 600000L;
                XAccess.setBHpXf2c(boss, 0L);
                XAccess.setBFlagXfxq(boss, false);
                XAccess.setBFlagXe1a(boss, false);
                XAccess.setBExpireX8mt(boss, 0L);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.syncBabyBoss", t);
        }
    }

    private static void ensureRegistered() throws Exception {
        if (boss != null) return;
        XAccess.callBossEnsureInit();
        Object[] arr = (Object[]) XAccess.getBossArr();
        int cnt = XAccess.getBossCount();
        if (arr == null || cnt >= arr.length) return;
        boss = XAccess.newXzs3(
                -1, -1, -925, 0,
                179, 2, "Baby",
                1715, 1716, 1717,
                200000000L, 50000, 840);
        slot = cnt;
        XAccess.setBSlot(boss, slot);
        configureForm(1, 840, true);
        arr[cnt] = boss;
        XAccess.setBossCount(cnt + 1);
        ModLog.log("Registered Boss Baby at slot=" + slot + " map=179");
    }

    private static void configureForm(int form, int spawnX, boolean resetHp) throws Exception {
        if (boss == null) return;
        String name;
        int head, body, leg, dmg;
        long hp;
        if (form == 1) {
            name = "Baby";
            head = 1715; body = 1716; leg = 1717;
            hp = 200000000L; dmg = 50000;
        } else if (form == 2) {
            name = "Super Baby";
            head = 1718; body = 1719; leg = 1720;
            hp = 300000000L; dmg = 62500;
        } else {
            name = "Baby Khỉ";
            head = 1721; body = 1722; leg = 1723;
            hp = 500000000L; dmg = 75000;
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
        XAccess.setBMapId(boss, 179);
        XAccess.setBSpawnX(boss, spawnX);
    }

    private static void dropRewards(int dx, int dy) {
        try {
            // Drop EXACTLY 1 item per death, NO Nhẫn thời không (992), FULL base options on gear & 1-day expiry on costumes:
            //   0..39  (40%): Đồ Thần Linh (native xm4j.x004, full options)
            //  40..70  (31%): Cải trang Baby (1785/1786/1788, 6 options incl. HSD 1 ngày)
            //  71..84  (14%): Đồ sao pha lê (230..280, native base options + sao pha lê 107)
            //  85..99  (15%): Ngọc rồng 2-7 sao (15..20), qty 1..3
            int roll = RNG.nextInt(100);
            if (roll < 40) {
                XAccess.callBossDropTL(dx, dy);
            } else if (roll < 71) {
                int[] costumes = {1785, 1786, 1788};
                int cid = costumes[RNG.nextInt(costumes.length)];
                int[] optIds = {50, 77, 103, 94, 5, 93};
                int[] optParams = {
                    20 + RNG.nextInt(11),
                    20 + RNG.nextInt(11),
                    20 + RNG.nextInt(11),
                    10 + RNG.nextInt(11),
                    10 + RNG.nextInt(11),
                    1
                };
                XAccess.callDropItemOpts(cid, 1,
                        optIds, optParams, dx, dy);
            } else if (roll < 85) {
                int[] group0 = {230, 231, 232, 234, 235, 236, 238, 239, 240, 242, 243, 244, 246, 247, 248, 250, 251, 252, 266, 267, 268, 270, 271, 272, 274, 275, 276};
                int[] group1 = {254, 255, 256, 258, 259, 260, 262, 263, 264, 278, 279, 280};
                int[] pool = (RNG.nextInt(100) < 70) ? group0 : group1;
                int itemId = pool[RNG.nextInt(pool.length)];
                int r = RNG.nextInt(100) + 1;
                int stars = (r <= 80) ? (1 + RNG.nextInt(3)) : (r <= 97 ? (4 + RNG.nextInt(2)) : 6);
                int[] optIds;
                int[] optParams;
                int[] baseIds = null;
                int[] baseParams = null;
                int baseCount = 0;
                try {
                    Object tplItem = XAccess.callShopItem(itemId);
                    if (tplItem != null) {
                        int cnt = XAccess.getItemOptCount(tplItem);
                        int[] ids = XAccess.getItemOptIds(tplItem);
                        int[] pars = XAccess.getItemOptParams(tplItem);
                        if (ids != null && pars != null && cnt > 0) {
                            baseCount = Math.min(cnt, 5);
                            baseIds = ids;
                            baseParams = pars;
                        }
                    }
                } catch (Throwable ignored) {}
                if (baseCount > 0) {
                    optIds = new int[baseCount + 1];
                    optParams = new int[baseCount + 1];
                    for (int i = 0; i < baseCount; i++) {
                        optIds[i] = baseIds[i];
                        optParams[i] = baseParams[i];
                    }
                    optIds[baseCount] = 107;
                    optParams[baseCount] = stars;
                } else {
                    optIds = new int[]{107};
                    optParams = new int[]{stars};
                }
                XAccess.callDropItemOpts(itemId, 1,
                        optIds, optParams, dx, dy);
            } else {
                int[] dDrops = {15, 16, 17, 18, 19, 20};
                int did = dDrops[RNG.nextInt(dDrops.length)];
                int dQty = 1 + RNG.nextInt(3);
                XAccess.callDropItemPlain(did, dQty,
                        dx, dy);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.dropBabyRewards", t);
        }
    }

    private BabyBoss() {}
}
