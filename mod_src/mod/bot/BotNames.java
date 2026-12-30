package mod.bot;

import static mod.core.GameRefs.*;

import java.util.HashMap;
import mod.BotNameGen;
import mod.core.ModLog;
import x.xfi1;

public final class BotNames {
    private static final int MAX_NAMES = 512;
    private static final int MAX_LOGGED_RENAMES = 15;

    private static final HashMap<Integer, String> names = new HashMap<Integer, String>();
    private static int ticks = 0;
    private static int loggedRenames = 0;

    public static void sync() {
        ticks++;
        if (ticks % 10 != 0) return;
        try {
            renameBots();
            if (!names.isEmpty()) renameChars();
        } catch (Throwable ignored) {}
    }

    private static void renameBots() throws Exception {
        Object[] bots = (Object[]) fBotArr.get(null);
        if (bots == null) return;
        int count = Math.min(fBotCount.getInt(null), bots.length);
        for (int i = 0; i < count; i++) {
            Object bot = bots[i];
            if (bot == null) continue;
            int id = fBotId.getInt(bot);
            String current = (String) fBotName.get(bot);
            String target = nameFor(id, current);
            if (target == null || target.equals(current)) continue;
            fBotName.set(bot, target);
            if (loggedRenames < MAX_LOGGED_RENAMES) {
                loggedRenames++;
                ModLog.log("BotName: " + current + " -> " + target + " (id=" + id + ")");
            }
        }
    }

    private static String nameFor(int id, String current) {
        String name = names.get(id);
        if (name != null) return name;
        if (names.size() >= MAX_NAMES) names.clear();
        name = BotNameGen.pickName(id, current);
        if (name != null) names.put(id, name);
        return name;
    }

    private static void renameChars() throws Exception {
        xfi1 chars = (xfi1) fMapChars.get(null);
        if (chars == null) return;
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null) continue;
            String target = names.get(fCharId.getInt(ch));
            if (target != null && !target.equals((String) fCharName.get(ch))) fCharName.set(ch, target);
        }
    }

    private BotNames() {}
}
