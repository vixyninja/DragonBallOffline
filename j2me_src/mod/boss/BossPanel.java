package mod.boss;

import java.util.Hashtable;
import java.util.Vector;
import mod.XAccess;
import mod.core.ModLog;
import mod.core.ModPrefs;
import mod.core.PlayerSave;
import mod.map.MapTeleport;
import mod.ui.Dialogs;
import x.x5j3;
import x.xab6;
import x.xfi1;

public final class BossPanel {
    public static final String WORLD_TITLE = "Boss";
    public static final String MINI_TITLE = "Mini Boss";
    public static final int ALL_MINI_BOSS = -2;

    public static final String[] MINI_BOSS_NAMES = {
        "Kuku",
        "Mập đầu đinh",
        "Rambo",
        "Ở dơ",
        "Ăn trộm",
        "Sói Héc Quyn",
        "Broly",
        "Virut",
        "Raiti",
        "Pi láp",
        "Mai",
        "Su"
    };
    private static final int ROW_ID_OFFSET = 100000;
    public static final Hashtable targets = new Hashtable();
    public static String lastBossTitle = WORLD_TITLE;
    public static int lastBossMiniIdx = -1;

    public static final x5j3 TELEPORT_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            Dialogs.clearPanelPopup();
            teleport(id);
        }
    };

    public static void open(String title, int miniIdx) throws Exception {
        lastBossTitle = title;
        lastBossMiniIdx = miniIdx;
        try { XAccess.callBossEnsureInit(); } catch (Throwable ignored) {}
        Object panel = XAccess.getPanel();
        if (panel == null) return;
        xfi1 topVec = (xfi1) XAccess.getPanelTopVec(panel);
        if (topVec == null) return;
        topVec.removeAllElements();
        targets.clear();

        Object savePlayer = PlayerSave.getPlayer();
        Object[] arr = (Object[]) XAccess.getBossArr();
        int count = XAccess.getBossCount();
        Object[] parts = (Object[]) XAccess.getParts();
        int maxPartLen = parts != null ? parts.length : 0;

        Vector kept = new Vector();
        Hashtable keyToPos = new Hashtable();

        if (arr != null) {
            int limit = Math.min(count, arr.length);
            for (int i = 0; i < limit; i++) {
                Object b = arr[i];
                if (b == null) continue;
                String name = (String) XAccess.getBName(b);
                if (name == null || name.length() == 0) continue;
                String nameLower = name.toLowerCase().trim();

                int tplId = XAccess.getBTplId(b);
                if (miniIdx >= 0) {
                    if (!BossCatalog.matchesMiniBoss(nameLower, miniIdx)) continue;
                    if (nameLower.indexOf("[test]") >= 0 || nameLower.indexOf("(test)") >= 0) continue;
                } else if (miniIdx == ALL_MINI_BOSS) {
                    if (!BossCatalog.isMiniBoss(nameLower)) continue;
                    if (nameLower.indexOf("[test]") >= 0 || nameLower.indexOf("(test)") >= 0) continue;
                    // Hide normal Broly, keep Super Broly
                    if (nameLower.indexOf("broly") >= 0 && nameLower.indexOf("super broly") < 0) continue;
                } else {
                    if (BossCatalog.isMiniBoss(nameLower) || BossCatalog.isExcludedWorldBoss(nameLower, tplId)) continue;
                }

                int rawMapId = XAccess.getBMapId(b);
                BossState st = computeBossState(b, savePlayer);

                int head = XAccess.getBHead(b);
                int body = XAccess.getBBody(b);
                int leg = XAccess.getBLeg(b);
                if (head < 0 || (maxPartLen > 0 && head >= maxPartLen) || !isValidPart(parts, head)) {
                    head = 0;
                }
                if (body < 0 || (maxPartLen > 0 && body >= maxPartLen) || !isValidPart(parts, body)) {
                    body = -1;
                }
                if (leg < 0 || (maxPartLen > 0 && leg >= maxPartLen) || !isValidPart(parts, leg)) {
                    leg = -1;
                }

                String dispName = (miniIdx == -1) ? BossCatalog.displayName(b, name, nameLower) : name;
                BossEntry candidate = new BossEntry(b, i, st.slot, dispName, st.mapId, rawMapId, st.x, st.y,
                        st.hp, st.maxHp, st.alive, st.canSpawn, st.hasLiveChar, head, body, leg);

                if (miniIdx != -1) {
                    kept.addElement(candidate);
                } else {
                    // Collapse form 2/3 and duplicate boss slots, preferring an alive form
                    String key = BossCatalog.groupKey(b, nameLower);
                    Integer existingPos = (Integer) keyToPos.get(key);
                    if (existingPos == null) {
                        keyToPos.put(key, new Integer(kept.size()));
                        kept.addElement(candidate);
                    } else {
                        BossEntry cur = (BossEntry) kept.elementAt(existingPos.intValue());
                        boolean replace = false;
                        if (!cur.alive && candidate.alive) {
                            replace = true;
                        } else if (cur.alive == candidate.alive && candidate.alive && candidate.index > cur.index) {
                            // Prefer latest active form if both somehow report alive
                            replace = false;
                        }
                        if (replace) {
                            kept.setElementAt(candidate, existingPos.intValue());
                        }
                    }
                }
            }
        }

        if (miniIdx == -1 && kept.size() > 1) {
            int kn = kept.size();
            for (int i = 0; i < kn - 1; i++) {
                for (int j = i + 1; j < kn; j++) {
                    BossEntry a = (BossEntry) kept.elementAt(i);
                    BossEntry c = (BossEntry) kept.elementAt(j);
                    int oa = BossCatalog.worldBossOrder(a.bossObj, a.name.toLowerCase());
                    int oc = BossCatalog.worldBossOrder(c.bossObj, c.name.toLowerCase());
                    boolean swap = (oa != oc) ? (oc < oa) : (c.index < a.index);
                    if (swap) {
                        kept.setElementAt(c, i);
                        kept.setElementAt(a, j);
                    }
                }
            }
        }

        int rank = 1;
        int logged = 0;

        for (int idx = 0; idx < kept.size(); idx++) {
            BossEntry e = (BossEntry) kept.elementAt(idx);
            if (logged < 16) {
                ModLog.log("Boss row: " + e.name + " slot=" + e.slot
                        + " alive=" + e.alive + " canSpawn=" + e.canSpawn
                        + " liveChar=" + e.hasLiveChar
                        + " map=" + e.mapId + " rawMap=" + e.rawMapId
                        + " hp=" + e.hp + "/" + e.maxHp);
                logged++;
            }

            // REST means DIE per user spec; exact parity with src-25-06 BossManager ("=))" when not spawned)
            String mapStr = e.alive ? MapTeleport.getMapName(e.mapId) : "=))";
            String info = e.alive ? mapStr : "DIE";
            String info2 = e.alive
                    ? ("Còn sống - HP: " + formatHp(e.hp) + " / " + formatHp(e.maxHp))
                    : "=))";

            int topId = ROW_ID_OFFSET + e.index;
            BossTarget bt = new BossTarget(e.bossObj, e.name, mapStr, e.mapId, e.tx, e.ty, e.hp, e.maxHp, e.alive);

            Object row = XAccess.newXorn();
            XAccess.setTopRank(row, rank++);
            XAccess.setTopId(row, topId);
            XAccess.setTopHead(row, e.head);
            XAccess.setTopHeadIcon(row, -1);
            XAccess.setTopBody(row, (short) e.body);
            XAccess.setTopLeg(row, (short) e.leg);
            XAccess.setTopName(row, e.name);
            XAccess.setTopInfo(row, info);
            XAccess.setTopInfo2(row, info2);

            targets.put(new Integer(topId), bt);
            topVec.addElement(row);
        }

        if (topVec.isEmpty()) {
            xab6.x3u4("Chưa có dữ liệu boss trong nhóm này");
            return;
        }

        XAccess.setPanelTitle(panel, title);
        XAccess.callPanelSetTop(panel, (byte) 0);
        XAccess.callPanelShow(panel);
    }

    private static boolean isValidPart(Object[] parts, int id) {
        if (parts == null) return true;
        if (id < 0 || id >= parts.length) return false;
        Object part = parts[id];
        if (part == null) return false;
        try {
            Object[] pi = (Object[]) XAccess.getPartPi(part);
            return pi != null && pi.length > 0 && pi[0] != null;
        } catch (Throwable ignored) {}
        return true;
    }

    private static String formatHp(long hp) {
        if (hp >= 1000000000L) return (hp / 1000000000L) + "B";
        if (hp >= 1000000L) return (hp / 1000000L) + "M";
        if (hp >= 1000L) return (hp / 1000L) + "K";
        return String.valueOf(hp);
    }

    private static void teleport(int topId) {
        try {
            if (!ModPrefs.isCheatUnlocked()) {
                xab6.x3u4("Hãy tự di chuyển đến đấy!");
                return;
            }
            BossTarget bt = (BossTarget) targets.get(new Integer(topId));
            if (bt == null) return;
            // Re-check live state right before teleporting (prevents jumping to a boss that just died or was never spawned)
            int targetMap = bt.mapId;
            int targetX = bt.x;
            int targetY = bt.y;
            boolean isAlive = bt.alive;
            if (bt.bossObj != null) {
                BossState live = computeBossState(bt.bossObj, PlayerSave.getPlayer());
                isAlive = live.alive;
                targetMap = live.mapId;
                targetX = live.x;
                targetY = live.y;
            }
            if (!isAlive || targetMap < 0) {
                xab6.x3u4(bt.name + " đã DIE / chưa xuất hiện!");
                ModLog.log("Blocked TP to dead/unspawned boss: " + bt.name + " map=" + targetMap);
                return;
            }
            Object panel = XAccess.getPanel();
            if (panel != null) {
                XAccess.callPanelHide(panel);
                XAccess.setPanelIsShow(panel, false);
            }
            String mapName = MapTeleport.getMapName(targetMap);
            XAccess.callTeleport(targetMap, targetX, targetY);
            ModLog.log("TP to boss: " + bt.name + " map=" + targetMap + " (" + targetX + "," + targetY + ")");
            xab6.x3u4("Đang đến " + bt.name + " - " + mapName);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.teleportToBoss", t);
            xab6.x3u4("Lỗi dịch chuyển: " + t.getMessage());
        }
    }

    private static BossState computeBossState(Object b, Object savePlayer) throws Exception {
        int slot = XAccess.getBSlot(b);
        int mapId = XAccess.getBMapId(b);
        int currX = XAccess.getBCurrX(b);
        int spawnX = XAccess.getBSpawnX(b);
        int currY = XAccess.getBCurrY(b);
        int tx = currX > 0 ? currX : (spawnX > 0 ? spawnX : 200);
        int ty = currY > 0 ? currY : 336;
        long maxHp = XAccess.getBMaxHp(b);

        boolean canSpawn = false;
        if (mapId >= 0) {
            if (savePlayer != null) {
                try {
                    canSpawn = XAccess.callBossCanSpawn(b, savePlayer, mapId);
                } catch (Throwable t) {
                    ModLog.logError("AdminMenu.canSpawn", t);
                }
            } else {
                canSpawn = true;
            }
        }

        // Exact per-family HP mapping from xm4j.java:31441-31469
        long hp = maxHp;
        boolean strictZeroIsDead = false;
        if (XAccess.getBFlagXfxq(b) && XAccess.getBHpXf2c(b) > 0L) {
            hp = XAccess.getBHpXf2c(b);
        } else if (XAccess.getBFlagX1uf(b) && XAccess.getBHpXku6(b) > 0L) {
            hp = XAccess.getBHpXku6(b);
        } else if (XAccess.getBFlagX1dy(b) && XAccess.getBHpXuhh(b) > 0L) {
            hp = XAccess.getBHpXuhh(b);
        } else if ((XAccess.getBFlagXrzw(b) || XAccess.getBFlagXku6(b)) && XAccess.getBHpXv43(b) > 0L) {
            hp = XAccess.getBHpXv43(b);
        } else if (XAccess.getBFlagXuhh(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpXfi1(b);
        } else if (XAccess.getBFlagX4j7(b) && XAccess.getBHpXeul(b) > 0L) {
            hp = XAccess.getBHpXeul(b);
        } else if (XAccess.getBFlagX5x9(b) && XAccess.getBHpX9oi(b) > 0L) {
            hp = XAccess.getBHpX9oi(b);
        } else if (XAccess.getBFlagXv43(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpX7p7(b);
        } else if ((XAccess.getBFlagXh52(b) || XAccess.getBFlagXma4(b)) && XAccess.getBHpXwro(b) > 0L) {
            hp = XAccess.getBHpXwro(b);
        } else if (XAccess.getBFlagXss0(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBossBlackHp();
        } else if (XAccess.getBFlagXpwz(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpX8g2(b);
        } else if (XAccess.getBFlagXqdt(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpXi3g(b);
        } else if (XAccess.getBFlagXm61(b) || XAccess.getBFlagXfi1(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpXjjh(b);
        } else if (XAccess.getBFlagXaqf(b) && XAccess.getBHpX652(b) > 0L) {
            hp = XAccess.getBHpX652(b);
        }

        boolean alive = mapId >= 0 && canSpawn && (!strictZeroIsDead || hp > 0L) && (hp > 0L);
        boolean hasLiveChar = false;
        if (slot >= 0) {
            try {
                Object live = XAccess.callBossLiveChar(slot);
                if (live != null) {
                    hasLiveChar = true;
                    long liveHp = XAccess.getCharHp(live);
                    long liveMax = XAccess.getCharMaxHp(live);
                    int liveStatus = XAccess.getCharStatus(live);
                    boolean liveActive = XAccess.getCharActive(live);
                    hp = liveHp;
                    if (liveMax > 0L) maxHp = liveMax;
                    if (liveHp <= 0L || liveStatus == 5 || liveStatus == 14 || !liveActive) {
                        alive = false;
                    } else if (canSpawn && mapId >= 0) {
                        alive = true;
                        int lx = XAccess.getCharX(live);
                        int ly = XAccess.getCharY(live);
                        if (lx > 0) tx = lx;
                        if (ly > 0) ty = ly;
                    }
                }
            } catch (Throwable ignored) {}
        }

        return new BossState(slot, alive ? mapId : -1, tx, ty, hp, maxHp, alive, canSpawn, hasLiveChar);
    }

    private static final class BossState {
        final int slot;
        final int mapId;
        final int x;
        final int y;
        final long hp;
        final long maxHp;
        final boolean alive;
        final boolean canSpawn;
        final boolean hasLiveChar;

        BossState(int slot, int mapId, int x, int y, long hp, long maxHp, boolean alive, boolean canSpawn, boolean hasLiveChar) {
            this.slot = slot;
            this.mapId = mapId;
            this.x = x;
            this.y = y;
            this.hp = hp;
            this.maxHp = maxHp;
            this.alive = alive;
            this.canSpawn = canSpawn;
            this.hasLiveChar = hasLiveChar;
        }
    }

    public static final class BossTarget {
        final Object bossObj;
        public final String name;
        final String mapName;
        public final int mapId;
        final int x;
        final int y;
        final long hp;
        final long maxHp;
        final boolean alive;

        BossTarget(Object bossObj, String name, String mapName, int mapId, int x, int y, long hp, long maxHp, boolean alive) {
            this.bossObj = bossObj;
            this.name = name;
            this.mapName = mapName;
            this.mapId = mapId;
            this.x = x;
            this.y = y;
            this.hp = hp;
            this.maxHp = maxHp;
            this.alive = alive;
        }
    }

    private static final class BossEntry {
        final Object bossObj;
        final int index;
        final int slot;
        final String name;
        final int mapId;
        final int rawMapId;
        final int tx;
        final int ty;
        final long hp;
        final long maxHp;
        final boolean alive;
        final boolean canSpawn;
        final boolean hasLiveChar;
        final int head;
        final int body;
        final int leg;

        BossEntry(Object bossObj, int index, int slot, String name, int mapId, int rawMapId, int tx, int ty,
                  long hp, long maxHp, boolean alive, boolean canSpawn, boolean hasLiveChar,
                  int head, int body, int leg) {
            this.bossObj = bossObj;
            this.index = index;
            this.slot = slot;
            this.name = name;
            this.mapId = mapId;
            this.rawMapId = rawMapId;
            this.tx = tx;
            this.ty = ty;
            this.hp = hp;
            this.maxHp = maxHp;
            this.alive = alive;
            this.canSpawn = canSpawn;
            this.hasLiveChar = hasLiveChar;
            this.head = head;
            this.body = body;
            this.leg = leg;
        }
    }

    private BossPanel() {}
}
