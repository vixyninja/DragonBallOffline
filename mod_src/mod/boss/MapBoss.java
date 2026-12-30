package mod.boss;

import static mod.core.GameRefs.*;

import java.util.Random;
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
            if (fMapId.getInt(null) != mapId) {
                spawnedOnMap = false;
                seenAlive = false;
                return;
            }
            xfi1 chars = (xfi1) fMapChars.get(null);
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
        if (boss != null) return;
        mBossEnsureInit.invoke(null);
        Object[] bosses = (Object[]) fBossArr.get(null);
        int count = fBossCount.getInt(null);
        if (bosses == null || count >= bosses.length) return;
        Form first = forms[0];
        boss = ctorBoss.newInstance(-1, -1, templateId, 0, mapId, 2, first.name, first.head, first.body, first.leg, first.hp, first.damage, homeX);
        slot = count;
        fBSlot.setInt(boss, slot);
        configure(homeX, first.hp);
        bosses[count] = boss;
        fBossCount.setInt(null, count + 1);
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
        fBName.set(boss, current.name);
        fBHead.setInt(boss, current.head);
        fBBody.setInt(boss, current.body);
        fBLeg.setInt(boss, current.leg);
        fBMaxHp.setLong(boss, current.hp);
        fBHpXf2c.setLong(boss, hp);
        fBFlagXfxq.setBoolean(boss, true);
        fBFlagXe1a.setBoolean(boss, true);
        fBExpireX8mt.setLong(boss, Long.MAX_VALUE);
        fBDmg.setInt(boss, current.damage);
        fBMapId.setInt(boss, mapId);
        fBSpawnX.setInt(boss, x);
    }

    private void spawn(xfi1 chars) throws Exception {
        configure(currentX, Math.min(currentHp, forms[form].hp));
        mBossSpawnChar.invoke(null, boss);
        Object live = findLiveChar(chars);
        if (live != null && fCharHp.getLong(live) > currentHp) {
            fCharHp.setLong(live, currentHp);
        }
    }

    private Object findLiveChar(xfi1 chars) throws Exception {
        for (int i = 0; i < chars.size(); i++) {
            Object c = chars.elementAt(i);
            if (c != null && fCharId.getInt(c) == LIVE_CHAR_ID_BASE - slot) return c;
        }
        return null;
    }

    private static boolean isFighting(Object live) throws Exception {
        int status = fCharStatus.getInt(live);
        return fCharHp.getLong(live) > 0L && status != 5 && status != 14;
    }

    private void track(Object live, long now) throws Exception {
        seenAlive = true;
        currentHp = fCharHp.getLong(live);
        currentX = fCharX.getInt(live);
        fBHpXf2c.setLong(boss, currentHp);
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
            x = fCharX.getInt(live);
            y = fCharY.getInt(live);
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
        mBossSpawnChar.invoke(null, boss);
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
        fBHpXf2c.setLong(boss, 0L);
        fBFlagXfxq.setBoolean(boss, false);
        fBFlagXe1a.setBoolean(boss, false);
        fBExpireX8mt.setLong(boss, 0L);
    }

    private static void say(Object live, String quote) {
        try {
            mCharChat.invoke(live, quote);
        } catch (Throwable ignored) {}
    }
}
