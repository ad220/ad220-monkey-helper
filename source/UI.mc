import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.Graphics;

module Helper {

(:ui)
module UI {

    (:ui_defaults) const THEME_COLOR_BG        = Graphics.COLOR_BLACK;
    (:ui_defaults) const THEME_COLOR_TXT       = Graphics.COLOR_WHITE;
    (:ui_defaults) const THEME_COLOR_PRIM      = Graphics.COLOR_ORANGE;
    (:ui_defaults) const THEME_COLOR_SECOND    = Graphics.COLOR_BLUE;
    (:ui_defaults) const THEME_COLOR_ERROR     = Graphics.COLOR_RED;
    (:ui_defaults) const THEME_FONT_LARGE      = Graphics.FONT_MEDIUM;
    (:ui_defaults) const THEME_FONT_MEDIUM     = Graphics.FONT_SMALL;
    (:ui_defaults) const THEME_FONT_SMALL      = Graphics.FONT_XTINY;

    const JTEXT_MID = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;

    (:typecheck(false) :inline)
    function loadString(rez as Symbol) as String {
        return WatchUi.loadResource(Rez.Strings[rez]);
    }

    (:inline :api5)
    function enableAA(dc as Dc) as Void {
        dc.setAntiAlias(true);
    }

    (:inline :not_api5)
    function enableAA(dc as Dc) as Void {}

}

} // end of module Helper
