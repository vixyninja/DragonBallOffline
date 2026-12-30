package mod.bot;

import java.util.Hashtable;
import mod.BotNameGen;
import mod.XAccess;
import mod.core.ModLog;
import x.xfi1;

public final class BotNames {
    private static final int MAX_NAMES = 512;
    private static final int MAX_LOGGED_RENAMES = 15;

    private static final Hashtable names = new Hashtable();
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
        Object[] bots = XAccess.getBotArr();
        if (bots == null) return;
        int count = Math.min(XAccess.getBotCount(), bots.length);
        for (int i = 0; i < count; i++) {
            Object bot = bots[i];
            if (bot == null) continue;
            int id = XAccess.getBotId(bot);
            String current = XAccess.getBotName(bot);
            String target = nameFor(id, current);
            if (target == null || target.equals(current)) continue;
            XAccess.setBotName(bot, target);
            if (loggedRenames < MAX_LOGGED_RENAMES) {
                loggedRenames++;
                ModLog.log("BotName: " + current + " -> " + target + " (id=" + id + ")");
            }
        }
    }

    private static String nameFor(int id, String current) {
        Integer key = new Integer(id);
        String name = (String) names.get(key);
        if (name != null) return name;
        if (names.size() >= MAX_NAMES) names.clear();
        name = BotNameGen.pickName(id, current);
        if (name != null) names.put(key, name);
        return name;
    }

    private static void renameChars() throws Exception {
        xfi1 chars = XAccess.getMapChars();
        if (chars == null) return;
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null) continue;
            String target = (String) names.get(new Integer(XAccess.getCharId(ch)));
            if (target != null && !target.equals(XAccess.getCharName(ch))) XAccess.setCharName(ch, target);
        }
    }

    private BotNames() {}
}
