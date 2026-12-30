package mod.boss;

import mod.XAccess;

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
        this.head = validPart(parts, XAccess.getBHead(boss), 0);
        this.body = validPart(parts, XAccess.getBBody(boss), -1);
        this.leg = validPart(parts, XAccess.getBLeg(boss), -1);
    }

    private static int validPart(Object[] parts, int id, int fallback) {
        if (id < 0) return fallback;
        if (parts == null) return id;
        if (id >= parts.length || parts[id] == null) return fallback;
        try {
            Object[] images = XAccess.getPartPi(parts[id]);
            return images != null && images.length > 0 && images[0] != null ? id : fallback;
        } catch (Throwable ignored) {
            return id;
        }
    }
}
