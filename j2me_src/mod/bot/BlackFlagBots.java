package mod.bot;

import java.util.Random;

public final class BlackFlagBots {
    private static final int MAX_QUEUE = 24;
    private static final Random RNG = new Random();

    private static final int[] botIds = new int[MAX_QUEUE];
    private static final long[] readyTimes = new long[MAX_QUEUE];
    private static final boolean[] revives = new boolean[MAX_QUEUE];
    private static int queueMapId = -1;
    private static boolean lastReadyRevive = false;

    public static boolean rollFlag() {
        return RNG.nextInt(100) < 60;
    }

    public static void onDied(int botId, int mapId, long now) {
        if (botId <= 0) return;
        enterMap(mapId);
        int slot = findSlot(botId);
        if (botIds[slot] == botId) return;
        put(slot, botId, now + 3000L + RNG.nextInt(7001), RNG.nextInt(2) == 0);
    }

    public static void queueLeave(int botId, int mapId, long now) {
        if (botId <= 0) return;
        enterMap(mapId);
        put(findSlot(botId), botId, now + 2200L, false);
    }

    public static int pollReady(int currentMapId, long now) {
        enterMap(currentMapId);
        for (int i = 0; i < MAX_QUEUE; i++) {
            int id = botIds[i];
            if (id > 0 && now >= readyTimes[i]) {
                lastReadyRevive = revives[i];
                botIds[i] = 0;
                return id;
            }
        }
        return -1;
    }

    public static boolean isReadyToRevive() {
        return lastReadyRevive;
    }

    private static void enterMap(int mapId) {
        if (mapId == queueMapId) return;
        queueMapId = mapId;
        for (int i = 0; i < MAX_QUEUE; i++) {
            botIds[i] = 0;
        }
    }

    private static int findSlot(int botId) {
        int free = -1;
        for (int i = 0; i < MAX_QUEUE; i++) {
            if (botIds[i] == botId) return i;
            if (free < 0 && botIds[i] <= 0) free = i;
        }
        return Math.max(free, 0);
    }

    private static void put(int slot, int botId, long readyAt, boolean revive) {
        botIds[slot] = botId;
        readyTimes[slot] = readyAt;
        revives[slot] = revive;
    }

    private BlackFlagBots() {}
}
