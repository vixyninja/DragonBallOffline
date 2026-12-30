package mod.map;

import static mod.core.GameRefs.*;

import mod.SmartBotAI;
import mod.core.ModLog;
import mod.core.ModPrefs;
import x.xab6;

public final class MapTeleport {
    private static volatile int pendingMapId = -1;

    public static boolean handleChat(String s) {
        if (s == null) return false;
        try {
            Object chatTf = mGetChatTf.invoke(null);
            if (chatTf == null || !fChatTfShow.getBoolean(chatTf)) return false;
            SmartBotAI.onPlayerChat(s);
            String t = s.trim().toLowerCase();
            if ("xacnhancheat".equals(t)) {
                ModPrefs.setCheatUnlocked(true);
                xab6.x3u4("Đã mở khóa đầy đủ tính năng cheat!");
                return true;
            }
            if (t.length() < 2 || t.length() > 5 || t.charAt(0) != 'm') return false;
            for (int i = 1; i < t.length(); i++) {
                char c = t.charAt(i);
                if (c < '0' || c > '9') return false;
            }
            int mapId = Integer.parseInt(t.substring(1));
            if (mapId < 0) return false;
            pendingMapId = mapId;
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void processPending() {
        int mapId = pendingMapId;
        if (mapId < 0) return;
        pendingMapId = -1;
        try {
            String[] info = (String[]) mMapInfo.invoke(null, Integer.valueOf(mapId));
            if (info == null) {
                xab6.x3u4("Không tìm thấy map " + mapId);
                return;
            }
            String mapName = getMapName(mapId);
            mTeleport.invoke(null, Integer.valueOf(mapId), Integer.valueOf(300), Integer.valueOf(336));
            xab6.x3u4("Đang đến " + mapName);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.chatTp(" + mapId + ")", t);
            xab6.x3u4("Không thể dịch chuyển tới map " + mapId);
        }
    }

    public static String getMapName(int mapId) {
        if (mapId < 0) return "Chưa xuất hiện";
        try {
            String[] info = (String[]) mMapInfo.invoke(null, Integer.valueOf(mapId));
            if (info != null && info.length > 1 && info[1] != null) {
                return info[1];
            }
        } catch (Throwable ignored) {}
        return "Map " + mapId;
    }

    private MapTeleport() {}
}
