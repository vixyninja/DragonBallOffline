package mod.boss;

import java.util.Vector;
import javax.microedition.lcdui.Image;
import mod.XAccess;
import mod.core.ModLog;
import x.xfi1;

public final class FocusBossButton {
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
            int bx = center[0];
            int by = center[1];
            boolean inside = XAccess.callIsPtrHoldIn(bx - 16, by - 16,
                    32, 32);
            if (inside) {
                Object myChar = XAccess.callGetMyChar();
                if (myChar == null || (XAccess.getCharStatus(myChar) == 14)) {
                    pressed = false;
                    return;
                }
                pressed = true;
                XAccess.setPtrDown(false);
                boolean isClick = XAccess.getPtrClick();
                boolean isRel = XAccess.getPtrRelease();
                if (isClick && isRel) {
                    XAccess.setPtrRelease(false);
                    XAccess.setPtrClick(false);
                    XAccess.setPtrDown(false);
                    pressed = false;
                    focusNext();
                }
            } else {
                pressed = false;
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.handleFocusBossNativeTouch", t);
        }
    }

    public static void paint(Object xrinObj) {
        try {
            
            if (xrinObj == null) return;
            locate(center);
            int bx = center[0];
            int by = center[1];
            Object btnImg = (pressed)
                    ? XAccess.getBtnImgFocus()
                    : (XAccess.getBtnImgNormal());
            if (btnImg != null) {
                XAccess.callXrinDrawImg(xrinObj, (Image) btnImg, bx, by, 3);
            }
            int zoom = Math.max(1, XAccess.getZoomLevel());
            Object iconImg = getIcon(zoom);
            if (iconImg != null) {
                int iy = pressed ? (by + 1) : by;
                XAccess.callXrinDrawImg(xrinObj, (Image) iconImg, bx, iy, 3);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.paintFocusBossNative", t);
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
        if (zoom < 1) zoom = 1;
        if (icon != null && iconZoom == zoom) {
            return icon;
        }
        try {
            String[] sprite = new String[] {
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
            int srcW = 16;
            int srcH = 16;
            int dstW = srcW * zoom;
            int dstH = srcH * zoom;
            int[] pixels = new int[dstW * dstH];
            for (int y = 0; y < srcH; y++) {
                String row = sprite[y];
                for (int x = 0; x < srcW; x++) {
                    char ch = row.charAt(x);
                    int col = 0x00000000;
                    if (ch == 'K') col = 0xFF1A0808;
                    else if (ch == 'C') col = 0xFFFFF59D;
                    else if (ch == 'H') col = 0xFFFFCA28;
                    else if (ch == 'W') col = 0xFFFFF8E1;
                    else if (ch == 'S') col = 0xFFE0D2B8;
                    else if (ch == 'R') col = 0xFFFF1744;
                    else if (ch == 'D') col = 0xFFB71C1C;
                    if (col == 0) continue;
                    int by = y * zoom;
                    int bx = x * zoom;
                    for (int dy = 0; dy < zoom; dy++) {
                        int rowOff = (by + dy) * dstW + bx;
                        for (int dx = 0; dx < zoom; dx++) {
                            pixels[rowOff + dx] = col;
                        }
                    }
                }
            }
            Image img = Image.createRGBImage(pixels, dstW, dstH, true);
            if (img != null) {
                icon = img;
                iconZoom = zoom;
            }
            return img;
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.getFocusBossNativeIcon", t);
            return null;
        }
    }

    private static void focusNext() {
        try {
            Object myChar = XAccess.callGetMyChar();
            if (myChar == null) return;
            Object myPet = XAccess.getMyPet();
            int myId = XAccess.getCharId(myChar);
            xfi1 chars = XAccess.getMapChars();
            if (chars == null || chars.isEmpty()) {
                return;
            }
            Vector bosses = new Vector();
            int n = chars.size();
            for (int i = 0; i < n; i++) {
                Object c = chars.elementAt(i);
                if (c == null || c == myChar || c == myPet) continue;
                int cid = XAccess.getCharId(c);
                if (cid >= 0 || cid == -myId) continue;
                long hp = XAccess.getCharHp(c);
                int st = XAccess.getCharStatus(c);
                if (hp <= 0L || st == 5 || st == 14) continue;
                bosses.addElement(c);
            }
            if (bosses.isEmpty()) {
                return;
            }
            lastIndex = (lastIndex + 1) % bosses.size();
            Object target = bosses.elementAt(lastIndex);
            XAccess.callCharFocusManual(myChar, target);
            XAccess.setCharFocus(myChar, target);
            XAccess.setMobFocus(myChar, null);
            XAccess.setNpcFocus(myChar, null);
            XAccess.setCharManualFocus(true);
            long nowMs = XAccess.callSysTime();
            XAccess.setCharFocusLockUntil(myChar, nowMs + 30000L);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.focusNextBoss", t);
        }
    }

    private FocusBossButton() {}
}
