package com.chimeragaming.pixelnavigator.games.jak;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

final class PrecursorWorldView extends View {
    private static final int BACKGROUND = 0xff020711;
    private static final int PLAYER = 0xff44e3a0;
    private static final float DETAIL_ZOOM = 5f;
    private static final float MAX_ZOOM = 48f;
    private static final int THUMBNAIL_SAMPLE = 8;
    private static final ExecutorService DECODER = Executors.newSingleThreadExecutor(task -> {
        Thread thread = new Thread(() -> {
            android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
            task.run();
        }, "Precursor world thumbnails");
        thread.setDaemon(true);
        return thread;
    });

    interface Listener {
        void cameraChanged();
        void drawLiveDetail(Canvas canvas);
        void inspect(float x, float y);
    }

    static final class Entry {
        final String id, name, image;
        final RectF bounds;
        final float originX, originZ, unitsToAtlasX, unitsToAtlasZ;
        final int oceanColor;

        Entry(String id, String name, String image, float left, float top, float right, float bottom,
                float originX, float originZ, float unitsToAtlasX, float unitsToAtlasZ) {
            this(id, name, image, left, top, right, bottom, originX, originZ, unitsToAtlasX, unitsToAtlasZ, 0);
        }

        Entry(String id, String name, String image, float left, float top, float right, float bottom,
                float originX, float originZ, float unitsToAtlasX, float unitsToAtlasZ, int oceanColor) {
            this.id = id;
            this.name = name;
            this.image = image;
            bounds = new RectF(left, top, right, bottom);
            this.originX = originX;
            this.originZ = originZ;
            this.unitsToAtlasX = unitsToAtlasX;
            this.unitsToAtlasZ = unitsToAtlasZ;
            this.oceanColor = oceanColor;
        }
    }

    private static final class Tile {
        final Entry entry;
        final RectF label = new RectF();
        Bitmap thumbnail;
        boolean decoded;

        Tile(Entry entry) {
            this.entry = entry;
        }
    }

    private final Listener listener;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF world = new RectF();
    private final RectF viewport = new RectF();
    private final RectF rect = new RectF();
    private final Map<String, Tile> tiles = new LinkedHashMap<>();
    private final List<Tile> art = new ArrayList<>();
    private Map<String, Integer> oceanColors;
    private final Map<String, Integer> visibleDetail = new LinkedHashMap<>();
    private final List<RectF> drawnLabels = new ArrayList<>();
    private final Handler main = new Handler(Looper.getMainLooper());
    private final GestureDetector gestures;
    private final ScaleGestureDetector pinch;
    private final float density;
    private PrecursorWorldTiles detail;
    private Future<?> loading;
    private int loadGeneration;
    private float fit = 1f;
    private float zoom = 1f;
    private float panX, panY, pinchX, pinchY;
    private float playerX, playerY;
    private Tile player;
    private boolean usedPinch, follow, playerMarkerVisible = true;
    private boolean labelsDirty = true;

