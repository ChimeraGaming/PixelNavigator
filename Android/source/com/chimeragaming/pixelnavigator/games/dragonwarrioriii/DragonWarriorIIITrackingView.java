package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import android.widget.TextView;
import com.chimeragaming.pixelnavigator.ui.GameWaitingArt;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import com.chimeragaming.pixelnavigator.ui.PopupTheme;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Original Dragon Warrior III maps, native actors and persistent treasure state. */
public final class DragonWarriorIIITrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final GameWaitingArt waitingArt;
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    boolean detected,embedded,following=true,overview=true,showPickups=true;
    float zoom=1,panX,panY;
    String message="Waiting for Dragon Warrior III",selectedTreasure="";
    AlertDialog dialog;int dialogId=-1,dialogType=-1;boolean dialogCollected;
    public DragonWarriorIIITrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);
        waitingArt=new GameWaitingArt(context,"shared/dragon_warrior_iii/waiting.png",Color.BLACK,Color.WHITE);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale(),minimum=current!=null&&current.state.world?.5f:.03f;zoom=Math.max(minimum,Math.min(24,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent event){if(current!=null){zoom=1;following=true;overview=false;center();invalidate();}return true;}
            @Override public boolean onSingleTapUp(MotionEvent event){select(event.getX(),event.getY(),false);return true;}
            @Override public void onLongPress(MotionEvent event){select(event.getX(),event.getY(),true);}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();refreshSettings();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.atlas=new DragonWarriorIIIAtlas(getContext());
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.reader=new DragonWarriorIIIState(session.client,session.atlas.header);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception missing){session.close();post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        DragonWarriorIIIState.Snapshot state=session.reader.readNative();
        if(state==null){String status=session.reader.status;if(session.reader.trackingResetSuggested||"Different game".equals(status)||"Connection interrupted".equals(status))session.atlas.resetTracking();post(()->{
            if(active!=session)return;message=status;

            if("Different game".equals(status)){dismiss();current=null;detected=false;selectedTreasure="";}
            refreshReadiness();invalidate();});return;}
        session.atlas.observe(state);
        if((!state.field&&!state.scene)||state.transitioning){post(()->{
            if(active!=session)return;message=state.battle?"Battle":state.title?"Waiting for gameplay":"Entering area";
            if(state.title||state.transitioning){dismiss();selectedTreasure="";}
            refreshReadiness();invalidate();});return;}
        try{
            DragonWarriorIIIAtlas.MapImage map=session.atlas.map(state);
            if(map==null){post(()->{if(active==session){message="Entering area";dismiss();selectedTreasure="";refreshReadiness();invalidate();}});return;}
            session.pending=new Update(state,map,DragonWarriorIIICompositor.compose(session.atlas,map,state));
            if(session.posted.compareAndSet(false,true))post(()->{session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);});
        }catch(Exception unavailable){post(()->{if(active==session){message="Map package unavailable";dismiss();selectedTreasure="";refreshReadiness();invalidate();}});}
    }
    void apply(Update next){
        boolean changed=current==null||!current.map.key.equals(next.map.key)||current.state.mapGroup!=next.state.mapGroup||current.state.mapVariant!=next.state.mapVariant;
        boolean boundsChanged=current!=null&&!current.bounds.equals(next.bounds);
        current=next;detected=true;message="Live";refreshReadiness();
        if(changed){dismiss();selectedTreasure="";zoom=1;following=true;overview=!next.state.world&&next.bounds.width()<=720&&next.bounds.height()<=480;}
        else if(boundsChanged){dismiss();selectedTreasure="";}
        if(following)center();refreshDialog();invalidate();
    }
    float scale(){if(current==null)return 1;return Math.min(getWidth()/Math.max(16f,overview?current.bounds.width():720f),getHeight()/Math.max(16f,overview?current.bounds.height():480f))*zoom;}
    void center(){
        if(current==null)return;float s=scale();
        if(overview){panX=(getWidth()-current.bounds.width()*s)/2-current.bounds.left*s;panY=(getHeight()-current.bounds.height()*s)/2-current.bounds.top*s;}
        else{
            float x=current.state.x,y=current.state.y;
            if(current.state.scene){x=current.state.scenePlayerKnown?x-current.state.cameraX:80;y=current.state.scenePlayerKnown?y-current.state.cameraY:72;}
            panX=getWidth()/2f-x*s;panY=getHeight()/2f-y*s;
        }
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    void bitmap(Canvas canvas,Bitmap image,float x,float y){float s=scale();canvas.drawBitmap(image,null,new RectF(panX+x*s,panY+y*s,panX+(x+image.getWidth())*s,panY+(y+image.getHeight())*s),paint);}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setColorFilter(null);paint.setShader(null);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);paint.setFilterBitmap(false);
        if(!detected&&waitingArt.hasArtwork()){waitingArt.draw(canvas,this);return;}
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        canvas.save();
        if(!current.state.world)canvas.clipRect(panX+current.bounds.left*scale(),panY+current.bounds.top*scale(),panX+current.bounds.right*scale(),panY+current.bounds.bottom*scale());
        if(current.state.world)current.map.drawWorld(canvas,panX,panY,scale(),getWidth(),getHeight());
        else bitmap(canvas,current.map.image,0,0);
        boolean pulsing=false;float wave=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        for(DragonWarriorIIIAtlas.Chest chest:current.map.chests)if(showPickups&&!chest.collected&&current.bounds.contains(chest.x,chest.y)){
            paint.setColor(Color.rgb(255,210,70));
            if(chest.pulse()){paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setAlpha((int)(90+100*wave));canvas.drawCircle(panX+chest.x*scale(),panY+chest.y*scale(),Math.max(dp(7+2*wave),9*scale()),paint);pulsing=true;}
            else{paint.setStyle(Paint.Style.FILL);paint.setAlpha(230);canvas.drawCircle(panX+chest.x*scale(),panY+chest.y*scale(),dp(3),paint);}
        }
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        for(DragonWarriorIIICompositor.Drawing drawing:current.drawings){
            if(!current.state.world){bitmap(canvas,drawing.image,drawing.x,drawing.y);continue;}
            float s=scale(),width=current.map.width*s,height=current.map.height*s;
            int left=(int)Math.ceil((-panX-(drawing.x+drawing.image.getWidth())*s)/width),right=(int)Math.floor((getWidth()-panX-drawing.x*s)/width);
            int top=(int)Math.ceil((-panY-(drawing.y+drawing.image.getHeight())*s)/height),bottom=(int)Math.floor((getHeight()-panY-drawing.y*s)/height);
            for(int row=top;row<=bottom;row++)for(int col=left;col<=right;col++)bitmap(canvas,drawing.image,drawing.x+col*current.map.width,drawing.y+row*current.map.height);
        }
        canvas.restore();
        if(pulsing&&isShown())postInvalidateOnAnimation();
    }
    void select(float x,float y,boolean details){
        if(!detected||current==null||!showPickups)return;float radius=Math.max(dp(20),10*scale()),nearest=radius*radius;DragonWarriorIIIAtlas.Chest selected=null;
        for(DragonWarriorIIIAtlas.Chest chest:current.map.chests){if(!current.bounds.contains(chest.x,chest.y))continue;float dx=x-panX-chest.x*scale(),dy=y-panY-chest.y*scale(),distance=dx*dx+dy*dy;if(distance<=nearest){nearest=distance;selected=chest;}}
        selectedTreasure=selected==null?"":selected.label+(selected.collected?" (collected)":"");
        if(details&&selected!=null){
            dismiss();dialogId=selected.id;dialogType=selected.type;dialogCollected=selected.collected;
            AlertDialog popup=new AlertDialog.Builder(getContext()).setTitle(selected.label).setMessage(selected.collected?"Collected":"Not collected").setPositiveButton("Close",null).create();dialog=popup;
            popup.setOnDismissListener(ignored->{if(dialog==popup){dialog=null;dialogId=dialogType=-1;}});PopupTheme.show(popup);
        }
        invalidate();
    }
    void refreshDialog(){
        if(dialog==null||current==null)return;
        for(DragonWarriorIIIAtlas.Chest chest:current.map.chests)if(chest.id==dialogId&&chest.type==dialogType){if(chest.collected!=dialogCollected){dialogCollected=chest.collected;dialog.setMessage(chest.collected?"Collected":"Not collected");selectedTreasure=chest.label+(chest.collected?" (collected)":"");}return;}
        dismiss();
    }
    void dismiss(){AlertDialog old=dialog;dialog=null;dialogId=dialogType=-1;if(old!=null)old.dismiss();}
    public static void configureReadiness(View tracker,TextView message){if(tracker instanceof DragonWarriorIIITrackingView){DragonWarriorIIITrackingView view=(DragonWarriorIIITrackingView)tracker;view.waitingArt.configureReadiness(view,message);view.refreshReadiness();}}
    void refreshReadiness(){waitingArt.updateReadiness("Different game".equals(message)?"Select Dragon Warrior III (USA) for this tracker.":"");}
    float dp(float value){return value*getResources().getDisplayMetrics().density;}
    @Override public boolean onTouchEvent(MotionEvent event){if(!detected)return true;pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    void refreshSettings(){showPickups=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).getBoolean("show_pickup_items",true);}
    @Override public void onCompanionSettingsChanged(){refreshSettings();if(!showPickups){dismiss();selectedTreasure="";}invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        String treasures=selectedTreasure;
        if(current!=null&&treasures.isEmpty()){int remaining=0,total=0;for(DragonWarriorIIIAtlas.Chest chest:current.map.chests)if(current.bounds.contains(chest.x,chest.y)){total++;if(!chest.collected)remaining++;}if(total>0)treasures="Treasures "+remaining+" / "+total+" remaining";}
        return new HudTelemetry(message,current==null?"Dragon Warrior III":current.map.name,treasures,new boolean[0],Collections.emptyList());
    }
    @Override protected void onDetachedFromWindow(){dismiss();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    static final class Update{
        final DragonWarriorIIIState.Snapshot state;final DragonWarriorIIIAtlas.MapImage map;final List<DragonWarriorIIICompositor.Drawing> drawings;final RectF bounds;
        Update(DragonWarriorIIIState.Snapshot state,DragonWarriorIIIAtlas.MapImage map,List<DragonWarriorIIICompositor.Drawing> drawings){this.state=state;this.map=map;this.drawings=drawings;this.bounds=map.bounds(state.x,state.y);}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        Object client;DragonWarriorIIIState reader;DragonWarriorIIIAtlas atlas;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
