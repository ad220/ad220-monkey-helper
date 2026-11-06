import Toybox.Lang;
import Toybox.WatchUi;

module Helper {

(:ui)
module UI {

    (:typecheck(false) :inline)
    function loadString(rez as Symbol) as String {
        return WatchUi.loadResource(Rez.Strings[rez]);
    }

}

} // end of module Helper