    PrecursorWorldView(Context context, Listener listener) {
        super(context);
        this.listener = listener;
        density = getResources().getDisplayMetrics().density;
        setContentDescription("Precursor Legacy world map");
        setClickable(true);
        setFocusable(true);
        pinch = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScaleBegin(ScaleGestureDetector detector) {
                usedPinch = true;
                follow = false;
                pinchX = detector.getFocusX();
                pinchY = detector.getFocusY();
                return true;
            }

            @Override public boolean onScale(ScaleGestureDetector detector) {
                float next = Math.max(1f, Math.min(MAX_ZOOM, zoom * detector.getScaleFactor()));
                float ratio = next / zoom;
                float focusX = detector.getFocusX(), focusY = detector.getFocusY();
                panX = focusX - viewport.centerX() + (viewport.centerX() + panX - pinchX) * ratio;
                panY = focusY - viewport.centerY() + (viewport.centerY() + panY - pinchY) * ratio;
                pinchX = focusX;
                pinchY = focusY;
                zoom = next;
                constrainPan();
                cameraChanged();
                return true;
            }
        });
        pinch.setQuickScaleEnabled(false);
        gestures = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) {
                return true;
            }

            @Override public boolean onScroll(MotionEvent first, MotionEvent last, float dx, float dy) {
                if (!usedPinch && zoom > 1f) {
                    follow = false;
                    panX -= dx;
                    panY -= dy;
                    constrainPan();
                    cameraChanged();
                }
                return true;
            }

            @Override public boolean onSingleTapUp(MotionEvent event) {
                if (usedPinch || zoom >= DETAIL_ZOOM) return true;
                float x = event.getX(), y = event.getY();
                for (Tile tile : tiles.values()) {
                    if (tile.label.contains(x, y)) {
                        performClick();
                        focusScene(tile.entry.id);
                        return true;
                    }
                }
                return true;
            }

            @Override public boolean onDoubleTap(MotionEvent event) {
                resetCamera();
                return true;
            }

            @Override public void onLongPress(MotionEvent event) {
                if (!usedPinch && zoom >= DETAIL_ZOOM) listener.inspect(event.getX(), event.getY());
            }
        });
    }

    void setWorld(List<Entry> entries, List<Entry> images) {
        stopLoading();
        closeDetail();
        tiles.clear();
        art.clear();
        Map<String, Integer> colors = new LinkedHashMap<>();
        world.setEmpty();
        player = null;
        for (Entry entry : entries) {
            if (entry.bounds.isEmpty()) continue;
            tiles.put(entry.id, new Tile(entry));
            world.union(entry.bounds);
        }
        for (Entry entry : images) {
            art.add(new Tile(entry));
            if (entry.oceanColor != 0) colors.put(entry.image, entry.oceanColor);
        }
        oceanColors = colors;
        fitWorld();
        resetCamera();
        startLoading();
    }

    void setPlayer(String scene, float x, float z) {
        Tile tile = tiles.get(scene);
        if (tile == null || !Float.isFinite(x) || !Float.isFinite(z)) {
            if (player != null) {
                player = null;
                labelsDirty = true;
                invalidate();
            }
            return;
        }
        Entry entry = tile.entry;
        float atlasX = entry.bounds.left + (x - entry.originX) * entry.unitsToAtlasX;
        float atlasY = entry.bounds.top + (z - entry.originZ) * entry.unitsToAtlasZ;
        // Adjacent outdoor scenes share native coordinates across their seams.
        RectF extent = entry.bounds.left == entry.originX && entry.bounds.top == entry.originZ ? world : entry.bounds;
        atlasX = Math.max(extent.left, Math.min(extent.right, atlasX));
        atlasY = Math.max(extent.top, Math.min(extent.bottom, atlasY));
        float pixels = fit * zoom;
        if (player != tile || Math.abs(atlasX - playerX) * pixels >= .5f
                || Math.abs(atlasY - playerY) * pixels >= .5f) {
            labelsDirty |= player != tile;
            player = tile;
            playerX = atlasX;
            playerY = atlasY;
            if (follow) center(playerX, playerY);
            if (zoom < DETAIL_ZOOM) invalidate();
        }
        if (zoom >= DETAIL_ZOOM) invalidate();
    }

    void setPlayerMarkerVisible(boolean visible) {
        if (visible == playerMarkerVisible) return;
        playerMarkerVisible = visible;
        invalidate();
    }

    void resetCamera() {
        zoom = 1f;
        follow = false;
        panX = panY = 0f;
        cameraChanged();
    }

    void focusScene(String id) {
        Tile tile = tiles.get(id);
        if (tile == null) return;
        RectF bounds = tile.entry.bounds;
        float sceneFit = Math.min(viewport.width() / bounds.width(), viewport.height() / bounds.height());
        zoom = Math.min(MAX_ZOOM, Math.max(DETAIL_ZOOM, sceneFit * .86f / fit));
        follow = false;
        center(bounds.centerX(), bounds.centerY());
        cameraChanged();
    }

    void findPlayer() {
        if (player == null) return;
        zoom = Math.max(zoom, DETAIL_ZOOM * 1.5f);
        follow = true;
        center(playerX, playerY);
        cameraChanged();
    }

    boolean showsLiveDetail(String id) {
        Tile tile = tiles.get(id);
        if (zoom < DETAIL_ZOOM || tile == null) return false;
        screenBounds(tile.entry);
        return RectF.intersects(rect, viewport);
    }

    boolean project(String id, float x, float z, float[] result) {
        Tile tile = tiles.get(id);
        if (tile == null) return false;
        Entry entry = tile.entry;
        result[0] = xOnScreen(entry.bounds.left + (x - entry.originX) * entry.unitsToAtlasX);
        result[1] = yOnScreen(entry.bounds.top + (z - entry.originZ) * entry.unitsToAtlasZ);
        return true;
    }

    float pixelsPerUnit() {
        return fit * zoom;
    }

    float markerZoom() {
        return Math.max(1f, zoom / DETAIL_ZOOM);
    }

    private void center(float x, float y) {
        panX = (world.centerX() - x) * pixelsPerUnit();
        panY = (world.centerY() - y) * pixelsPerUnit();
        constrainPan();
        labelsDirty = true;
    }

    private void cameraChanged() {
        labelsDirty = true;
        invalidate();
        listener.cameraChanged();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        startLoading();
    }

    @Override protected void onDetachedFromWindow() {
        stopLoading();
        closeDetail();
        super.onDetachedFromWindow();
    }

    @Override protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (tiles == null) return;
        if (isShown()) startLoading();
        else {
            if (loading != null) stopLoading();
            closeDetail();
        }
    }

    private void startLoading() {
        if (!isAttachedToWindow() || !isShown() || loading != null) return;
        List<Tile> remaining = new ArrayList<>();
        for (Tile tile : art) if (!tile.decoded) remaining.add(tile);
        if (remaining.isEmpty()) return;
        int generation = loadGeneration;
        AssetManager assets = getContext().getAssets();
        loading = DECODER.submit(() -> {
            for (Tile tile : remaining) {
                if (Thread.currentThread().isInterrupted()) return;
                Bitmap thumbnail = thumbnail(assets, tile.entry);
                main.post(() -> {
                    if (generation != loadGeneration) {
                        if (thumbnail != null) thumbnail.recycle();
                        return;
                    }
                    tile.thumbnail = thumbnail;
                    tile.decoded = true;
                    invalidate();
                });
            }
            main.post(() -> {
                if (generation == loadGeneration) loading = null;
            });
        });
    }

    private void stopLoading() {
        loadGeneration++;
        if (loading == null) return;
        loading.cancel(true);
        loading = null;
    }

    private static Bitmap thumbnail(AssetManager assets, Entry entry) {
        try {
            return bitmap(assets, entry.image, THUMBNAIL_SAMPLE, entry.oceanColor);
        } catch (IOException missing) {
            return null;
        }
    }

    private static Bitmap bitmap(AssetManager assets, String path, int sample, int oceanColor) throws IOException {
        if (path.isEmpty()) return null;
        if (oceanColor != 0) return PrecursorWorldSurface.layer(assets, path, sample, oceanColor);
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        options.inSampleSize = sample;
        try (InputStream stream = GameAssetOpener.open(assets, path)) {
            return BitmapFactory.decodeStream(stream, null, options);
        }
    }

    private void closeDetail() {
        if (detail == null) return;
        detail.close();
        detail = null;
    }

    @Override protected void onSizeChanged(int width, int height, int oldWidth, int oldHeight) {
        float side = Math.min(dp(24), width * .08f);
        float top = Math.min(dp(58), height * .18f);
        viewport.set(side, top, width - side, height - side);
        fitWorld();
        if (follow && player != null) center(playerX, playerY);
        else constrainPan();
        cameraChanged();
    }

    private void fitWorld() {
        if (!world.isEmpty() && !viewport.isEmpty()) {
            fit = Math.min(viewport.width() / world.width(), viewport.height() / world.height()) * .9f;
        }
    }

    private void constrainPan() {
        float rangeX = world.width() * fit * (zoom - 1f) * .5f;
        float rangeY = world.height() * fit * (zoom - 1f) * .5f;
        panX = Math.max(-rangeX, Math.min(rangeX, panX));
        panY = Math.max(-rangeY, Math.min(rangeY, panY));
    }

    private float dp(float value) {
        return value * density;
    }

    private float xOnScreen(float x) {
        return viewport.centerX() + panX + (x - world.centerX()) * fit * zoom;
    }

    private float yOnScreen(float y) {
        return viewport.centerY() + panY + (y - world.centerY()) * fit * zoom;
    }

    private void screenBounds(Entry entry) {
        RectF bounds = entry.bounds;
        rect.set(xOnScreen(bounds.left), yOnScreen(bounds.top),
                xOnScreen(bounds.right), yOnScreen(bounds.bottom));
    }

    @Override public boolean performClick() {
        return super.performClick();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) usedPinch = false;
        else if (event.getPointerCount() > 1) usedPinch = true;
        pinch.onTouchEvent(event);
        gestures.onTouchEvent(event);
        return true;
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawColor(BACKGROUND);
        if (world.isEmpty() || viewport.isEmpty()) return;
        int save = canvas.save();
        canvas.clipRect(viewport);
        visibleDetail.clear();
        paint.setColor(0xffffffff);
        for (Tile tile : art) drawTile(canvas, tile);
        if (detail != null) detail.request(visibleDetail);
        if (zoom < DETAIL_ZOOM) {
            drawLabels(canvas);
            drawPlayer(canvas);
        } else {
            listener.drawLiveDetail(canvas);
        }
        canvas.restoreToCount(save);
    }

    private void drawTile(Canvas canvas, Tile tile) {
        screenBounds(tile.entry);
        if (!RectF.intersects(rect, viewport)) return;
        float length = Math.max(rect.width(), rect.height());
        int sample = tile.entry.id.startsWith("seam:") ? (zoom >= DETAIL_ZOOM ? 1 : 8)
                : length > dp(680) ? 1 : length > dp(340) ? 2 : length > dp(170) ? 4 : 8;
        Bitmap image = tile.thumbnail;
        if (sample < THUMBNAIL_SAMPLE) {
            if (detail == null) {
                AssetManager assets = getContext().getAssets();
                Map<String, Integer> colors = oceanColors;
                detail = new PrecursorWorldTiles(getContext(), this::invalidate,
                        (path, scale) -> bitmap(assets, path, scale, colors.getOrDefault(path, 0)));
            }
            visibleDetail.put(tile.entry.image, sample);
            Bitmap detailed = detail.get(tile.entry.image, sample);
            if (detailed != null) image = detailed;
        }
        if (image != null) canvas.drawBitmap(image, null, rect, paint);
    }

    private void drawLabels(Canvas canvas) {
        if (labelsDirty) arrangeLabels();
        for (Tile tile : tiles.values()) {
            if (tile.label.isEmpty()) continue;
            screenBounds(tile.entry);
            if (RectF.intersects(rect, tile.label)) continue;
            paint.setColor(0xa5dcecf6);
            paint.setStrokeWidth(dp(1));
            canvas.drawLine(rect.centerX(), rect.centerY(), tile.label.centerX(), tile.label.centerY(), paint);
        }
        paint.setTextSize(dp(12));
        for (Tile tile : tiles.values()) {
            RectF label = tile.label;
            if (label.isEmpty()) continue;
            paint.setColor(0xe6020711);
            canvas.drawRoundRect(label, dp(4), dp(4), paint);
            paint.setColor(tile == player ? PLAYER : 0xffdcecf6);
            canvas.drawText(tile.entry.name, label.left + dp(5),
                    label.centerY() - (paint.ascent() + paint.descent()) * .5f, paint);
        }
    }

    private void drawPlayer(Canvas canvas) {
        if (player == null || !playerMarkerVisible) return;
        float x = xOnScreen(playerX), y = yOnScreen(playerY);
        paint.setColor(BACKGROUND);
        canvas.drawCircle(x, y, dp(7), paint);
        paint.setColor(0xffffffff);
        canvas.drawCircle(x, y, dp(5.5f), paint);
        paint.setColor(PLAYER);
        canvas.drawCircle(x, y, dp(3.8f), paint);
    }

    private void arrangeLabels() {
        drawnLabels.clear();
        for (Tile tile : tiles.values()) tile.label.setEmpty();
        paint.setTextSize(dp(12));
        if (player != null) positionLabel(player);
        for (Tile tile : tiles.values()) {
            if (tile != player && (zoom >= 1.6f || hub(tile.entry.id))) positionLabel(tile);
        }
        labelsDirty = false;
    }

    private static boolean hub(String id) {
        return "village1".equals(id) || "village2".equals(id) || "village3".equals(id);
    }

    private void positionLabel(Tile tile) {
        screenBounds(tile.entry);
        if (!RectF.intersects(rect, viewport)) return;
        float width = paint.measureText(tile.entry.name) + dp(10);
        if (width > viewport.width()) return;
        float height = dp(21);
        float left = Math.max(viewport.left, Math.min(viewport.right - width, rect.centerX() - width * .5f));
        float top = Math.max(viewport.top, Math.min(viewport.bottom - height, rect.centerY() - height * .5f));
        RectF label = tile.label;
        for (int i = 0; i < 15; i++) {
            int column = i / 5, row = i % 5;
            float x = left + (column == 0 ? 0 : (column == 1 ? 1 : -1) * (width + dp(4)) * .6f);
            float y = top + (row + 1) / 2 * dp(23) * (row % 2 == 0 ? -1 : 1);
            if (x < viewport.left || x + width > viewport.right || y < viewport.top || y + height > viewport.bottom)
                continue;
            label.set(x, y, x + width, y + height);
            boolean occupied = false;
            for (RectF used : drawnLabels) {
                if (RectF.intersects(used, label)) {
                    occupied = true;
                    break;
                }
            }
            if (occupied) continue;
            drawnLabels.add(label);
            return;
        }
        label.setEmpty();
    }
}
