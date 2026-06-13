import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class GramsEntryTouchDelegate extends WatchUi.InputDelegate {

    var _view as GramsEntryView;

    function initialize(view as GramsEntryView) {
        InputDelegate.initialize();
        _view = view;
    }

    // Left half → decrease, right half → increase, bottom 25% → save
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
