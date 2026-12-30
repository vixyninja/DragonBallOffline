package mod.boss;

import java.util.Random;
import mod.XAccess;
import mod.core.GameClock;
import x.xfi1;

abstract class MapBoss {
    static final Random RNG = new Random();

    private static final int LIVE_CHAR_ID_BASE = -20000;
    private static final long RESPAWN_MS = 600000L;

    static final class Form {
        final String name;
        final int head;
        final int body;
        final int leg;
        final long hp;
        final int damage;
        final String[] quotes;

        Form(String name, int head, int body, int leg, long hp, int damage, String[] quotes) {
            this.name = name;
            this.head = head;
            this.body = body;
            this.leg = leg;
            this.hp = hp;
            this.damage = damage;
            this.quotes = quotes;
        }
    }

    private final int templateId;
    private final int mapId;
    private final int homeX;
    private final int groundY;
    private final String transformQuote;
    private final Form[] forms;

    volatile boolean alive = true;
    private int form = 0;
    private int slot = -1;
    private Object boss;
    private boolean spawnedOnMap = false;
    private boolean seenAlive = false;
    private boolean pendingTransformQuote = false;
    private long respawnAt = 0L;
    private long nextChatAt = 0L;
    private long currentHp = 0L;
    private int currentX;
    private int ticks = 0;

    MapBoss(int templateId, int mapId, int homeX, int groundY, String transformQuote, Form[] forms) {
        this.templateId = templateId;
        this.mapId = mapId;
        this.homeX = homeX;
        this.groundY = groundY;
        this.transformQuote = transformQuote;
        this.forms = forms;
        this.currentX = homeX;
    }

    abstract void dropRewards(int formIndex, int x, int y);

    final void tick() {
        ticks++;
        if (ticks % 10 != 0) return;
        try {
            register();
            if (boss == null) return;
            long now = GameClock.now();
            if (!alive) {
                if (respawnAt > 0L && now >= respawnAt) respawn();
                return;
            }
            if (XAccess.getMapIdStatic() != mapId) {
                spawnedOnMap = false;
                seenAlive = false;
                return;
            }
            xfi1 chars = XAccess.getMapChars();
            if (chars == null) return;
            Object live = findLiveChar(chars);
            if (!spawnedOnMap) {
                if (live == null) spawn(chars);
                spawnedOnMap = true;
                seenAlive = false;
            } else if (live != null && isFighting(live)) {
                track(live, now);
            } else if (!seenAlive) {
                if (live == null) spawn(chars);
            } else {
                die(chars, live, now);
            }
        } catch (Throwable ignored) {}
    }

    private void register() throws Exception {
        Object[] bosses = XAccess.getBossArr();
        if (boss != null && bosses[slot] == boss) return;
        XAccess.callBossEnsureInit();
        int count = XAccess.getBossCount();
        if (count >= bosses.length) return;
        slot = count;
        if (boss == null) {
            Form first = forms[0];
            boss = XAccess.newXzs3(-1, -1, templateId, 0, mapId, 2, first.name,
                    first.head, first.body, first.leg, first.hp, first.damage, homeX);
            configure(homeX, first.hp);
        }
        XAccess.setBSlot(boss, slot);
        spawnedOnMap = false;
        seenAlive = false;
        bosses[count] = boss;
        XAccess.setBossCount(count + 1);
    }

    private void respawn() throws Exception {
        form = 0;
        alive = true;
        spawnedOnMap = false;
        pendingTransformQuote = false;
        respawnAt = 0L;
        configure(homeX, forms[0].hp);
    }

    private void configure(int x, long hp) throws Exception {
        Form current = forms[form];
        currentX = x;
        currentHp = hp;
        XAccess.setBName(boss, current.name);
        XAccess.setBHead(boss, current.head);
        XAccess.setBBody(boss, current.body);
        XAccess.setBLeg(boss, current.leg);
        XAccess.setBMaxHp(boss, current.hp);
        XAccess.setBHpXf2c(boss, hp);
        XAccess.setBFlagXfxq(boss, true);
        XAccess.setBFlagXe1a(boss, true);
        XAccess.setBExpireX8mt(boss, Long.MAX_VALUE);
        XAccess.setBDmg(boss, current.damage);
        XAccess.setBMapId(boss, mapId);
        XAccess.setBSpawnX(boss, x);
    }

    private void spawn(xfi1 chars) throws Exception {
        configure(currentX, Math.min(currentHp, forms[form].hp));
        XAccess.callBossSpawnChar(boss);
        Object live = findLiveChar(chars);
        if (live != null && XAccess.getCharHp(live) > currentHp) {
            XAccess.setCharHp(live, currentHp);
        }
    }

    private Object findLiveChar(xfi1 chars) throws Exception {
        for (int i = 0; i < chars.size(); i++) {
            Object c = chars.elementAt(i);
            if (c != null && XAccess.getCharId(c) == LIVE_CHAR_ID_BASE - slot) return c;
        }
        return null;
    }

    private static boolean isFighting(Object live) throws Exception {
        int status = XAccess.getCharStatus(live);
        return XAccess.getCharHp(live) > 0L && status != 5 && status != 14;
    }

    private void track(Object live, long now) throws Exception {
        seenAlive = true;
        currentHp = XAccess.getCharHp(live);
        currentX = XAccess.getCharX(live);
        XAccess.setBHpXf2c(boss, currentHp);
        if (pendingTransformQuote) {
            pendingTransformQuote = false;
            nextChatAt = now + 5000L;
            say(live, transformQuote);
        } else if (now >= nextChatAt) {
            String[] quotes = forms[form].quotes;
            say(live, quotes[RNG.nextInt(quotes.length)]);
            nextChatAt = now + 4500L + RNG.nextInt(3000);
        }
    }

    private void die(xfi1 chars, Object live, long now) throws Exception {
        int x = currentX;
        int y = groundY;
        if (live != null) {
            x = XAccess.getCharX(live);
            y = XAccess.getCharY(live);
            chars.removeElement(live);
        }
        dropRewards(form, x, y);
        seenAlive = false;
        if (form < forms.length - 1) {
            transform(chars, x, now);
        } else {
            retire(now);
        }
    }

    private void transform(xfi1 chars, int x, long now) throws Exception {
        form++;
        configure(x, forms[form].hp);
        XAccess.callBossSpawnChar(boss);
        if (transformQuote == null) {
            nextChatAt = 0L;
            return;
        }
        nextChatAt = now + 5000L;
        Object live = findLiveChar(chars);
        pendingTransformQuote = live == null;
        if (live != null) say(live, transformQuote);
    }

    private void retire(long now) throws Exception {
        alive = false;
        spawnedOnMap = false;
        pendingTransformQuote = false;
        form = 0;
        respawnAt = now + RESPAWN_MS;
        XAccess.setBHpXf2c(boss, 0L);
        XAccess.setBFlagXfxq(boss, false);
        XAccess.setBFlagXe1a(boss, false);
        XAccess.setBExpireX8mt(boss, 0L);
    }

    private static void say(Object live, String quote) {
        try {
            XAccess.callCharChat(live, quote);
        } catch (Throwable ignored) {}
    }
}
