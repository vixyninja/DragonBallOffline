package mod.boss;

import static mod.core.GameRefs.*;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import mod.core.ModLog;
import mod.core.ModPrefs;
import mod.core.PlayerSave;
import mod.map.MapTeleport;
import mod.ui.Dialogs;
import x.x5j3;
import x.xab6;
import x.xav5;
import x.xfi1;

public final class BossPanel {
    private static final String WORLD_TITLE = "Boss";
    private static final String MINI_TITLE = "Mini Boss";
    private static final int ROW_ID_OFFSET = 100000;
    private static final int CHALLENGE_BUTTON_ID = 9999;

    private static final HashMap<Integer, BossEntry> entriesByRowId = new HashMap<Integer, BossEntry>();

    private static final x5j3 TELEPORT_LISTENER = new x5j3() {
        @Override
        public void x3u4(int rowId, Object payload) {
            Dialogs.clearPanelPopup();
            teleport(entriesByRowId.get(rowId));
        }
    };

    private static final Comparator<BossEntry> BY_CATALOG_ORDER = new Comparator<BossEntry>() {
        @Override
        public int compare(BossEntry a, BossEntry b) {
            int byOrder = BossCatalog.worldBossOrder(a.boss, a.name.toLowerCase())
                    - BossCatalog.worldBossOrder(b.boss, b.name.toLowerCase());
            return byOrder != 0 ? byOrder : a.index - b.index;
        }
    };

    public static void openWorldBosses() throws Exception {
        mBossEnsureInit.invoke(null);
        Object[] bosses = (Object[]) fBossArr.get(null);
        Object[] parts = (Object[]) fParts.get(null);
        Object player = PlayerSave.getPlayer();
        ArrayList<BossEntry> entries = new ArrayList<BossEntry>();
        HashMap<String, Integer> positions = new HashMap<String, Integer>();
        for (int i = 0; i < bossCount(bosses); i++) {
            Object boss = bosses[i];
            String name = bossName(boss);
            if (name == null) continue;
            String lower = name.toLowerCase().trim();
            if (!BossCatalog.isListedWorldBoss(lower, fBTplId.getInt(boss))) continue;
            BossEntry entry = new BossEntry(boss, i, BossCatalog.displayName(boss, name, lower),
                    BossState.read(boss, player), parts);
            // One row per boss: its forms and duplicate slots share a key, and a living one wins.
            String key = BossCatalog.groupKey(boss, lower);
            Integer position = positions.get(key);
            if (position == null) {
                positions.put(key, entries.size());
                entries.add(entry);
            } else if (entry.state.alive && !entries.get(position).state.alive) {
                entries.set(position, entry);
            }
        }
        Collections.sort(entries, BY_CATALOG_ORDER);
        show(WORLD_TITLE, entries);
    }

    public static void openMiniBosses() throws Exception {
        mBossEnsureInit.invoke(null);
        Object[] bosses = (Object[]) fBossArr.get(null);
        Object[] parts = (Object[]) fParts.get(null);
        Object player = PlayerSave.getPlayer();
        ArrayList<BossEntry> entries = new ArrayList<BossEntry>();
        for (int i = 0; i < bossCount(bosses); i++) {
            Object boss = bosses[i];
            String name = bossName(boss);
            if (name == null || !BossCatalog.isListedMiniBoss(name.toLowerCase().trim())) continue;
            entries.add(new BossEntry(boss, i, name, BossState.read(boss, player), parts));
        }
        show(MINI_TITLE, entries);
    }

    private static int bossCount(Object[] bosses) throws Exception {
        return bosses != null ? Math.min(fBossCount.getInt(null), bosses.length) : 0;
    }

    private static String bossName(Object boss) throws Exception {
        String name = boss != null ? (String) fBName.get(boss) : null;
        return name != null && name.length() > 0 ? name : null;
    }

