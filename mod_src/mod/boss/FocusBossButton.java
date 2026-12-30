package mod.boss;

import static mod.core.GameRefs.*;

import java.util.ArrayList;
import mod.core.ModLog;
import x.xfi1;

public final class FocusBossButton {
    private static final long FOCUS_LOCK_MS = 30000L;
    private static final String[] SPRITE = {
        "CC............CC",
        "C.K..........K.C",
        ".KHK........KHK.",
        ".KHHK.KKKK.KHHK.",
        "..KHHKWWWWKHHK..",
        "...KKWWWWWWKK...",
        "...KWWWWWWWWK...",
        "..KWWKKWWKKWWK..",
        "..KWWKRKKRKWWK..",
        "..KWWKRKKRKWWK..",
        "..KSSWWWWWWSSK..",
        "...KSSWKKWSSK...",
        "...KKSSSSSSKK...",
        "....K.KWWK.K....",
        "C...KKKKKKKK...C",
        "CC............CC"
    };

    private static boolean pressed = false;
    private static int lastIndex = -1;
    private static Object icon;
    private static int iconZoom = -1;
    private static final int[] center = new int[2];

    public static void handleTouch() {
        try {
            if (fTouchAnalog.getInt(null) != 1) {
                pressed = false;
                return;
            }
            locate(center);
            pressed = (Boolean) mIsPtrHoldIn.invoke(null, center[0] - 16, center[1] - 16, 32, 32) && canFocus();
            if (!pressed) return;
            fPtrDown.setBoolean(null, false);
            if (fPtrClick.getBoolean(null) && fPtrRelease.getBoolean(null)) {
                fPtrRelease.setBoolean(null, false);
                fPtrClick.setBoolean(null, false);
                pressed = false;
                focusNext();
            }
        } catch (Throwable t) {
            ModLog.logError("FocusBossButton.handleTouch", t);
        }
    }

    private static boolean canFocus() throws Exception {
        Object myChar = mGetMyChar.invoke(null);
        return myChar != null && fCharStatus.getInt(myChar) != 14;
    }

    public static void paint(Object graphics) {
        try {
            if (graphics == null) return;
            locate(center);
            int x = center[0];
            int y = center[1];
            Object background = pressed ? fBtnImgFocus.get(null) : fBtnImgNormal.get(null);
            if (background != null) mDrawImage.invoke(graphics, background, x, y, 3);
            Object image = getIcon(Math.max(1, fZoomLevel.getInt(null)));
            if (image != null) mDrawImage.invoke(graphics, image, x, pressed ? y + 1 : y, 3);
        } catch (Throwable t) {
            ModLog.logError("FocusBossButton.paint", t);
        }
    }

    private static void locate(int[] out) throws Exception {
        int peaX = fPeaX.getInt(null) + 20;
        int peaY = fPeaY.getInt(null) + 24;
        int gameH = fGameH.getInt(null);
        if (gameH <= 0 || peaY + 33 + 15 <= gameH) {
            out[0] = peaX;
            out[1] = peaY + 33;
        } else {
            out[0] = peaX - 34;
            out[1] = peaY;
        }
    }

    private static Object getIcon(int zoom) {
        if (icon != null && iconZoom == zoom) return icon;
        try {
            int size = SPRITE.length * zoom;
            int[] pixels = new int[size * size];
            for (int y = 0; y < size; y++) {
                String row = SPRITE[y / zoom];
                for (int x = 0; x < size; x++) {
                    pixels[y * size + x] = colorOf(row.charAt(x / zoom));
                }
            }
            Object img = mCreateRGBImage.invoke(null, pixels, size, size, true);
            if (img != null) {
                icon = img;
                iconZoom = zoom;
            }
            return img;
        } catch (Throwable t) {
            ModLog.logError("FocusBossButton.getIcon", t);
            return null;
        }
    }

    private static int colorOf(char pixel) {
        switch (pixel) {
            case 'K': return 0xFF1A0808;
            case 'C': return 0xFFFFF59D;
            case 'H': return 0xFFFFCA28;
            case 'W': return 0xFFFFF8E1;
            case 'S': return 0xFFE0D2B8;
            case 'R': return 0xFFFF1744;
            default: return 0;
        }
    }

    private static void focusNext() throws Exception {
        Object myChar = mGetMyChar.invoke(null);
        Object myPet = fMyPet.get(null);
        int myId = fCharId.getInt(myChar);
        xfi1 chars = (xfi1) fMapChars.get(null);
        if (chars == null) return;
        ArrayList<Object> bosses = new ArrayList<Object>();
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null || ch == myChar || ch == myPet) continue;
            int id = fCharId.getInt(ch);
            if (id >= 0 || id == -myId) continue;
            int status = fCharStatus.getInt(ch);
            if (fCharHp.getLong(ch) <= 0L || status == 5 || status == 14) continue;
            bosses.add(ch);
        }
        if (bosses.isEmpty()) return;
        lastIndex = (lastIndex + 1) % bosses.size();
        Object target = bosses.get(lastIndex);
        mFocusChar.invoke(myChar, target);
        fCharFocus.set(myChar, target);
        fMobFocus.set(myChar, null);
        fNpcFocus.set(myChar, null);
        fCharManualFocus.setBoolean(null, true);
        fCharFocusLockUntil.setLong(myChar, (Long) mSysTime.invoke(null) + FOCUS_LOCK_MS);
    }

    private FocusBossButton() {}
}
