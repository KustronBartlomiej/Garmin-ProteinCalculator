import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class GramsEntryDelegate extends WatchUi.BehaviorDelegate {

    var _view as GramsEntryView;

    function initialize(view as GramsEntryView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    // ---- Physical buttons ----

    function onSelect() as Boolean {
        _save();
        return true;
    }

    function onPreviousPage() as Boolean {
        _view.increase();
        return true;
    }

    function onNextPage() as Boolean {
        _view.decrease();
        return true;
    }

    // Tap bottom → Save, top left = -25, top right = +25
    function onTap(evt as WatchUi.ClickEvent) as Boolean {
        var coords = evt.getCoordinates();
        var tx = coords[0] as Number;
        var ty = coords[1] as Number;
        var s = System.getDeviceSettings();
        var w = s.screenWidth;
        var h = s.screenHeight;

        if (ty > h * 75 / 100) {
            _save();
        } else {
            if (tx < w / 2) { _view.decrease(); } else { _view.increase(); }
        }
        return true;
    }

    function _save() as Void {
        _view.save();
        WatchUi.popView(WatchUi.SLIDE_DOWN);
        WatchUi.popView(WatchUi.SLIDE_DOWN);
    }
}
