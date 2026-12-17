package com.chimeragaming.pixelnavigator.games.metroidzero;

import android.content.Context;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.JSONObject;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Native Zero Mission room sprites, animation, health and collectible indicators. */
public final class ZeroMissionTrackingView extends View implements HudTelemetrySource {
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private boolean embedded,detected,following=true;
    private float zoom=1,panX,panY,referenceWidth,referenceHeight;
    private boolean overview=true;
    private Update current;
    private String message="Waiting for gameplay";
    public ZeroMissionTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,15,23));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector) {
                float old=scale();zoom=Math.max(.025f,Math.min(24,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;
                panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;following=false;overview=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;overview=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent e){fit();invalidate();return true;}
        });
    }
    private ZeroSprites sprites() throws Exception {
        try(InputStream in=getContext().getAssets().open("games/metroid_zero_mission/sprites/catalog.json");ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);
            return new ZeroSprites(new JSONObject(out.toString("UTF-8")));
        }
    }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try {
                android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
                Class<?> clientClass=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
                session.client=clientClass.getConstructor().newInstance();session.entities=new ZeroEntities(session.client);session.sprites=sprites();
                session.rooms=new ZeroRooms(getContext());
                if(active!=session){session.close();return;}
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            } catch(Exception failure){post(()->{if(active==session){message="Sprite package unavailable";invalidate();}});}
        });
    }
    private void poll(Session session) {
        if(active!=session || !isShown())return;
        ZeroEntities.Snapshot state=session.entities.read();
        if(state==null) {
            String status=session.entities.status;
            post(()->{if(active==session){message=status;detected=current!=null && ("Paused".equals(status) || "Changing rooms".equals(status));if("Different game".equals(status))current=null;invalidate();}});return;
        }
        try {
            List<Item> items=items(state);
            String key=state.area+":"+state.room+":"+state.mothership;
            if(session.map==null || !key.equals(session.room) || !Arrays.equals(state.bg1,session.blocks)) {
                Bitmap map=session.rooms.render(state);if(map==null)return;
                session.map=map;session.room=key;session.blocks=state.bg1;
            }
            List<ZeroSprites.Drawing> drawings=session.sprites.compose(state);
            boolean hero=false;for(ZeroSprites.Drawing drawing:drawings)if(drawing.player)hero=true;
            if(!hero)return;
            session.lastValid=android.os.SystemClock.uptimeMillis();session.pending=new Update(state,session.map,drawings,items);
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{Update update=session.pending;session.queued.set(false);if(active==session && update!=null)apply(update);});
        } catch(Exception transition){ }
    }
    private void apply(Update update) {
        boolean room=current==null || current.state.area!=update.state.area || current.state.room!=update.state.room;
        boolean moved=room || current.state.x!=update.state.x || current.state.y!=update.state.y;
        current=update;detected=true;message="Live";
        if(referenceWidth==0){referenceWidth=512;referenceHeight=384;zoom=1;overview=false;following=true;center();}
        else {if(room)overview=false;if(moved)following=true;if(following)center();}invalidate();
    }
    private float dp(float n){return n*getResources().getDisplayMetrics().density;}
    private float scale(){return referenceWidth==0?1:Math.min(getWidth()/referenceWidth,getHeight()/referenceHeight)*zoom;}
    private void fit(){if(current==null)return;referenceWidth=current.map.getWidth();referenceHeight=current.map.getHeight();zoom=1;overview=true;following=true;center();}
    private void center(){if(current==null)return;float s=scale();panX=overview?(getWidth()-current.map.getWidth()*s)/2:getWidth()/2f-current.state.x*s;
        panY=overview?(getHeight()-current.map.getHeight()*s)/2:getHeight()/2f-current.state.y*s;}
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        float s=scale();paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setFilterBitmap(false);
        canvas.drawBitmap(current.map,null,new RectF(panX,panY,panX+current.map.getWidth()*s,panY+current.map.getHeight()*s),paint);
        for(ZeroSprites.Drawing d:current.drawings) {
            float x=panX+d.x*s,y=panY+d.y*s;
            if(d.player || d.item)pulse(canvas,x,y+(d.top+d.image.getHeight()/2f)*s,d.player,Math.max(d.image.getWidth(),d.image.getHeight())*s/2);
            canvas.save();canvas.translate(x,y);
            canvas.drawBitmap(d.image,null,new RectF(d.left*s,d.top*s,(d.left+d.image.getWidth())*s,(d.top+d.image.getHeight())*s),paint);canvas.restore();
        }
        for(Item item:current.items)pulse(canvas,panX+item.x*s,panY+item.y*s,false,8*s);
        for(ZeroSprites.Drawing d:current.drawings)if(d.hp>0 && d.maxHp>0) {
            RectF bar=healthBounds(d);
            paint.setColor(Color.rgb(8,8,13));canvas.drawRect(bar.left-dp(1),bar.top-dp(1),bar.right+dp(1),bar.bottom+dp(1),paint);
            paint.setColor(Color.rgb(75,28,30));canvas.drawRect(bar,paint);
            paint.setColor(Color.rgb(245,75,54));canvas.drawRect(bar.left,bar.top,bar.left+bar.width()*d.hp/d.maxHp,bar.bottom,paint);
        }
        postInvalidateOnAnimation();
    }
    private RectF healthBounds(ZeroSprites.Drawing d) {
        float s=scale(),x=panX+(d.x+d.left+d.image.getWidth()/2f)*s;
        float top=panY+(d.y+d.top+d.visibleTop)*s-dp(8);
        return new RectF(x-dp(16),top,x+dp(16),top+dp(4));
    }
    private void pulse(Canvas canvas,float x,float y,boolean player,float size) {
        float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setColor(player?Color.rgb(86,224,245):Color.rgb(255,210,70));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setAlpha((int)(90+100*pulse));
        canvas.drawCircle(x,y,player?dp(9+3*pulse):Math.max(dp(8),size)+dp(2+3*pulse),paint);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);
    }
    private static List<Item> items(ZeroEntities.Snapshot state) {
        List<Item> result=new ArrayList<>();
        for(int at=0;at<state.clip.length;at+=2) {
            int tile=ZeroEntities.half(state.clip,at),type=-1;
            if((tile>=0x5c && tile<=0x5f) || (tile>=0x6c && tile<=0x6f) || (tile>=0x7c && tile<=0x7f))type=tile&3;
            else if((tile>=0x801c && tile<=0x801f) || (tile>=0x802c && tile<=0x802f))type=tile&3;
            if(type>=0){int index=at/2;result.add(new Item((index%state.clipWidth)*16+8,(index/state.clipWidth)*16+8,type));}
        }return result;
    }
    @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean enabled){embedded=enabled;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        if(current==null)return new HudTelemetry(message,"","",new boolean[0],Collections.emptyList());
        int items=current.items.size(),enemies=0;ZeroSprites.Drawing nearest=null;float distance=Float.MAX_VALUE;
        for(ZeroSprites.Drawing d:current.drawings){if(d.item)items++;if(d.hp>0){enemies++;float dx=d.x-current.state.x,dy=d.y-current.state.y;
            if(dx*dx+dy*dy<distance){distance=dx*dx+dy*dy;nearest=d;}}}
        String summary="Items "+items+" / Enemies "+enemies;
        if(nearest!=null)summary+=" | "+nearest.name+" "+nearest.hp+"/"+nearest.maxHp;
        return new HudTelemetry(message,summary,"X "+(int)current.state.x+"  Y "+(int)current.state.y,new boolean[0],Collections.emptyList());
    }
    private static final class Item {final int x,y,type;Item(int x,int y,int type){this.x=x;this.y=y;this.type=type;}}
    private static final class Update {
        final ZeroEntities.Snapshot state;final Bitmap map;final List<ZeroSprites.Drawing> drawings;final List<Item> items;
        Update(ZeroEntities.Snapshot state,Bitmap map,List<ZeroSprites.Drawing> drawings,List<Item> items){this.state=state;this.map=map;this.drawings=drawings;this.items=items;}
    }
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        volatile Object client;volatile Update pending;volatile long lastValid;
        ZeroRooms rooms;ZeroEntities entities;ZeroSprites sprites;
        Bitmap map;String room="";byte[] blocks;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
