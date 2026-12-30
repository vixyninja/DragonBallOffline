package mod.boss;

import static mod.core.GameRefs.*;

final class BossEntry {
    final Object boss;
    final int index;
    final String name;
    final BossState state;
    final int head;
    final int body;
    final int leg;

    BossEntry(Object boss, int index, String name, BossState state, Object[] parts) throws Exception {
        this.boss = boss;
        this.index = index;
        this.name = name;
        this.state = state;
        this.head = validPart(parts, fBHead.getInt(boss), 0);
        this.body = validPart(parts, fBBody.getInt(boss), -1);
        this.leg = validPart(parts, fBLeg.getInt(boss), -1);
    }

    private static int validPart(Object[] parts, int id, int fallback) {
        if (id < 0) return fallback;
        if (parts == null) return id;
        if (id >= parts.length || parts[id] == null) return fallback;
        try {
            Object[] images = (Object[]) fPartPi.get(parts[id]);
            return images != null && images.length > 0 && images[0] != null ? id : fallback;
        } catch (Throwable ignored) {
            return id;
        }
    }
}
