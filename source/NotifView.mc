import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.Graphics;


module Helper {

(:ui :notif)
module UI {

enum NotifType {
    NOTIF_INFO,
    NOTIF_ERROR,
}

class NotifView extends WatchUi.View {
    private var msg as String;
    private var type as NotifType;

    function initialize(msg as String or ResourceId, type as NotifType) {
        View.initialize();
        
        self.msg = msg instanceof String ? msg : loadResource(msg) as String;
        self.type = type;
    }

    function onUpdate(dc as Dc) as Void {
        if (dc has :setAntiAlias) {
            dc.setAntiAlias(true);
        }

        View.onUpdate(dc);

        var accentColor = type == NOTIF_ERROR ? THEME_COLOR_ERROR : THEME_COLOR_BG;
        var textIcon = type == NOTIF_ERROR ? "!" : "i";

        dc.setColor(THEME_COLOR_TXT, accentColor);
        dc.clear();
        dc.drawText(Screen.WIDTH * 0.5, Screen.HEIGHT * 0.45,
            THEME_FONT_SMALL, msg, Graphics.TEXT_JUSTIFY_CENTER);
        dc.fillCircle(Screen.WIDTH * 0.5, 0.25*Screen.HEIGHT, 0.08*Screen.WIDTH);
        
        dc.setColor(accentColor, Graphics.COLOR_WHITE);
        dc.drawText(Screen.WIDTH * 0.5, 0.25*Screen.HEIGHT,
            THEME_FONT_MEDIUM, textIcon, JTEXT_MID);
    }
}

class NotifDlgt extends WatchUi.BehaviorDelegate {

    public function initialize() {
        BehaviorDelegate.initialize();
    }

    public function onBack() as Boolean {
        popView(SLIDE_UP);
        return true;
    }

    public function onNextPage() as Boolean {
        return onBack();
    }
}

} // end of module UI

} // end of module Helper
