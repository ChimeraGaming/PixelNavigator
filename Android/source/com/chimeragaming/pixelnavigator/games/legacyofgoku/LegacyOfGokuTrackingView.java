package com.chimeragaming.pixelnavigator.games.legacyofgoku;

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
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/** Original field art and native animation frames for The Legacy of Goku. */
public final class LegacyOfGokuTrackingView extends View implements HudTelemetrySource {
    private static final String BASE = "games/dragon_ball_z_legacy_of_goku/";
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private boolean embedded, detected, following = true;
    private Area area;
    private Bitmap map;
    private Legacy1State.Snapshot state;
    private List<DrawActor> actors = Collections.emptyList();
    private float zoom = 1, panX, panY;
    private String message = "Waiting for gameplay";

    public LegacyOfGokuTrackingView(Context context) {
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
    private InputStream open(String file) throws Exception {
        try { return getContext().getAssets().open(BASE + file); } catch (java.io.IOException missing) {
            Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry");
            Object pack=registry.getMethod("find",Context.class,String.class).invoke(registry.getField("INSTANCE").get(null),getContext(),"dragon_ball_z_legacy_of_goku");
            Class<?> store=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore");
            return (InputStream)store.getMethod("open",Context.class,Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack"),String.class,String.class)
                .invoke(store.getField("INSTANCE").get(null),getContext(),pack,file,BASE+file);
        }
    }
    private JSONObject json(String file) throws Exception {
        try (InputStream input = open(file)) {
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
                for (int i = 0; i < maps.length(); i++) { Area next = new Area(maps.getJSONObject(i)); session.maps.put(next.id, next); }
                JSONObject spriteCatalog=json("sprites/catalog.json");
                JSONObject frames=spriteCatalog.getJSONObject("frames");
                Iterator<String> keys=frames.keys();
                while(keys.hasNext()){String key=keys.next();session.frames.put(key,new Art(frames.getJSONObject(key)));}
                JSONObject tables=spriteCatalog.getJSONObject("tables");keys=tables.keys();
                while(keys.hasNext()){String key=keys.next();JSONArray values=tables.getJSONArray(key);long[] table=new long[4];
                    for(int i=0;i<4;i++)table[i]=values.getLong(i);session.tables.put(Long.parseLong(key,16),table);}
                JSONObject props=spriteCatalog.getJSONObject("props");keys=props.keys();
                while(keys.hasNext()){String key=keys.next();session.props.put(Integer.parseInt(key),new Art(props.getJSONObject(key)));}
                JSONObject effects=spriteCatalog.getJSONObject("effects");keys=effects.keys();
                while(keys.hasNext()){String key=keys.next();JSONObject effect=effects.getJSONObject(key);
                    session.effects.put(Long.parseLong(effect.getString("graphics"),16),new Art(effect));}
                Object client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.client = client;
                if (active != session) { session.close(); return; }
                session.reader = new Legacy1State(client);
                session.worker.scheduleWithFixedDelay(() -> poll(session), 0, 8, TimeUnit.MILLISECONDS);
            } catch (Exception error) { waiting(session, "Map package unavailable"); }
        });
    }
    private Bitmap bitmap(String file) throws Exception {
        try (InputStream input = open(file)) {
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
        Legacy1State.Snapshot snapshot = session.reader.read();
        Area next = snapshot == null ? null : session.maps.get(snapshot.map);
        if (next == null || art(session,snapshot.player)==null || snapshot.width!=next.width || snapshot.height!=next.height) {
            waiting(session, "Waiting for gameplay"); return;
        }
        try {
            if (session.loaded != next) {
                session.map = bitmap(next.file);
                if (session.map.getWidth() != next.width || session.map.getHeight() != next.height) throw new IllegalStateException("Invalid map dimensions");
                session.loaded = next;
            }
            List<DrawActor> visible = new ArrayList<>();
            for (Legacy1State.Actor actor : snapshot.actors) {
                Art art = art(session,actor);
                if (art == null) continue;
                Bitmap image = session.cache.get(art.file);
                if (image == null) { image = bitmap(art.file); session.cache.put(art.file, image); }
                visible.add(new DrawActor(actor, art, image));
            }
            Collections.sort(visible, Comparator.comparingInt(a -> a.actor.y+a.art.y+a.art.height));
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
    private static Art art(Session session,Legacy1State.Actor actor) {
        if(actor.callback==0x08005d05L || actor.callback==0x0800d03dL)return session.props.get(actor.type);
        if(actor.callback==0x0800689bL)return session.effects.get(actor.table);
        long[] table=session.tables.get(actor.table);
        if(table==null || actor.direction>3)return null;
        String key=String.format(java.util.Locale.ROOT,"%08x:%08x:%d",actor.resource,table[actor.direction],actor.index);
        return session.frames.get(key);
    }
    private void apply(Legacy1State.Snapshot snapshot, Area next, Bitmap loaded, List<DrawActor> visible) {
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
        float spriteScale = scale;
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
    private int enemyCount() {int count=0;for(Legacy1State.Actor actor:state.actors)if(actor.hp>0)count++;return count;}
    @Override public boolean onTouchEvent(MotionEvent event) { pinch.onTouchEvent(event); gestures.onTouchEvent(event); if (event.getActionMasked() == MotionEvent.ACTION_UP) performClick(); return true; }
    @Override public boolean performClick() { super.performClick(); return true; }
    @Override protected void onDetachedFromWindow() { Session session = active; active = null; if (session != null) session.close(); super.onDetachedFromWindow(); }
    public boolean hasDetectedGame() { return detected; }
    @Override public void setHudEmbedded(boolean enabled) { embedded = enabled; }
    @Override public void onCompanionSettingsChanged() { invalidate(); }
    @Override public HudTelemetry hudTelemetry() {
        return new HudTelemetry(message,state == null ? "" : "Items " + itemCount() + " / Enemies " + enemyCount(),
                state == null ? "" : "X " + (int)state.player.x + "  Y " + (int)state.player.y,
                new boolean[0], Collections.emptyList());
    }
    private static final class Area {
        final int id; final String file; final int x=0,y=0,width,height;
        Area(JSONObject json) throws Exception {
            id=json.getInt("id");file="maps/"+json.getString("file");width=json.getInt("width");height=json.getInt("height");
        }
    }
    private static final class Art {
        final String file; final int x, y, width, height;
        final boolean item;
        int visibleTop=-1;
        Art(JSONObject json) throws Exception { file=json.getString("file"); x=json.getInt("x"); y=json.getInt("y"); width=json.getInt("width"); height=json.getInt("height");item=json.optString("kind").equals("item"); }
    }
    private static final class DrawActor {
        final Legacy1State.Actor actor; final Art art; final Bitmap image;
        final int visibleTop;
        DrawActor(Legacy1State.Actor actor, Art art, Bitmap image) {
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
        final Map<Integer,Area> maps = new HashMap<>(); final Map<String,Art> frames = new HashMap<>();
        final Map<Long,long[]> tables=new HashMap<>();
        final Map<Integer,Art> props=new HashMap<>();final Map<Long,Art> effects=new HashMap<>();
        final Map<String,Bitmap> cache = new LinkedHashMap<String,Bitmap>(256,.75f,true) {
            @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry) { return size()>512; }
        };
        final AtomicBoolean queued = new AtomicBoolean();
        volatile Update pending;
        volatile Object client;
        volatile long lastValid;
        Legacy1State reader; Area loaded; Bitmap map;
        void close() {
            worker.shutdownNow();
            Object memory = client;
            if (memory != null) try { memory.getClass().getMethod("close").invoke(memory); } catch (Exception ignored) { }
        }
    }
    private static final class Update {
        final Legacy1State.Snapshot state; final Area area; final Bitmap map; final List<DrawActor> actors;
        Update(Legacy1State.Snapshot state, Area area, Bitmap map, List<DrawActor> actors) {
            this.state=state; this.area=area; this.map=map; this.actors=actors;
        }
    }
}
