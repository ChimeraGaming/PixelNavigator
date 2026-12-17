package com.chimeragaming.pixelnavigator.games.finalfantasyiii;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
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
import com.chimeragaming.pixelnavigator.ui.PopupTheme;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/** FFIII's cartridge maps, live actors and persistent treasure collection. */
public final class FinalFantasyIIITrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final GameWaitingArt waitingArt;
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    boolean detected,embedded,following=true,overview=true,showPickups=true;
    float zoom=1,panX,panY;
    String message="Waiting for Final Fantasy III",selectedTreasure="";
    AlertDialog dialog;int dialogId=-1;boolean dialogCollected;
    public FinalFantasyIIITrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);
        waitingArt=new GameWaitingArt(context,"shared/final_fantasy_iii_nes/waiting.png",Color.WHITE,Color.BLACK);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();zoom=Math.max(.05f,Math.min(24,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent event){if(current!=null){zoom=1;following=true;overview=!current.state.world;center();invalidate();}return true;}
            @Override public boolean onSingleTapUp(MotionEvent event){select(event.getX(),event.getY(),false);return true;}
            @Override public void onLongPress(MotionEvent event){select(event.getX(),event.getY(),true);}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();refreshSettings();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.atlas=new FinalFantasyIIIAtlas(getContext());session.graphics=new FinalFantasyIIIActorGraphics(getContext());
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.reader=new FinalFantasyIIIState(session.client);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,1,TimeUnit.MILLISECONDS);
            }catch(Exception missing){session.close();post(()->{if(active==session){message="Map package unavailable";refreshReadiness();invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        FinalFantasyIIIState.Snapshot state=session.reader.readNative();
        if(state==null||!state.field){
            String status=state!=null&&state.battle?"Battle":session.reader.status;
            post(()->{if(active==session){message=status;refreshReadiness();invalidate();}});return;
        }
        try{
            FinalFantasyIIIAtlas.MapImage map=session.atlas.map(state);
            if(map==null){post(()->{if(active==session){message="Entering area";refreshReadiness();invalidate();}});return;}
            session.pending=new Update(state,map,session.graphics.compose(map,state));
            if(session.posted.compareAndSet(false,true))post(()->{
                session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);
            });
        }catch(Exception unavailable){post(()->{if(active==session){message="Map package unavailable";refreshReadiness();invalidate();}});}
    }
    void apply(Update next){
        boolean changed=current==null||!current.map.key.equals(next.map.key)||!current.bounds.equals(next.bounds);
        current=next;detected=true;message="Live";refreshReadiness();
        if(changed){dismiss();selectedTreasure="";zoom=1;following=true;overview=!next.state.world;}
        if(following)center();refreshDialog();invalidate();
    }
    float scale(){
        if(current==null)return 1;
        return Math.min(getWidth()/(overview?current.bounds.width():384f),getHeight()/(overview?current.bounds.height():320f))*zoom;
    }
    void center(){
        if(current==null)return;float s=scale();
        if(overview){panX=(getWidth()-current.bounds.width()*s)/2-current.bounds.left*s;panY=(getHeight()-current.bounds.height()*s)/2-current.bounds.top*s;}
        else{panX=getWidth()/2f-current.state.x*s;panY=getHeight()/2f-current.state.y*s;}
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    void bitmap(Canvas canvas,Bitmap image,float x,float y){
        float s=scale();canvas.drawBitmap(image,null,new RectF(panX+x*s,panY+y*s,panX+(x+image.getWidth())*s,panY+(y+image.getHeight())*s),paint);
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setColorFilter(null);paint.setShader(null);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);paint.setFilterBitmap(false);
        if(!detected&&waitingArt.hasArtwork()){waitingArt.draw(canvas,this);return;}
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        canvas.save();float s=scale();
        if(!current.state.world)canvas.clipRect(panX+current.bounds.left*s,panY+current.bounds.top*s,panX+current.bounds.right*s,panY+current.bounds.bottom*s);
        current.map.draw(canvas,panX,panY,s,getWidth(),getHeight());
        boolean pulsing=false;float wave=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        for(FinalFantasyIIIAtlas.Chest chest:current.map.chests)if(showPickups&&!chest.collected&&chest.pulse()&&current.bounds.contains(chest.x,chest.y)){
            paint.setColor(Color.rgb(255,210,70));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setAlpha((int)(90+100*wave));
            canvas.drawCircle(panX+chest.x*s,panY+chest.y*s,Math.max(dp(7+2*wave),9*s),paint);pulsing=true;
        }
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        for(FinalFantasyIIIActorGraphics.Drawing drawing:current.drawings){
            if(!current.state.world){bitmap(canvas,drawing.image,drawing.x,drawing.y);continue;}
            float width=current.map.width*s,height=current.map.height*s;
            int left=(int)Math.ceil((-panX-(drawing.x+drawing.image.getWidth())*s)/width),right=(int)Math.floor((getWidth()-panX-drawing.x*s)/width);
            int top=(int)Math.ceil((-panY-(drawing.y+drawing.image.getHeight())*s)/height),bottom=(int)Math.floor((getHeight()-panY-drawing.y*s)/height);
            for(int row=top;row<=bottom;row++)for(int col=left;col<=right;col++)bitmap(canvas,drawing.image,drawing.x+col*current.map.width,drawing.y+row*current.map.height);
        }
        canvas.restore();if(pulsing&&isShown())postInvalidateOnAnimation();
    }
    void select(float x,float y,boolean details){
        if(!detected||current==null||!showPickups)return;
        float radius=Math.max(dp(20),10*scale()),nearest=radius*radius;FinalFantasyIIIAtlas.Chest selected=null;
        for(FinalFantasyIIIAtlas.Chest chest:current.map.chests){
            if(!current.bounds.contains(chest.x,chest.y))continue;float dx=x-panX-chest.x*scale(),dy=y-panY-chest.y*scale(),distance=dx*dx+dy*dy;
            if(distance<=nearest){nearest=distance;selected=chest;}
        }
        selectedTreasure=selected==null?"":selected.label+(selected.collected?" (collected)":"");
        if(details&&selected!=null){
            dismiss();dialogId=selected.id;dialogCollected=selected.collected;
            AlertDialog popup=new AlertDialog.Builder(getContext()).setTitle(selected.label).setMessage(selected.collected?"Collected":"Not collected").setPositiveButton("Close",null).create();dialog=popup;
            popup.setOnDismissListener(ignored->{if(dialog==popup){dialog=null;dialogId=-1;}});PopupTheme.show(popup);
        }
        invalidate();
    }
    void refreshDialog(){
        if(dialog==null||current==null)return;
        for(FinalFantasyIIIAtlas.Chest chest:current.map.chests)if(chest.id==dialogId){
            if(chest.collected!=dialogCollected){dialogCollected=chest.collected;dialog.setMessage(chest.collected?"Collected":"Not collected");selectedTreasure=chest.label+(chest.collected?" (collected)":"");}return;
        }
        dismiss();
    }
    void dismiss(){AlertDialog old=dialog;dialog=null;dialogId=-1;if(old!=null)old.dismiss();}
    public static void configureReadiness(View tracker,TextView message){
        if(tracker instanceof FinalFantasyIIITrackingView){FinalFantasyIIITrackingView view=(FinalFantasyIIITrackingView)tracker;view.waitingArt.configureReadiness(view,message);view.refreshReadiness();}
    }
    void refreshReadiness(){waitingArt.updateReadiness("Map package unavailable".equals(message)?"Download Final Fantasy III maps to start tracking.":"");}
    float dp(float value){return value*getResources().getDisplayMetrics().density;}
    @Override public boolean onTouchEvent(MotionEvent event){if(!detected)return true;pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    void refreshSettings(){showPickups=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).getBoolean("show_pickup_items",true);}
    @Override public void onCompanionSettingsChanged(){refreshSettings();if(!showPickups){dismiss();selectedTreasure="";}invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        String treasures=selectedTreasure;
        if(current!=null&&treasures.isEmpty()){int remaining=0,total=0;for(FinalFantasyIIIAtlas.Chest chest:current.map.chests)if(current.bounds.contains(chest.x,chest.y)){total++;if(!chest.collected)remaining++;}if(total>0)treasures="Treasures "+remaining+" / "+total+" remaining";}
        return new HudTelemetry(message,current==null?"Final Fantasy III":current.map.name,treasures,new boolean[0],Collections.emptyList());
    }
    @Override protected void onDetachedFromWindow(){dismiss();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    static final class Update{
        final FinalFantasyIIIState.Snapshot state;final FinalFantasyIIIAtlas.MapImage map;final List<FinalFantasyIIIActorGraphics.Drawing> drawings;final RectF bounds;
        Update(FinalFantasyIIIState.Snapshot state,FinalFantasyIIIAtlas.MapImage map,List<FinalFantasyIIIActorGraphics.Drawing> drawings){this.state=state;this.map=map;this.drawings=drawings;bounds=map.bounds(state.x,state.y);}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        Object client;FinalFantasyIIIState reader;FinalFantasyIIIAtlas atlas;FinalFantasyIIIActorGraphics graphics;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
