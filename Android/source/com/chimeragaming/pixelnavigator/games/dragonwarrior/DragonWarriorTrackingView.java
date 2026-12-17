package com.chimeragaming.pixelnavigator.games.dragonwarrior;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.InputStream;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Companion atlas for both games in the original US cartridge. */
public final class DragonWarriorTrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final Paint nativeClamp=new Paint();
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    Bitmap title;
    DragonWarriorTitleArt titleArt;
    ColorFilter nativeColors;
    int brightness=Integer.MIN_VALUE;
    int selectedPart=1;
    boolean detected,embedded,overview=true,following=true;
    float zoom=1,panX,panY;
    RectF bounds=new RectF();
    String message="Waiting for Dragon Warrior I & II",selectedChest="";
    AlertDialog dialog;
    int selectedChestIndex=-1;
    boolean dialogCollected;
    public DragonWarriorTrackingView(Context context){
        super(context);nativeClamp.setColorFilter(DragonWarriorAtlas.brightnessClamp());setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float before=scale();zoom=Math.max(.03f,Math.min(24,zoom*detector.getScaleFactor()));float ratio=scale()/before;
                panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){
                if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event){if(current!=null){overview=current.state.group!=0;zoom=1;following=true;center();invalidate();}return true;}
            @Override public boolean onSingleTapUp(MotionEvent event){select(event.getX(),event.getY(),false);return true;}
            @Override public void onLongPress(MotionEvent event){select(event.getX(),event.getY(),true);}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                session.atlas=new DragonWarriorAtlas(getContext());
                session.reader=new DragonWarriorState(Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance(),session.atlas.header);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception missing){post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
        });
    }
    void poll(Session session){
        if(active!=session||!isShown())return;
        DragonWarriorState.Snapshot state=session.reader.readNative();
        if(state==null){String status=session.reader.status;post(()->{
            if(active!=session)return;message=status;
            if("Different game".equals(status)){dismiss();current=null;title=null;detected=false;}
            invalidate();});return;}
        try{
            if(!state.field){
                int part=state.selection>=0?state.selection+1:state.part;
                if(state.mode==0){
                    if(session.titleArt==null)session.titleArt=new DragonWarriorTitleArt(getContext());
                    if(session.titles[part-1]==null)try(InputStream input=GameAssetOpener.open(getContext().getAssets(),DragonWarriorAtlas.ROOT+"menu/select-"+part+".png")){
                        BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;session.titles[part-1]=BitmapFactory.decodeStream(input,null,options);
                    }
                    Bitmap art=session.titles[part-1];post(()->{if(active!=session)return;dismiss();current=null;title=art;titleArt=session.titleArt;selectedPart=part;detected=true;message=state.selection>=0?"Select a game":"Dragon Warrior "+(part==1?"I":"II");invalidate();});
                }else post(()->{if(active==session){message=session.reader.status;invalidate();}});
                return;
            }
            DragonWarriorAtlas.MapImage map=session.atlas.map(state);
            if(map==null){post(()->{if(active==session){message="Entering area";invalidate();}});return;}
            ArrayList<Drawing> drawings=new ArrayList<>();
            for(DragonWarriorState.Actor actor:state.actors){
                if(actor.x<0||actor.y<0||actor.x>map.image.getWidth()+16||actor.y>map.image.getHeight()+16)continue;
                Bitmap image=session.atlas.actor(state,actor);if(image!=null)drawings.add(new Drawing(actor.x-8,actor.y-8,image));
            }
            Collections.sort(drawings,(a,b)->Integer.compare(a.y,b.y));
            Update update=new Update(state,map,drawings);session.pending=update;
            if(session.posted.compareAndSet(false,true))post(()->{
                session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);
            });
        }catch(Exception missing){post(()->{if(active==session){message="Map package unavailable";invalidate();}});}
    }
    void apply(Update next){
        boolean changed=current==null||current.state.part!=next.state.part||!current.map.key.equals(next.map.key);
        boolean moved=changed||current.state.x!=next.state.x||current.state.y!=next.state.y;
        RectF nextBounds=next.map.bounds(next.state.x,next.state.y);
        boolean room=changed||!nextBounds.equals(bounds);
        if(changed||room){dismiss();selectedChest="";bounds=nextBounds;zoom=1;overview=next.state.group!=0;following=true;}
        if(brightness!=next.state.brightness){brightness=next.state.brightness;nativeColors=DragonWarriorAtlas.brightness(brightness);}
        current=next;title=null;selectedPart=next.state.part;detected=true;message="Live";
        if(room||(moved&&following))center();
        if(dialog!=null){boolean found=false;for(DragonWarriorState.Terrain object:next.state.terrain)if(object.index==selectedChestIndex&&object.chest()){
            found=true;boolean collected=!object.closed();if(collected!=dialogCollected){dialogCollected=collected;dialog.setMessage(collected?"Collected":"Not collected");selectedChest=collected?"Treasure chest (collected)":"Treasure chest";}break;}
            if(!found)dismiss();}
        invalidate();
    }
    void center(){
        if(current==null)return;float factor=scale();
        panX=overview?getWidth()/2f-bounds.centerX()*factor:getWidth()/2f-current.state.x*factor;
        panY=overview?getHeight()/2f-bounds.centerY()*factor:getHeight()/2f-current.state.y*factor;
    }
    float scale(){return current==null?1:Math.min(getWidth()/(overview?Math.max(16,bounds.width()):480f),getHeight()/(overview?Math.max(16,bounds.height()):320f))*zoom;}
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    void draw(Canvas canvas,Bitmap bitmap,float x,float y){float s=scale();canvas.drawBitmap(bitmap,null,new RectF(panX+x*s,panY+y*s,panX+(x+bitmap.getWidth())*s,panY+(y+bitmap.getHeight())*s),paint);}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);paint.setFilterBitmap(false);paint.setColorFilter(null);
        if(title!=null&&titleArt!=null){titleArt.draw(canvas,getWidth(),getHeight(),selectedPart,title);return;}
        if(title!=null){float factor=Math.min(getWidth()/(float)title.getWidth(),getHeight()/(float)title.getHeight());float w=title.getWidth()*factor,h=title.getHeight()*factor;
            canvas.drawBitmap(title,null,new RectF((getWidth()-w)/2,(getHeight()-h)/2,(getWidth()+w)/2,(getHeight()+h)/2),paint);return;}
        if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        float factor=scale();canvas.save();
        if(current.state.group!=0)canvas.clipRect(panX+bounds.left*factor,panY+bounds.top*factor,panX+bounds.right*factor,panY+bounds.bottom*factor);
        if(nativeColors!=null)canvas.saveLayer(0,0,getWidth(),getHeight(),nativeClamp);
        paint.setColorFilter(nativeColors);draw(canvas,current.map.image,0,0);
        for(DragonWarriorState.Terrain object:current.state.terrain){int tx=(object.tile&15)*16,ty=(object.tile>>4)*16;
            canvas.drawBitmap(current.map.sheet,new Rect(tx,ty,tx+16,ty+16),new RectF(panX+object.x*16*factor,panY+object.y*16*factor,panX+(object.x+1)*16*factor,panY+(object.y+1)*16*factor),paint);}
        paint.setColorFilter(null);boolean pulsing=false;float wave=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setColor(Color.rgb(255,210,70));paint.setAlpha((int)(100+100*wave));
        for(DragonWarriorState.Terrain object:current.state.terrain)if(object.closed()){
            canvas.drawCircle(panX+(object.x*16+8)*factor,panY+(object.y*16+8)*factor,Math.max(dp(7+2*wave),9*factor),paint);pulsing=true;}
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        paint.setColorFilter(nativeColors);for(Drawing actor:current.actors)draw(canvas,actor.image,actor.x,actor.y);
        paint.setColorFilter(null);if(nativeColors!=null)canvas.restore();canvas.restore();if(pulsing&&isShown())postInvalidateOnAnimation();
    }
    void select(float x,float y,boolean details){
        if(current==null)return;float factor=scale(),distance=dp(24)*dp(24);DragonWarriorState.Terrain selected=null;
        for(DragonWarriorState.Terrain object:current.state.terrain)if(object.chest()){
            if(!bounds.contains(object.x*16+8,object.y*16+8))continue;
            float dx=x-panX-(object.x*16+8)*factor,dy=y-panY-(object.y*16+8)*factor;
            if(dx*dx+dy*dy<distance){distance=dx*dx+dy*dy;selected=object;}
        }
        selectedChest=selected==null?"":selected.closed()?"Treasure chest":"Treasure chest (collected)";
        if(details&&selected!=null){dismiss();selectedChestIndex=selected.index;dialogCollected=!selected.closed();
            dialog=new AlertDialog.Builder(getContext()).setTitle("Treasure chest").setMessage(dialogCollected?"Collected":"Not collected").setPositiveButton("Close",null).create();com.chimeragaming.pixelnavigator.ui.PopupTheme.show(dialog);}
        invalidate();
    }
    void dismiss(){if(dialog!=null){dialog.dismiss();dialog=null;}selectedChestIndex=-1;}
    float dp(float value){return value*getResources().getDisplayMetrics().density;}
    @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){dismiss();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        String location="Dragon Warrior "+(selectedPart==1?"I":"II"),items=selectedChest;
        if(current!=null){location+=" - "+current.map.name;if(items.isEmpty()){
            int total=0,remaining=0;for(DragonWarriorState.Terrain object:current.state.terrain)if(object.chest()&&bounds.contains(object.x*16+8,object.y*16+8)){total++;if(object.closed())remaining++;}
            if(total>0)items="Chests "+remaining+" / "+total;
        }}
        return new HudTelemetry(message,location,items,new boolean[0],Collections.emptyList());
    }
    static final class Drawing{final int x,y;final Bitmap image;Drawing(int x,int y,Bitmap image){this.x=x;this.y=y;this.image=image;}}
    static final class Update{final DragonWarriorState.Snapshot state;final DragonWarriorAtlas.MapImage map;final List<Drawing> actors;Update(DragonWarriorState.Snapshot state,DragonWarriorAtlas.MapImage map,List<Drawing> actors){this.state=state;this.map=map;this.actors=actors;}}
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        final Bitmap[] titles=new Bitmap[2];DragonWarriorTitleArt titleArt;DragonWarriorAtlas atlas;DragonWarriorState reader;volatile Update pending;
        void close(){worker.shutdownNow();if(reader!=null)try{reader.client.getClass().getMethod("close").invoke(reader.client);}catch(Exception ignored){}}
    }
}
