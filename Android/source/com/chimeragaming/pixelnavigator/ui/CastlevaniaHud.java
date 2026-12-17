package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Canvas;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

/** Adapts the shared artwork to the Castlevania navigation. */
public final class CastlevaniaHud {
    private CastlevaniaHud() {}
    private static Object field(View view, String name) throws ReflectiveOperationException {
        Field field = view.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.get(view);
    }
    public static void expand(View view, int height) {
        try {
            float scale = (Float)field(view, "artScale");
            Rect content = (Rect)field(view, "contentRect");
            int sideInset = Math.round(3 * scale);
            content.left += sideInset;
            content.right -= sideInset;
            content.bottom = Math.max(content.top, height - Math.round(16 * scale));
            ((Rect)field(view, "hubRect")).setEmpty();
            ((View)field(view, "hubHit")).setVisibility(View.GONE);
            ViewGroup panel = (ViewGroup)field(view, "content");
            panel.setClipChildren(true);
            panel.setClipToPadding(true);
            final float radius = 12 * scale;
            panel.setOutlineProvider(new ViewOutlineProvider() {
                @Override public void getOutline(View panel, Outline outline) {
                    outline.setRoundRect(0, 0, panel.getWidth(), panel.getHeight(), radius);
                }
            });
            panel.setClipToOutline(true);
        } catch (ReflectiveOperationException error) {
            throw new IllegalStateException("Castlevania HUD geometry unavailable", error);
        }
    }
    public static List<RectF> navigationBounds(View view) {
        try {
            Object layout = field(view, "layout");
            @SuppressWarnings("unchecked") List<RectF> original =
                    (List<RectF>)layout.getClass().getMethod("getNav").invoke(layout);
            if (!(Boolean)layout.getClass().getMethod("getWide").invoke(layout)) return original;
            float scale = (Float)field(view, "artScale"), artTop = (Float)field(view, "artTop");
            float top = 10, bottom = (view.getMeasuredHeight() - artTop) / scale - 13;
            float gap = 12, height = (bottom - top - 2 * gap) / 3;
            List<RectF> bounds = new ArrayList<>();
            for (int index = 0; index < 3; index++) {
                RectF button = original.get(index);
                float y = top + index * (height + gap);
                bounds.add(new RectF(button.left, y, button.right, y + height));
            }
            return bounds;
        } catch (ReflectiveOperationException error) {
            throw new IllegalStateException("Castlevania HUD navigation unavailable", error);
        }
    }
    public static void coverFooter(Canvas canvas, View view) {
        try {
            Object layout = field(view, "layout");
            RectF hub = (RectF)layout.getClass().getMethod("getHub").invoke(layout);
            float scale = (Float)field(view, "artScale");
            float top = (Float)field(view, "artTop") + (hub.top - 8) * scale;
            Paint paint = new Paint();
            paint.setColor(Color.rgb(2, 7, 17));
            canvas.drawRect(0, top, view.getWidth(), view.getHeight(), paint);
            // Extend the original panel with its existing corners and border intact.
            RectF status = (RectF)layout.getClass().getMethod("getStatus").invoke(layout);
            RectF content = (RectF)layout.getClass().getMethod("getContent").invoke(layout);
            boolean wide = (Boolean)layout.getClass().getMethod("getWide").invoke(layout);
            Bitmap frame = (Bitmap)field(view, wide ? "topFrame" : "bottomFrame");
            Rect source = new Rect(Math.round(Math.min(status.left, content.left) - 5),
                    Math.round(status.top - 5), Math.round(Math.max(status.right, content.right) + 5),
                    Math.round(content.bottom + 7));
            float left = (Float)field(view, "artLeft"), artTop = (Float)field(view, "artTop");
            RectF target = new RectF(left + source.left * scale, artTop + source.top * scale,
                    left + source.right * scale, view.getHeight() - 8 * scale);
            if (wide) {
                canvas.drawRect(0, 0, target.left, view.getHeight(), paint);
                @SuppressWarnings("unchecked") List<RectF> original =
                        (List<RectF>)layout.getClass().getMethod("getNav").invoke(layout);
                List<RectF> navigation = navigationBounds(view);
                for (int index = 0; index < 3; index++) {
                    RectF button = original.get(index), bounds = navigation.get(index);
                    Rect crop = new Rect(Math.round(button.left - 5), Math.round(button.top - 5),
                            Math.round(button.right + 5), Math.round(button.bottom + 5));
                    RectF destination = new RectF(left + (bounds.left - 5) * scale,
                            artTop + (bounds.top - 5) * scale, left + (bounds.right + 5) * scale,
                            artTop + (bounds.bottom + 5) * scale);
                    drawPanel(canvas, frame, crop, destination, scale);
                }
            }
            drawPanel(canvas, frame, source, target, scale);
        } catch (ReflectiveOperationException error) {
            throw new IllegalStateException("Castlevania HUD artwork unavailable", error);
        }
    }
    private static void drawPanel(Canvas canvas, Bitmap frame, Rect source, RectF target, float scale) {
        int corner = 24;
        int[] x = {source.left, source.left + corner, source.right - corner, source.right};
        int[] y = {source.top, source.top + corner, source.bottom - corner, source.bottom};
        float edge = corner * scale;
        float[] tx = {target.left, target.left + edge, target.right - edge, target.right};
        float[] ty = {target.top, target.top + edge, target.bottom - edge, target.bottom};
        Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG);
        for (int row = 0; row < 3; row++) for (int column = 0; column < 3; column++)
            canvas.drawBitmap(frame, new Rect(x[column], y[row], x[column + 1], y[row + 1]),
                    new RectF(tx[column], ty[row], tx[column + 1], ty[row + 1]), paint);
    }
    private static String text(Object object, String method) throws ReflectiveOperationException {
        return (String)object.getClass().getMethod(method).invoke(object);
    }
    private static String fit(String text, float width, Paint paint) {
        if (paint.measureText(text) <= width) return text;
        while (text.length() > 0 && paint.measureText(text + "...") > width)
            text = text.substring(0, text.length() - 1);
        return text.isEmpty() ? "" : text + "...";
    }
    public static void drawStatus(Canvas canvas, View view, Object telemetry) {
        try {
            Object layout = field(view, "layout");
            RectF original = (RectF)layout.getClass().getMethod("getStatus").invoke(layout);
            boolean wide = (Boolean)layout.getClass().getMethod("getWide").invoke(layout);
            float scale = (Float)field(view, "artScale");
            float artLeft = (Float)field(view, "artLeft"), artTop = (Float)field(view, "artTop");
            RectF row = new RectF(artLeft + original.left * scale, artTop + original.top * scale,
                    artLeft + original.right * scale, artTop + original.bottom * scale);
            float left = row.left + 14 * scale, right = row.right - 14 * scale, gap = 14 * scale;
            Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
            paint.setTextSize((wide ? 18 : 16) * scale);
            float baseline = row.centerY() - (paint.ascent() + paint.descent()) / 2;
            String coordinates = text(telemetry, "getItemSummary");
            paint.setColor(Color.LTGRAY); paint.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText(coordinates, right, baseline, paint);
            float coordinateLeft = right - paint.measureText(coordinates) - gap;
            paint.setTextAlign(Paint.Align.LEFT);
            String status = text(telemetry, "getStatus");
            float statusWidth = Math.min(paint.measureText(status) + gap, (right - left) * .22f);
            float titleWidth = (right - left) * .33f;
            float statusLeft = left + titleWidth + gap;
            paint.setTypeface(Typeface.DEFAULT_BOLD); paint.setTextSize((wide ? 23 : 20) * scale);
            paint.setColor(Color.WHITE);
            canvas.drawText(fit(text(field(view, "game"), "getDisplayName"), titleWidth, paint), left, baseline, paint);
            paint.setTypeface(Typeface.DEFAULT); paint.setTextSize((wide ? 18 : 16) * scale);
            paint.setColor(status.equals("Live") ? Color.rgb(79, 205, 108) : Color.rgb(240, 171, 45));
            canvas.drawText(fit(status, statusWidth, paint), statusLeft, baseline, paint);
            float locationLeft = statusLeft + statusWidth + gap;
            paint.setColor(Color.LTGRAY);
            canvas.drawText(fit(text(telemetry, "getLocation"), Math.max(0, coordinateLeft - locationLeft), paint),
                    locationLeft, baseline, paint);
        } catch (ReflectiveOperationException error) {
            throw new IllegalStateException("Castlevania HUD status unavailable", error);
        }
    }
    public static void drawHubIcon(Canvas canvas, float x, float y, float radius) {
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(Color.rgb(223, 212, 179));
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1, radius / 9));
        Path path = new Path();
        path.moveTo(x - radius, y); path.lineTo(x, y - radius);
        path.lineTo(x + radius, y); path.moveTo(x - radius * .7f, y - radius * .3f);
        path.lineTo(x - radius * .7f, y + radius); path.lineTo(x + radius * .7f, y + radius);
        path.lineTo(x + radius * .7f, y - radius * .3f);
        canvas.drawPath(path, paint);
    }
}
