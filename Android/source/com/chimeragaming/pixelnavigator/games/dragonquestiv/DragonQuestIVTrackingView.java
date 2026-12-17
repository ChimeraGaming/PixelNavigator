package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.widget.TextView;
import com.chimeragaming.pixelnavigator.ui.GameWaitingArt;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/** Native PlayStation field art with continuously sampled, read-only actor tracking. */
public final class DragonQuestIVTrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final GameWaitingArt waitingArt;
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    volatile Update current;
    boolean detected,following=true,embedded;
    volatile float zoom=1,panX,panY;
    String message="Waiting for Dragon Quest IV";
    volatile long drawAgeNanos,readNanos;
    public DragonQuestIVTrackingView(Context context){
        super(context);setBackgroundColor(Color.BLACK);paint.setFilterBitmap(false);
        waitingArt=new GameWaitingArt(context,"shared/dragon_quest_iv/waiting.png",Color.BLACK,Color.WHITE);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();zoom=Math.max(.25f,Math.min(16,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent event){zoom=1;following=true;center();invalidate();return true;}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.atlas=new DragonQuestIVAtlas(getContext());
                Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
                Object memory=space.getField("ACHIEVEMENT_RAM").get(null);
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class,space).newInstance(55355,memory);
                session.reader=new DragonQuestIVState(session.client);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,4,TimeUnit.MILLISECONDS);
            }catch(Exception unavailable){session.close();post(()->{if(active==session){message="Map package unavailable";refreshReadiness();invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        DragonQuestIVState.Snapshot state=session.reader.readNative();
        if(state==null){String status=session.reader.status;post(()->{
            if(active!=session)return;message=status;
            if("Different game".equals(status)){current=null;detected=false;}
            refreshReadiness();invalidate();});return;}
        try{
            DragonQuestIVAtlas.MapImage map=session.atlas.map(state);
            if(map==null){post(()->{if(active==session){message="Entering area";refreshReadiness();invalidate();}});return;}
            Update shown=current;float scale;
            RectF visible;
            if(shown!=null&&shown.map.key.equals(map.key)){
                scale=Math.max(.0001f,scale());visible=new RectF(-panX/scale,-panY/scale,(getWidth()-panX)/scale,(getHeight()-panY)/scale);
            }else{scale=Math.min(Math.max(1,getWidth())/(float)map.width,Math.max(1,getHeight())/(float)map.height);visible=new RectF(0,0,map.width,map.height);}
            session.atlas.prepareViewport(map,visible,scale);
            session.pending=new Update(state,map,session.atlas.drawings(state,map));
            if(session.posted.compareAndSet(false,true))post(()->{
                session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);
            });
        }catch(Exception unavailable){post(()->{if(active==session){message="Map package unavailable";refreshReadiness();invalidate();}});}
    }
    void apply(Update next){
        boolean changed=current==null||!current.state.fieldKey.equals(next.state.fieldKey);
        current=next;detected=true;message="Live";readNanos=next.state.readNanos;
        if(changed){zoom=1;following=true;}
        if(following)center();refreshReadiness();invalidate();
    }
    float scale(){return current==null?1:Math.min(getWidth()/(float)current.map.width,getHeight()/(float)current.map.height)*zoom;}
    void center(){
        if(current==null)return;float scale=scale();
        if(zoom<=1){panX=(getWidth()-current.map.width*scale)/2;panY=(getHeight()-current.map.height*scale)/2;}
        else{panX=getWidth()/2f-current.map.x(current.state.player.x)*scale;panY=getHeight()/2f-current.map.y(current.state.player.y,current.state.player.z)*scale;}
    }
    @Override protected void onSizeChanged(int width,int height,int oldWidth,int oldHeight){super.onSizeChanged(width,height,oldWidth,oldHeight);if(following)center();}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setFilterBitmap(false);paint.setAlpha(255);
        if(!detected&&waitingArt.hasArtwork()){waitingArt.draw(canvas,this);return;}
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(16*getResources().getDisplayMetrics().density);canvas.drawText(message,20*getResources().getDisplayMetrics().density,getHeight()/2f,paint);}return;}
        canvas.save();canvas.translate(panX,panY);float scale=scale();canvas.scale(scale,scale);
        canvas.clipRect(0,0,current.map.width,current.map.height);current.map.draw(canvas,paint);
        for(DragonQuestIVAtlas.Drawing actor:current.drawings)canvas.drawBitmap(actor.image,actor.source,actor.area,paint);
        canvas.restore();drawAgeNanos=System.nanoTime()-current.state.sampledAt;
    }
    public static void configureReadiness(View tracker,TextView message){if(tracker instanceof DragonQuestIVTrackingView){DragonQuestIVTrackingView view=(DragonQuestIVTrackingView)tracker;view.waitingArt.configureReadiness(view,message);view.refreshReadiness();}}
    void refreshReadiness(){waitingArt.updateReadiness("Different game".equals(message)?"Choose Dragon Quest IV English v1.3 for this tracker.":"Map package unavailable".equals(message)?"Download the Dragon Quest IV map package, then reopen the tracker.":"");}
    public boolean hasDetectedGame(){return detected;}
    public long getDrawAgeNanos(){return drawAgeNanos;}
    public long getReadNanos(){return readNanos;}
    @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){return new HudTelemetry(message,"Dragon Quest IV","",new boolean[0],Collections.emptyList());}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    static final class Update{
        final DragonQuestIVState.Snapshot state;final DragonQuestIVAtlas.MapImage map;final List<DragonQuestIVAtlas.Drawing> drawings;
        Update(DragonQuestIVState.Snapshot state,DragonQuestIVAtlas.MapImage map,List<DragonQuestIVAtlas.Drawing> drawings){this.state=state;this.map=map;this.drawings=drawings;}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        Object client;DragonQuestIVState reader;DragonQuestIVAtlas atlas;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
