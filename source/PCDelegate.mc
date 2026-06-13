import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class PCDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    // ---- Physical buttons (FR255 + VA5) ----

    function onSelect() as Boolean {
        _openFoodEntry();
        return true;
    }

    function onPreviousPage() as Boolean {
        _openFoodEntry();
        return true;
    }

    function onNextPage() as Boolean {
        getApp().undoLast();
        return true;
    }

    function onMenu() as Boolean {
        _openGoalPicker();
        return true;
    }

    // Vertical touch zones:
    //   0–20%  screen → add (food entry)
    //  20–60%  screen → add (food entry)
    //  60–80%  screen → left half = add / right = goal
    //  80–100% screen → undo last
    function onTap(evt as WatchUi.ClickEvent) as Boolean {
        var coords = evt.getCoordinates();
        var tx = coords[0] as Number;
        var ty = coords[1] as Number;
        var s = System.getDeviceSettings();
        var w = s.screenWidth;
        var h = s.screenHeight;

        if (ty < h * 20 / 100) {
            _openFoodEntry();
        } else if (ty > h * 80 / 100) {
            getApp().undoLast();
        } else if (ty > h * 60 / 100) {
            if (tx < w / 2) {
                _openFoodEntry();
            } else {
                _openGoalPicker();
            }
        } else {
            _openFoodEntry();
        }
        return true;
    }

    function onHold(evt as WatchUi.ClickEvent) as Boolean {
        _openGoalPicker();
        return true;
    }

    function _openFoodEntry() as Void {
        var view = new FoodEntryView();
        if (System.getDeviceSettings().isTouchScreen) {
            WatchUi.pushView(view, new FoodEntryTouchDelegate(view), WatchUi.SLIDE_UP);
        } else {
            WatchUi.pushView(view, new FoodEntryDelegate(view), WatchUi.SLIDE_UP);
        }
    }

    function _openGoalPicker() as Void {
        var view = new GoalPickerView();
        WatchUi.pushView(view, new GoalPickerDelegate(view), WatchUi.SLIDE_UP);
    }
}
