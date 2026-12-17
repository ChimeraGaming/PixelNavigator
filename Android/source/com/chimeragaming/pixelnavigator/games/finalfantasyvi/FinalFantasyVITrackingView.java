package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import android.widget.TextView;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import com.chimeragaming.pixelnavigator.ui.PopupTheme;
import com.chimeragaming.pixelnavigator.ui.FinalFantasyWaitingArt;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Native FFVI Advance atlas with live actors and original treasure switches. */
public final class FinalFantasyVITrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint(),worldPaint=new Paint();
    final Matrix worldMatrix=new Matrix();
    Bitmap worldBitmap;BitmapShader worldShader;
    final FinalFantasyWaitingArt waitingArt;
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    boolean detected,embedded,following=true,overview=true,showPickups=true;
    float zoom=1,panX,panY;
    String message="Waiting for Final Fantasy VI",selectedTreasure="";
    AlertDialog dialog;
    TextView readinessMessage;String readinessOriginal;
    int dialogChest=-1;
    boolean dialogCollected;
    public FinalFantasyVITrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);waitingArt=new FinalFantasyWaitingArt(context,"shared/final_fantasy_vi_advance/waiting.png");
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();zoom=Math.max(.02f,Math.min(24,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;
                panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){
                if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event){
                if(current!=null){zoom=1;following=true;overview=false;center();invalidate();}return true;
            }
            @Override public boolean onSingleTapUp(MotionEvent event){select(event.getX(),event.getY(),false);return true;}
            @Override public void onLongPress(MotionEvent event){select(event.getX(),event.getY(),true);}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();refreshSettings();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.atlas=new FinalFantasyVIAtlas(getContext());
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.reader=new FinalFantasyVIState(session.client);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception missing){session.close();post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        FinalFantasyVIState.Snapshot state=session.reader.readNative();
        if(state==null){String status=session.reader.status;post(()->{
            if(active!=session)return;message=status;
            if("Connection interrupted".equals(status))detected=false;
            if("Different game".equals(status)||"Different ROM version".equals(status)){dismiss();current=null;detected=false;selectedTreasure="";}
            refreshReadiness();invalidate();});return;}
        if(!"BZ6P".equals(state.romCode)){post(()->{
            if(active!=session)return;dismiss();current=null;detected=false;selectedTreasure="";message="Different ROM version";refreshReadiness();invalidate();
        });return;}
        if(!state.field||state.transitioning){post(()->{
            if(active!=session)return;message=state.transitioning?"Entering area":state.statusString;
            if(state.title){dismiss();current=null;detected=false;selectedTreasure="";}
            refreshReadiness();invalidate();});return;}
        try{
            FinalFantasyVIAtlas.MapImage map=session.atlas.map(state);
            if(map==null){post(()->{if(active==session){message="Entering area";invalidate();}});return;}
            List<ActorFrame> frames=new ArrayList<>();
            if(!state.world||state.player!=null)for(FinalFantasyVIState.Actor actor:session.atlas.actors(state)){
                if(actor.hidden)continue;
                FinalFantasyVIAtlas.Frame frame=session.atlas.actor(state,actor);if(frame==null)continue;
                int x=(int)Math.floor(actor.worldX)+actor.drawOffsetX,y=(int)Math.floor(actor.worldY)+actor.drawOffsetY;
                frames.add(new ActorFrame(x,y,frame,actor.drawBucket,actor.index));
            }
            List<Drawing> drawings=FinalFantasyVICompositor.compose(map,state,frames);
            session.pending=new Update(state,map,drawings);
            if(session.posted.compareAndSet(false,true))post(()->{
                session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);
            });
        }catch(Exception missing){post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
    }
    void apply(Update next){
        boolean changed=current==null||current.map.id!=next.map.id;
        current=next;detected=true;message="Live";refreshReadiness();
        if(changed){dismiss();selectedTreasure="";zoom=1;following=true;overview=next.map.width<=720&&next.map.height<=480;}
        if(following)center();refreshDialog();invalidate();
    }
    float scale(){
        if(current==null)return 1;
        float width=overview?current.map.width:720f,height=overview?current.map.height:480f;
        return Math.min(getWidth()/Math.max(16,width),getHeight()/Math.max(16,height))*zoom;
    }
    void center(){
        if(current==null)return;float s=scale();FinalFantasyVIState.Actor player=current.state.player;
        if(overview){panX=(getWidth()-current.map.width*s)/2;panY=(getHeight()-current.map.height*s)/2;}
        else{float x=current.state.worldCoordinatesKnown?current.state.worldX:player==null?current.state.cameraX+120:player.worldX,y=current.state.worldCoordinatesKnown?current.state.worldY:player==null?current.state.cameraY+80:player.worldY;panX=getWidth()/2f-x*s;panY=getHeight()/2f-y*s;}
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    void bitmap(Canvas canvas,Bitmap image,float x,float y){float s=scale();canvas.drawBitmap(image,null,new RectF(panX+x*s,panY+y*s,panX+(x+image.getWidth())*s,panY+(y+image.getHeight())*s),paint);}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setColorFilter(null);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);paint.setFilterBitmap(false);
        if(!detected&&waitingArt.hasArtwork()){waitingArt.draw(canvas,this);return;}
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        if(current.state.world){
            if(worldBitmap!=current.map.image){worldBitmap=current.map.image;worldShader=new BitmapShader(worldBitmap,Shader.TileMode.REPEAT,Shader.TileMode.REPEAT);worldPaint.setShader(worldShader);worldPaint.setFilterBitmap(false);}
            worldMatrix.setScale(scale(),scale());worldMatrix.postTranslate(panX,panY);worldShader.setLocalMatrix(worldMatrix);canvas.drawRect(0,0,getWidth(),getHeight(),worldPaint);
        }else{worldBitmap=null;worldShader=null;worldPaint.setShader(null);bitmap(canvas,current.map.image,0,0);}
        boolean pulsing=false;float wave=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setColor(Color.rgb(255,210,70));paint.setAlpha((int)(90+100*wave));
        for(FinalFantasyVIAtlas.Chest chest:current.map.chests)if(showPickups&&!chest.collected){
            canvas.drawCircle(panX+chest.x*scale(),panY+chest.y*scale(),Math.max(dp(7+2*wave),9*scale()),paint);pulsing=true;
        }
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        for(Drawing actor:current.actors){
            if(!current.state.world){bitmap(canvas,actor.image,actor.x,actor.y);continue;}
            float s=scale(),width=current.map.width*s,height=current.map.height*s;
            int left=(int)Math.ceil((-panX-(actor.x+actor.image.getWidth())*s)/width),right=(int)Math.floor((getWidth()-panX-actor.x*s)/width);
            int top=(int)Math.ceil((-panY-(actor.y+actor.image.getHeight())*s)/height),bottom=(int)Math.floor((getHeight()-panY-actor.y*s)/height);
            for(int row=top;row<=bottom;row++)for(int col=left;col<=right;col++)bitmap(canvas,actor.image,actor.x+col*current.map.width,actor.y+row*current.map.height);
        }
        if(current.state.world&&current.state.worldCoordinatesKnown&&current.actors.isEmpty()&&(current.state.nativeMode!=2||current.state.partyVisible)){
            float width=current.map.width*scale(),height=current.map.height*scale(),x=panX+current.state.worldX*scale(),y=panY+current.state.worldY*scale();
            int left=(int)Math.floor(-x/width),right=(int)Math.floor((getWidth()-x)/width),top=(int)Math.floor(-y/height),bottom=(int)Math.floor((getHeight()-y)/height);
            for(int row=top;row<=bottom;row++)for(int col=left;col<=right;col++){
                float px=x+col*width,py=y+row*height;paint.setColor(Color.WHITE);canvas.drawCircle(px,py,dp(7),paint);paint.setColor(Color.rgb(35,142,238));canvas.drawCircle(px,py,dp(4),paint);
            }
        }
        if(pulsing&&isShown())postInvalidateOnAnimation();
    }
    void select(float x,float y,boolean details){
        if(!detected||current==null||!showPickups)return;float radius=Math.max(dp(20),10*scale()),nearest=radius*radius;FinalFantasyVIAtlas.Chest selected=null;
        for(FinalFantasyVIAtlas.Chest chest:current.map.chests){float dx=x-panX-chest.x*scale(),dy=y-panY-chest.y*scale();float distance=dx*dx+dy*dy;
            if(distance<=nearest){nearest=distance;selected=chest;}}
        selectedTreasure=selected==null?"":selected.label+(selected.collected?" (collected)":"");
        if(details&&selected!=null){
            dismiss();dialogChest=selected.id;dialogCollected=selected.collected;
            AlertDialog popup=new AlertDialog.Builder(getContext()).setTitle(selected.label).setMessage(selected.collected?"Collected":"Not collected").setPositiveButton("Close",null).create();dialog=popup;
            popup.setOnDismissListener(ignored->{if(dialog==popup){dialog=null;dialogChest=-1;}});PopupTheme.show(popup);
        }
        invalidate();
    }
    void refreshDialog(){
        if(dialog==null||current==null)return;
        for(FinalFantasyVIAtlas.Chest chest:current.map.chests)if(chest.id==dialogChest){
            if(chest.collected!=dialogCollected){dialogCollected=chest.collected;dialog.setMessage(chest.collected?"Collected":"Not collected");selectedTreasure=chest.label+(chest.collected?" (collected)":"");}return;
        }
        dismiss();
    }
    void dismiss(){AlertDialog old=dialog;dialog=null;dialogChest=-1;if(old!=null)old.dismiss();}
    public static void configureReadiness(View tracker,TextView message){
        if(!(tracker instanceof FinalFantasyVITrackingView))return;
        FinalFantasyVITrackingView view=(FinalFantasyVITrackingView)tracker;
        view.readinessMessage=message;view.readinessOriginal=message.getText().toString();view.waitingArt.configureReadiness(view,message);view.refreshReadiness();
    }
    void refreshReadiness(){
        if(readinessMessage==null)return;
        if(waitingArt.hasArtwork()){waitingArt.updateReadiness("Different ROM version".equals(message)?"Select Final Fantasy VI Advance (Europe) for this tracker.":"");return;}
        String text=readinessOriginal;
        if("Different ROM version".equals(message)){
            String warning=readinessOriginal.contains("AYN Dashboard")?readinessOriginal.split("\n\n",2)[0]+"\n\n":"";
            text=warning+"Select Final Fantasy VI Advance (Europe) for this tracker.";
        }
        if(!readinessMessage.getText().toString().equals(text))readinessMessage.setText(text);
    }
    float dp(float value){return value*getResources().getDisplayMetrics().density;}
    @Override public boolean onTouchEvent(MotionEvent event){if(!detected)return true;pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    void refreshSettings(){showPickups=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).getBoolean("show_pickup_items",true);}
    @Override public void onCompanionSettingsChanged(){refreshSettings();if(!showPickups){dismiss();selectedTreasure="";}invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        String treasures=selectedTreasure;
        if(current!=null&&treasures.isEmpty()&&!current.map.chests.isEmpty()){
            int remaining=0;for(FinalFantasyVIAtlas.Chest chest:current.map.chests)if(!chest.collected)remaining++;
            treasures="Treasures "+remaining+" / "+current.map.chests.size()+" remaining";
        }
        return new HudTelemetry(message,current==null?"Final Fantasy VI":current.map.name,treasures,new boolean[0],Collections.emptyList());
    }
    @Override protected void onDetachedFromWindow(){dismiss();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    static final class ActorFrame{
        final int x,y,bucket,index;final FinalFantasyVIAtlas.Frame frame;final Rect bounds;
        ActorFrame(int x,int y,FinalFantasyVIAtlas.Frame frame,int bucket,int index){this.x=x;this.y=y;this.frame=frame;this.bucket=bucket;this.index=index;bounds=new Rect(x+frame.x,y+frame.y,x+frame.x+frame.image.getWidth(),y+frame.y+frame.image.getHeight());}
    }
    static final class Drawing{
        final int x,y,priority;final Bitmap image;
        Drawing(int x,int y,Bitmap image,int priority){this.x=x;this.y=y;this.image=image;this.priority=priority;}
    }
    static final class Update{
        final FinalFantasyVIState.Snapshot state;final FinalFantasyVIAtlas.MapImage map;final List<Drawing> actors;
        Update(FinalFantasyVIState.Snapshot state,FinalFantasyVIAtlas.MapImage map,List<Drawing> actors){this.state=state;this.map=map;this.actors=actors;}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        Object client;FinalFantasyVIState reader;FinalFantasyVIAtlas atlas;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
