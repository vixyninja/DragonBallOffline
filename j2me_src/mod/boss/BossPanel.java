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
import x.xav5;
import x.xfi1;

public final class BossPanel {
    private static final String WORLD_TITLE = "Boss";
    private static final String MINI_TITLE = "Mini Boss";
    private static final int ROW_ID_OFFSET = 100000;
    private static final int CHALLENGE_BUTTON_ID = 9999;

    private static final Hashtable entriesByRowId = new Hashtable();

    private static final x5j3 TELEPORT_LISTENER = new x5j3() {
        public void x3u4(int rowId, Object payload) {
            Dialogs.clearPanelPopup();
            teleport((BossEntry) entriesByRowId.get(new Integer(rowId)));
        }
    };

    public static void openWorldBosses() throws Exception {
        XAccess.callBossEnsureInit();
        Object[] bosses = XAccess.getBossArr();
        Object[] parts = XAccess.getParts();
        Object player = PlayerSave.getPlayer();
        Vector entries = new Vector();
        Hashtable positions = new Hashtable();
        for (int i = 0; i < bossCount(bosses); i++) {
            Object boss = bosses[i];
            String name = bossName(boss);
            if (name == null) continue;
            String lower = name.toLowerCase().trim();
            if (!BossCatalog.isListedWorldBoss(lower, XAccess.getBTplId(boss))) continue;
            BossEntry entry = new BossEntry(boss, i, BossCatalog.displayName(boss, name, lower),
                    BossState.read(boss, player), parts);
            // One row per boss: its forms and duplicate slots share a key, and a living one wins.
            String key = BossCatalog.groupKey(boss, lower);
            Integer position = (Integer) positions.get(key);
            if (position == null) {
                positions.put(key, new Integer(entries.size()));
                entries.addElement(entry);
            } else if (entry.state.alive && !((BossEntry) entries.elementAt(position.intValue())).state.alive) {
                entries.setElementAt(entry, position.intValue());
            }
        }
        sort(entries);
        show(WORLD_TITLE, entries);
    }

    public static void openMiniBosses() throws Exception {
        XAccess.callBossEnsureInit();
        Object[] bosses = XAccess.getBossArr();
        Object[] parts = XAccess.getParts();
        Object player = PlayerSave.getPlayer();
        Vector entries = new Vector();
        for (int i = 0; i < bossCount(bosses); i++) {
            Object boss = bosses[i];
            String name = bossName(boss);
            if (name == null || !BossCatalog.isListedMiniBoss(name.toLowerCase().trim())) continue;
            entries.addElement(new BossEntry(boss, i, name, BossState.read(boss, player), parts));
        }
        show(MINI_TITLE, entries);
    }

    private static int bossCount(Object[] bosses) throws Exception {
        return bosses != null ? Math.min(XAccess.getBossCount(), bosses.length) : 0;
    }

    private static String bossName(Object boss) throws Exception {
        String name = boss != null ? XAccess.getBName(boss) : null;
        return name != null && name.length() > 0 ? name : null;
    }

    private static void sort(Vector entries) {
        for (int i = 1; i < entries.size(); i++) {
            BossEntry entry = (BossEntry) entries.elementAt(i);
            int j = i - 1;
            while (j >= 0 && compare((BossEntry) entries.elementAt(j), entry) > 0) {
                entries.setElementAt(entries.elementAt(j), j + 1);
                j--;
            }
            entries.setElementAt(entry, j + 1);
        }
    }

    private static int compare(BossEntry a, BossEntry b) {
        int byOrder = BossCatalog.worldBossOrder(a.boss, a.name.toLowerCase())
                - BossCatalog.worldBossOrder(b.boss, b.name.toLowerCase());
        return byOrder != 0 ? byOrder : a.index - b.index;
    }

    private static void show(String title, Vector entries) throws Exception {
        Object panel = XAccess.getPanel();
        if (panel == null) return;
        xfi1 rows = XAccess.getPanelTopVec(panel);
        if (rows == null) return;
        rows.removeAllElements();
        entriesByRowId.clear();
        if (entries.isEmpty()) {
            xab6.x3u4("Chưa có dữ liệu boss trong nhóm này");
            return;
        }
        for (int i = 0; i < entries.size(); i++) {
            BossEntry entry = (BossEntry) entries.elementAt(i);
            int rowId = ROW_ID_OFFSET + entry.index;
            entriesByRowId.put(new Integer(rowId), entry);
            rows.addElement(createRow(entry, rowId, i + 1));
        }
        XAccess.setPanelTitle(panel, title);
        XAccess.callPanelSetTop(panel, (byte) 0);
        XAccess.callPanelShow(panel);
    }

    private static Object createRow(BossEntry entry, int rowId, int rank) throws Exception {
        BossState state = entry.state;
        Object row = XAccess.newXorn();
        XAccess.setTopRank(row, rank);
        XAccess.setTopId(row, rowId);
        XAccess.setTopHead(row, entry.head);
        XAccess.setTopHeadIcon(row, -1);
        XAccess.setTopBody(row, (short) entry.body);
        XAccess.setTopLeg(row, (short) entry.leg);
        XAccess.setTopName(row, entry.name);
        XAccess.setTopInfo(row, state.alive ? MapTeleport.getMapName(state.mapId) : "DIE");
        XAccess.setTopInfo2(row, state.alive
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
        Object panel = XAccess.getPanel();
        if (panel == null) return;
        String title = XAccess.getPanelTitle(panel);
        if (!WORLD_TITLE.equals(title) && !MINI_TITLE.equals(title)) return;
        Object button = items.elementAt(0);
        if (!(button instanceof xav5) || XAccess.getCmdId(button) != CHALLENGE_BUTTON_ID) return;
        Object row = XAccess.getCmdObj(button);
        if (!(row instanceof x.xorn)) return;
        int rowId = XAccess.getTopId(row);
        if (!entriesByRowId.containsKey(new Integer(rowId))) return;
        XAccess.setCmdListener(button, TELEPORT_LISTENER);
        XAccess.setCmdId(button, rowId);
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
            Object panel = XAccess.getPanel();
            if (panel != null) {
                XAccess.callPanelHide(panel);
                XAccess.setPanelIsShow(panel, false);
            }
            XAccess.callTeleport(state.mapId, state.x, state.y);
            ModLog.log("TP to boss: " + entry.name + " map=" + state.mapId + " (" + state.x + "," + state.y + ")");
            xab6.x3u4("Đang đến " + entry.name + " - " + MapTeleport.getMapName(state.mapId));
        } catch (Throwable t) {
            ModLog.logError("BossPanel.teleport", t);
            xab6.x3u4("Lỗi dịch chuyển: " + t.getMessage());
        }
    }

    private BossPanel() {}
}
