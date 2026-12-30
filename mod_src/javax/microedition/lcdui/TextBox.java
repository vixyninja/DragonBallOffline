package javax.microedition.lcdui;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;
import javax.microedition.util.ContextHolder;

public class TextBox extends TextBoy {
    public TextBox(String title, String text, int maxSize, int constraints) {
        super(title, text, maxSize, constraints);
    }

    @Override
    public String getString() {
        String s = super.getString();
        if (mod.map.MapTeleport.handleChat(s)) {
            return "";
        }
        return s;
    }

    @Override
    public View getScreenView() {
        View v = super.getScreenView();
        if (!(v instanceof EditText)) {
            return v;
        }
        final EditText et = (EditText) v;
        final Context ctx = et.getContext() != null ? et.getContext() : ContextHolder.getAppContext();
        if (ctx == null) {
            return et;
        }

        ViewParent parent = et.getParent();
        if (parent instanceof ViewGroup) {
            ((ViewGroup) parent).removeView(et);
        }

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);

        Button btnCopy = new Button(ctx);
        btnCopy.setText("COPY");
        btnCopy.setLayoutParams(btnLp);
        btnCopy.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                try {
                    String s = et.getText() != null ? et.getText().toString() : "";
                    ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                    if (cm != null) {
                        cm.setPrimaryClip(ClipData.newPlainText("nro_save", s));
                        Toast.makeText(ctx, "Đã copy (" + s.length() + " ký tự)", Toast.LENGTH_SHORT).show();
                    }
                } catch (Throwable ignored) {}
            }
        });

        Button btnPaste = new Button(ctx);
        btnPaste.setText("DÁN");
        btnPaste.setLayoutParams(btnLp);
        btnPaste.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                try {
                    ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                    if (cm != null && cm.hasPrimaryClip() && cm.getPrimaryClip() != null && cm.getPrimaryClip().getItemCount() > 0) {
                        CharSequence cs = cm.getPrimaryClip().getItemAt(0).coerceToText(ctx);
                        if (cs != null) {
                            String s = cs.toString();
                            et.setText(s);
                            et.setSelection(et.getText().length());
                            Toast.makeText(ctx, "Đã dán (" + s.length() + " ký tự)", Toast.LENGTH_SHORT).show();
                        }
                    }
                } catch (Throwable ignored) {}
            }
        });

        Button btnCheat = new Button(ctx);
        btnCheat.setText("CHEAT");
        btnCheat.setLayoutParams(btnLp);
        btnCheat.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                et.setText("cheat");
                et.setSelection(et.getText().length());
                triggerOkCommand();
            }
        });

        bar.addView(btnCopy);
        bar.addView(btnPaste);
        bar.addView(btnCheat);

        et.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));

        root.addView(bar);
        root.addView(et);
        return root;
    }

    private void triggerOkCommand() {
        try {
            Class<?> cDisp = Class.forName("javax.microedition.lcdui.Displayable", false, getClass().getClassLoader());
            java.lang.reflect.Field fCmds = cDisp.getDeclaredField("commands");
            fCmds.setAccessible(true);
            java.util.List<?> cmds = (java.util.List<?>) fCmds.get(this);
            if (cmds == null || cmds.isEmpty()) return;

            Class<?> cCmd = Class.forName("javax.microedition.lcdui.Command", false, getClass().getClassLoader());
            java.lang.reflect.Method mType = cCmd.getMethod("getCommandType");
            java.lang.reflect.Method mLabel = cCmd.getMethod("getLabel");

            Object okCmd = null;
            for (Object c : cmds) {
                if (c == null) continue;
                int type = ((Integer) mType.invoke(c)).intValue();
                String label = String.valueOf(mLabel.invoke(c));
                if (type == 4 || "OK".equalsIgnoreCase(label)) { // 4 = Command.OK
                    okCmd = c;
                    break;
                }
                if (okCmd == null && type != 3 && type != 2) { // not CANCEL(3), not BACK(2)
                    okCmd = c;
                }
            }
            if (okCmd == null) okCmd = cmds.get(0);

            try {
                java.lang.reflect.Method mFire = cDisp.getDeclaredMethod("fireCommandAction", cCmd, cDisp);
                mFire.setAccessible(true);
                mFire.invoke(this, okCmd, this);
            } catch (NoSuchMethodException e) {
                java.lang.reflect.Field fLst = cDisp.getDeclaredField("listener");
                fLst.setAccessible(true);
                Object lst = fLst.get(this);
                if (lst != null) {
                    java.lang.reflect.Method mAct = lst.getClass().getMethod("commandAction", cCmd, cDisp);
                    mAct.invoke(lst, okCmd, this);
                }
            }
        } catch (Throwable ignored) {}
    }
}
