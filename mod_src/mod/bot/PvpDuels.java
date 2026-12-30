package mod.bot;

import java.util.Random;

public final class PvpDuels {
    private static final Random RNG = new Random();
    private static int pendingBotId = -1;
    private static int pendingMapId = -1;
    private static long acceptAt = 0L;

    public static void queue(int botId, int mapId, long now) {
        if (botId <= 0) return;
        if (pendingBotId == botId && pendingMapId == mapId && now < acceptAt) {
            return;
        }
        pendingBotId = botId;
        pendingMapId = mapId;
        acceptAt = now + 3000L + RNG.nextInt(4001);
    }

    public static void acceptNow(int botId, int mapId, long now) {
        if (botId <= 0) return;
        pendingBotId = botId;
        pendingMapId = mapId;
        acceptAt = now;
    }

    public static int pollReady(int currentMapId, long now) {
        if (pendingBotId <= 0) return -1;
        if (currentMapId != pendingMapId) {
            clear();
            return -1;
        }
        if (now < acceptAt) return -1;
        int id = pendingBotId;
        clear();
        return id;
    }

    public static void clear() {
        pendingBotId = -1;
        pendingMapId = -1;
        acceptAt = 0L;
    }

    private PvpDuels() {}
}
