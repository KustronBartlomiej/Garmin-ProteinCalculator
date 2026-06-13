import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class GramsEntryView extends WatchUi.View {

    var _grams as Number = 100;
    var _proteinPer100g as Number;

    function initialize(proteinPer100g as Number) {
        View.initialize();
        _proteinPer100g = proteinPer100g;
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;

        dc.setColor(0x080D1C, 0x080D1C);
        dc.clear();

        // Step indicator
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 10 / 260, Graphics.FONT_TINY, "Step 2 of 2", Graphics.TEXT_JUSTIFY_CENTER);

        // Title
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 26 / 260, Graphics.FONT_SMALL, "grams", Graphics.TEXT_JUSTIFY_CENTER);

        // Large gram number
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 52 / 260, Graphics.FONT_NUMBER_MEDIUM, _grams.toString(), Graphics.TEXT_JUSTIFY_CENTER);

        // Preview protein
        var preview = _proteinPer100g * _grams / 100;
        dc.setColor(0x2196F3, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 112 / 260, Graphics.FONT_SMALL, "= " + preview.toString() + " g", Graphics.TEXT_JUSTIFY_CENTER);

        // g/100g reminder
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 142 / 260, Graphics.FONT_XTINY, _proteinPer100g.toString() + " g / 100g", Graphics.TEXT_JUSTIFY_CENTER);

        // -25 / +25
        dc.setColor(0x546E7A, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx - w * 72 / 260, h * 154 / 260, Graphics.FONT_SMALL, "-25", Graphics.TEXT_JUSTIFY_CENTER);
        dc.setColor(0x2196F3, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx + w * 72 / 260, h * 154 / 260, Graphics.FONT_SMALL, "+25", Graphics.TEXT_JUSTIFY_CENTER);

        // Add button
        var btnH = h * 44 / 260;
        var btnW = w * 190 / 260;
        var btnY = h - h * 60 / 260;
        var btnX = cx - btnW / 2;

        dc.setColor(0x2196F3, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(btnX, btnY, btnW, btnH, btnH / 2);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, btnY + h * 11 / 260, Graphics.FONT_SMALL,
            "Add " + preview.toString() + " g",
            Graphics.TEXT_JUSTIFY_CENTER);
    }

    function onHide() as Void {
    }

    function increase() as Void {
        _grams += 25;
        if (_grams > 1000) { _grams = 1000; }
        WatchUi.requestUpdate();
    }

    function decrease() as Void {
        _grams -= 25;
        if (_grams < 25) { _grams = 25; }
        WatchUi.requestUpdate();
    }

    function save() as Void {
        getApp().addProduct(_proteinPer100g, _grams);
    }
}
