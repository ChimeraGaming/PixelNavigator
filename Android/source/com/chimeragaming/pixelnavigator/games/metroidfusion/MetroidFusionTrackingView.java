package com.chimeragaming.pixelnavigator.games.metroidfusion;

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

/** Native Fusion room sprites, animation, health and collectible indicators. */
public final class MetroidFusionTrackingView extends View implements HudTelemetrySource {
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private boolean embedded,detected,following=true;
    private float zoom=1,panX,panY;
    private Update current;
    private String message="Waiting for gameplay";
    public MetroidFusionTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,15,23));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector) {
                float old=scale();zoom=Math.max(1,Math.min(16,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;
                panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent e){zoom=1;following=true;center();invalidate();return true;}
        });
    }
    private FusionSprites sprites() throws Exception {
        try(InputStream in=getContext().getAssets().open("games/metroid_fusion/sprites/catalog.json");ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);
            return new FusionSprites(new JSONObject(out.toString("UTF-8")));
        }
    }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try {
                Class<?> clientClass=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
                session.client=clientClass.getConstructor().newInstance();session.entities=new FusionEntities(session.client);session.sprites=sprites();
                Class<?> readerClass=Class.forName("com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionMemoryReader");
                session.reader=readerClass.getConstructor(clientClass).newInstance(session.client);session.read=readerClass.getMethod("read");
                session.rooms=new FusionRooms(getContext(),session.client);
                if(active!=session){session.close();return;}
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            } catch(Exception failure){post(()->{if(active==session){message="Sprite package unavailable";invalidate();}});}
        });
    }
    private static int property(Object state,String getter) throws Exception {return ((Number)state.getClass().getMethod(getter).invoke(state)).intValue();}
    private void poll(Session session) {
        if(active!=session)return;
        FusionEntities.Snapshot state=session.entities.read();
        if(state==null) {
            if(session.lastValid!=0 && android.os.SystemClock.uptimeMillis()-session.lastValid<600)return;
            String status=session.entities.status;
            post(()->{if(active==session){message=status;detected=current!=null && "Paused".equals(status);if("Different game".equals(status))current=null;invalidate();}});return;
        }
        try {
            Object room=session.read.invoke(session.reader);
            if(room==null || property(room,"getArea")!=state.area || property(room,"getRoom")!=state.room)return;
            List<Item> items=items(state);
            String key=state.area+":"+state.room,signature=FusionRooms.signature(state);
            if(session.map==null || !key.equals(session.room) || !signature.equals(session.items)) {
                Bitmap map=session.rooms.render(room,state,session.sprites);
                if(map==null)return;
                session.map=map;session.room=key;session.items=signature;
            }
            List<FusionSprites.Drawing> drawings=session.sprites.compose(state);
            boolean hero=false;for(FusionSprites.Drawing drawing:drawings)if(drawing.player)hero=true;
            if(!hero)return;
            session.lastValid=android.os.SystemClock.uptimeMillis();session.pending=new Update(state,session.map,drawings,items);
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{Update update=session.pending;session.queued.set(false);if(active==session && update!=null)apply(update);});
        } catch(Exception transition){ }
    }
    private void apply(Update update) {
        boolean room=current==null || current.state.area!=update.state.area || current.state.room!=update.state.room;
        boolean moved=room || current.state.x!=update.state.x || current.state.y!=update.state.y;
        current=update;detected=true;message="Live";if(moved)following=true;if(following)center();invalidate();
    }
    private float dp(float n){return n*getResources().getDisplayMetrics().density;}
    private float scale(){return current==null?1:Math.min(getWidth()/(float)current.map.getWidth(),getHeight()/(float)current.map.getHeight())*zoom;}
    private void center(){if(current==null)return;float s=scale();panX=zoom==1?(getWidth()-current.map.getWidth()*s)/2:getWidth()/2f-current.state.x*s;
        panY=zoom==1?(getHeight()-current.map.getHeight()*s)/2:getHeight()/2f-current.state.y*s;}
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        float s=scale();paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setFilterBitmap(false);
        canvas.drawBitmap(current.map,null,new RectF(panX,panY,panX+current.map.getWidth()*s,panY+current.map.getHeight()*s),paint);
        for(FusionSprites.Drawing d:current.drawings) {
            float x=panX+d.x*s,y=panY+d.y*s;
            if(d.player || d.item)pulse(canvas,x,y+(d.top+d.image.getHeight()/2f)*s,d.player,Math.max(d.image.getWidth(),d.image.getHeight())*s/2);
            canvas.save();canvas.translate(x,y);
            canvas.drawBitmap(d.image,null,new RectF(d.left*s,d.top*s,(d.left+d.image.getWidth())*s,(d.top+d.image.getHeight())*s),paint);canvas.restore();
        }
        for(Item item:current.items)pulse(canvas,panX+item.x*s,panY+item.y*s,false,8*s);
        for(FusionSprites.Drawing d:current.drawings)if(d.hp>0 && d.maxHp>0) {
            RectF bar=healthBounds(d);
            paint.setColor(Color.rgb(8,8,13));canvas.drawRect(bar.left-dp(1),bar.top-dp(1),bar.right+dp(1),bar.bottom+dp(1),paint);
            paint.setColor(Color.rgb(75,28,30));canvas.drawRect(bar,paint);
            paint.setColor(Color.rgb(245,75,54));canvas.drawRect(bar.left,bar.top,bar.left+bar.width()*d.hp/d.maxHp,bar.bottom,paint);
        }
        postInvalidateOnAnimation();
    }
    private RectF healthBounds(FusionSprites.Drawing d) {
        float s=scale(),x=panX+(d.x+d.left+d.image.getWidth()/2f)*s;
        float top=panY+(d.y+d.top+d.visibleTop)*s-dp(8);
        return new RectF(x-dp(16),top,x+dp(16),top+dp(4));
    }
    private void pulse(Canvas canvas,float x,float y,boolean player,float size) {
        float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setColor(player?Color.rgb(86,224,245):Color.rgb(255,210,70));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setAlpha((int)(90+100*pulse));
        canvas.drawCircle(x,y,player?dp(9+3*pulse):Math.max(dp(8),size)+dp(2+3*pulse),paint);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);
    }
    private static List<Item> items(FusionEntities.Snapshot state) {
        List<Item> result=new ArrayList<>();
        for(int at=0;at<state.clip.length;at+=2) {
            int tile=FusionEntities.half(state.clip,at),type=-1;
            if(tile>=0x62 && tile<=0x6a)type=(tile==0x62 || tile==0x64 || tile==0x66)?1:(tile==0x63 || tile==0x65 || tile==0x67)?0:2;
            else if(tile>=0x801c && tile<=0x801e)type=tile==0x801c?1:tile==0x801d?0:2;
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
        int items=current.items.size(),enemies=0;FusionSprites.Drawing nearest=null;float distance=Float.MAX_VALUE;
        for(FusionSprites.Drawing d:current.drawings){if(d.item)items++;if(d.hp>0){enemies++;float dx=d.x-current.state.x,dy=d.y-current.state.y;
            if(dx*dx+dy*dy<distance){distance=dx*dx+dy*dy;nearest=d;}}}
        String summary="Items "+items+" / Enemies "+enemies;
        if(nearest!=null)summary+=" | "+nearest.name+" "+nearest.hp+"/"+nearest.maxHp;
        return new HudTelemetry(message,summary,"X "+(int)current.state.x+"  Y "+(int)current.state.y,new boolean[0],Collections.emptyList());
    }
    private static final class Item {final int x,y,type;Item(int x,int y,int type){this.x=x;this.y=y;this.type=type;}}
    private static final class Update {
        final FusionEntities.Snapshot state;final Bitmap map;final List<FusionSprites.Drawing> drawings;final List<Item> items;
        Update(FusionEntities.Snapshot state,Bitmap map,List<FusionSprites.Drawing> drawings,List<Item> items){this.state=state;this.map=map;this.drawings=drawings;this.items=items;}
    }
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        volatile Object client;volatile Update pending;volatile long lastValid;
        Object reader;Method read;FusionRooms rooms;FusionEntities entities;FusionSprites sprites;
        Bitmap map;String room="",items="";
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
