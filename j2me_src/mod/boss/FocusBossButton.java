package mod.boss;

import java.util.Vector;
import javax.microedition.lcdui.Image;
import mod.XAccess;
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
            if (XAccess.getTouchAnalog() != 1) {
                pressed = false;
                return;
            }
            locate(center);
            pressed = XAccess.callIsPtrHoldIn(center[0] - 16, center[1] - 16, 32, 32) && canFocus() && !findBosses().isEmpty();
            if (!pressed) return;
            XAccess.setPtrDown(false);
            if (XAccess.getPtrClick() && XAccess.getPtrRelease()) {
                XAccess.setPtrRelease(false);
                XAccess.setPtrClick(false);
                pressed = false;
                focusNext();
            }
        } catch (Throwable t) {
            ModLog.logError("FocusBossButton.handleTouch", t);
        }
    }

    private static boolean canFocus() throws Exception {
        Object myChar = XAccess.callGetMyChar();
        return myChar != null && XAccess.getCharStatus(myChar) != 14;
    }

    public static void paint(Object graphics) {
        try {
            if (graphics == null || findBosses().isEmpty()) return;
            locate(center);
            int x = center[0];
            int y = center[1];
            Object background = pressed ? XAccess.getBtnImgFocus() : XAccess.getBtnImgNormal();
            if (background != null) XAccess.callXrinDrawImg(graphics, (Image) background, x, y, 3);
            Object image = getIcon(Math.max(1, XAccess.getZoomLevel()));
            if (image != null) XAccess.callXrinDrawImg(graphics, (Image) image, x, pressed ? y + 1 : y, 3);
        } catch (Throwable t) {
            ModLog.logError("FocusBossButton.paint", t);
        }
    }

    private static void locate(int[] out) throws Exception {
        int peaX = XAccess.getPeaX() + 20;
        int peaY = XAccess.getPeaY() + 24;
        int gameH = XAccess.getGameH();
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
            Image img = Image.createRGBImage(pixels, size, size, true);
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

    private static Vector findBosses() throws Exception {
        Vector bosses = new Vector();
        Object myChar = XAccess.callGetMyChar();
        xfi1 chars = XAccess.getMapChars();
        if (myChar == null || chars == null) return bosses;
        Object myPet = XAccess.getMyPet();
        int myId = XAccess.getCharId(myChar);
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt(i);
            if (ch == null || ch == myChar || ch == myPet) continue;
            int id = XAccess.getCharId(ch);
            if (id >= 0 || id == -myId) continue;
            int status = XAccess.getCharStatus(ch);
            if (XAccess.getCharHp(ch) <= 0L || status == 5 || status == 14) continue;
            bosses.addElement(ch);
        }
        return bosses;
    }

    private static void focusNext() throws Exception {
        Vector bosses = findBosses();
        if (bosses.isEmpty()) return;
        Object myChar = XAccess.callGetMyChar();
        lastIndex = (lastIndex + 1) % bosses.size();
        Object target = bosses.elementAt(lastIndex);
        XAccess.callCharFocusManual(myChar, target);
        XAccess.setCharFocus(myChar, target);
        XAccess.setMobFocus(myChar, null);
        XAccess.setNpcFocus(myChar, null);
        XAccess.setCharManualFocus(true);
        XAccess.setCharFocusLockUntil(myChar, XAccess.callSysTime() + FOCUS_LOCK_MS);
    }

    private FocusBossButton() {}
}
