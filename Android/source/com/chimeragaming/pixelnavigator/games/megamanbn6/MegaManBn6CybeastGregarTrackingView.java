package com.chimeragaming.pixelnavigator.games.megamanbn6;

import com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBnMarkerStyle;

import com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1Sprites;

import android.content.Context;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Draw Battle Network 6 Cybeast Gregar maps and live sprites at the same scale. */
public final class MegaManBn6CybeastGregarTrackingView extends View implements HudTelemetrySource {
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private Update current;
    private boolean embedded,detected,following,overview=true;
    private float zoom=1,referenceWidth,referenceHeight,panX,panY;
    private String message="Waiting for gameplay";
    public MegaManBn6CybeastGregarTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector) {
                zoom=Math.max(.1f,Math.min(24,zoom*detector.getScaleFactor()));overview=false;following=true;center();invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;overview=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent e){fit();invalidate();return true;}
        });
    }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try {
                android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
                Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
                session.client=type.getConstructor().newInstance();
                try(InputStream in=getContext().getAssets().open("games/mega_man_battle_network_6_cybeast_gregar/maps/catalog.json");ByteArrayOutputStream out=new ByteArrayOutputStream()) {
                    byte[] buffer=new byte[8192];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);
                    JSONArray maps=new JSONObject(out.toString("UTF-8")).getJSONArray("maps");
                    for(int i=0;i<maps.length();i++){JSONObject map=maps.getJSONObject(i);session.maps.put(map.getInt("id"),map);}
                }
                if(active!=session){session.close();return;}
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception failure){post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
        });
    }
    private void poll(Session session) {
        if(active!=session || !isShown())return;
        try {
            byte[] header=(byte[])session.client.getClass().getMethod("read",long.class,int.class).invoke(session.client,0x080000a0L,30);
            if(header==null || header.length!=30)return;
            boolean matches=header[12]=='B' && header[13]=='R' && header[14]=='5' && header[15]=='E' && header[28]==0;
            if(!matches){post(()->{if(active==session){detected=false;current=null;message="Start Mega Man Battle Network 6: Cybeast Gregar";invalidate();}});return;}
            MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readSceneBn6CybeastGregar(session.client,getContext());
            if(scene==null){post(()->{if(active==session){detected=current!=null;message=current==null?"Waiting for a walkable area":"Paused";invalidate();}});return;}
            JSONObject entry=session.maps.get(scene.mapId);
            if(entry==null){post(()->{if(active==session){current=null;message="Map not packaged";detected=false;invalidate();}});return;}
            if(session.map==null || session.mapId!=scene.mapId) {
                try(InputStream in=getContext().getAssets().open("games/mega_man_battle_network_6_cybeast_gregar/maps/"+entry.getString("file"))) {
                    session.map=BitmapFactory.decodeStream(in);session.mapId=scene.mapId;
                }
                session.foreground=null;
                String foregroundFile=entry.optString("foreground_file","");
                if(!foregroundFile.isEmpty())try(InputStream in=getContext().getAssets().open("games/mega_man_battle_network_6_cybeast_gregar/maps/"+foregroundFile)) {
                    session.foreground=BitmapFactory.decodeStream(in);
                }
            }
            if(session.map==null)return;
            session.pending=new Update(scene,session.map,session.foreground,entry.getString("name"));
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{Update update=session.pending;session.queued.set(false);if(active==session && update!=null)apply(update);});
        }catch(Exception disconnected){ }
    }
    private void apply(Update update) {
        boolean room=current==null || current.scene.mapId!=update.scene.mapId;
        boolean moved=room || current.scene.x!=update.scene.x || current.scene.y!=update.scene.y;
        current=update;detected=true;message="Live";
        if(referenceWidth==0 || (room && overview)){referenceWidth=update.map.getWidth();referenceHeight=update.map.getHeight();zoom=1;}
        if(overview){panX=(getWidth()-update.map.getWidth()*scale())/2;panY=(getHeight()-update.map.getHeight()*scale())/2;}
        else {if(moved)following=true;if(following)center();}
        invalidate();
    }
    private float dp(float value){return value*getResources().getDisplayMetrics().density;}
    private float scale(){return referenceWidth==0?1:Math.min(getWidth()/referenceWidth,getHeight()/referenceHeight)*zoom;}
    private void fit(){if(current==null)return;referenceWidth=current.map.getWidth();referenceHeight=current.map.getHeight();zoom=1;overview=true;following=false;
        panX=(getWidth()-current.map.getWidth()*scale())/2;panY=(getHeight()-current.map.getHeight()*scale())/2;}
    private void center(){if(current==null)return;float s=scale();panX=getWidth()/2f-(current.map.getWidth()/2f+current.scene.x)*s;
        panY=getHeight()/2f-(current.map.getHeight()/2f+current.scene.y)*s;}
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(overview)fit();else if(following)center();}
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        float s=scale();paint.setFilterBitmap(false);paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        canvas.drawBitmap(current.map,null,new RectF(panX,panY,panX+current.map.getWidth()*s,panY+current.map.getHeight()*s),paint);
        boolean pulsing=false,dot=MegaManBnMarkerStyle.dot(getContext());
        int foregroundY=0;
        for(MegaManBn1Sprites.Drawing drawing:current.scene.drawings) {
            if(!withinMap(drawing))continue;
            int depth=Math.max(foregroundY,Math.min(current.map.getHeight(),Math.round(current.map.getHeight()/2f+drawing.y)));
            drawForeground(canvas,foregroundY,depth,s);
            foregroundY=depth;
            if(dot && drawing.player)continue;
            float x=panX+(current.map.getWidth()/2f+drawing.x)*s;
            float y=panY+(current.map.getHeight()/2f+drawing.y)*s;
            if(drawing.item){pulse(canvas,x+(drawing.left+drawing.image.getWidth()/2f)*s,y+(drawing.top+drawing.image.getHeight()/2f)*s,Math.max(drawing.image.getWidth(),drawing.image.getHeight())*s/2);pulsing=true;}
            canvas.drawBitmap(drawing.image,null,new RectF(x+drawing.left*s,y+drawing.top*s,x+(drawing.left+drawing.image.getWidth())*s,y+(drawing.top+drawing.image.getHeight())*s),paint);
        }
        drawForeground(canvas,foregroundY,current.map.getHeight(),s);
        if(dot)MegaManBnMarkerStyle.drawDot(getContext(),canvas,paint,
            panX+(current.map.getWidth()/2f+current.scene.x)*s,
            panY+(current.map.getHeight()/2f+current.scene.y)*s);
        if(pulsing)postInvalidateOnAnimation();
    }
    private void drawForeground(Canvas canvas,int from,int to,float scale) {
        Bitmap foreground=current.foreground;
        if(foreground==null || to<=from)return;
        canvas.drawBitmap(foreground,new Rect(0,from,foreground.getWidth(),to),
            new RectF(panX,panY+from*scale,panX+foreground.getWidth()*scale,panY+to*scale),paint);
    }
    private boolean withinMap(MegaManBn1Sprites.Drawing drawing) {
        if(drawing.player || current==null)return true;
        float x=current.map.getWidth()/2f+drawing.x;
        float y=current.map.getHeight()/2f+drawing.y;
        return x>=0 && x<current.map.getWidth() && y>=0 && y<current.map.getHeight();
    }
    private void pulse(Canvas canvas,float x,float y,float radius) {
        float phase=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setColor(Color.rgb(255,210,70));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setAlpha((int)(90+100*phase));
        canvas.drawCircle(x,y,Math.max(dp(8),radius)+dp(2+3*phase),paint);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);
    }
    @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    public boolean getDetected(){return detected;}
    @Override public void setHudEmbedded(boolean enabled){embedded=enabled;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        if(current==null)return new HudTelemetry(message,"","",new boolean[0],Collections.emptyList());
        int items=0,sprites=0;for(MegaManBn1Sprites.Drawing drawing:current.scene.drawings)if(withinMap(drawing)){if(drawing.item)items++;else if(!drawing.player)sprites++;}
        return new HudTelemetry(message,current.name+" | Items "+items+" / Sprites "+sprites,"X "+current.scene.x+"  Y "+current.scene.y,new boolean[0],Collections.emptyList());
    }
    private static final class Update {
        final MegaManBn1Sprites.Scene scene;final Bitmap map,foreground;final String name;
        Update(MegaManBn1Sprites.Scene scene,Bitmap map,Bitmap foreground,String name){this.scene=scene;this.map=map;this.foreground=foreground;this.name=name;}
    }
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        final Map<Integer,JSONObject> maps=new HashMap<>();volatile Object client;volatile Update pending;Bitmap map,foreground;int mapId=-1;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
