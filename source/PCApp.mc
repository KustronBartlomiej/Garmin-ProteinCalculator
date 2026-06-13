import Toybox.Application;
import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.Time;
import Toybox.Time.Gregorian;

class PCApp extends Application.AppBase {

    var protein as Number = 0;
    var goal as Number = 150;
    var lastEntry as Number = 0;

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
        var storedGoal = Storage.getValue("goal");
        goal = (storedGoal instanceof Number) ? storedGoal as Number : 150;

        var storedLast = Storage.getValue("lastEntry");
        lastEntry = (storedLast instanceof Number) ? storedLast as Number : 0;

        var todayKey = _getTodayKey();
        var storedDate = Storage.getValue("lastResetDate");

        if ((storedDate instanceof Number) && (storedDate as Number) == todayKey) {
            var storedProtein = Storage.getValue("protein");
            protein = (storedProtein instanceof Number) ? storedProtein as Number : 0;
        } else {
            protein = 0;
            lastEntry = 0;
            Storage.setValue("protein", 0);
            Storage.setValue("lastEntry", 0);
            Storage.setValue("lastResetDate", todayKey);
        }
    }

    function onStop(state as Dictionary?) as Void {
        Storage.setValue("protein", protein);
        Storage.setValue("lastEntry", lastEntry);
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new PCView(), new PCDelegate() ];
    }

    function getGlanceView() as [WatchUi.GlanceView] or [WatchUi.GlanceView, WatchUi.GlanceViewDelegate] or Null {
        return [ new GlanceView() ];
    }

    function addProduct(proteinPer100g as Number, grams as Number) as Void {
        var amount = proteinPer100g * grams / 100;
        lastEntry = amount;
        protein += amount;
        Storage.setValue("protein", protein);
        Storage.setValue("lastEntry", lastEntry);
        WatchUi.requestUpdate();
    }

    function undoLast() as Void {
        if (lastEntry > 0) {
            protein -= lastEntry;
            if (protein < 0) { protein = 0; }
            lastEntry = 0;
            Storage.setValue("protein", protein);
            Storage.setValue("lastEntry", 0);
            WatchUi.requestUpdate();
        }
    }

    function setGoal(newGoal as Number) as Void {
        goal = newGoal;
        Storage.setValue("goal", goal);
        WatchUi.requestUpdate();
    }

    function _getTodayKey() as Number {
        var today = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        var y = (today.year instanceof Number) ? today.year as Number : 0;
        var m = (today.month instanceof Number) ? today.month as Number : 0;
        var d = (today.day instanceof Number) ? today.day as Number : 0;
        return y * 10000 + m * 100 + d;
    }
}

function getApp() as PCApp {
    return Application.getApp() as PCApp;
}