    private static void show(String title, ArrayList<BossEntry> entries) throws Exception {
        Object panel = fPanel.get(null);
        if (panel == null) return;
        xfi1 rows = (xfi1) fPanelTopVec.get(panel);
        if (rows == null) return;
        rows.removeAllElements();
        entriesByRowId.clear();
        if (entries.isEmpty()) {
            xab6.x3u4("Chưa có dữ liệu boss trong nhóm này");
            return;
        }
        for (int i = 0; i < entries.size(); i++) {
            BossEntry entry = entries.get(i);
            int rowId = ROW_ID_OFFSET + entry.index;
            entriesByRowId.put(rowId, entry);
            rows.addElement(createRow(entry, rowId, i + 1));
        }
        fPanelTitle.set(panel, title);
        mPanelSetTop.invoke(panel, (byte) 0);
        mPanelShow.invoke(panel);
    }

    private static Object createRow(BossEntry entry, int rowId, int rank) throws Exception {
        BossState state = entry.state;
        Object row = ctorTopRow.newInstance();
        fTopRank.setInt(row, rank);
        fTopId.setInt(row, rowId);
        fTopHead.setInt(row, entry.head);
        fTopHeadIcon.setInt(row, -1);
        fTopBody.setShort(row, (short) entry.body);
        fTopLeg.setShort(row, (short) entry.leg);
        fTopName.set(row, entry.name);
        fTopInfo.set(row, state.alive ? MapTeleport.getMapName(state.mapId) : "DIE");
        fTopInfo2.set(row, state.alive
                ? "Còn sống - HP: " + formatHp(state.hp) + " / " + formatHp(state.maxHp)
                : "=))");
        return row;
    }

    private static String formatHp(long hp) {
        if (hp >= 1000000000L) return (hp / 1000000000L) + "B";
        if (hp >= 1000000L) return (hp / 1000000L) + "M";
        if (hp >= 1000L) return (hp / 1000L) + "K";
        return String.valueOf(hp);
    }

    // Keeps the native panel, popup and "Thách đấu" button, and only swaps what the button does.
    public static void hookChallengeButton(xfi1 items) throws Exception {
        if (items.size() != 1) return;
        Object panel = fPanel.get(null);
        if (panel == null) return;
        String title = (String) fPanelTitle.get(panel);
        if (!WORLD_TITLE.equals(title) && !MINI_TITLE.equals(title)) return;
        Object button = items.elementAt(0);
        if (!(button instanceof xav5) || fCmdId.getInt(button) != CHALLENGE_BUTTON_ID) return;
        Object row = fCmdObj.get(button);
        if (!cTopRow.isInstance(row)) return;
        int rowId = fTopId.getInt(row);
        if (!entriesByRowId.containsKey(rowId)) return;
        fCmdListener.set(button, TELEPORT_LISTENER);
        fCmdId.setInt(button, rowId);
    }

    private static void teleport(BossEntry entry) {
        try {
            if (!ModPrefs.isCheatUnlocked()) {
                xab6.x3u4("Hãy tự di chuyển đến đấy!");
                return;
            }
            if (entry == null) return;
            // The row may be stale: the boss can die or move while the panel is open.
            BossState state = BossState.read(entry.boss, PlayerSave.getPlayer());
            if (!state.alive) {
                xab6.x3u4(entry.name + " đã DIE / chưa xuất hiện!");
                return;
            }
            Object panel = fPanel.get(null);
            if (panel != null) {
                mPanelHide.invoke(panel);
                fPanelIsShow.setBoolean(panel, false);
            }
            mTeleport.invoke(null, state.mapId, state.x, state.y);
            ModLog.log("TP to boss: " + entry.name + " map=" + state.mapId + " (" + state.x + "," + state.y + ")");
            xab6.x3u4("Đang đến " + entry.name + " - " + MapTeleport.getMapName(state.mapId));
        } catch (Throwable t) {
            ModLog.logError("BossPanel.teleport", t);
            xab6.x3u4("Lỗi dịch chuyển: " + t.getMessage());
        }
    }

    private BossPanel() {}
}
