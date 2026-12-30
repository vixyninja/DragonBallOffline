package mod.core;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import javax.microedition.rms.RecordStore;

public final class ModPrefs {
    private static final String PREFS_NAME = "nro_mod_prefs";
    private static boolean cheatUnlocked = false;
    private static long dhvtRegisteredAt = 0L;
    private static boolean loaded = false;

    private static void load() {
        if (loaded) return;
        loaded = true;
        RecordStore rs = null;
        try {
            rs = RecordStore.openRecordStore(PREFS_NAME, true);
            if (rs.getNumRecords() >= 1) {
                byte[] data = rs.getRecord(1);
                if (data != null && data.length >= 9) {
                    DataInputStream dis = new DataInputStream(new ByteArrayInputStream(data));
                    cheatUnlocked = dis.readBoolean();
                    dhvtRegisteredAt = dis.readLong();
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (rs != null) {
                try { rs.closeRecordStore(); } catch (Throwable ignored) {}
            }
        }
    }

    private static void save() {
        loaded = true;
        RecordStore rs = null;
        try {
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            DataOutputStream dos = new DataOutputStream(baos);
            dos.writeBoolean(cheatUnlocked);
            dos.writeLong(dhvtRegisteredAt);
            dos.flush();
            byte[] data = baos.toByteArray();
            rs = RecordStore.openRecordStore(PREFS_NAME, true);
            if (rs.getNumRecords() >= 1) {
                rs.setRecord(1, data, 0, data.length);
            } else {
                rs.addRecord(data, 0, data.length);
            }
        } catch (Throwable ignored) {
        } finally {
            if (rs != null) {
                try { rs.closeRecordStore(); } catch (Throwable ignored) {}
            }
        }
    }

    public static boolean isCheatUnlocked() {
        load();
        return cheatUnlocked;
    }

    public static void setCheatUnlocked(boolean unlocked) {
        load();
        cheatUnlocked = unlocked;
        save();
    }

    public static long getDhvtRegisteredAt() {
        load();
        return dhvtRegisteredAt;
    }

    public static void setDhvtRegisteredAt(long time) {
        load();
        dhvtRegisteredAt = time;
        save();
    }

    private ModPrefs() {}
}
