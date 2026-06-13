import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class GoalPickerView extends WatchUi.View {

    var _tempGoal as Number = 150;

    function initialize() {
        View.initialize();
        _tempGoal = getApp().goal;
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
        _tempGoal = getApp().goal;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;

        dc.setColor(0x080D1C, 0x080D1C);
        dc.clear();

        // Title
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 28 / 260, Graphics.FONT_SMALL, "Daily goal", Graphics.TEXT_JUSTIFY_CENTER);

        // Large number
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy - h * 45 / 260, Graphics.FONT_NUMBER_MEDIUM, _tempGoal.toString(), Graphics.TEXT_JUSTIFY_CENTER);

        // "g"
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy + h * 15 / 260, Graphics.FONT_TINY, "g", Graphics.TEXT_JUSTIFY_CENTER);

        // -10 / +10
        dc.setColor(0x546E7A, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx - w * 72 / 260, cy + h * 5 / 260, Graphics.FONT_SMALL, "-10", Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(0x2196F3, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx + w * 72 / 260, cy + h * 5 / 260, Graphics.FONT_SMALL, "+10", Graphics.TEXT_JUSTIFY_CENTER);

        // Save button
        var btnH = h * 44 / 260;
        var btnW = w * 190 / 260;
        var btnY = h - h * 60 / 260;
        var btnX = cx - btnW / 2;

        dc.setColor(0x1565C0, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(btnX, btnY, btnW, btnH, btnH / 2);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, btnY + h * 11 / 260, Graphics.FONT_SMALL, "Save", Graphics.TEXT_JUSTIFY_CENTER);
    }

    function onHide() as Void {
    }

    function increase() as Void {
        _tempGoal += 10;
        if (_tempGoal > 500) { _tempGoal = 500; }
        WatchUi.requestUpdate();
    }

    function decrease() as Void {
        _tempGoal -= 10;
        if (_tempGoal < 10) { _tempGoal = 10; }
        WatchUi.requestUpdate();
    }

    function save() as Void {
        getApp().setGoal(_tempGoal);
    }
}
