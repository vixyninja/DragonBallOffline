package mod.bot;

import java.util.Random;

public final class BlackFlagBots {
    private static final Random RNG = new Random();
    private static final int MAX_QUEUE = 24;
    private static final int[] botIds = new int[MAX_QUEUE];
    private static final int[] mapIds = new int[MAX_QUEUE];
    private static final long[] readyTimes = new long[MAX_QUEUE];
    private static final boolean[] revives = new boolean[MAX_QUEUE];
    private static int lastMapId = -1;
    private static boolean lastReadyRevive = false;

    public static boolean rollFlag() {
        return RNG.nextInt(100) < 60;
    }

    public static void onDied(int botId, int mapId, long now) {
        if (botId <= 0) return;
        if (mapId != lastMapId) {
            for (int i = 0; i < MAX_QUEUE; i++) {
                botIds[i] = 0;
                mapIds[i] = -1;
                readyTimes[i] = 0L;
                revives[i] = false;
            }
            lastMapId = mapId;
        }
        int free = -1;
        for (int i = 0; i < MAX_QUEUE; i++) {
            if (botIds[i] == botId) {
                return;
            }
            if (free < 0 && botIds[i] <= 0) {
                free = i;
            }
        }
        if (free < 0) free = 0;
        botIds[free] = botId;
        mapIds[free] = mapId;
        readyTimes[free] = now + 3000L + RNG.nextInt(7001);
        revives[free] = ((RNG.nextInt() & 1) == 0);
    }

    public static void queueLeave(int botId, int mapId, long now) {
        if (botId <= 0) return;
        if (mapId != lastMapId) {
            for (int i = 0; i < MAX_QUEUE; i++) {
                botIds[i] = 0;
                mapIds[i] = -1;
                readyTimes[i] = 0L;
                revives[i] = false;
            }
            lastMapId = mapId;
        }
        int free = -1;
        for (int i = 0; i < MAX_QUEUE; i++) {
            if (botIds[i] == botId) {
                readyTimes[i] = now + 2200L;
                revives[i] = false;
                return;
            }
            if (free < 0 && botIds[i] <= 0) {
                free = i;
            }
        }
        if (free < 0) free = 0;
        botIds[free] = botId;
        mapIds[free] = mapId;
        readyTimes[free] = now + 2200L;
        revives[free] = false;
    }

    public static int pollReady(int currentMapId, long now) {
        if (currentMapId != lastMapId) {
            for (int i = 0; i < MAX_QUEUE; i++) {
                botIds[i] = 0;
                mapIds[i] = -1;
                readyTimes[i] = 0L;
                revives[i] = false;
            }
            lastMapId = currentMapId;
            return -1;
        }
        for (int i = 0; i < MAX_QUEUE; i++) {
            int id = botIds[i];
            if (id <= 0) continue;
            if (mapIds[i] != currentMapId) {
                botIds[i] = 0;
                continue;
            }
            if (now >= readyTimes[i]) {
                lastReadyRevive = revives[i];
                botIds[i] = 0;
                mapIds[i] = -1;
                readyTimes[i] = 0L;
                return id;
            }
        }
        return -1;
    }

    public static boolean isReadyToRevive() {
        return lastReadyRevive;
    }

    private BlackFlagBots() {}
}
