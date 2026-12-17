package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.View;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/** Original player artwork with an independently animated locator pulse. */
public final class CastlevaniaPlayerMarker {
    private static final Map<View, Map<String, Bitmap>> SPRITES = new WeakHashMap<>();
    private CastlevaniaPlayerMarker() {}
    public static void draw(Canvas canvas, View view, String game, String character,
                            float x, float y, float zoom, boolean flipX, boolean flipY) {
        Map<String, Bitmap> sprites = SPRITES.get(view);
        if (sprites == null) { sprites = new HashMap<>(); SPRITES.put(view, sprites); }
        Bitmap sprite = sprites.get(character);
        if (sprite == null) {
            try (InputStream input = view.getContext().getAssets().open("games/" + game + "/sprites/" + character + "_idle.png")) {
                sprite = BitmapFactory.decodeStream(input);
                if (sprite == null) throw new IOException("Invalid player sprite");
                sprites.put(character, sprite);
            } catch (IOException error) { throw new IllegalStateException("Player artwork unavailable", error); }
        }
        float density = view.getResources().getDisplayMetrics().density;
        float height = sprite.getHeight() * zoom, width = sprite.getWidth() * zoom;
        float cy = y - height / 2;
        float phase = (SystemClock.uptimeMillis() % 1400) / 1400f;
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setStyle(Paint.Style.STROKE); paint.setStrokeWidth(1.5f * density);
        paint.setColor(Color.argb((int)(190 * (1 - phase)), 255, 70, 70));
        canvas.drawCircle(x, cy, height * .55f + 10 * density * phase, paint);
        paint.setStyle(Paint.Style.FILL); paint.setColor(Color.WHITE); paint.setFilterBitmap(false);
        canvas.save(); canvas.translate(x, cy); canvas.scale(flipX ? -1 : 1, flipY ? -1 : 1);
        canvas.drawBitmap(sprite, null, new RectF(-width / 2, -height / 2, width / 2, height / 2), paint);
        canvas.restore(); view.postInvalidateOnAnimation();
    }
    public static void drawNathan(Canvas canvas, View view, float x, float y, float zoom) {
        boolean left = com.chimeragaming.pixelnavigator.games.castlevaniacotm.CotmCoordinates.facingLeft();
        draw(canvas, view, "castlevania_circle_of_the_moon", "nathan", x, y, zoom / 4, left, false);
    }
}
