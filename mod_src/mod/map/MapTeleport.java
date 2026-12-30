package mod.map;

import static mod.core.GameRefs.*;

import mod.SmartBotAI;
import mod.core.ModLog;
import mod.core.ModPrefs;
import x.xab6;

public final class MapTeleport {
    private static volatile int pendingMapId = -1;

    public static boolean handleChat(String text) {
        if (text == null) return false;
        try {
            Object chatTf = mGetChatTf.invoke(null);
            if (chatTf == null || !fChatTfShow.getBoolean(chatTf)) return false;
            SmartBotAI.onPlayerChat(text);
            String command = text.trim().toLowerCase();
            if ("xacnhancheat".equals(command)) {
                ModPrefs.setCheatUnlocked(true);
                xab6.x3u4("Đã mở khóa đầy đủ tính năng cheat!");
                return true;
            }
            if (command.length() < 2 || command.length() > 5 || command.charAt(0) != 'm') return false;
            for (int i = 1; i < command.length(); i++) {
                char c = command.charAt(i);
                if (c < '0' || c > '9') return false;
            }
            int mapId = Integer.parseInt(command.substring(1));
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
            String[] info = (String[]) mMapInfo.invoke(null, mapId);
            if (info == null) {
                xab6.x3u4("Không tìm thấy map " + mapId);
                return;
            }
            String mapName = getMapName(mapId);
            mTeleport.invoke(null, mapId, 300, 336);
            xab6.x3u4("Đang đến " + mapName);
        } catch (Throwable t) {
            ModLog.logError("MapTeleport(" + mapId + ")", t);
            xab6.x3u4("Không thể dịch chuyển tới map " + mapId);
        }
    }

    public static String getMapName(int mapId) {
        if (mapId < 0) return "Chưa xuất hiện";
        try {
            String[] info = (String[]) mMapInfo.invoke(null, mapId);
            if (info != null && info.length > 1 && info[1] != null) {
                return info[1];
            }
        } catch (Throwable ignored) {}
        return "Map " + mapId;
    }

    private MapTeleport() {}
}
