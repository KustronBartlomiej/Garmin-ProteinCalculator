import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class FoodEntryDelegate extends WatchUi.BehaviorDelegate {

    var _view as FoodEntryView;

    function initialize(view as FoodEntryView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    // ---- Physical buttons ----

    function onSelect() as Boolean {
        _next();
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

    // Tap bottom → Next, top left = -5, top right = +5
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
        WatchUi.pushView(gramsView, new GramsEntryDelegate(gramsView), WatchUi.SLIDE_UP);
    }
}
