package mod.core;

public final class ModLog {
    private static final int MAX_LINES = 80;
    private static final String[] ring = new String[MAX_LINES];
    private static int head = 0;
    private static int count = 0;

    private ModLog() {}

    public static synchronized void log(String msg) {
        ring[head] = msg;
        head = (head + 1) % MAX_LINES;
        if (count < MAX_LINES) {
            count++;
        }
    }

    public static void logError(String tag, Throwable t) {
        String line = "ERR[" + tag + "]: " + (t != null ? t.toString() : "null");
        log(line);
    }

    public static synchronized String dump() {
        StringBuffer sb = new StringBuffer();
        int start = (head - count + MAX_LINES) % MAX_LINES;
        for (int i = 0; i < count; i++) {
            if (i > 0) {
                sb.append('\n');
            }
            sb.append(ring[(start + i) % MAX_LINES]);
        }
        return sb.toString();
    }
}
