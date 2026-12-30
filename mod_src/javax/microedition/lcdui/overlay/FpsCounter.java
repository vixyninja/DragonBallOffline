package javax.microedition.lcdui.overlay;

import android.view.View;
import javax.microedition.lcdui.graphics.CanvasWrapper;

public class FpsCounter extends FpsCountes {
    public FpsCounter(View view) {
        super(view);
    }

    @Override
    public void increment() {
    }

    @Override
    public void paint(CanvasWrapper g) {
    }
}
