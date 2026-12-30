package mod.bot;

import java.util.Hashtable;
import mod.BotNameGen;
import mod.XAccess;
import mod.core.ModLog;
import x.xfi1;

public final class BotNames {
    private static final Hashtable names = new Hashtable();
    private static int ticks = 0;
    private static int logged = 0;

    public static void sync() {
        ticks++;
        if (ticks % 10 != 0) return;
        try {
            Object[] bots = (Object[]) XAccess.getBotArr();
            int count = XAccess.getBotCount();
            if (bots != null && count > 0) {
                int lim = Math.min(count, bots.length);
                for (int i = 0; i < lim; i++) {
                    Object b = bots[i];
                    if (b == null) continue;
                    int id = XAccess.getBotId(b);
                    String cur = (String) XAccess.getBotName(b);
                    Integer key = new Integer(id);
                    String target = (String) names.get(key);
                    if (target == null) {
                        if (names.size() >= 512) {
                            names.clear();
                        }
                        target = BotNameGen.pickName(id, cur);
                        if (target != null) {
                            names.put(key, target);
                        }
                    }
                    if (target != null && !target.equals(cur)) {
                        XAccess.setBotName(b, target);
                        if (logged < 15) {
                            logged++;
                            ModLog.log("BotName: " + cur + " -> " + target + " (id=" + id + ")");
                        }
                    }
                }
            }
            if (!names.isEmpty()) {
                xfi1 chars = XAccess.getMapChars();
                if (chars != null) {
                    int n = chars.size();
                    for (int i = 0; i < n; i++) {
                        Object c = chars.elementAt(i);
                        if (c == null) continue;
                        int cid = XAccess.getCharId(c);
                        String target = (String) names.get(new Integer(cid));
                        if (target == null) continue;
                        String curName = (String) XAccess.getCharName(c);
                        if (!target.equals(curName)) {
                            XAccess.setCharName(c, target);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private BotNames() {}
}
