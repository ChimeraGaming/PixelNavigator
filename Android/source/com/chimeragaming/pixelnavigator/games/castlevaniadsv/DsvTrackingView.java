package com.chimeragaming.pixelnavigator.games.castlevaniadsv;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Matrix;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.widget.Toast;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.Collections;
import java.util.ArrayList;
import java.util.List;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/** Displays real foreground room geometry with a live player marker. */
public final class DsvTrackingView extends View implements HudTelemetrySource {
    private final boolean harmony;
    private final String gameId;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private boolean embedded, detected, following = true;
    private boolean showItems = true;
    private int enemyMode = 1;
    private final RectF itemToggle = new RectF(), enemyToggle = new RectF();
    private Room current;
    private Bitmap bitmap;
    private Bitmap overlay;
    private Bitmap[] platformFrames = new Bitmap[0];
    private DsvEntities.Entity platformState;
    private List<DsvEntities.Entity> gateStates = Collections.emptyList();
    private Map<Integer, ObjectArt> objectArt = Collections.emptyMap();
    private List<Marker> actors = Collections.emptyList();
    private Set<Integer> defeated = Collections.emptySet();
    private DsvCoordinates.Frame position;
    private float scale = 1, panX, panY;
    private String message = "Waiting for gameplay";

    public DsvTrackingView(Context context, String gameId) {
        super(context);
        this.gameId = gameId;
        harmony = gameId.equals("castlevania_harmony_of_dissonance");
        setBackgroundColor(Color.rgb(2, 15, 23));
        pinch = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScale(ScaleGestureDetector detector) {
                zoomTo(scale * detector.getScaleFactor(), detector.getFocusX(), detector.getFocusY());
                return true;
            }
        });
        gestures = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) { return true; }
            @Override public boolean onScroll(MotionEvent first, MotionEvent last, float dx, float dy) {
                if (!pinch.isInProgress()) { panX -= dx; panY -= dy; following = false; invalidate(); }
                return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event) { following = true; scale = defaultScale(); centerPlayer(); invalidate(); return true; }
            @Override public void onLongPress(MotionEvent event) {onSingleTapConfirmed(event);}
            @Override public boolean onSingleTapConfirmed(MotionEvent event) {
                if (itemToggle.contains(event.getX(), event.getY())) { showItems = !showItems; invalidate(); return true; }
                if (enemyToggle.contains(event.getX(), event.getY())) { enemyMode = (enemyMode + 1) % 3; invalidate(); return true; }
                Marker nearest = null;
                float distance = 28 * getResources().getDisplayMetrics().density;
                if (current != null && position != null) for (Marker marker : displayedMarkers()) {
                    if (!visible(marker)) continue;
                    float x = panX + marker.x * scale, y = panY + marker.y * scale;
                    float next = (float)Math.hypot(x - event.getX(), y - event.getY());
                    if (next < distance) { nearest = marker; distance = next; }
                }
                if (nearest != null) {
                    String detail = nearest.category + ": " + nearest.name;
                    if (nearest.hardMode) detail += " (Hard mode)";
                    if (nearest.allSouls) detail += " (Requires all souls)";
                    if (nearest.conditional) detail += " (Conditional spawn)";
                    Toast.makeText(getContext(), detail, Toast.LENGTH_LONG).show();
                    performClick();
                }
                return true;
            }
        });
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Session session = new Session();
        active = session;
        session.worker.execute(() -> {
            try {
                loadCatalog(session);
                session.client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient")
                        .getConstructor().newInstance();
            } catch (Exception error) {
                waiting(session, "Map package unavailable");
            }
        });
        session.polling = session.worker.scheduleWithFixedDelay(() -> poll(session), 0, 16, TimeUnit.MILLISECONDS);
    }

    private void loadCatalog(Session session) throws Exception {
        JSONObject catalog;
        try (InputStream input = getContext().getAssets().open("games/" + gameId + "/maps/catalog.json")) {
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            for (int count; (count = input.read(buffer)) != -1;) output.write(buffer, 0, count);
            catalog = new JSONObject(output.toString("UTF-8"));
        }
        JSONArray list = catalog.getJSONArray("rooms");
        for (int i = 0; i < list.length(); i++) {
            Room room = new Room(list.getJSONObject(i));
            session.rooms.put(room.pointer, room);
        }
        JSONArray enemies = catalog.getJSONArray("enemies");
        for (int i = 0; i < enemies.length(); i++) {
            JSONObject enemy = enemies.getJSONObject(i);
            int id = enemy.getInt("id");
            session.enemyUpdates.put(id, enemy.getLong("update"));
            session.enemyNames.put(id, enemy.getString("name"));
            session.enemyHp.put(id, enemy.getInt("hp"));
            String icon = enemy.optString("icon", "");
            if (!icon.isEmpty()) try (InputStream input = getContext().getAssets().open("games/" + gameId + "/" + icon)) {
                Bitmap sprite = BitmapFactory.decodeStream(input);
                if (sprite == null) throw new IllegalStateException("Invalid enemy sprite");
                session.enemyIcons.put(id, sprite);
            }
        }
        for (Room room : session.rooms.values()) for (Marker marker : room.markers)
            if (marker.enemy) marker.icon = session.enemyIcons.get(marker.enemyId);
        JSONArray pickups = catalog.getJSONArray("pickups");
        for (int i = 0; i < pickups.length(); i++) {
            JSONObject item = pickups.getJSONObject(i);
            Marker marker = new Marker(item);
            if (!marker.iconFile.isEmpty()) {
                Bitmap icon = session.icons.get(marker.iconFile);
                if (icon == null) try (InputStream input = getContext().getAssets().open("games/" + gameId + "/" + marker.iconFile)) {
                    icon = BitmapFactory.decodeStream(input);
                    if (icon == null) throw new IllegalStateException("Invalid pickup icon");
                    session.icons.put(marker.iconFile, icon);
                }
                marker.icon = icon;
            }
            session.pickups.put(item.getInt("subtype") * 65536 + item.getInt("index"), marker);
        }
        JSONArray objects = catalog.optJSONArray("objects");
        for (int i = 0; objects != null && i < objects.length(); i++) {
            JSONObject object = objects.getJSONObject(i);
            ObjectArt art = new ObjectArt(object);
            JSONArray frames = object.getJSONArray("frames");
            for (int j = 0; j < frames.length(); j++) {
                try (InputStream input = getContext().getAssets().open("games/" + gameId + "/" + frames.getString(j))) {
                    art.frames[j] = BitmapFactory.decodeStream(input);
                    if (art.frames[j] == null) throw new IllegalStateException("Invalid gate sprite");
                }
            }
            session.objects.put(object.getInt("subtype"), art);
        }
    }

    private void waiting(Session session, String text) {
        post(() -> { if (active == session) { detected = false; position = null; actors = Collections.emptyList(); message = text; invalidate(); } });
    }

    private void poll(Session session) {
        if (active != session || session.client == null) return;
        DsvCoordinates.Frame frame = DsvCoordinates.frame(session.client, harmony);
        Room room = frame == null ? null : session.rooms.get(frame.room);
        if (room == null || frame.x < -32 || frame.y < -32
                || frame.x > room.width + 32 || frame.y > room.height + 32) {
            waiting(session, "Waiting for gameplay");
            return;
        }
        // Bitmap decoding stays on the same worker as memory reads, so room changes cannot race.
        if (session.loadedRoom != room) {
            try (InputStream input = getContext().getAssets().open("games/" + gameId + "/" + room.file)) {
                Bitmap next = BitmapFactory.decodeStream(input);
                if (next == null || next.getWidth() != room.width || next.getHeight() != room.height) {
                    waiting(session, "Room map unavailable");
                    return;
                }
                session.loadedBitmap = next;
                session.loadedOverlay = null;
                if (!room.overlay.isEmpty()) try (InputStream image = getContext().getAssets().open("games/" + gameId + "/" + room.overlay)) {
                    session.loadedOverlay = BitmapFactory.decodeStream(image);
                    if (session.loadedOverlay == null) throw new IllegalStateException("Invalid platform layer");
                }
                session.loadedPlatformFrames = new Bitmap[room.platformFiles.length];
                for (int i = 0; i < room.platformFiles.length; i++) {
                    try (InputStream image = getContext().getAssets().open("games/" + gameId + "/" + room.platformFiles[i])) {
                        session.loadedPlatformFrames[i] = BitmapFactory.decodeStream(image);
                        if (session.loadedPlatformFrames[i] == null) throw new IllegalStateException("Invalid platform sprite");
                    }
                }
                for (Marker marker : room.markers) {
                    if (marker.iconFile.isEmpty() || marker.icon != null) continue;
                    Bitmap icon = session.icons.get(marker.iconFile);
                    if (icon == null) {
                        try (InputStream image = getContext().getAssets().open("games/" + gameId + "/" + marker.iconFile)) {
                            icon = BitmapFactory.decodeStream(image);
                        }
                        if (icon == null) throw new IllegalStateException("Invalid item icon");
                        session.icons.put(marker.iconFile, icon);
                    }
                    marker.icon = icon;
                }
                session.loadedRoom = room;
            } catch (Exception missingMap) {
                session.loadedRoom = null;
                waiting(session, "Room map unavailable");
                return;
            }
            // Refresh after decoding so a room transition cannot publish an old position.
            frame = DsvCoordinates.frame(session.client, harmony);
            if (frame == null || frame.room != room.pointer) { waiting(session, "Waiting for gameplay"); return; }
        }
        final Bitmap loaded = session.loadedBitmap;
        final Bitmap platform = session.loadedOverlay;
        final Bitmap[] sprites = session.loadedPlatformFrames;
        final DsvCoordinates.Frame latest = frame;
        List<DsvEntities.Entity> entities = DsvEntities.read(session.client, harmony, frame.room, session.enemyUpdates);
        if (entities == null) { waiting(session, "Waiting for gameplay"); return; }
        if (session.actorRoom != frame.room) { session.actorRoom = frame.room; session.defeated.clear(); }
        List<Marker> live = new ArrayList<>();
        List<DsvEntities.Entity> gates = new ArrayList<>();
        DsvEntities.Entity object = null;
        for (DsvEntities.Entity entity : entities) {
            if (entity.dead) { session.defeated.add(entity.uniqueId); continue; }
            if (entity.platform) { object = entity; continue; }
            if (entity.gate) { gates.add(entity); continue; }
            Marker template = entity.enemy || entity.candle ? null : session.pickups.get(entity.subtype * 65536 + entity.index);
            Marker anchor = null;
            if (entity.candle) {
                for (Marker reference : room.markers) if (reference.candle &&
                        reference.uniqueId == entity.uniqueId) {
                    anchor = reference; break;
                }
            }
            float mx = anchor == null ? entity.x : anchor.x, my = anchor == null ? entity.y : anchor.y;
            if (mx < -64 || my < -64 || mx > room.width + 64 || my > room.height + 64) continue;
            String name = entity.enemy ? session.enemyNames.get(entity.subtype)
                    : template != null ? template.name : pickupName(entity.subtype, entity.index);
            if (entity.candle) {
                String drop = pickupName(entity.subtype, entity.index);
                name = anchor != null ? anchor.name : harmony ? (drop == null ? "Candle" : "Candle: " + drop) : "Candle: MP or money";
            }
            if (name == null) continue;
            Marker marker = new Marker(entity, name, template, anchor);
            if (entity.enemy) {
                marker.icon = session.enemyIcons.get(entity.subtype);
                Integer maximum = session.enemyHp.get(entity.subtype);
                marker.maxHp = Math.max(entity.hp, maximum == null ? entity.hp : maximum);
            }
            live.add(marker);
        }
        final DsvEntities.Entity state = object;
        post(() -> {
            if (active != session) return;
            if (current != room) { boolean zoomed = bitmap != null && scale > defaultScale() * 1.01f; current = room; bitmap = loaded; overlay = platform; platformFrames = sprites; following = true; if (!zoomed) scale = defaultScale(); }
            platformState = state;
            gateStates = gates;
            objectArt = session.objects;
            acceptPosition(latest);
            actors = live;
            defeated = new HashSet<>(session.defeated);
            detected = true;
            message = "Live";
            invalidate();
        });
    }

    private void zoomTo(float next) {
        zoomTo(next, getWidth() / 2f, mapTop() + mapHeight() / 2);
    }
    private void zoomTo(float next, float focusX, float focusY) {
        float before = scale;
        scale = Math.max(0.1f, Math.min(8f, next));
        if (following) centerPlayer();
        else {
            float ratio = scale / before;
            panX = focusX + (panX - focusX) * ratio;
            panY = focusY + (panY - focusY) * ratio;
        }
        invalidate();
    }
    private void acceptPosition(DsvCoordinates.Frame next) {
        if (position == null || position.room != next.room
                || Math.abs(position.x - next.x) > .01f || Math.abs(position.y - next.y) > .01f)
            following = true;
        position = next;
        if (following) centerPlayer();
    }
    private float defaultScale() {
        if (bitmap == null) return 1;
        // The complete room fits at its original aspect ratio on either display.
        return Math.max(0.1f, Math.min(mapHeight() / (float)bitmap.getHeight(), getWidth() / (float)bitmap.getWidth()));
    }
    private void centerPlayer() {
        if (position == null || bitmap == null) return;
        panX = place(getWidth(), bitmap.getWidth() * scale, position.x * scale);
        panY = mapTop() + place(mapHeight(), bitmap.getHeight() * scale, position.y * scale);
    }
    private float mapTop() { return 54 * getResources().getDisplayMetrics().density; }
    private float mapHeight() {
        return Math.max(1, getHeight() - mapTop());
    }
    private static float place(float window, float map, float player) {
        return map <= window ? (window - map) / 2 : Math.max(window - map, Math.min(0, window / 2 - player));
    }
    @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        if (following) { scale = defaultScale(); centerPlayer(); }
    }
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!detected || bitmap == null || position == null) {
            if (!embedded) {
                paint.setColor(Color.LTGRAY); paint.setTextSize(18 * getResources().getDisplayMetrics().density);
                paint.setTextAlign(Paint.Align.CENTER); canvas.drawText("Waiting for a walkable area...", getWidth()/2f, getHeight()/2f, paint);
            }
            return;
        }
        paint.setFilterBitmap(false);
        canvas.save(); canvas.clipRect(0, mapTop(), getWidth(), mapTop() + mapHeight());
        canvas.save(); canvas.translate(panX, panY); canvas.scale(scale, scale);
        canvas.drawBitmap(bitmap, 0, 0, paint);
        if (overlay != null) {
            float[] transform = platformState != null && position.affine != null ? position.affine
                    : DsvObjects.unloadedAffine(current.affineType, position.event(current.affineType == 0x27 ? 57 : 50));
            Matrix matrix = new Matrix(); matrix.setValues(transform);
            canvas.drawBitmap(overlay, matrix, paint);
        }
        if (platformState != null && platformState.drawing && platformState.spriteFrame < platformFrames.length) {
            canvas.drawBitmap(platformFrames[platformState.spriteFrame],
                    platformState.x + current.platformX, platformState.y + current.platformY, paint);
        }
        for (GatePlacement gate : current.objects) {
            ObjectArt art = objectArt.get(gate.subtype);
            if (art == null) continue;
            DsvEntities.Entity live = null;
            for (DsvEntities.Entity entity : gateStates) if (entity.subtype == gate.subtype && entity.uniqueId == gate.uniqueId) {
                live = entity; break;
            }
            DsvObjects.Pose pose = DsvObjects.gate(gate.subtype, art.closedFrame, gate.x, gate.y,
                    position.event(gate.flag), live, position.cameraX, position.cameraY);
            if (pose == null || pose.frame >= art.frames.length) continue;
            Bitmap image = art.frames[pose.frame];
            canvas.save();
            if (pose.clipped) canvas.clipRect(gate.x + art.x, gate.y - 24, gate.x + art.x + image.getWidth(), gate.y + 24);
            canvas.drawBitmap(image, pose.x + art.x, pose.y + art.y, paint);
            canvas.restore();
        }
        canvas.restore();
        float density = getResources().getDisplayMetrics().density;
        float size = Math.max(20, 12 * density);
        for (Marker marker : displayedMarkers()) {
            if (!visible(marker)) continue;
            float mx = panX + marker.x * scale, my = panY + marker.y * scale;
            if (mx < -size || mx > getWidth() + size || my < -size || my > getHeight() + size) continue;
            paint.setColor(Color.BLACK);
            paint.setAlpha(marker.enemy && marker.hp < 0 ? 110 : 255);
            canvas.drawCircle(mx, my, size / 2 + 3, paint);
            if (marker.enemy && marker.icon != null) {
                float ratio = scale;
                float halfWidth = marker.icon.getWidth() * ratio / 2, halfHeight = marker.icon.getHeight() * ratio / 2;
                canvas.save(); canvas.translate(mx, my);
                canvas.scale(marker.flipX ? -1 : 1, marker.flipY ? -1 : 1);
                canvas.drawBitmap(marker.icon, null, new RectF(-halfWidth, -halfHeight, halfWidth, halfHeight), paint);
                canvas.restore();
            } else if (marker.enemy) {
                Path diamond = new Path();
                diamond.moveTo(mx, my - size / 2); diamond.lineTo(mx + size / 2, my);
                diamond.lineTo(mx, my + size / 2); diamond.lineTo(mx - size / 2, my); diamond.close();
                paint.setColor(Color.rgb(255, 95, 95)); paint.setAlpha(marker.hp < 0 ? 110 : 255);
                canvas.drawPath(diamond, paint);
            } else {
                paint.setColor(Color.rgb(255, 208, 64)); canvas.drawCircle(mx, my, size / 2, paint);
                if (marker.icon != null) {
                    canvas.drawBitmap(marker.icon, null, new RectF(mx - size / 2, my - size / 2,
                            mx + size / 2, my + size / 2), paint);
                }
            }
        }
        paint.setAlpha(255);
        float x = panX + position.x * scale, y = panY + position.y * scale;
        com.chimeragaming.pixelnavigator.ui.CastlevaniaPlayerMarker.draw(canvas, this, gameId,
                harmony ? (position.character == 1 ? "simon" : position.character == 2 ? "maxim" : "juste")
                        : position.julius ? "julius" : "soma", x, y, scale, position.flipX, position.flipY);
        canvas.restore();
        int items = 0, enemies = 0;
        for (Marker marker : displayedMarkers()) {
            if (marker.enemy) enemies++;
            else if (available(marker)) items++;
        }
        float height = 34 * density, width = Math.min(132 * density, (getWidth() - 36 * density) * .29f);
        itemToggle.set(10 * density, 10 * density, (10 * density) + width, (10 * density) + height);
        enemyToggle.set(itemToggle.right + 8 * density, itemToggle.top,
                itemToggle.right + 8 * density + width, itemToggle.bottom);
        drawToggle(canvas, itemToggle, "Items " + items, showItems, Color.rgb(255, 208, 64));
        drawToggle(canvas, enemyToggle, (enemyMode == 2 ? "Enemy spawns " : "Enemies ") + enemies, enemyMode != 0, Color.rgb(255, 95, 95));
        drawEnemyStatus(canvas, density);
    }
    private void drawEnemyStatus(Canvas canvas, float density) {
        if (harmony || enemyMode == 0 || position == null) return;
        Marker target = null;
        float nearest = Float.MAX_VALUE;
        boolean hasBoss = false;
        for (Marker marker : actors) if (marker.enemy && marker.hp > 0) {
            float distance = (float)Math.hypot(marker.x - position.x, marker.y - position.y);
            if (target == null || marker.boss && !hasBoss || marker.boss == hasBoss && distance < nearest) {
                target = marker; nearest = distance; hasBoss = marker.boss;
            }
        }
        if (target == null) return;
        float left = enemyToggle.right + 8 * density, right = getWidth() - 10 * density, top = enemyToggle.top;
        if (right - left < 60 * density) return;
        paint.setColor(Color.rgb(2, 7, 17)); canvas.drawRect(left, top, right, enemyToggle.bottom, paint);
        paint.setColor(Color.rgb(255, 95, 95)); paint.setTextAlign(Paint.Align.LEFT); paint.setTextSize(12 * density);
        String label = target.name;
        String hp = "HP " + target.hp + " / " + target.maxHp;
        float hpWidth = paint.measureText(hp), nameWidth = right - left - hpWidth - 14 * density;
        while (label.length() > 1 && paint.measureText(label) > nameWidth) label = label.substring(0, label.length() - 1);
        canvas.drawText(label, left + 4 * density, top + 15 * density, paint);
        paint.setTextAlign(Paint.Align.RIGHT); canvas.drawText(hp, right - 4 * density, top + 15 * density, paint);
        paint.setColor(Color.rgb(65, 29, 29)); canvas.drawRect(left + 4 * density, top + 22 * density, right - 4 * density, top + 29 * density, paint);
        float fraction = target.maxHp <= 0 ? 0 : Math.min(1, target.hp / (float)target.maxHp);
        paint.setColor(Color.rgb(255, 95, 95)); canvas.drawRect(left + 4 * density, top + 22 * density,
                left + 4 * density + (right - left - 8 * density) * fraction, top + 29 * density, paint);
    }
    private String pickupName(int type, int index) {
        if (!harmony && type == 0xfe) return "Boss recovery orb";
        if (type == 0) return harmony ? (index == 0 ? "Small heart" : "Big heart") : "MP recovery";
        if (type == 1) {
            int[] money = harmony ? new int[]{1,5,25,100,250,400,400} : new int[]{1,10,50,100,500,1000,2000};
            return index < money.length ? "$" + money[index] : "Money";
        }
        if (harmony && type == 2) {
            String[] weapons = {"Holy Book","Cross","Axe","Holy Water","Sacred Fist","Knife"};
            return index < weapons.length ? weapons[index] : "Subweapon";
        }
        if (harmony && type == 9) return index == 0 ? "Life max up" : "Heart max up";
        return null;
    }
    private List<Marker> displayedMarkers() {
        List<Marker> result = new ArrayList<>();
        if (current != null) for (Marker reference : current.markers) {
            if (reference.enemy) {
                boolean loaded = false;
                for (Marker actor : actors) if (actor.enemy && actor.uniqueId == reference.uniqueId) { loaded = true; break; }
                if (enemyMode == 2 || !harmony && enemyMode == 1 && !loaded && !defeated.contains(reference.uniqueId)) {
                    if (position != null && !position.bossDefeated(reference.bossFlag)
                            && (reference.conditionType != 0x0a || position.bossDefeated(reference.conditionFlag))
                            && (reference.conditionType != 0x0b || position.event(reference.conditionFlag))) result.add(reference);
                }
                continue;
            }
            boolean activeCopy = false;
            for (Marker actor : actors) if (!actor.enemy && actor.candle == reference.candle
                    && (reference.candle ? actor.uniqueId == reference.uniqueId :
                    Math.abs(actor.x - reference.x) < 16 && Math.abs(actor.y - reference.y) < 24)) { activeCopy = true; break; }
            if (activeCopy) continue;
            // A broken candle in the loaded camera region is replaced by its loose drop.
            if (reference.candle && position != null && reference.x >= position.cameraX - 32
                    && reference.x <= position.cameraX + 272 && reference.y >= position.cameraY - 32
                    && reference.y <= position.cameraY + 192) continue;
            result.add(reference);
        }
        for (Marker actor : actors) if (!actor.enemy || enemyMode == 1) result.add(actor);
        return result;
    }
    private boolean available(Marker marker) {
        return position != null && !position.collected(marker.flag)
                && (!marker.hardMode || position.hardMode) && (!position.julius || marker.flag < 0);
    }
    private boolean visible(Marker marker) { return marker.enemy ? enemyMode != 0 : showItems && available(marker); }
    private void drawToggle(Canvas canvas, RectF bounds, String text, boolean enabled, int color) {
        paint.setColor(Color.rgb(2, 7, 17)); canvas.drawRoundRect(bounds, 5, 5, paint);
        paint.setStyle(Paint.Style.STROKE); paint.setStrokeWidth(2);
        paint.setColor(enabled ? color : Color.GRAY); canvas.drawRoundRect(bounds, 5, 5, paint);
        paint.setStyle(Paint.Style.FILL); paint.setTextSize(13 * getResources().getDisplayMetrics().density);
        paint.setTextAlign(Paint.Align.CENTER);
        canvas.drawText(text, bounds.centerX(), bounds.centerY() - (paint.ascent() + paint.descent()) / 2, paint);
    }
    @Override public boolean onTouchEvent(MotionEvent event) {
        pinch.onTouchEvent(event); gestures.onTouchEvent(event); return true;
    }
    @Override public boolean performClick() { super.performClick(); return true; }
    @Override protected void onDetachedFromWindow() {
        Session session = active;
        active = null;
        detected = false;
        position = null;
        current = null;
        bitmap = null;
        overlay = null;
        platformFrames = new Bitmap[0];
        platformState = null;
        gateStates = Collections.emptyList();
        objectArt = Collections.emptyMap();
        actors = Collections.emptyList();
        defeated = Collections.emptySet();
        if (session != null) {
            session.polling.cancel(false);
            // Queue cleanup behind any active read or initialization.
            session.worker.execute(() -> {
                try { if (session.client != null) ((AutoCloseable)session.client).close(); }
                catch (Exception ignored) { }
            });
            session.worker.shutdown();
        }
        super.onDetachedFromWindow();
    }
    public boolean hasDetectedGame() { return detected; }
    @Override public void setHudEmbedded(boolean enabled) { embedded = enabled; }
    @Override public void onCompanionSettingsChanged() { invalidate(); }
    @Override public HudTelemetry hudTelemetry() {
        String location = detected && current != null
                ? current.name + "  Room " + Integer.toHexString(current.room).toUpperCase(Locale.US) : "";
        String coordinates = position == null ? "" : "X " + (int)position.x + "  Y " + (int)position.y;
        return new HudTelemetry(message, location, coordinates, new boolean[0], Collections.emptyList());
    }
    private static final class Room {
        final long pointer;
        final int width, height, room, affineType;
        final String name, file, overlay;
        final String[] platformFiles;
        final int platformX, platformY;
        final Marker[] markers;
        final GatePlacement[] objects;
        Room(JSONObject object) throws Exception {
            pointer = object.getLong("pointer"); width = object.getInt("width"); height = object.getInt("height");
            room = object.getInt("room"); name = object.getString("name"); file = object.getString("file");
            overlay = object.isNull("overlay") ? "" : object.optString("overlay", "");
            affineType = object.optInt("affineType", 0x1e);
            JSONObject platform = object.optJSONObject("platform");
            JSONArray frames = platform == null ? null : platform.getJSONArray("frames");
            platformFiles = new String[frames == null ? 0 : frames.length()];
            for (int i = 0; i < platformFiles.length; i++) platformFiles[i] = frames.getString(i);
            platformX = platform == null ? 0 : platform.getInt("x");
            platformY = platform == null ? 0 : platform.getInt("y");
            JSONArray list = object.optJSONArray("markers");
            markers = new Marker[list == null ? 0 : list.length()];
            for (int i = 0; i < markers.length; i++) markers[i] = new Marker(list.getJSONObject(i));
            JSONArray gates = object.optJSONArray("objects");
            objects = new GatePlacement[gates == null ? 0 : gates.length()];
            for (int i = 0; i < objects.length; i++) objects[i] = new GatePlacement(gates.getJSONObject(i));
        }
    }
    private static final class ObjectArt {
        final int x, y, closedFrame;
        final Bitmap[] frames;
        ObjectArt(JSONObject object) throws Exception {
            x = object.getInt("x"); y = object.getInt("y"); closedFrame = object.getInt("closedFrame");
            frames = new Bitmap[object.getJSONArray("frames").length()];
        }
    }
    private static final class GatePlacement {
        final int subtype, uniqueId, flag, x, y;
        GatePlacement(JSONObject object) throws Exception {
            subtype = object.getInt("subtype"); uniqueId = object.getInt("uniqueId"); flag = object.getInt("flag");
            x = object.getInt("x"); y = object.getInt("y");
        }
    }
    private static final class Marker {
        final boolean enemy, candle, hardMode, allSouls, conditional;
        final float x, y;
        final int flag, uniqueId;
        final int enemyId, bossFlag, conditionType, conditionFlag;
        final int hp;
        final boolean boss, flipX, flipY;
        int maxHp;
        final String name, category, iconFile;
        Bitmap icon;
        Marker(JSONObject object) throws Exception {
            enemy = object.getString("kind").equals("enemy");
            candle = object.getString("kind").equals("candle");
            x = object.getInt("x"); y = object.getInt("y"); flag = object.optInt("flag", -1);
            uniqueId = object.optInt("uniqueId", -1);
            hp = -1; boss = false; flipX = flipY = false;
            enemyId = object.optInt("id", -1); bossFlag = object.optInt("bossFlag", -1);
            conditionType = object.optInt("conditionType", 0); conditionFlag = object.optInt("conditionFlag", -1);
            name = object.getString("name"); category = object.getString("category");
            iconFile = object.optString("icon", ""); hardMode = object.optBoolean("hardMode");
            allSouls = object.optBoolean("allSouls"); conditional = object.optBoolean("conditional");
        }
        Marker(DsvEntities.Entity entity, String label, Marker template, Marker anchor) {
            enemy = entity.enemy; candle = entity.candle;
            x = anchor == null ? entity.x : anchor.x; y = anchor == null ? entity.y : anchor.y;
            uniqueId = entity.uniqueId; flag = -1;
            hp = entity.hp; boss = enemy && DsvEntities.ariaBoss(entity.subtype);
            flipX = entity.flipX; flipY = entity.flipY;
            enemyId = entity.subtype; bossFlag = conditionType = conditionFlag = -1;
            hardMode = allSouls = conditional = false;
            name = label; category = enemy ? "Live enemy" : candle ? "Breakable candle" : "Loose pickup";
            iconFile = template == null ? "" : template.iconFile;
            icon = template == null ? null : template.icon;
        }
    }
    private static final class Session {
        final ScheduledExecutorService worker = Executors.newSingleThreadScheduledExecutor();
        final Map<Long, Room> rooms = new HashMap<>();
        final Map<String, Bitmap> icons = new HashMap<>();
        final Map<Integer, Long> enemyUpdates = new HashMap<>();
        final Map<Integer, String> enemyNames = new HashMap<>();
        final Map<Integer, Integer> enemyHp = new HashMap<>();
        final Map<Integer, Bitmap> enemyIcons = new HashMap<>();
        final Set<Integer> defeated = new HashSet<>();
        long actorRoom;
        final Map<Integer, Marker> pickups = new HashMap<>();
        final Map<Integer, ObjectArt> objects = new HashMap<>();
        ScheduledFuture<?> polling;
        Object client;
        Room loadedRoom;
        Bitmap loadedBitmap;
        Bitmap loadedOverlay;
        Bitmap[] loadedPlatformFrames = new Bitmap[0];
    }
}
