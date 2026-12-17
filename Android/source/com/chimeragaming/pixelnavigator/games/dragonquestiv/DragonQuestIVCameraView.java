package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.Context;
import android.graphics.*;
import android.opengl.*;
import android.view.*;
import android.widget.*;
import com.chimeragaming.pixelnavigator.ui.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/** Read-only field scene following the native camera, including L2/R2 turns. */
public final class DragonQuestIVCameraView extends FrameLayout implements HudTelemetrySource {
    final GameWaitingArt waitingArt;final Surface surface;final Markers markers;final DragonQuestIVPickupList pickupList;boolean listTouch;final ScaleGestureDetector pinch;final GestureDetector gestures;
    final Painter painter=new Painter();volatile Session active;volatile Update current;
    volatile float zoom=1,dragX,dragY;volatile boolean following=true,graphicsUnavailable;boolean detected,embedded;
    volatile long readNanos,drawAgeNanos;String message="Waiting for Dragon Quest IV";
    public DragonQuestIVCameraView(Context context){
        super(context);setWillNotDraw(false);setBackgroundColor(Color.BLACK);waitingArt=new GameWaitingArt(context,"shared/dragon_quest_iv/waiting.png",Color.BLACK,Color.WHITE);
        surface=new Surface(context);surface.setVisibility(INVISIBLE);addView(surface,new FrameLayout.LayoutParams(-1,-1));markers=new Markers(context);addView(markers,new FrameLayout.LayoutParams(-1,-1));
        pickupList=new DragonQuestIVPickupList(context);FrameLayout.LayoutParams itemLayout=new FrameLayout.LayoutParams(-2,-2,Gravity.TOP|Gravity.RIGHT);itemLayout.setMargins(dp(12),dp(12),dp(12),dp(12));addView(pickupList,itemLayout);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=zoom;zoom=Math.max(.25f,Math.min(16,zoom*detector.getScaleFactor()));float ratio=zoom/old;DragonQuestIVScenePainter.Projection projection=painter.scene.lastProjection;
                if(projection!=null){float fitX=getWidth()/2f-(getWidth()/2f-projection.fitOriginX)*ratio,fitY=getHeight()/2f-(getHeight()/2f-projection.fitOriginY)*ratio;
                    dragX=detector.getFocusX()-(detector.getFocusX()-projection.originX)*ratio-fitX;dragY=detector.getFocusY()-(detector.getFocusY()-projection.originY)*ratio-fitY;}
                following=false;surface.requestRender();return true;
            }
            @Override public void onScaleEnd(ScaleGestureDetector detector){rememberWorldZoom();}
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onSingleTapConfirmed(MotionEvent event){return markers.details(event.getX(),event.getY());}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){if(!pinch.isInProgress()){
                DragonQuestIVScenePainter.Projection projection=painter.scene.lastProjection;if(following&&projection!=null){dragX=projection.originX-projection.fitOriginX;dragY=projection.originY-projection.fitOriginY;}
                following=false;dragX-=dx;dragY-=dy;surface.requestRender();}return true;}
            @Override public boolean onDoubleTap(MotionEvent event){zoom=1;dragX=dragY=0;following=true;rememberWorldZoom();surface.requestRender();return true;}
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;session.worker.execute(()->{
            try{
                session.atlas=new DragonQuestIVAtlas(getContext());session.scenes=new DragonQuestIVScene.Store(getContext());
                Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class,space).newInstance(55355,space.getField("ACHIEVEMENT_RAM").get(null));
                session.reader=new DragonQuestIVState(session.client);session.worker.scheduleWithFixedDelay(()->poll(session),0,4,TimeUnit.MILLISECONDS);
            }catch(Exception unavailable){session.close();status(session,"Map package unavailable");}
        });
    }
    void status(Session session,String value){if(value.equals(session.lastStatus))return;session.lastStatus=value;post(()->{
        if(active!=session)return;message=value;if("Different game".equals(value)){current=null;detected=false;surface.setVisibility(INVISIBLE);pickupList.update(null);}refreshReadiness();invalidate();
    });}
    void poll(Session session){
        if(active!=session||!isShown()||graphicsUnavailable)return;DragonQuestIVState.Snapshot state=session.reader.readNative();if(state==null){status(session,session.reader.status);return;}
        try{
            DragonQuestIVScene scene=session.scenes.scene(state);if(scene==null){status(session,"Map unavailable");return;}
            List<DragonQuestIVScenePainter.Actor> actors=new ArrayList<>();for(DragonQuestIVState.Actor actor:state.actors){DragonQuestIVAtlas.Sprite sprite=session.atlas.sprite(actor,state.fieldKey);if(sprite!=null)actors.add(new DragonQuestIVScenePainter.Actor(actor,sprite));}
            session.pending=new Update(state,scene,actors);if(session.posted.compareAndSet(false,true))post(()->{session.posted.set(false);Update latest=session.pending;if(active==session&&latest!=null)apply(latest);});
        }catch(Exception unavailable){status(session,"Map package unavailable");}
    }
    int dp(float value){return Math.round(value*getResources().getDisplayMetrics().density);}
    @Override protected void onMeasure(int widthSpec,int heightSpec){int width=View.MeasureSpec.getSize(widthSpec);if(pickupList!=null&&width>0){pickupList.maxWidthPixels=Math.min(dp(240),Math.max(dp(120),Math.round(width*.3f)));}super.onMeasure(widthSpec,heightSpec);}
    void apply(Update next){
        if(graphicsUnavailable)return;
        boolean changed=current==null||!current.state.fieldKey.equals(next.state.fieldKey);if(changed)rememberWorldZoom();current=next;detected=true;message="Live";Session session=active;if(session!=null)session.lastStatus="Live";readNanos=next.state.readNanos;
        if(changed){zoom=next.scene.world?preferredWorldZoom():1;dragX=dragY=0;following=true;}surface.setVisibility(VISIBLE);pickupList.update(next.state);refreshReadiness();surface.requestRender();markers.invalidate();invalidate();
    }
    String worldZoomKey(){
        Display display=getDisplay();if(display==null&&android.os.Build.VERSION.SDK_INT>=30)try{display=getContext().getDisplay();}catch(UnsupportedOperationException unavailable){}
        return "world_zoom.display."+(display==null?0:display.getDisplayId());
    }
    float preferredWorldZoom(){
        try{float value=getContext().getSharedPreferences("dragon_quest_iv_map",Context.MODE_PRIVATE).getFloat(worldZoomKey(),1);return Float.isFinite(value)&&value>=.25f&&value<=16?value:1;}catch(ClassCastException invalid){return 1;}
    }
    void rememberWorldZoom(){
        Update previous=current;if(previous==null||!previous.scene.world||!Float.isFinite(zoom)||zoom<.25f||zoom>16)return;
        android.content.SharedPreferences preferences=getContext().getSharedPreferences("dragon_quest_iv_map",Context.MODE_PRIVATE);String key=worldZoomKey();
        try{if(preferences.getFloat(key,1)==zoom)return;}catch(ClassCastException invalid){}
        preferences.edit().putFloat(key,zoom).apply();
    }
    @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);if(!detected&&waitingArt.hasArtwork())waitingArt.draw(canvas,this);}
    public static void configureReadiness(View tracker,TextView message){if(tracker instanceof DragonQuestIVCameraView){DragonQuestIVCameraView view=(DragonQuestIVCameraView)tracker;view.waitingArt.configureReadiness(view,message);view.refreshReadiness();}}
    void refreshReadiness(){waitingArt.updateReadiness("Different game".equals(message)?"Choose Dragon Quest IV English v1.3 for this tracker.":"Map package unavailable".equals(message)?"Download the Dragon Quest IV map package, then reopen the tracker.":graphicsUnavailable?"The map renderer could not open on this display. Try moving the companion to the other screen.":"");}
    void graphicsFailed(){graphicsUnavailable=true;post(()->{detected=false;surface.setVisibility(INVISIBLE);message="Map renderer unavailable";pickupList.update(null);refreshReadiness();invalidate();});}
    public boolean hasDetectedGame(){return detected;}public long getReadNanos(){return readNanos;}public long getDrawAgeNanos(){return drawAgeNanos;}
    @Override public boolean onInterceptTouchEvent(android.view.MotionEvent event){
        int action=event.getActionMasked();if(action==MotionEvent.ACTION_DOWN)listTouch=pickupList.getVisibility()==VISIBLE&&event.getX()>=pickupList.getLeft()&&event.getX()<pickupList.getRight()&&event.getY()>=pickupList.getTop()&&event.getY()<pickupList.getBottom();
        if(listTouch){if(action==MotionEvent.ACTION_UP||action==MotionEvent.ACTION_CANCEL)listTouch=false;return false;}return true;
    }
    @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}@Override public void onCompanionSettingsChanged(){surface.requestRender();}
    @Override public HudTelemetry hudTelemetry(){return new HudTelemetry(message,"Dragon Quest IV","",new boolean[0],Collections.emptyList());}
    @Override protected void onDetachedFromWindow(){rememberWorldZoom();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    final class Markers extends View{
        final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);final float density;
        Markers(Context context){super(context);density=getResources().getDisplayMetrics().density;setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);}
        float[] point(DragonQuestIVState.Pickup pickup){
            DragonQuestIVScenePainter.Projection projection=painter.scene.lastProjection;if(projection==null)return null;
            float[] m=projection.matrix;float x=pickup.x,y=pickup.y,z=pickup.z;
            return new float[]{(m[0]*x+m[4]*y+m[8]*z+m[12]+1)*getWidth()/2,(1-m[1]*x-m[5]*y-m[9]*z-m[13])*getHeight()/2-12*density};
        }
        @Override protected void onDraw(Canvas canvas){
            super.onDraw(canvas);Update update=current;if(update==null||graphicsUnavailable||!update.state.hasPickups||!update.state.hasFlags())return;
            float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()/240.));boolean pending=false;
            for(DragonQuestIVState.Pickup pickup:update.state.pickups){
                if(update.state.isClaimed(pickup.flag))continue;float[] p=point(pickup);if(p==null)continue;pending=true;
                int color=DragonQuestIVPickupList.color(pickup);
                paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(4*density);paint.setColor(Color.BLACK);paint.setAlpha(210);canvas.drawCircle(p[0],p[1],(7+3*pulse)*density,paint);
                paint.setStrokeWidth(2*density);paint.setColor(color);paint.setAlpha(210+(int)(45*pulse));canvas.drawCircle(p[0],p[1],(7+3*pulse)*density,paint);
                paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);canvas.drawCircle(p[0],p[1],2*density,paint);
            }
            if(pending)postInvalidateOnAnimation();
        }
        boolean details(float x,float y){
            Update update=current;if(update==null||!update.state.hasPickups)return false;
            DragonQuestIVState.Pickup closest=null;float distance=24*density;
            for(DragonQuestIVState.Pickup pickup:update.state.pickups){if(update.state.isClaimed(pickup.flag))continue;float[] p=point(pickup);if(p==null)continue;float d=(float)Math.hypot(p[0]-x,p[1]-y);if(d<distance){closest=pickup;distance=d;}}
            if(closest==null)return false;
            String place=closest.type==10?"pot":closest.type==11?"barrel":closest.type==3?"chest":closest.type==5?"spot":"container";
            com.chimeragaming.pixelnavigator.ui.PopupTheme.show(new android.app.AlertDialog.Builder(getContext()).setTitle(closest.label()).setMessage("Uncollected. Search this "+place+" in the game.").setPositiveButton("Close",null).create());return true;
        }
    }
    final class Surface extends GLSurfaceView{
        Surface(Context context){super(context);setEGLContextClientVersion(2);setEGLConfigChooser(8,8,8,8,16,0);setPreserveEGLContextOnPause(true);setRenderer(painter);setRenderMode(RENDERMODE_WHEN_DIRTY);}
    }
    final class Painter implements GLSurfaceView.Renderer{
        final DragonQuestIVScenePainter scene=new DragonQuestIVScenePainter();int width,height;
        @Override public void onSurfaceCreated(GL10 gl,EGLConfig config){try{scene.initialize();graphicsUnavailable=false;}catch(RuntimeException unavailable){graphicsFailed();}}
        @Override public void onSurfaceChanged(GL10 gl,int width,int height){this.width=width;this.height=height;}
        @Override public void onDrawFrame(GL10 gl){if(graphicsUnavailable)return;Update update=current;if(update==null){GLES20.glClearColor(0,0,0,1);GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT);return;}
            try{scene.draw(update.scene,update.state,update.actors,width,height,zoom,dragX,dragY,following);drawAgeNanos=System.nanoTime()-update.state.sampledAt;markers.postInvalidateOnAnimation();}catch(RuntimeException unavailable){graphicsFailed();}
        }
    }
    static final class Update{
        final DragonQuestIVState.Snapshot state;final DragonQuestIVScene scene;final List<DragonQuestIVScenePainter.Actor> actors;
        Update(DragonQuestIVState.Snapshot state,DragonQuestIVScene scene,List<DragonQuestIVScenePainter.Actor> actors){this.state=state;this.scene=scene;this.actors=actors;}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
        Object client;DragonQuestIVState reader;DragonQuestIVAtlas atlas;DragonQuestIVScene.Store scenes;volatile Update pending;volatile String lastStatus="";
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
