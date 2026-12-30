package mod.core;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.LinkedList;
import java.util.Locale;
import java.util.Map;

public final class ModLog {
    private static final int MAX_LINES = 200;
    private static final LinkedList<String> lines = new LinkedList<String>();
    private static volatile boolean handlerInstalled = false;
    private static volatile boolean logBtnAttached = false;
    private static volatile File crashFile;

    public static synchronized void log(String msg) {
        try {
            android.util.Log.d("NRO_MOD", msg);
        } catch (Throwable ignored) {}
        String ts = new SimpleDateFormat("HH:mm:ss.SSS", Locale.US).format(new Date());
        lines.add(ts + " " + msg);
        while (lines.size() > MAX_LINES) {
            lines.removeFirst();
        }
    }

    public static void logError(String tag, Throwable t) {
        StringWriter sw = new StringWriter();
        t.printStackTrace(new PrintWriter(sw));
        log("[ERR:" + tag + "] " + sw.toString());
    }

    public static void attachLogButton(final Context ctx) {
        if (logBtnAttached || !(ctx instanceof Activity)) return;
        logBtnAttached = true;
        final Activity act = (Activity) ctx;
        act.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    ViewGroup root = (ViewGroup) act.findViewById(android.R.id.content);
                    if (root == null) return;
                    TextView btn = new TextView(act);
                    btn.setText("LOG");
                    btn.setTextColor(Color.WHITE);
                    btn.setTextSize(10f);
                    btn.setPadding(14, 6, 14, 6);
                    btn.setBackgroundColor(0x88000000);
                    btn.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            shareLog(act);
                        }
                    });
                    btn.setOnLongClickListener(new View.OnLongClickListener() {
                        @Override
                        public boolean onLongClick(View v) {
                            copyLog(act);
                            return true;
                        }
                    });
                    FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.WRAP_CONTENT,
                            ViewGroup.LayoutParams.WRAP_CONTENT,
                            Gravity.TOP | Gravity.LEFT);
                    lp.leftMargin = 8;
                    lp.topMargin = 8;
                    root.addView(btn, lp);
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void installCrashHandler(Context ctx) {
        if (handlerInstalled || ctx == null) return;
        handlerInstalled = true;
        try {
            crashFile = new File(ctx.getFilesDir(), "mod_crash.log");
            final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                @Override
                public void uncaughtException(Thread t, Throwable e) {
                    try {
                        StringWriter sw = new StringWriter();
                        sw.write("=== CRASH " + new Date() + " thread=" + t.getName() + " ===\n");
                        e.printStackTrace(new PrintWriter(sw));
                        FileOutputStream fos = new FileOutputStream(crashFile, false);
                        fos.write(sw.toString().getBytes("UTF-8"));
                        fos.close();
                    } catch (Throwable ignored) {}
                    if (prev != null) {
                        prev.uncaughtException(t, e);
                    }
                }
            });
            log("CrashHandler installed");
        } catch (Throwable ignored) {}
    }

    private static volatile boolean shortcutRegistered = false;

    public static void registerLauncherShortcut(Context ctx) {
        if (shortcutRegistered || ctx == null) return;
        shortcutRegistered = true;
        if (android.os.Build.VERSION.SDK_INT < 25) return;
        try {
            android.content.pm.ShortcutManager sm =
                    (android.content.pm.ShortcutManager) ctx.getSystemService(Context.SHORTCUT_SERVICE);
            if (sm == null) return;
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setClassName(ctx.getPackageName(), "ru.playsoftware.j2meloader.settings.SettingsActivity");
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            android.content.pm.ShortcutInfo si = new android.content.pm.ShortcutInfo.Builder(ctx, "nro_settings_log")
                    .setShortLabel("Cài đặt & Log")
                    .setLongLabel("Cài đặt & Share Log Game")
                    .setIcon(android.graphics.drawable.Icon.createWithResource(ctx, android.R.drawable.ic_menu_manage))
                    .setIntent(intent)
                    .build();
            sm.setDynamicShortcuts(java.util.Collections.singletonList(si));
            log("Dynamic shortcut registered");
        } catch (Throwable t) {
            logError("registerLauncherShortcut", t);
        }
    }

    public static String collectFullLog(Context ctx) {
        StringBuilder sb = new StringBuilder();
        sb.append("=== NRO OFFLINE MOD LOG ===\n");
        sb.append("Time: ").append(new Date()).append("\n\n");

        // 1. Live thread stack traces (critical for diagnosing freezes/deadlocks!)
        sb.append("--- THREAD STACK TRACES ---\n");
        try {
            Map<Thread, StackTraceElement[]> all = Thread.getAllStackTraces();
            for (Map.Entry<Thread, StackTraceElement[]> entry : all.entrySet()) {
                Thread t = entry.getKey();
                StackTraceElement[] st = entry.getValue();
                sb.append("Thread[").append(t.getName()).append("] state=").append(t.getState()).append("\n");
                int lim = Math.min(st.length, 15);
                for (int i = 0; i < lim; i++) {
                    sb.append("  at ").append(st[i].toString()).append("\n");
                }
            }
        } catch (Throwable t) {
            sb.append("Failed thread dump: ").append(t).append('\n');
        }

        // 2. In-memory mod logs
        sb.append("\n--- MOD EVENTS ---\n");
        synchronized (ModLog.class) {
            for (String s : lines) {
                sb.append(s).append('\n');
            }
        }

        // 3. Last crash file if present
        try {
            File cf = crashFile != null ? crashFile : (ctx != null ? new File(ctx.getFilesDir(), "mod_crash.log") : null);
            if (cf != null && cf.exists() && cf.length() > 0) {
                sb.append("\n--- LAST CRASH FILE ---\n");
                BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(cf), "UTF-8"));
                String line;
                while ((line = br.readLine()) != null) {
                    sb.append(line).append('\n');
                }
                br.close();
            }
        } catch (Throwable t) {
            sb.append("Failed reading crash file: ").append(t).append('\n');
        }

        // 4. Android logcat
        sb.append("\n--- LOGCAT (last 300 lines) ---\n");
        try {
            Process p = Runtime.getRuntime().exec(new String[]{"logcat", "-d", "-v", "time", "-t", "300"});
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append('\n');
            }
            br.close();
        } catch (Throwable t) {
            sb.append("Failed running logcat: ").append(t).append('\n');
        }

        return sb.toString();
    }

    public static void shareLog(Context ctx) {
        try {
            String full = collectFullLog(ctx);
            if (full.length() > 80000) {
                full = full.substring(0, 80000);
            }
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("text/plain");
            send.putExtra(Intent.EXTRA_SUBJECT, "NRO Offline Full Log");
            send.putExtra(Intent.EXTRA_TEXT, full);
            ctx.startActivity(Intent.createChooser(send, "Chia sẻ log game"));
        } catch (Throwable t) {
            Toast.makeText(ctx, "Lỗi share log: " + t.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    public static void copyLog(Context ctx) {
        try {
            String full = collectFullLog(ctx);
            ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText("nro_log", full));
                Toast.makeText(ctx, "Đã copy log (" + full.length() + " ký tự)", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable t) {
            Toast.makeText(ctx, "Lỗi copy log: " + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }
}
