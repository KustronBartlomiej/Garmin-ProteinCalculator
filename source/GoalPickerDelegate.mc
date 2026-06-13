import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class GoalPickerDelegate extends WatchUi.BehaviorDelegate {

    var _view as GoalPickerView;

    function initialize(view as GoalPickerView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    // ---- Physical buttons ----

    function onSelect() as Boolean {
        _view.save();
        WatchUi.popView(WatchUi.SLIDE_DOWN);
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

    // Tap bottom half → Save
    // Tap top half:
    //   x < 50% → -10
    //   x >= 50% → +10
    function onTap(evt as WatchUi.ClickEvent) as Boolean {
        var coords = evt.getCoordinates();
        var tx = coords[0] as Number;
        var ty = coords[1] as Number;
        var s = System.getDeviceSettings();
        var w = s.screenWidth;
        var h = s.screenHeight;

        if (ty > h * 75 / 100) {
            // Bottom area (Save button)
            _view.save();
            WatchUi.popView(WatchUi.SLIDE_DOWN);
        } else {
            // Top area: left = -10, right = +10
            if (tx < w / 2) {
                _view.decrease();
            } else {
                _view.increase();
            }
        }
        return true;
    }
}
