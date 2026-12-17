package com.chimeragaming.pixelnavigator.games.dawnofsouls;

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
import com.chimeragaming.pixelnavigator.ui.FinalFantasyWaitingArt;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/** Dawn of Souls field atlas, using native world positions for terrain and actors. */
public final class DawnOfSoulsTrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final FinalFantasyWaitingArt waitingArt;
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    DawnOfSoulsTitleState.Selection title;
    DawnOfSoulsTitleArt titleArt;
    float zoom=1,panX,panY,referenceWidth,referenceHeight;
    boolean embedded,detected,following=true,overview=true;
    String message="Waiting for Final Fantasy I";
    String selectedItem="";
    int selectedItemId=-1;
    AlertDialog itemDialog;
    int dialogItemId=-1;
    String dialogLabel;
    boolean dialogCollected;

    public DawnOfSoulsTrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);waitingArt=new FinalFantasyWaitingArt(context,"shared/final_fantasy_i_ii_dawn_of_souls_mob22/waiting.png");
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();zoom=Math.max(.02f,Math.min(24,zoom*detector.getScaleFactor()));float ratio=scale()/old;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;
                panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                following=false;overview=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){
                if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;overview=false;invalidate();}return true;
            }
            @Override public boolean onSingleTapUp(MotionEvent event){selectItemAt(event.getX(),event.getY());return true;}
            @Override public void onLongPress(MotionEvent event){
                MarkedItem item=selectItemAt(event.getX(),event.getY());if(item!=null)showItemContents(item);
            }
            @Override public boolean onDoubleTap(MotionEvent event){fit();invalidate();return true;}
        });
    }
    MarkedItem selectItemAt(float touchX,float touchY){
        if(current==null)return null;
        float radius=Math.max(dp(18),10*scale()),nearest=radius*radius;MarkedItem selected=null;
        for(MarkedItem marked:current.items){
            float x=panX+marked.item.x*scale(),y=panY+marked.item.y*scale();
            float dx=touchX-x,dy=touchY-y,distance=dx*dx+dy*dy;
            if(distance<=nearest){nearest=distance;selected=marked;}
        }
        selectedItemId=selected==null?-1:selected.item.id;
        selectedItem=selected==null?"":selected.item.label+(selected.collected?" (collected)":"");
        invalidate();return selected;
    }
    AlertDialog contentsDialog(MarkedItem item){
        return new AlertDialog.Builder(getContext()).setTitle(item.item.label)
                .setMessage(item.collected?"Collected":"Not collected").setPositiveButton("Close",null).create();
    }
    void showItemContents(MarkedItem item){
        if(current==null||getWindowToken()==null)return;
        dismissItemContents();dialogItemId=item.item.id;dialogLabel=item.item.label;dialogCollected=item.collected;AlertDialog dialog=contentsDialog(item);itemDialog=dialog;
        dialog.setOnDismissListener(ignored->{if(itemDialog==dialog){itemDialog=null;dialogItemId=-1;dialogLabel=null;dialogCollected=false;}});dialog.show();
    }
    void dismissItemContents(){
        AlertDialog dialog=itemDialog;itemDialog=null;dialogItemId=-1;dialogLabel=null;dialogCollected=false;if(dialog!=null)dialog.dismiss();
    }
    void refreshItemContents(){
        if(itemDialog==null)return;
        if(current!=null)for(MarkedItem item:current.items)if(item.item.id==dialogItemId){
            if(!item.item.label.equals(dialogLabel)){dialogLabel=item.item.label;itemDialog.setTitle(dialogLabel);}
            if(item.collected!=dialogCollected){dialogCollected=item.collected;itemDialog.setMessage(dialogCollected?"Collected":"Not collected");}
            return;
        }
        dismissItemContents();
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.reader=new DawnOfSoulsReader(session.client);
                session.atlas=new DawnOfSoulsAtlas(getContext());
                session.items=new DawnOfSoulsItems(getContext());
                session.doors=new DawnOfSoulsDoors(getContext());
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception missing){post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        DawnOfSoulsState.Snapshot state=session.reader.readNative();
        if(state==null){
            DawnOfSoulsTitleState.Selection selected=session.reader.title;
            if(selected!=null){
                session.pending=null;
                if(!session.reader.isTitleSelectionActive()){
                    post(()->{if(active==session){dismissItemContents();current=null;title=null;detected=false;message="Waiting for a walkable area";invalidate();}});
                    return;
                }
                try{
                    if(session.titleArt==null)session.titleArt=new DawnOfSoulsTitleArt(getContext());
                    post(()->{if(active==session)applyTitle(selected,session.titleArt);});
                }catch(Exception missing){post(()->{if(active==session){current=null;title=null;detected=false;message="Map package unavailable";invalidate();}});}
                return;
            }
            String status=session.reader.status;
            post(()->{if(active!=session)return;message=status;
                if("Different game".equals(status)||("Title Select".equals(status)&&title==null)||
                        (title!=null&&"Different game".equals(status))){dismissItemContents();current=null;title=null;detected=false;}
                invalidate();});return;
        }
        try{
            if(state.gamePart==2&&session.doors2==null){
                session.doors2=new DawnOfSouls2Doors(getContext());
                session.reader.setFinalFantasy2DoorProbes(session.doors2.probes());
                return;
            }
            DawnOfSoulsAtlas.MapImage map=session.atlas.map(state);
            List<Drawing> actors=new ArrayList<>(),terrainOverlays=new ArrayList<>(),foregroundOverlays=new ArrayList<>();
            if(state.gamePart==1)for(DawnOfSoulsDoors.Door door:session.doors.drawings(state))
                actors.add(objectDrawing(state,door.x,door.y,door.frame));
            if(state.gamePart==2){
                for(DawnOfSoulsDoors.Door door:session.doors2.drawings(state))
                    terrainOverlays.add(new Drawing(door.x+door.frame.x,door.y+door.frame.y,door.frame.image));
                for(DawnOfSoulsDoors.Door door:session.doors2.foregroundDrawings(state))
                    foregroundOverlays.add(new Drawing(door.x+door.frame.x,door.y+door.frame.y,door.frame.image));
            }
            for(DawnOfSoulsState.Actor actor:state.actors){
                DawnOfSoulsAtlas.Frame frame=session.atlas.actor(actor,state);
                if(frame!=null)actors.add(drawing(state,actor,frame));
            }
            if(state.player!=null){
                DawnOfSoulsAtlas.Frame frame=session.atlas.actor(state.player,state);
                if(frame!=null)actors.add(drawing(state,state.player,frame));
            }
            List<MarkedItem> items=new ArrayList<>();
            DawnOfSoulsItemSource itemSource=session.items;
            if(state.gamePart==2){
                if(session.items2==null)session.items2=new DawnOfSouls2Items(getContext());
                itemSource=session.items2;
            }
            for(DawnOfSoulsItems.Item item:itemSource.items(state)){
                boolean collected=itemSource.collected(item,state);
                DawnOfSoulsAtlas.Frame frame=itemSource.chest(item,state);
                Drawing image=new Drawing(item.x+frame.x,item.y+frame.y,frame.image);
                if(state.gamePart==2)terrainOverlays.add(image);else actors.add(objectDrawing(state,item.x,item.y,frame));
                items.add(new MarkedItem(item,collected));
            }
            actors.sort((a,b)->{int order=Integer.compare(a.layer,b.layer);return order!=0?order:Integer.compare(a.depth,b.depth);});
            session.pending=new Update(state,map,Collections.unmodifiableList(actors),Collections.unmodifiableList(items),Collections.unmodifiableList(terrainOverlays),Collections.unmodifiableList(foregroundOverlays));
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{
                Update next=session.pending;session.queued.set(false);if(active==session&&next!=null)apply(next);
            });
        }catch(Exception unavailable){post(()->{if(active==session){message="Map package unavailable";dismissItemContents();current=null;detected=false;invalidate();}});}
    }
    void applyTitle(DawnOfSoulsTitleState.Selection selected,DawnOfSoulsTitleArt artwork){
        dismissItemContents();current=null;selectedItem="";selectedItemId=-1;title=selected;titleArt=artwork;message="Title Select";detected=true;invalidate();
    }
    void apply(Update update){
        title=null;
        boolean changed=current==null||current.state.mapId!=update.state.mapId||current.state.gamePart!=update.state.gamePart;
        boolean moved=changed||current.state.playerX!=update.state.playerX||current.state.playerY!=update.state.playerY;
        if(changed||(current!=null&&(current.state.socDungeon!=update.state.socDungeon||current.state.socFloor!=update.state.socFloor))){selectedItemId=-1;dismissItemContents();}
        current=update;message="Live";detected=true;selectedItem="";refreshItemContents();
        if(selectedItemId>=0){
            for(MarkedItem marked:current.items)if(marked.item.id==selectedItemId){selectedItem=marked.item.label+(marked.collected?" (collected)":"");break;}
            if(selectedItem.isEmpty())selectedItemId=-1;
        }
        if(changed){selectedItem="";referenceWidth=update.map.viewWidth;referenceHeight=update.map.viewHeight;zoom=1;overview=true;following=true;
            if(update.state.width>2048||update.state.height>2048){referenceWidth=720;referenceHeight=480;overview=false;}center();
        }else if(moved){following=true;center();}
        invalidate();
    }
    void fit(){if(current==null)return;referenceWidth=current.map.viewWidth;referenceHeight=current.map.viewHeight;zoom=1;overview=true;following=true;center();}
    float scale(){return current==null||referenceWidth<=0||referenceHeight<=0?1:Math.min(getWidth()/referenceWidth,getHeight()/referenceHeight)*zoom;}
    void center(){if(current==null)return;float scale=scale();
        panX=overview?(getWidth()-current.map.viewWidth*scale)/2-current.map.viewLeft*scale:getWidth()/2f-current.state.playerX*scale;
        panY=overview?(getHeight()-current.map.viewHeight*scale)/2-current.map.viewTop*scale:getHeight()/2f-current.state.playerY*scale;
    }
    @Override protected void onSizeChanged(int w,int h,int ow,int oh){super.onSizeChanged(w,h,ow,oh);if(following)center();}
    void bitmap(Canvas canvas,Bitmap image,float x,float y){float scale=scale();canvas.drawBitmap(image,null,new RectF(panX+x*scale,panY+y*scale,panX+(x+image.getWidth())*scale,panY+(y+image.getHeight())*scale),paint);}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);if(title!=null&&titleArt!=null){titleArt.draw(canvas,getWidth(),getHeight(),title.id);return;}if(!detected&&waitingArt.hasArtwork()){waitingArt.draw(canvas,this);return;}if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setFilterBitmap(false);
        bitmap(canvas,current.map.image,0,0);
        for(Drawing overlay:current.terrainOverlays)bitmap(canvas,overlay.image,overlay.x,overlay.y);
        for(Drawing drawing:current.actors)if(drawing.behindForeground)bitmap(canvas,drawing.image,drawing.x,drawing.y);
        if(current.map.foreground!=null)bitmap(canvas,current.map.foreground,0,0);
        for(Drawing overlay:current.foregroundOverlays)bitmap(canvas,overlay.image,overlay.x,overlay.y);
        float cycle=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setColor(Color.rgb(255,210,70));paint.setAlpha((int)(90+100*cycle));
        for(MarkedItem marked:current.items)if(!marked.collected)
            canvas.drawCircle(panX+marked.item.x*scale(),panY+marked.item.y*scale(),Math.max(dp(7+2*cycle),9*scale()),paint);
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        for(Drawing drawing:current.actors)if(!drawing.behindForeground)bitmap(canvas,drawing.image,drawing.x,drawing.y);
        if(isShown())postInvalidateOnAnimation();
    }
    float dp(float value){return value*getResources().getDisplayMetrics().density;}
    @Override public boolean onTouchEvent(MotionEvent event){if(title!=null){if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){dismissItemContents();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    public static void configureReadiness(View tracker,TextView message){
        if(tracker instanceof DawnOfSoulsTrackingView)((DawnOfSoulsTrackingView)tracker).waitingArt.configureReadiness(tracker,message);
    }
    @Override public void setHudEmbedded(boolean enabled){embedded=enabled;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        String items=selectedItem;
        if(current!=null&&items.isEmpty()&&!current.items.isEmpty()){
            int remaining=0;for(MarkedItem marked:current.items)if(!marked.collected)remaining++;
            items="Items "+remaining+" / "+current.items.size();
        }
        return new HudTelemetry(message,title!=null?title.name:current==null?"":current.map.name,items,new boolean[0],Collections.emptyList());
    }
    static Drawing drawing(DawnOfSoulsState.Snapshot state,DawnOfSoulsState.Actor actor,DawnOfSoulsAtlas.Frame frame){
        int layer=0,depth=actor.y+actor.drawOffsetY+frame.y+frame.image.getHeight();
        if(actor.drawOrder!=Integer.MIN_VALUE)depth=actor.drawOrder;
        if(state.gamePart==2&&state.mapId==0&&actor.slot>=24){layer=((actor.flags>>>24)&3)==0?1:-1;depth=-actor.slot;}
        int priority=(actor.flags>>>24)&3;
        if(state.gamePart==1)layer=3-priority;
        boolean behind=state.gamePart==1?priority>=2:state.mapId!=0&&priority==3;
        return new Drawing(actor.x+actor.drawOffsetX+frame.x,actor.y+actor.drawOffsetY+frame.y,frame.image,layer,depth,behind);
    }
    static Drawing objectDrawing(DawnOfSoulsState.Snapshot state,int x,int y,DawnOfSoulsAtlas.Frame frame){
        int priority=state.objectPriority;
        return new Drawing(x+frame.x,y+frame.y,frame.image,3-priority,Integer.MIN_VALUE,priority>=2);
    }
    static final class Drawing {
        final int x,y,layer,depth;final Bitmap image;final boolean behindForeground;
        Drawing(int x,int y,Bitmap image){this(x,y,image,0,y+image.getHeight(),false);}
        Drawing(int x,int y,Bitmap image,int layer,int depth){this(x,y,image,layer,depth,false);}
        Drawing(int x,int y,Bitmap image,int layer,int depth,boolean behind){this.x=x;this.y=y;this.image=image;this.layer=layer;this.depth=depth;behindForeground=behind;}
    }
    static final class MarkedItem {final DawnOfSoulsItems.Item item;final boolean collected;MarkedItem(DawnOfSoulsItems.Item item,boolean collected){this.item=item;this.collected=collected;}}
    static final class Update {final DawnOfSoulsState.Snapshot state;final DawnOfSoulsAtlas.MapImage map;final List<Drawing> actors,terrainOverlays,foregroundOverlays;final List<MarkedItem> items;
        Update(DawnOfSoulsState.Snapshot state,DawnOfSoulsAtlas.MapImage map,List<Drawing> actors){this(state,map,actors,Collections.emptyList());}
        Update(DawnOfSoulsState.Snapshot state,DawnOfSoulsAtlas.MapImage map,List<Drawing> actors,List<MarkedItem> items){this(state,map,actors,items,Collections.emptyList());}
        Update(DawnOfSoulsState.Snapshot state,DawnOfSoulsAtlas.MapImage map,List<Drawing> actors,List<MarkedItem> items,List<Drawing> terrainOverlays){this(state,map,actors,items,terrainOverlays,Collections.emptyList());}
        Update(DawnOfSoulsState.Snapshot state,DawnOfSoulsAtlas.MapImage map,List<Drawing> actors,List<MarkedItem> items,List<Drawing> terrainOverlays,List<Drawing> foregroundOverlays){this.state=state;this.map=map;this.actors=actors;this.items=items;this.terrainOverlays=terrainOverlays;this.foregroundOverlays=foregroundOverlays;}}
    static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        Object client;DawnOfSoulsReader reader;DawnOfSoulsTitleArt titleArt;DawnOfSoulsAtlas atlas;DawnOfSoulsItemSource items,items2;DawnOfSoulsDoors doors;DawnOfSouls2Doors doors2;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
