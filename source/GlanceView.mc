import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class GlanceView extends WatchUi.GlanceView {

    function initialize() {
        GlanceView.initialize();
    }

    function onUpdate(dc as Dc) as Void {
        var app = getApp();
        var protein = app.protein;
        var goal = app.goal;
        var pct = (goal > 0) ? (protein * 100 / goal) : 0;
        var overGoal = protein > goal;

        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;

        // Match background to system glance container color (~0x1C1C1C)
        dc.setColor(0x1C1C1C, 0x1C1C1C);
        dc.clear();

        var accentColor = overGoal ? 0x40C4FF : 0x2196F3;
        var pctCapped = pct > 100 ? 100 : pct;

        var margin = 4;
        var barH = 8;
        var barW = w - margin * 2;
        var barY = cy;

        // % above bar
        var pctText = overGoal ? "goal reached!" : pct.toString() + "%";
        dc.setColor(accentColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, barY - 46, Graphics.FONT_SMALL,
            pctText,
            Graphics.TEXT_JUSTIFY_CENTER);

        // Progress bar — rectangular (Garmin style)
        dc.setColor(0x1A2A50, Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(margin, barY, barW, barH);

        if (pctCapped > 0) {
            var fill = pctCapped >= 100 ? barW : (barW * pctCapped / 100);
            if (fill < 2) { fill = 2; }
            dc.setColor(accentColor, Graphics.COLOR_TRANSPARENT);
            dc.fillRectangle(margin, barY, fill, barH);
        }

        // Protein left, goal right — below bar
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(margin, barY + barH + 2, Graphics.FONT_MEDIUM,
            protein.toString(),
            Graphics.TEXT_JUSTIFY_LEFT);
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(w - margin, barY + barH + 2, Graphics.FONT_MEDIUM,
            goal.toString(),
            Graphics.TEXT_JUSTIFY_RIGHT);
    }
}
