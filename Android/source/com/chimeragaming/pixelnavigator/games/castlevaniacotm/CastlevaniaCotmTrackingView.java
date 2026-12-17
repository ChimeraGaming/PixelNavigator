package com.chimeragaming.pixelnavigator.games.castlevaniacotm;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.widget.Toast;
import com.chimeragaming.pixelnavigator.ui.CastlevaniaPlayerMarker;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/** Castle-wide native spawn references combined with current loaded actors. */
public final class CastlevaniaCotmTrackingView extends View implements HudTelemetrySource {
    private static final String GAME = "castlevania_circle_of_the_moon";
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF itemToggle = new RectF(), enemyToggle = new RectF();
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private Bitmap castle;
    private float[] position;
    private List<Marker> markers = Collections.emptyList();
    private Marker target;
    private boolean detected, embedded, showItems = true, following = true;
    private int enemyMode = 1;
    private float zoom = 1, panX, panY;
    private String message = "Waiting for gameplay";

    public CastlevaniaCotmTrackingView(Context context) {
        super(context);
        setBackgroundColor(Color.rgb(2, 15, 23));
        pinch = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScale(ScaleGestureDetector detector) {
                float before = scale();
                zoom = Math.max(1, Math.min(32, zoom * detector.getScaleFactor()));
                if (following) centerPlayer();
                else {
                    float ratio = scale() / before;
                    panX = detector.getFocusX() + (panX - detector.getFocusX()) * ratio;
                    panY = detector.getFocusY() + (panY - detector.getFocusY()) * ratio;
                }
                invalidate(); return true;
            }
        });
        gestures = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) { return true; }
            @Override public boolean onScroll(MotionEvent first, MotionEvent last, float dx, float dy) {
                if (!pinch.isInProgress()) { panX -= dx; panY -= dy; following = false; invalidate(); }
                return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event) {
                following = true; zoom = 1; centerPlayer(); invalidate(); return true;
            }
            @Override public void onLongPress(MotionEvent event) {onSingleTapConfirmed(event);}
            @Override public boolean onSingleTapConfirmed(MotionEvent event) {
                if (itemToggle.contains(event.getX(), event.getY())) { showItems = !showItems; invalidate(); return true; }
                if (enemyToggle.contains(event.getX(), event.getY())) { enemyMode = (enemyMode + 1) % 3; invalidate(); return true; }
                Marker selected = null;
                float nearest = 24 * density(), scale = scale();
                for (Marker marker : markers) if (visible(marker)) {
                    float distance = (float)Math.hypot(panX + marker.x * scale - event.getX(), panY + marker.y * scale - event.getY());
                    if (distance < nearest) { nearest = distance; selected = marker; }
                }
                if (selected != null) {
                    String label = selected.name;
                    if (selected.enemy && selected.hp >= 0) label += "  HP " + selected.hp + " / " + selected.maximum;
                    else if (selected.enemy) label += " (spawn location)";
                    Toast.makeText(getContext(), label, Toast.LENGTH_LONG).show();
                    performClick();
                }
                return true;
            }
        });
    }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Session session = new Session(); active = session;
        session.worker.execute(() -> {
            try {
                loadCatalog(session);
                session.client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
            } catch (Exception error) { waiting(session, "Map package unavailable"); }
        });
        session.polling = session.worker.scheduleWithFixedDelay(() -> poll(session), 0, 16, TimeUnit.MILLISECONDS);
    }
    private void loadCatalog(Session session) throws Exception {
        JSONObject catalog;
        try (InputStream input = asset("maps/catalog.json")) {
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            for (int count; (count = input.read(buffer)) != -1;) output.write(buffer, 0, count);
            catalog = new JSONObject(output.toString("UTF-8"));
        }
        try (InputStream input = asset("maps/camillas_castle.png")) {
            session.castle = BitmapFactory.decodeStream(input);
            if (session.castle == null) throw new IllegalStateException("Castle map unavailable");
        }
        JSONObject types = catalog.getJSONObject("types");
        for (java.util.Iterator<String> keys = types.keys(); keys.hasNext();) {
            String key = keys.next(); session.types.put(Integer.parseInt(key), types.getInt(key));
        }
        JSONArray enemies = catalog.getJSONArray("enemies");
        for (int i = 0; i < enemies.length(); i++) {
            JSONObject enemy = enemies.getJSONObject(i);
            Info info = new Info(enemy.getInt("id"), enemy.getString("name"), enemy.getInt("hp"), enemy.getInt("bossFlag"));
            info.artX = (float)enemy.optDouble("artX"); info.artY = (float)enemy.optDouble("artY");
            String file = enemy.optString("icon");
            if (!file.isEmpty()) try (InputStream input = asset(file)) {
                info.icon = BitmapFactory.decodeStream(input);
                if (info.icon == null) throw new IllegalStateException("Enemy sprite unavailable");
            }
            session.enemies.put(info.id, info);
        }
        JSONArray placements = catalog.getJSONArray("placements");
        for (int i = 0; i < placements.length(); i++) {
            Marker marker = new Marker(placements.getJSONObject(i));
            marker.info = session.enemies.get(marker.enemyId);
            session.references.add(marker); session.byPointer.put(marker.pointer, marker);
        }
        JSONArray rooms = catalog.getJSONArray("rooms");
        for (int i = 0; i < rooms.length(); i++) {
            JSONObject room = rooms.getJSONObject(i);
            session.origins.put(room.getInt("area") * 256 + room.getInt("room"),
                    new float[]{(float)room.getDouble("x"), (float)room.getDouble("y")});
        }
    }
    private InputStream asset(String file) throws Exception { return getContext().getAssets().open("games/" + GAME + "/" + file); }
    private void waiting(Session session, String text) {
        post(() -> { if (active == session) { position = null; detected = false; markers = Collections.emptyList(); target = null; message = text; invalidate(); } });
    }
    private void poll(Session session) {
        if (active != session || session.client == null) return;
        Map<Long, byte[]> snapshot = CotmEntities.snapshot(session.client);
        float[] frame = snapshot == null ? null : CotmCoordinates.frame(session.client, session.castle, snapshot);
        byte[] location = snapshot == null ? null : snapshot.get(0x020253fcL);
        if (frame == null || location == null || (location[0] & 255) != (int)frame[0]
                || (location[1] & 255) != (int)frame[1]) { waiting(session, "Waiting for gameplay"); return; }
        List<Marker> combined = combine(session, snapshot, frame);
        Marker nearest = nearest(combined, frame[2], frame[3]);
        post(() -> {
            if (active != session) return;
            castle = session.castle; acceptPosition(frame); markers = combined; target = nearest;
            detected = true; message = "Live"; invalidate();
        });
    }
    private List<Marker> combine(Session session, Map<Long, byte[]> snapshot, float[] frame) {
        int room = (int)frame[0] * 256 + (int)frame[1];
        if (session.room != room) { session.room = room; session.defeated.clear(); }
        session.defeated.addAll(CotmEntities.consumed(snapshot));
        float[] origin = session.origins.get(room);
        byte[] globals = snapshot.get(0x02025368L);
        List<Marker> result = new ArrayList<>();
        Set<Long> replaced = new HashSet<>();
        Set<Integer> liveBosses = new HashSet<>();
        for (CotmEntities.Entity entity : CotmEntities.parse(snapshot, session.types)) {
            Marker reference = session.byPointer.get(entity.placement);
            if (reference != null && reference.room != room) continue;
            if (entity.enemy && entity.hp <= 0) { if (reference != null) session.defeated.add(reference.pointer); continue; }
            Info info = session.enemies.get(entity.id);
            if (info != null && CotmEntities.event(globals, info.bossFlag)) continue;
            if (info != null && info.bossFlag >= 0) liveBosses.add(info.id);
            String name = entity.enemy ? info == null ? null : info.name
                    : reference == null ? pickupName(entity.type, entity.variant) : reference.name;
            if (name == null) continue;
            if (reference != null && !available(reference, globals)) continue;
            Marker marker = new Marker();
            marker.name = name; marker.enemy = entity.enemy; marker.candle = entity.candle;
            marker.enemyId = entity.id; marker.info = info; marker.hp = entity.hp;
            marker.maximum = info == null ? 0 : Math.max(info.hp, entity.hp);
            marker.pointer = entity.placement; marker.live = true; marker.room = room;
            // Candles retain their original stationary placement, including when unloaded.
            marker.x = entity.candle && reference != null ? reference.x : origin[0] + entity.x / 4;
            marker.y = entity.candle && reference != null ? reference.y : origin[1] + entity.y / 4;
            marker.flipX = entity.flipX; marker.flipY = entity.flipY;
            result.add(marker); if (reference != null) replaced.add(reference.pointer);
        }
        for (Marker reference : session.references) {
            if (reference.room == room && liveBosses.contains(reference.enemyId)) continue;
            if (replaced.contains(reference.pointer) || session.defeated.contains(reference.pointer) || !available(reference, globals)) continue;
            result.add(reference);
        }
        return result;
    }
    private static boolean available(Marker reference, byte[] flags) {
        if (reference.flag > 0 && CotmEntities.event(flags, reference.flag) != reference.requiresSet) return false;
        return reference.info == null || !CotmEntities.event(flags, reference.info.bossFlag);
    }
    private static String pickupName(int type, int variant) {
        switch (type) {
            case 0x1de: case 0x1df: return "Candle";
            case 0x1e2:
                switch (variant) {
                    case 0: return "Holy Water";
                    case 1: return "Axe";
                    case 2: return "Dagger";
                    case 3: return "Cross";
                    case 4: return "Stopwatch";
                    case 5: return "Small heart";
                    case 6: return "Big heart";
                    default: return "Item drop";
                }
            case 0x1e3: return "Recovery orb";
            case 0x1e4: case 0x1e5: return "Max up";
            case 0x1e6: return "DSS card";
            case 0x1e7: return "Shinning Armor";
            case 0x1e8: return "Relic";
            default: return null;
        }
    }
    private static Marker nearest(List<Marker> markers, float x, float y) {
        Marker target = null; double distance = Double.MAX_VALUE;
        for (Marker marker : markers) if (marker.enemy && marker.live && marker.hp > 0) {
            double next = Math.hypot(marker.x - x, marker.y - y);
            if (next < distance) { distance = next; target = marker; }
        }
        return target;
    }
    private float density() { return getResources().getDisplayMetrics().density; }
    private float mapTop() { return 54 * density(); }
    private float mapHeight() { return Math.max(1, getHeight() - mapTop()); }
    private float scale() { return castle == null ? 1 : zoom * Math.min(getWidth() / (float)castle.getWidth(), mapHeight() / castle.getHeight()); }
    private void acceptPosition(float[] next) {
        if (position == null || position[0] != next[0] || position[1] != next[1]
                || Math.abs(position[2] - next[2]) > .01f || Math.abs(position[3] - next[3]) > .01f)
            following = true;
        position = next;
        if (following) centerPlayer();
    }
    private void centerPlayer() {
        if (castle == null || position == null) return;
        float scale = scale();
        if (zoom > 1.001f) {
            panX = getWidth() / 2f - position[2] * scale;
            panY = mapTop() + mapHeight() / 2 - position[3] * scale;
        } else {
            panX = (getWidth() - castle.getWidth() * scale) / 2;
            panY = mapTop() + (mapHeight() - castle.getHeight() * scale) / 2;
        }
    }
    @Override protected void onSizeChanged(int w, int h, int ow, int oh) { super.onSizeChanged(w,h,ow,oh); if (following) centerPlayer(); }
    private boolean visible(Marker marker) { return marker.enemy ? enemyMode != 0 && (enemyMode == 1 || marker.live) : showItems; }
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!detected || castle == null || position == null) {
            if (!embedded) {
                paint.setColor(Color.LTGRAY); paint.setTextSize(18 * density()); paint.setTextAlign(Paint.Align.CENTER);
                canvas.drawText("Waiting for a walkable area...", getWidth()/2f, getHeight()/2f, paint);
            }
            return;
        }
        float scale = scale(), density = density();
        if (following && zoom > 1.001f) centerPlayer();
        paint.setFilterBitmap(false); paint.setAlpha(255);
        canvas.save(); canvas.clipRect(0, mapTop(), getWidth(), getHeight());
        canvas.drawBitmap(castle, null, new RectF(panX, panY, panX + castle.getWidth()*scale, panY + castle.getHeight()*scale), paint);
        for (Marker marker : markers) if (visible(marker)) {
            float x = panX + marker.x * scale, y = panY + marker.y * scale;
            Bitmap icon = marker.info == null ? null : marker.info.icon;
            float radius = icon == null ? 5 * density : Math.max(icon.getWidth(), icon.getHeight()) * scale / 4;
            if (x + radius < 0 || x - radius > getWidth() || y + radius < mapTop() || y - radius > getHeight()) continue;
            paint.setAlpha(marker.live || !marker.enemy ? 255 : 120);
            if (icon != null && scale >= 1.2f) {
                canvas.save(); canvas.translate(x, y); canvas.scale(marker.flipX ? -1 : 1, marker.flipY ? -1 : 1);
                canvas.drawBitmap(icon, null, new RectF(marker.info.artX*scale/4, marker.info.artY*scale/4,
                        (marker.info.artX+icon.getWidth())*scale/4, (marker.info.artY+icon.getHeight())*scale/4), paint); canvas.restore();
            } else {
                paint.setColor(marker.enemy ? Color.rgb(255,95,95) : Color.rgb(255,208,64));
                float size = Math.max(2, Math.min(5*density, scale * 2));
                if (marker.enemy && marker.info != null && marker.info.bossFlag >= 0) {
                    paint.setStyle(Paint.Style.STROKE); paint.setStrokeWidth(Math.max(1,density));
                    canvas.drawCircle(x,y,size+2*density,paint); paint.setStyle(Paint.Style.FILL);
                }
                canvas.drawCircle(x,y,size,paint);
            }
        }
        paint.setAlpha(255);
        CastlevaniaPlayerMarker.drawNathan(canvas, this, panX + position[2]*scale, panY + position[3]*scale, scale);
        canvas.restore();
        int items = 0, enemies = 0;
        for (Marker marker : markers) { if (marker.enemy) { if (enemyMode != 2 || marker.live) enemies++; } else items++; }
        float height = 34*density, width = Math.min(132*density, (getWidth()-36*density)*.27f);
        itemToggle.set(10*density,10*density,10*density+width,10*density+height);
        enemyToggle.set(itemToggle.right+8*density,itemToggle.top,itemToggle.right+8*density+width,itemToggle.bottom);
        toggle(canvas,itemToggle,"Items " + items,showItems,Color.rgb(255,208,64));
        toggle(canvas,enemyToggle,(enemyMode == 2 ? "Live " : "Enemies ") + enemies,enemyMode!=0,Color.rgb(255,95,95));
        drawEnemyStatus(canvas,density);
    }
    private void toggle(Canvas canvas, RectF bounds, String label, boolean enabled, int color) {
        paint.setColor(Color.rgb(2,7,17)); canvas.drawRoundRect(bounds,5,5,paint);
        paint.setStyle(Paint.Style.STROKE); paint.setStrokeWidth(2); paint.setColor(enabled ? color : Color.GRAY);
        canvas.drawRoundRect(bounds,5,5,paint); paint.setStyle(Paint.Style.FILL);
        paint.setTextAlign(Paint.Align.CENTER); paint.setTextSize(13*density());
        canvas.drawText(label,bounds.centerX(),bounds.centerY()-(paint.ascent()+paint.descent())/2,paint);
    }
    private void drawEnemyStatus(Canvas canvas, float density) {
        if (target == null || enemyMode == 0) return;
        float left=enemyToggle.right+8*density, right=getWidth()-10*density, top=enemyToggle.top;
        if (right-left<60*density) return;
        paint.setColor(Color.rgb(2,7,17)); canvas.drawRect(left,top,right,enemyToggle.bottom,paint);
        paint.setTextSize(12*density); paint.setColor(Color.rgb(255,95,95));
        String hp="HP " + target.hp + " / " + target.maximum, name=target.name;
        float nameWidth=right-left-paint.measureText(hp)-14*density;
        while (name.length()>1 && paint.measureText(name)>nameWidth) name=name.substring(0,name.length()-1);
        paint.setTextAlign(Paint.Align.LEFT); canvas.drawText(name,left+4*density,top+15*density,paint);
        paint.setTextAlign(Paint.Align.RIGHT); canvas.drawText(hp,right-4*density,top+15*density,paint);
        paint.setColor(Color.rgb(65,29,29)); canvas.drawRect(left+4*density,top+22*density,right-4*density,top+29*density,paint);
        paint.setColor(Color.rgb(255,95,95)); canvas.drawRect(left+4*density,top+22*density,
            left+4*density+(right-left-8*density)*Math.min(1,target.hp/(float)Math.max(1,target.maximum)),top+29*density,paint);
    }
    @Override public boolean onTouchEvent(MotionEvent event) { pinch.onTouchEvent(event); gestures.onTouchEvent(event); return true; }
    @Override public boolean performClick() { super.performClick(); return true; }
    @Override protected void onDetachedFromWindow() {
        Session session=active; active=null; detected=false; position=null; target=null; markers=Collections.emptyList(); castle=null;
        if (session!=null) {
            if (session.polling!=null) session.polling.cancel(false);
            session.worker.execute(() -> { try { if (session.client!=null) ((AutoCloseable)session.client).close(); } catch(Exception ignored) {} });
            session.worker.shutdown();
        }
        super.onDetachedFromWindow();
    }
    public boolean hasDetectedGame() { return detected; }
    @Override public void setHudEmbedded(boolean enabled) { embedded=enabled; }
    @Override public void onCompanionSettingsChanged() { invalidate(); }
    @Override public HudTelemetry hudTelemetry() {
        String location=position==null ? "" : "Camilla's Castle " + (int)position[0] + "/" + (int)position[1];
        String coordinates=position==null ? "" : "X " + (int)position[2] + "  Y " + (int)position[3];
        return new HudTelemetry(message,location,coordinates,new boolean[0],Collections.emptyList());
    }
    private static final class Info {
        final int id,hp,bossFlag; final String name; Bitmap icon; float artX,artY;
        Info(int id,String name,int hp,int bossFlag) { this.id=id; this.name=name; this.hp=hp; this.bossFlag=bossFlag; }
    }
    private static final class Marker {
        String name; boolean enemy,candle,requiresSet,live,flipX,flipY; int room,flag,enemyId,hp=-1,maximum;
        float x,y; long pointer; Info info;
        Marker() {}
        Marker(JSONObject json) throws Exception {
            name=json.getString("name"); enemy=json.getString("kind").equals("enemy"); candle=json.getString("kind").equals("candle");
            pointer=json.getLong("pointer"); room=json.getInt("area")*256+json.getInt("room"); flag=json.getInt("flag");
            requiresSet=json.getBoolean("requiresSet"); enemyId=json.getInt("enemy"); x=(float)json.getDouble("x"); y=(float)json.getDouble("y");
        }
    }
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor(); ScheduledFuture<?> polling;
        Object client; Bitmap castle; int room=-1;
        final Map<Integer,Integer> types=new HashMap<>(); final Map<Integer,Info> enemies=new HashMap<>();
        final Map<Integer,float[]> origins=new HashMap<>(); final List<Marker> references=new ArrayList<>();
        final Map<Long,Marker> byPointer=new HashMap<>(); final Set<Long> defeated=new HashSet<>();
    }
}
