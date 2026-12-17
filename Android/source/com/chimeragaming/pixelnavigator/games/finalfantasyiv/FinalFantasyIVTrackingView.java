package com.chimeragaming.pixelnavigator.games.finalfantasyiv;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import com.chimeragaming.pixelnavigator.ui.PopupTheme;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Native FFIV Advance atlas with live actors and original treasure switches. */
public final class FinalFantasyIVTrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final FinalFantasyIVWaitingArt waitingArt;
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    boolean detected,embedded,following=true,overview=true,showPickups=true;
    float zoom=1,panX,panY;
    String message="Waiting for Final Fantasy IV",selectedTreasure="";
    AlertDialog dialog;
    int dialogChest=-1;
    boolean dialogCollected;
    public FinalFantasyIVTrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);waitingArt=new FinalFantasyIVWaitingArt(context);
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
                if(current!=null){zoom=1;following=true;overview=!current.state.world||current.state.player==null;center();invalidate();}return true;
            }
            @Override public boolean onSingleTapUp(MotionEvent event){select(event.getX(),event.getY(),false);return true;}
            @Override public void onLongPress(MotionEvent event){select(event.getX(),event.getY(),true);}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();refreshSettings();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.atlas=new FinalFantasyIVAtlas(getContext());
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.reader=new FinalFantasyIVState(session.client);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception missing){session.close();post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        FinalFantasyIVState.Snapshot state=session.reader.readNative();
        if(state==null){String status=session.reader.status;post(()->{
            if(active!=session)return;message=status;
            if("Connection interrupted".equals(status))detected=false;
            if("Different game".equals(status)){dismiss();current=null;detected=false;selectedTreasure="";}
            invalidate();});return;}
        if(!state.field||state.transitioning){post(()->{
            if(active!=session)return;message=state.transitioning?"Entering area":state.statusString;
            if(state.title){dismiss();current=null;detected=false;selectedTreasure="";}
            invalidate();});return;}
        try{
            FinalFantasyIVAtlas.MapImage map=session.atlas.map(state);
            if(map==null){post(()->{if(active==session){message="Entering area";invalidate();}});return;}
            List<ActorFrame> frames=new ArrayList<>();
            if(!state.world||state.player!=null)for(FinalFantasyIVState.Actor actor:state.actors){
                if(actor.hidden)continue;
                FinalFantasyIVAtlas.Frame frame=session.atlas.actor(state,actor);if(frame==null)continue;
                int x=(int)Math.floor(actor.worldX)+actor.drawOffsetX,y=(int)Math.floor(actor.worldY)+actor.drawOffsetY;
                frames.add(new ActorFrame(x,y,frame,actor.drawBucket,actor.index));
            }
            List<Drawing> drawings=composeActors(frames,state.world);
            session.pending=new Update(state,map,drawings);
            if(session.posted.compareAndSet(false,true))post(()->{
                session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);
            });
        }catch(Exception missing){post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
    }
    void apply(Update next){
        boolean changed=current==null||current.map.id!=next.map.id;
        current=next;detected=true;message="Live";
        if(changed){dismiss();selectedTreasure="";zoom=1;following=true;overview=!next.state.world||next.state.player==null;}
        if(following)center();refreshDialog();invalidate();
    }
    float scale(){
        if(current==null)return 1;
        float width=overview?current.map.width:720f,height=overview?current.map.height:480f;
        return Math.min(getWidth()/Math.max(16,width),getHeight()/Math.max(16,height))*zoom;
    }
    void center(){
        if(current==null)return;float s=scale();FinalFantasyIVState.Actor player=current.state.player;
        if(overview||player==null){panX=(getWidth()-current.map.width*s)/2;panY=(getHeight()-current.map.height*s)/2;}
        else{panX=getWidth()/2f-player.worldX*s;panY=getHeight()/2f-player.worldY*s;}
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    void bitmap(Canvas canvas,Bitmap image,float x,float y){float s=scale();canvas.drawBitmap(image,null,new RectF(panX+x*s,panY+y*s,panX+(x+image.getWidth())*s,panY+(y+image.getHeight())*s),paint);}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setColorFilter(null);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);paint.setFilterBitmap(false);
        if(!detected&&waitingArt.artwork!=null){waitingArt.draw(canvas,this);return;}
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        bitmap(canvas,current.map.terrain,0,0);
        boolean pulsing=false;float wave=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setColor(Color.rgb(255,210,70));paint.setAlpha((int)(90+100*wave));
        for(FinalFantasyIVAtlas.Chest chest:current.map.chests)if(showPickups&&!chest.collected){
            canvas.drawCircle(panX+chest.x*scale(),panY+chest.y*scale(),Math.max(dp(7+2*wave),9*scale()),paint);pulsing=true;
        }
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        for(Drawing actor:current.actors)if(actor.priority>2)bitmap(canvas,actor.image,actor.x,actor.y);
        if(current.map.foreground!=null)bitmap(canvas,current.map.foreground,0,0);
        for(Drawing actor:current.actors)if(actor.priority<=2)bitmap(canvas,actor.image,actor.x,actor.y);
        if(pulsing&&isShown())postInvalidateOnAnimation();
    }
    void select(float x,float y,boolean details){
        if(!detected||current==null||!showPickups)return;float radius=Math.max(dp(20),10*scale()),nearest=radius*radius;FinalFantasyIVAtlas.Chest selected=null;
        for(FinalFantasyIVAtlas.Chest chest:current.map.chests){float dx=x-panX-chest.x*scale(),dy=y-panY-chest.y*scale();float distance=dx*dx+dy*dy;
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
        for(FinalFantasyIVAtlas.Chest chest:current.map.chests)if(chest.id==dialogChest){
            if(chest.collected!=dialogCollected){dialogCollected=chest.collected;dialog.setMessage(chest.collected?"Collected":"Not collected");selectedTreasure=chest.label+(chest.collected?" (collected)":"");}return;
        }
        dismiss();
    }
    void dismiss(){AlertDialog old=dialog;dialog=null;dialogChest=-1;if(old!=null)old.dismiss();}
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
            int remaining=0;for(FinalFantasyIVAtlas.Chest chest:current.map.chests)if(!chest.collected)remaining++;
            treasures="Treasures "+remaining+" / "+current.map.chests.size()+" remaining";
        }
        return new HudTelemetry(message,current==null?"Final Fantasy IV":current.map.name,treasures,new boolean[0],Collections.emptyList());
    }
    @Override protected void onDetachedFromWindow(){dismiss();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    // Resolve native OBJ occlusion before splitting pixels around the foreground layer.
    // The first OAM object wins even when a later object's BG priority is higher.
    static List<Drawing> composeActors(List<ActorFrame> frames,boolean world){
        Collections.sort(frames,(a,b)->{int bucket=Integer.compare(a.bucket,b.bucket);return bucket!=0?bucket:Integer.compare(b.index,a.index);});
        List<Drawing> result=new ArrayList<>();
        if(world){for(ActorFrame frame:frames)result.add(new Drawing(frame.x+frame.frame.x,frame.y+frame.frame.y,frame.frame.image,2));return result;}
        boolean[] used=new boolean[frames.size()];
        for(int first=0;first<frames.size();first++){
            if(used[first])continue;
            List<Integer> component=new ArrayList<>();component.add(first);used[first]=true;
            for(int cursor=0;cursor<component.size();cursor++){
                ActorFrame member=frames.get(component.get(cursor));
                for(int other=0;other<frames.size();other++)if(!used[other]&&Rect.intersects(member.bounds,frames.get(other).bounds)){used[other]=true;component.add(other);}
            }
            Collections.sort(component);
            boolean low=false,high=false;Rect bounds=new Rect(frames.get(first).bounds);
            for(int member:component){ActorFrame actor=frames.get(member);bounds.union(actor.bounds);for(FinalFantasyIVAtlas.Part part:actor.frame.parts){if(part.priority>2)low=true;else high=true;}}
            if(component.size()==1||!low||!high){
                for(int member:component){ActorFrame actor=frames.get(member);for(FinalFantasyIVAtlas.Part part:actor.frame.parts)result.add(new Drawing(actor.x+part.x,actor.y+part.y,part.image,part.priority));}
                continue;
            }
            Bitmap behind=Bitmap.createBitmap(bounds.width(),bounds.height(),Bitmap.Config.ARGB_8888),above=Bitmap.createBitmap(bounds.width(),bounds.height(),Bitmap.Config.ARGB_8888);
            Canvas back=new Canvas(behind),front=new Canvas(above);Paint erase=new Paint();erase.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
            for(int member:component){
                ActorFrame actor=frames.get(member);int x=actor.x-bounds.left,y=actor.y-bounds.top;
                back.drawBitmap(actor.frame.image,x+actor.frame.x,y+actor.frame.y,erase);front.drawBitmap(actor.frame.image,x+actor.frame.x,y+actor.frame.y,erase);
                for(FinalFantasyIVAtlas.Part part:actor.frame.parts)(part.priority>2?back:front).drawBitmap(part.image,x+part.x,y+part.y,null);
            }
            result.add(new Drawing(bounds.left,bounds.top,behind,3));result.add(new Drawing(bounds.left,bounds.top,above,2));
        }
        return result;
    }
    static final class ActorFrame{
        final int x,y,bucket,index;final FinalFantasyIVAtlas.Frame frame;final Rect bounds;
        ActorFrame(int x,int y,FinalFantasyIVAtlas.Frame frame,int bucket,int index){this.x=x;this.y=y;this.frame=frame;this.bucket=bucket;this.index=index;bounds=new Rect(x+frame.x,y+frame.y,x+frame.x+frame.image.getWidth(),y+frame.y+frame.image.getHeight());}
    }
    static final class Drawing{
        final int x,y,priority;final Bitmap image;
        Drawing(int x,int y,Bitmap image,int priority){this.x=x;this.y=y;this.image=image;this.priority=priority;}
    }
    static final class Update{
        final FinalFantasyIVState.Snapshot state;final FinalFantasyIVAtlas.MapImage map;final List<Drawing> actors;
        Update(FinalFantasyIVState.Snapshot state,FinalFantasyIVAtlas.MapImage map,List<Drawing> actors){this.state=state;this.map=map;this.actors=actors;}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        Object client;FinalFantasyIVState reader;FinalFantasyIVAtlas atlas;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
