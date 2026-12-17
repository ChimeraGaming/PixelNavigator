package com.chimeragaming.pixelnavigator.games.legacy2;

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
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/** Original field art and native animation frames for The Legacy of Goku II. */
public final class Legacy2TrackingView extends View implements HudTelemetrySource {
    private static final String BASE = "games/dragon_ball_z_legacy_of_goku_ii/";
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private boolean embedded, detected, following = true;
    private Area area;
    private Bitmap map;
    private Legacy2State.Snapshot state;
    private List<DrawActor> actors = Collections.emptyList();
    private float zoom = 1, panX, panY;
    private String message = "Waiting for gameplay";

    public Legacy2TrackingView(Context context) {
        super(context);
        setBackgroundColor(Color.rgb(2, 15, 23));
        pinch = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScale(ScaleGestureDetector detector) {
                float old = scale();
                zoom = Math.max(1, Math.min(16, zoom * detector.getScaleFactor()));
                float ratio = scale() / old;
                panX = detector.getFocusX() - (detector.getFocusX() - panX) * ratio;
                panY = detector.getFocusY() - (detector.getFocusY() - panY) * ratio;
                following = false; invalidate(); return true;
            }
        });
        gestures = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) { return true; }
            @Override public boolean onScroll(MotionEvent first, MotionEvent last, float x, float y) {
                if (!pinch.isInProgress()) { panX -= x; panY -= y; following = false; invalidate(); }
                return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event) {
                zoom = 1; following = true; center(); invalidate(); return true;
            }
        });
    }
    private JSONObject json(String file) throws Exception {
        try (InputStream input = getContext().getAssets().open(BASE + file)) {
            ByteArrayOutputStream bytes = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            for (int n; (n = input.read(buffer)) != -1;) bytes.write(buffer, 0, n);
            return new JSONObject(bytes.toString("UTF-8"));
        }
    }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Session session = new Session(); active = session;
        session.worker.execute(() -> {
            try {
                JSONArray maps = json("maps/catalog.json").getJSONArray("maps");
                for (int i = 0; i < maps.length(); i++) { Area next = new Area(maps.getJSONObject(i)); session.maps.put(next.pointer, next); }
                JSONObject spriteCatalog=json("sprites/catalog.json");
                JSONArray palette=spriteCatalog.getJSONArray("palette");
                for(int i=0;i<256;i++)session.palette[i]=(int)palette.getLong(i);
                JSONObject frames = spriteCatalog.getJSONObject("frames");
                Iterator<String> keys = frames.keys();
                while (keys.hasNext()) { String key = keys.next(); session.frames.put(Long.parseLong(key, 16), new Art(frames.getJSONObject(key))); }
                JSONObject objects=spriteCatalog.getJSONObject("objects");keys=objects.keys();
                while (keys.hasNext()) {String key=keys.next();session.frames.put(Long.parseLong(key,16),new Art(objects.getJSONObject(key)));}
                JSONObject pickups=spriteCatalog.getJSONObject("pickups");keys=pickups.keys();
                while (keys.hasNext()) {String key=keys.next();session.frames.put(Long.parseLong(key,16),new Art(pickups.getJSONObject(key)));}
                Object client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.client = client;
                if (active != session) { session.close(); return; }
                session.reader = new Legacy2State(client);
                session.worker.scheduleWithFixedDelay(() -> poll(session), 0, 8, TimeUnit.MILLISECONDS);
            } catch (Exception error) { waiting(session, "Map package unavailable"); }
        });
    }
    private Bitmap bitmap(String file) throws Exception {
        try (InputStream input = getContext().getAssets().open(BASE + file)) {
            Bitmap result = BitmapFactory.decodeStream(input);
            if (result == null) throw new IllegalStateException("Invalid game artwork");
            return result;
        }
    }
    private void waiting(Session session, String text) {
        if (session.lastValid != 0 && android.os.SystemClock.uptimeMillis() - session.lastValid < 500) return;
        post(() -> { if (active == session) { detected = false; state = null; actors = Collections.emptyList(); message = text; invalidate(); } });
    }
    private void poll(Session session) {
        if (active != session) return;
        Legacy2State.Snapshot snapshot = session.reader.read();
        if(snapshot==null && session.reader.isPaused() && session.lastValid!=0) {
            post(() -> {if(active==session && state!=null){detected=true;message="Paused";invalidate();}});
            return;
        }
        Area next = snapshot == null ? null : session.maps.get(snapshot.map);
        if (next == null || !session.frames.containsKey(snapshot.player.frame)) { waiting(session, "Waiting for gameplay"); return; }
        try {
            if (session.loaded != next) {
                session.map = bitmap(next.file);
                if (session.map.getWidth() != next.width || session.map.getHeight() != next.height) throw new IllegalStateException("Invalid map dimensions");
                session.loaded = next;
            }
            List<DrawActor> visible = new ArrayList<>();
            for (Legacy2State.Actor actor : snapshot.actors) {
                if (next.circles.contains(actor.frame)) continue;
                if(actor.graphics!=null) {
                    DoorImage image=session.doors.get(actor.frame);
                    if(image==null || !Arrays.equals(image.graphics,actor.graphics)) {
                        image=new DoorImage(actor.graphics,doorBitmap(actor.graphics,session.palette));session.doors.put(actor.frame,image);
                    }
                    visible.add(new DrawActor(actor,new Art(),image.image));
                    continue;
                }
                Art art = session.frames.get(actor.frame);
                if (art == null) continue;
                Bitmap image = session.cache.get(art.file);
                if (image == null) { image = bitmap(art.file); session.cache.put(art.file, image); }
                visible.add(new DrawActor(actor, art, image));
            }
            Collections.sort(visible, Comparator.comparingDouble(a -> Float.isNaN(a.actor.depth)?a.actor.y+a.art.y+a.art.height:a.actor.depth));
            Bitmap loaded = session.map;
            session.lastValid = android.os.SystemClock.uptimeMillis();
            session.pending = new Update(snapshot, next, loaded, visible);
            if (session.queued.compareAndSet(false, true)) postOnAnimation(() -> {
                Update update = session.pending;
                session.queued.set(false);
                if (active == session && update != null) apply(update.state, update.area, update.map, update.actors);
            });
        } catch (Exception error) { waiting(session, "Map artwork unavailable"); }
    }
    private static Bitmap doorBitmap(byte[] graphics,int[] palette) {
        int[] pixels=new int[512];
        for(int y=0;y<16;y++)for(int x=0;x<32;x++) {
            int index=graphics[((y/8)*4+x/8)*64+(y%8)*8+x%8]&255;
            pixels[y*32+x]=index==0?0:palette[index];
        }
        return Bitmap.createBitmap(pixels,32,16,Bitmap.Config.ARGB_8888);
    }
    private void apply(Legacy2State.Snapshot snapshot, Area next, Bitmap loaded, List<DrawActor> visible) {
        boolean moved = state == null || state.map != snapshot.map
                || state.player.x != snapshot.player.x || state.player.y != snapshot.player.y;
        if (area != next) { area = next; map = loaded; following = true; }
        state = snapshot; actors = visible; detected = true; message = "Live";
        if (moved) following = true;
        if (following) center();
        invalidate();
    }
    private float dp(float value) { return value * getResources().getDisplayMetrics().density; }
    private float fit() { return area == null ? 1 : Math.max(.02f, Math.min(getWidth() / (float)area.width, getHeight() / (float)area.height)); }
    private float scale() { return fit() * zoom; }
    private void center() {
        if (area == null || state == null) return;
        float scale = scale();
        if (zoom <= 1.001f) {
            panX = (getWidth() - area.width * scale) / 2;
            panY = (getHeight() - area.height * scale) / 2;
        } else {
            float x=state.player.x, y=state.player.y;
            for (DrawActor actor:actors) if(actor.actor.player) {
                x+=actor.art.x+actor.art.width/2f;y+=actor.art.y+actor.art.height;break;
            }
            panX = getWidth() / 2f - (x - area.x) * scale;
            panY = getHeight() / 2f - (y - area.y) * scale;
        }
    }
    @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) { super.onSizeChanged(w, h, oldW, oldH); if (following) center(); }
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!detected || map == null || state == null) {
            if (!embedded) { paint.setColor(Color.LTGRAY); paint.setTextSize(dp(18)); paint.setTextAlign(Paint.Align.CENTER); canvas.drawText(message, getWidth()/2f, getHeight()/2f, paint); }
            return;
        }
        float scale = scale();
        paint.setAlpha(255); paint.setStyle(Paint.Style.FILL); paint.setFilterBitmap(false);
        canvas.drawBitmap(map, null, new RectF(panX, panY, panX + area.width * scale, panY + area.height * scale), paint);
        float spriteScale = state.world?Math.max(scale,dp(.5f)):scale;
        for (DrawActor actor : actors) {
            // Characters and map objects retain their original world proportions.
            float x = panX + (actor.actor.x + actor.art.x + actor.art.width/2f - area.x) * scale;
            float y = panY + (actor.actor.y + actor.art.y + actor.art.height - area.y) * scale;
            if (actor.actor.player || actor.art.item) {
                paint.setColor(actor.actor.player?Color.rgb(86,224,245):Color.rgb(255,210,70));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));
                float pulse = (float)(.5 + .5 * Math.sin(android.os.SystemClock.uptimeMillis() * Math.PI / 450));
                paint.setAlpha((int)(90 + 100 * pulse));
                float radius=actor.actor.player?dp(9+3*pulse):Math.max(dp(8),Math.max(actor.art.width,actor.art.height)*spriteScale/2)+dp(2+3*pulse);
                canvas.drawCircle(x,actor.actor.player?y:y-actor.art.height*spriteScale/2,radius,paint);
                paint.setAlpha(255); paint.setStyle(Paint.Style.FILL);
            }
            float left = x - actor.art.width * spriteScale/2, top = y - actor.art.height * spriteScale;
            canvas.drawBitmap(actor.image, null, new RectF(left, top, left + actor.art.width * spriteScale, top + actor.art.height * spriteScale), paint);
        }
        // Draw health after sprites so a nearby character cannot cover a bar.
        // Bars stay legible at a fixed screen size while their anchors follow zoom.
        for(DrawActor actor:actors) {
            if(actor.actor.player || actor.actor.hp<=0 || actor.actor.maxHp<=0) continue;
            RectF bar=healthBounds(actor);
            paint.setColor(Color.rgb(12,12,16));canvas.drawRect(bar.left-dp(1),bar.top-dp(1),bar.right+dp(1),bar.bottom+dp(1),paint);
            paint.setColor(Color.rgb(79,31,30));canvas.drawRect(bar,paint);
            paint.setColor(Color.rgb(245,74,53));
            canvas.drawRect(bar.left,bar.top,bar.left+bar.width()*actor.actor.hp/actor.actor.maxHp,bar.bottom,paint);
        }
    }
    private RectF healthBounds(DrawActor actor) {
        float factor=scale();
        float x=panX+(actor.actor.x+actor.art.x+actor.art.width/2f-area.x)*factor;
        float top=panY+(actor.actor.y+actor.art.y+actor.visibleTop-area.y)*factor-dp(7);
        return new RectF(x-dp(16),top,x+dp(16),top+dp(4));
    }
    private int itemCount() {int count=0;for(DrawActor actor:actors)if(actor.art.item)count++;return count;}
    private int enemyCount() {int count=0;for(Legacy2State.Actor actor:state.actors)if(actor.hp>0)count++;return count;}
    @Override public boolean onTouchEvent(MotionEvent event) { pinch.onTouchEvent(event); gestures.onTouchEvent(event); if (event.getActionMasked() == MotionEvent.ACTION_UP) performClick(); return true; }
    @Override public boolean performClick() { super.performClick(); return true; }
    @Override protected void onDetachedFromWindow() { Session session = active; active = null; if (session != null) session.close(); super.onDetachedFromWindow(); }
    public boolean hasDetectedGame() { return detected; }
    @Override public void setHudEmbedded(boolean enabled) { embedded = enabled; }
    @Override public void onCompanionSettingsChanged() { invalidate(); }
    @Override public HudTelemetry hudTelemetry() {
        return new HudTelemetry(message,state == null ? "" : state.world?"World map":"Items " + itemCount() + "  ·  Enemies " + enemyCount(),
                state == null ? "" : "X " + (int)state.player.x + "  Y " + (int)state.player.y,
                new boolean[0], Collections.emptyList());
    }
    private static final class Area {
        final long pointer; final String file; final int x, y, width, height;
        final Set<Long> circles=new HashSet<>();
        Area(JSONObject json) throws Exception {
            pointer = Long.parseLong(json.getString("descriptor"),16); file = json.getString("file"); x = json.getInt("originX"); y = json.getInt("originY"); width = json.getInt("width"); height = json.getInt("height");
            JSONArray flight=json.optJSONArray("flightCircles");
            if(flight!=null)for(int i=0;i<flight.length();i++)circles.add(Long.parseLong(flight.getJSONObject(i).getString("record"),16));
        }
    }
    private static final class Art {
        final String file; final int x, y, width, height;
        final boolean item;
        int visibleTop=-1;
        Art(JSONObject json) throws Exception { file=json.getString("file"); x=json.getInt("x"); y=json.getInt("y"); width=json.getInt("width"); height=json.getInt("height");item=json.optString("kind").equals("item"); }
        Art() {file="";x=0;y=0;width=32;height=16;item=false;}
    }
    private static final class DrawActor {
        final Legacy2State.Actor actor; final Art art; final Bitmap image;
        final int visibleTop;
        DrawActor(Legacy2State.Actor actor, Art art, Bitmap image) {
            this.actor=actor;this.art=art;this.image=image;
            if(actor.maxHp>0 && art.visibleTop<0) {
                art.visibleTop=0;
                outer:for(int y=0;y<image.getHeight();y++)for(int x=0;x<image.getWidth();x++)
                    if((image.getPixel(x,y)>>>24)!=0){art.visibleTop=y;break outer;}
            }
            visibleTop=Math.max(0,art.visibleTop);
        }
    }
    private static final class Session {
        final ScheduledExecutorService worker = Executors.newSingleThreadScheduledExecutor();
        final Map<Long,Area> maps = new HashMap<>(); final Map<Long,Art> frames = new HashMap<>();
        final int[] palette=new int[256];
        final Map<Long,DoorImage> doors=new LinkedHashMap<Long,DoorImage>(32,.75f,true) {
            @Override protected boolean removeEldestEntry(Map.Entry<Long,DoorImage> entry) {return size()>128;}
        };
        final Map<String,Bitmap> cache = new LinkedHashMap<String,Bitmap>(256,.75f,true) {
            @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry) { return size()>512; }
        };
        final AtomicBoolean queued = new AtomicBoolean();
        volatile Update pending;
        volatile Object client;
        volatile long lastValid;
        Legacy2State reader; Area loaded; Bitmap map;
        void close() {
            worker.shutdownNow();
            Object memory = client;
            if (memory != null) try { memory.getClass().getMethod("close").invoke(memory); } catch (Exception ignored) { }
        }
    }
    private static final class DoorImage {
        final byte[] graphics;final Bitmap image;
        DoorImage(byte[] graphics,Bitmap image){this.graphics=graphics;this.image=image;}
    }
    private static final class Update {
        final Legacy2State.Snapshot state; final Area area; final Bitmap map; final List<DrawActor> actors;
        Update(Legacy2State.Snapshot state, Area area, Bitmap map, List<DrawActor> actors) {
            this.state=state; this.area=area; this.map=map; this.actors=actors;
        }
    }
}
