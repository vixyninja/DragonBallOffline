package mod.core;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

public final class AutoUpdater {
    public static final String REPO = "vixyninja/DragonBallOffline";
    public static final String CURRENT_VERSION = "v1.0.32";
    private static final String API_URL = "https://api.github.com/repos/" + REPO + "/releases/latest";
    private static volatile boolean checked = false;

    public static void checkAsync(final Context ctx) {
        if (checked || ctx == null) return;
        checked = true;
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                checkInternal(ctx);
            }
        }, "NRO-Updater");
        t.setDaemon(true);
        t.start();
    }

    private static void checkInternal(Context ctx) {
        HttpURLConnection conn = null;
        try {
            Thread.sleep(3500L);
            URL url = new URL(API_URL);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(6000);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", "DragonBallOffline-Updater");
            conn.setRequestProperty("Accept", "application/vnd.github+json");

            int code = conn.getResponseCode();
            if (code != 200) {
                ModLog.log("AutoUpdater: HTTP " + code);
                return;
            }

            InputStream is = conn.getInputStream();
            BufferedReader br = new BufferedReader(new InputStreamReader(is, "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append('\n');
            }
            br.close();

            JSONObject obj = new JSONObject(sb.toString());
            final String tagName = obj.optString("tag_name", "").trim();
            if (tagName.isEmpty()) {
                return;
            }
            if (!isNewer(tagName, CURRENT_VERSION)) {
                ModLog.log("AutoUpdater: up to date (" + CURRENT_VERSION + " vs " + tagName + ")");
                return;
            }

            final String body = stripMarkdown(obj.optString("body", ""));
            String htmlUrl = obj.optString("html_url", "https://github.com/" + REPO + "/releases/latest");
            String apkUrl = null;
            JSONArray assets = obj.optJSONArray("assets");
            if (assets != null) {
                for (int i = 0; i < assets.length(); i++) {
                    JSONObject asset = assets.optJSONObject(i);
                    if (asset == null) continue;
                    String name = asset.optString("name", "");
                    if (name.toLowerCase(Locale.US).endsWith(".apk")) {
                        String dl = asset.optString("browser_download_url", "").trim();
                        if (!dl.isEmpty()) {
                            apkUrl = dl;
                            break;
                        }
                    }
                }
            }
            final String downloadUrl = (apkUrl != null && !apkUrl.isEmpty()) ? apkUrl : htmlUrl;

            final Activity act = findActivity(ctx);
            if (act == null || act.isFinishing()) return;
            if (Build.VERSION.SDK_INT >= 17 && act.isDestroyed()) return;

            final StringBuilder msg = new StringBuilder();
            msg.append("Phiên bản hiện tại: ").append(CURRENT_VERSION);
            msg.append("\nPhiên bản mới: ").append(tagName);
            if (!body.isEmpty()) {
                String notes = body.length() > 600 ? body.substring(0, 600) + "..." : body;
                msg.append("\n\nNội dung:\n").append(notes);
            }

            act.runOnUiThread(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (act.isFinishing()) return;
                        if (Build.VERSION.SDK_INT >= 17 && act.isDestroyed()) return;
                        new AlertDialog.Builder(act)
                                .setTitle("Có bản cập nhật mới (" + tagName + ")")
                                .setMessage(msg.toString())
                                .setPositiveButton("Tải & Cập nhật", new DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(DialogInterface dialog, int which) {
                                        try {
                                            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(downloadUrl));
                                            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                                            act.startActivity(intent);
                                        } catch (Throwable t) {
                                            ModLog.logError("AutoUpdater.openUrl", t);
                                        }
                                    }
                                })
                                .setNegativeButton("Để sau", null)
                                .show();
                    } catch (Throwable t) {
                        ModLog.logError("AutoUpdater.dialog", t);
                    }
                }
            });
        } catch (Throwable t) {
            ModLog.logError("AutoUpdater", t);
        } finally {
            if (conn != null) {
                try {
                    conn.disconnect();
                } catch (Throwable ignored) {}
            }
        }
    }

    private static Activity findActivity(Context ctx) {
        Context c = ctx;
        while (c instanceof ContextWrapper) {
            if (c instanceof Activity) {
                return (Activity) c;
            }
            Context base = ((ContextWrapper) c).getBaseContext();
            if (base == c) break;
            c = base;
        }
        return null;
    }

    static boolean isNewer(String remoteTag, String localTag) {
        if (remoteTag == null || remoteTag.isEmpty()) return false;
        if (localTag == null || localTag.isEmpty()) return true;
        String r = stripVersion(remoteTag);
        String l = stripVersion(localTag);
        String[] rp = r.split("\\.");
        String[] lp = l.split("\\.");
        int max = Math.max(rp.length, lp.length);
        try {
            for (int i = 0; i < max; i++) {
                int rv = i < rp.length ? Integer.parseInt(rp[i]) : 0;
                int lv = i < lp.length ? Integer.parseInt(lp[i]) : 0;
                if (rv != lv) {
                    return rv > lv;
                }
            }
            return false;
        } catch (NumberFormatException ignored) {
            return !remoteTag.equalsIgnoreCase(localTag);
        }
    }

    static String stripMarkdown(String text) {
        return text.replaceAll("(?m)^#+[ \\t]+|\\*\\*|`", "").trim();
    }

    private static String stripVersion(String tag) {
        String s = tag.trim();
        if (s.startsWith("v") || s.startsWith("V")) {
            s = s.substring(1);
        }
        int dash = s.indexOf('-');
        if (dash >= 0) {
            s = s.substring(0, dash);
        }
        return s.trim();
    }
}
