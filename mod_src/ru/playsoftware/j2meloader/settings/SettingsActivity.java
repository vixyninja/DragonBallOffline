package ru.playsoftware.j2meloader.settings;

import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import mod.core.ModLog;

public class SettingsActivity extends SettingsActivitz {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            ViewGroup content = (ViewGroup) findViewById(android.R.id.content);
            if (content == null) return;

            LinearLayout bar = new LinearLayout(this);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setPadding(16, 12, 16, 12);
            bar.setBackgroundColor(0xEE222222);

            LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);

            Button btnShare = new Button(this);
            btnShare.setText("SHARE LOG GAME");
            btnShare.setLayoutParams(btnLp);
            btnShare.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    ModLog.shareLog(SettingsActivity.this);
                }
            });

            Button btnCopy = new Button(this);
            btnCopy.setText("COPY LOG");
            btnCopy.setLayoutParams(btnLp);
            btnCopy.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    ModLog.copyLog(SettingsActivity.this);
                }
            });

            bar.addView(btnShare);
            bar.addView(btnCopy);

            FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM);
            content.addView(bar, flp);
        } catch (Throwable t) {
            ModLog.logError("SettingsActivity.onCreate", t);
        }
    }
}
