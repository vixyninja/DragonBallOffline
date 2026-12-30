package mod.boss;

import static mod.core.GameRefs.*;

import java.util.ArrayList;
import java.util.HashMap;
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
    public static final HashMap<Integer, BossTarget> targets = new HashMap<Integer, BossTarget>();
    public static String lastBossTitle = WORLD_TITLE;
    public static int lastBossMiniIdx = -1;

    public static final x5j3 TELEPORT_LISTENER = new x5j3() {
        @Override
        public void x3u4(int id, Object p) {
            Dialogs.clearPanelPopup();
            teleport(id);
        }
    };

    public static void open(String title, int miniIdx) throws Exception {
        lastBossTitle = title;
        lastBossMiniIdx = miniIdx;
        try { mBossEnsureInit.invoke(null); } catch (Throwable ignored) {}
        Object panel = fPanel.get(null);
        if (panel == null) return;
        xfi1 topVec = (xfi1) fPanelTopVec.get(panel);
        if (topVec == null) return;
        topVec.removeAllElements();
        targets.clear();

        Object savePlayer = PlayerSave.getPlayer();
        Object[] arr = (Object[]) fBossArr.get(null);
        int count = fBossCount.getInt(null);
        Object[] parts = (Object[]) fParts.get(null);
        int maxPartLen = parts != null ? parts.length : 0;

        ArrayList<BossEntry> kept = new ArrayList<BossEntry>();
        HashMap<String, Integer> keyToPos = new HashMap<String, Integer>();

        if (arr != null) {
            int limit = Math.min(count, arr.length);
            for (int i = 0; i < limit; i++) {
                Object b = arr[i];
                if (b == null) continue;
                String name = (String) fBName.get(b);
                if (name == null || name.length() == 0) continue;
                String nameLower = name.toLowerCase().trim();

                int tplId = fBTplId.getInt(b);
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

                int rawMapId = fBMapId.getInt(b);
                BossState st = computeBossState(b, savePlayer);

                int head = fBHead.getInt(b);
                int body = fBBody.getInt(b);
                int leg = fBLeg.getInt(b);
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
                    kept.add(candidate);
                } else {
                    // Collapse form 2/3 and duplicate boss slots, preferring an alive form
                    String key = BossCatalog.groupKey(b, nameLower);
                    Integer existingPos = keyToPos.get(key);
                    if (existingPos == null) {
                        keyToPos.put(key, Integer.valueOf(kept.size()));
                        kept.add(candidate);
                    } else {
                        BossEntry cur = kept.get(existingPos.intValue());
                        boolean replace = false;
                        if (!cur.alive && candidate.alive) {
                            replace = true;
                        } else if (cur.alive == candidate.alive && candidate.alive && candidate.index > cur.index) {
                            // Prefer latest active form if both somehow report alive
                            replace = false;
                        }
                        if (replace) {
                            kept.set(existingPos.intValue(), candidate);
                        }
                    }
                }
            }
        }

        if (miniIdx == -1 && kept.size() > 1) {
            java.util.Collections.sort(kept, new java.util.Comparator<BossEntry>() {
                public int compare(BossEntry a, BossEntry c) {
                    int oa = BossCatalog.worldBossOrder(a.bossObj, a.name.toLowerCase());
                    int oc = BossCatalog.worldBossOrder(c.bossObj, c.name.toLowerCase());
                    if (oa != oc) return oa < oc ? -1 : 1;
                    return a.index < c.index ? -1 : (a.index > c.index ? 1 : 0);
                }
            });
        }

        int rank = 1;
        int logged = 0;

        for (int idx = 0; idx < kept.size(); idx++) {
            BossEntry e = kept.get(idx);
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

            Object row = cTopRow.getDeclaredConstructor().newInstance();
            fTopRank.setInt(row, rank++);
            fTopId.setInt(row, topId);
            fTopHead.setInt(row, e.head);
            fTopHeadIcon.setInt(row, -1);
            fTopBody.setShort(row, (short) e.body);
            fTopLeg.setShort(row, (short) e.leg);
            fTopName.set(row, e.name);
            fTopInfo.set(row, info);
            fTopInfo2.set(row, info2);

            targets.put(Integer.valueOf(topId), bt);
            topVec.addElement(row);
        }

        if (topVec.isEmpty()) {
            xab6.x3u4("Chưa có dữ liệu boss trong nhóm này");
            return;
        }

        fPanelTitle.set(panel, title);
        mPanelSetTop.invoke(panel, Byte.valueOf((byte) 0));
        mPanelShow.invoke(panel);
    }

    private static boolean isValidPart(Object[] parts, int id) {
        if (parts == null) return true;
        if (id < 0 || id >= parts.length) return false;
        Object part = parts[id];
        if (part == null) return false;
        try {
            Object[] pi = (Object[]) fPartPi.get(part);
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
            BossTarget bt = targets.get(Integer.valueOf(topId));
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
            Object panel = fPanel.get(null);
            if (panel != null) {
                mPanelHide.invoke(panel);
                fPanelIsShow.setBoolean(panel, false);
            }
            String mapName = MapTeleport.getMapName(targetMap);
            mTeleport.invoke(null, Integer.valueOf(targetMap), Integer.valueOf(targetX), Integer.valueOf(targetY));
            ModLog.log("TP to boss: " + bt.name + " map=" + targetMap + " (" + targetX + "," + targetY + ")");
            xab6.x3u4("Đang đến " + bt.name + " - " + mapName);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.teleportToBoss", t);
            xab6.x3u4("Lỗi dịch chuyển: " + t.getMessage());
        }
    }

    private static BossState computeBossState(Object b, Object savePlayer) throws Exception {
        int slot = fBSlot.getInt(b);
        int mapId = fBMapId.getInt(b);
        int currX = fBCurrX.getInt(b);
        int spawnX = fBSpawnX.getInt(b);
        int currY = fBCurrY.getInt(b);
        int tx = currX > 0 ? currX : (spawnX > 0 ? spawnX : 200);
        int ty = currY > 0 ? currY : 336;
        long maxHp = fBMaxHp.getLong(b);

        boolean canSpawn = false;
        if (mapId >= 0) {
            if (savePlayer != null) {
                try {
                    canSpawn = ((Boolean) mBossCanSpawn.invoke(null, b, savePlayer, Integer.valueOf(mapId))).booleanValue();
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
        if (getBool(fBFlagXfxq, b) && getLong(fBHpXf2c, b) > 0L) {
            hp = getLong(fBHpXf2c, b);
        } else if (getBool(fBFlagX1uf, b) && getLong(fBHpXku6, b) > 0L) {
            hp = getLong(fBHpXku6, b);
        } else if (getBool(fBFlagX1dy, b) && getLong(fBHpXuhh, b) > 0L) {
            hp = getLong(fBHpXuhh, b);
        } else if ((getBool(fBFlagXrzw, b) || getBool(fBFlagXku6, b)) && getLong(fBHpXv43, b) > 0L) {
            hp = getLong(fBHpXv43, b);
        } else if (getBool(fBFlagXuhh, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpXfi1, b);
        } else if (getBool(fBFlagX4j7, b) && getLong(fBHpXeul, b) > 0L) {
            hp = getLong(fBHpXeul, b);
        } else if (getBool(fBFlagX5x9, b) && getLong(fBHpX9oi, b) > 0L) {
            hp = getLong(fBHpX9oi, b);
        } else if (getBool(fBFlagXv43, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpX7p7, b);
        } else if ((getBool(fBFlagXh52, b) || getBool(fBFlagXma4, b)) && getLong(fBHpXwro, b) > 0L) {
            hp = getLong(fBHpXwro, b);
        } else if (getBool(fBFlagXss0, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBossBlackHp, null);
        } else if (getBool(fBFlagXpwz, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpX8g2, b);
        } else if (getBool(fBFlagXqdt, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpXi3g, b);
        } else if (getBool(fBFlagXm61, b) || getBool(fBFlagXfi1, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpXjjh, b);
        } else if (getBool(fBFlagXaqf, b) && getLong(fBHpX652, b) > 0L) {
            hp = getLong(fBHpX652, b);
        }

        boolean alive = mapId >= 0 && canSpawn && (!strictZeroIsDead || hp > 0L) && (hp > 0L);
        boolean hasLiveChar = false;
        if (slot >= 0) {
            try {
                Object live = mBossLiveChar.invoke(null, Integer.valueOf(slot));
                if (live != null) {
                    hasLiveChar = true;
                    long liveHp = fCharHp.getLong(live);
                    long liveMax = fCharMaxHp.getLong(live);
                    int liveStatus = fCharStatus.getInt(live);
                    boolean liveActive = fCharActive.getBoolean(live);
                    hp = liveHp;
                    if (liveMax > 0L) maxHp = liveMax;
                    if (liveHp <= 0L || liveStatus == 5 || liveStatus == 14 || !liveActive) {
                        alive = false;
                    } else if (canSpawn && mapId >= 0) {
                        alive = true;
                        int lx = fCharX.getInt(live);
                        int ly = fCharY.getInt(live);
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
