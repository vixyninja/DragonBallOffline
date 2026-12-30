package mod;

import static mod.core.GameRefs.*;

import android.app.Activity;
import javax.microedition.util.ContextHolder;
import mod.boss.BabyBoss;
import mod.boss.BossPanel;
import mod.boss.BossRespawn;
import mod.boss.ChilledBoss;
import mod.bot.BotNames;
import mod.core.AutoUpdater;
import mod.core.GameClock;
import mod.core.ModLog;
import mod.item.FoodBuffs;
import mod.item.OsinShop;
import mod.map.MapTeleport;
import mod.menu.AdminMenu;
import mod.npc.ConsignmentShop;
import mod.npc.LyTieuNuong;
import mod.npc.ThienSuUnlock;
import mod.ui.Dialogs;
import x.xfi1;
import x.xvdb;

public final class ModLoop {
    private static final int WARM_UP_TICKS = 40;

    private static int ticks = 0;

    public static void onGameTick() {
        ticks++;
        if (ticks == 1) onFirstTick();
        if (ticks >= WARM_UP_TICKS && ticks % 2 == 0) {
            syncWorld();
        }
    }

    private static void onFirstTick() {
        GameClock.markStart();
        Activity activity = ContextHolder.getActivity();
        ModLog.installCrashHandler(activity);
        ModLog.registerLauncherShortcut(activity);
        AutoUpdater.checkAsync(activity);
    }

    private static void syncWorld() {
        try {
            Object screen = fCurrScr.get(null);
            if (screen == null || !"x.x1at".equals(screen.getClass().getName())) return;
            BotNames.sync();
            BossRespawn.sync();
            ConsignmentShop.sync();
            FoodBuffs.sync();
            LyTieuNuong.sync();
            ThienSuUnlock.sync();
            BabyBoss.sync();
            ChilledBoss.sync();
            MapTeleport.processPending();
            hookOpenMenu();
        } catch (Throwable t) {
            ModLog.logError("ModLoop", t);
        }
    }

    private static void hookOpenMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        if (!fMenuShow.getBoolean(menu)) {
            Dialogs.closeInfoPopup();
            return;
        }
        xfi1 items = (xfi1) fMenuItems.get(menu);
        if (items == null || items.isEmpty()) return;
        if (AdminMenu.replaceCheatMenu(items) || OsinShop.replaceNpcOption(items)) return;
        OsinShop.hookItemButtons(items);
        BossPanel.hookChallengeButton(items);
    }

    private ModLoop() {}
}
