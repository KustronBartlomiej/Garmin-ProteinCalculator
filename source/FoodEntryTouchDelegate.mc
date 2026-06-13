import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class FoodEntryTouchDelegate extends WatchUi.InputDelegate {

    var _view as FoodEntryView;

    function initialize(view as FoodEntryView) {
        InputDelegate.initialize();
        _view = view;
    }

    // Left half → decrease, right half → increase, bottom 25% → next
    function onTap(evt as WatchUi.ClickEvent) as Boolean {
        var coords = evt.getCoordinates();
        var tx = coords[0] as Number;
        var ty = coords[1] as Number;
        var s = System.getDeviceSettings();
        var w = s.screenWidth;
        var h = s.screenHeight;

        if (ty > h * 75 / 100) {
            _next();
        } else {
            if (tx < w / 2) { _view.decrease(); } else { _view.increase(); }
        }
        return true;
    }

    function _next() as Void {
        var gramsView = new GramsEntryView(_view.getProteinPer100g());
        WatchUi.pushView(gramsView, new GramsEntryTouchDelegate(gramsView), WatchUi.SLIDE_UP);
    }
}
