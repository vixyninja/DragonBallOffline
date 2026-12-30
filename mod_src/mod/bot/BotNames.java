package mod.bot;

import static mod.core.GameRefs.*;

import java.util.HashMap;
import mod.BotNameGen;
import mod.core.ModLog;
import x.xfi1;

public final class BotNames {
    private static final HashMap<Integer, String> names = new HashMap<Integer, String>();
    private static int ticks = 0;
    private static int logged = 0;

    public static void sync() {
        ticks++;
        if (ticks % 10 != 0) return;
        try {
            Object[] bots = (Object[]) fBotArr.get(null);
            int count = fBotCount.getInt(null);
            if (bots != null && count > 0) {
                int lim = Math.min(count, bots.length);
                for (int i = 0; i < lim; i++) {
                    Object b = bots[i];
                    if (b == null) continue;
                    int id = fBotId.getInt(b);
                    String cur = (String) fBotName.get(b);
                    Integer key = Integer.valueOf(id);
                    String target = names.get(key);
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
                        fBotName.set(b, target);
                        if (logged < 15) {
                            logged++;
                            ModLog.log("BotName: " + cur + " -> " + target + " (id=" + id + ")");
                        }
                    }
                }
            }
            if (!names.isEmpty()) {
                xfi1 chars = (xfi1) fMapChars.get(null);
                if (chars != null) {
                    int n = chars.size();
                    for (int i = 0; i < n; i++) {
                        Object c = chars.elementAt(i);
                        if (c == null) continue;
                        int cid = fCharId.getInt(c);
                        String target = names.get(Integer.valueOf(cid));
                        if (target == null) continue;
                        String curName = (String) fCharName.get(c);
                        if (!target.equals(curName)) {
                            fCharName.set(c, target);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private BotNames() {}
}
