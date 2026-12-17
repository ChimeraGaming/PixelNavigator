package com.chimeragaming.pixelnavigator.games.dragonquestv;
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

/** Read-only DQ5 scene renderer with native camera rotation and wall cutaways. */
public final class DragonQuestVTrackingView extends FrameLayout implements HudTelemetrySource {
 final GameWaitingArt waitingArt;final Surface surface;final Markers markers;final Renderer renderer=new Renderer();
 final DragonQuestVPickupList pickupList;boolean listTouch;volatile String lastFailure="";
 final ScaleGestureDetector pinch;final GestureDetector gestures;
 volatile Session active;volatile Update current;volatile boolean detected,graphicsUnavailable;
 int viewDisplayId;
 volatile float zoom=1,dragX,dragY;volatile long readNanos,drawAgeNanos,renderedFrames;
 volatile long transitionStartedNanos,transitionGeometryReadyNanos,transitionActorsReadyNanos,transitionFirstFrameNanos,lastSceneUploadNanos;volatile int transitionSceneAddress;volatile String transitionSceneId="";
 volatile String message="Waiting for Dragon Quest V";
 public DragonQuestVTrackingView(Context context){
  super(context);setWillNotDraw(false);setBackgroundColor(Color.BLACK);
  waitingArt=new GameWaitingArt(context,"shared/dragon_quest_v_ps2_title.png",Color.BLACK,Color.WHITE);
  surface=new Surface(context);surface.setVisibility(INVISIBLE);addView(surface,new FrameLayout.LayoutParams(-1,-1));markers=new Markers(context);addView(markers,new FrameLayout.LayoutParams(-1,-1));
  pickupList=new DragonQuestVPickupList(context);FrameLayout.LayoutParams itemLayout=new FrameLayout.LayoutParams(-2,-2,Gravity.TOP|Gravity.RIGHT);int margin=Math.round(12*getResources().getDisplayMetrics().density);itemLayout.setMargins(margin,margin,margin,margin);addView(pickupList,itemLayout);
  pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
   @Override public boolean onScale(ScaleGestureDetector detector){if(current!=null&&current.camera.isSmallRoom())return true;zoom=Math.max(1,Math.min(16,zoom*detector.getScaleFactor()));dragX=dragY=0;surface.requestRender();return true;}
   @Override public void onScaleEnd(ScaleGestureDetector detector){saveZoom();}
  });
  gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
   @Override public boolean onDown(MotionEvent event){return true;}
   @Override public boolean onScroll(MotionEvent first,MotionEvent last,float dx,float dy){if(!pinch.isInProgress()&&zoom>1&&current!=null&&!current.camera.isSmallRoom()){dragX-=dx;dragY-=dy;surface.requestRender();}return true;}
   @Override public boolean onDoubleTap(MotionEvent event){zoom=1;dragX=dragY=0;saveZoom();surface.requestRender();return true;}
  });
 }
 void saveZoom(){getContext().getSharedPreferences("dq5_companion_view",Context.MODE_PRIVATE).edit().putFloat("zoom_"+viewDisplayId,zoom).apply();}
 @Override protected void onAttachedToWindow(){super.onAttachedToWindow();viewDisplayId=getDisplay()==null?0:getDisplay().getDisplayId();float preferred=getContext().getSharedPreferences("dq5_companion_view",Context.MODE_PRIVATE).getFloat("zoom_"+viewDisplayId,1);zoom=Float.isFinite(preferred)?Math.max(1,Math.min(16,preferred)):1;Session session=new Session();active=session;session.worker.execute(()->{
  try{session.atlas=new DragonQuestVAtlas(getContext());session.memory=new DragonQuestVMemory();session.actors=new DragonQuestVActors(session.atlas);session.pickups=new DragonQuestVPickups();session.worker.scheduleWithFixedDelay(()->poll(session),0,1,TimeUnit.MILLISECONDS);}
  catch(Exception unavailable){lastFailure=unavailable.toString();session.close();status(session,"Map package unavailable");}
 });}
 void poll(Session session){
  if(active!=session||!isShown()||graphicsUnavailable)return;
  try{long start=System.nanoTime();DragonQuestVMemory.Snapshot snapshot=session.memory.readSnapshot(session.actors,session.pickups,field->{try{prepareScene(session,field,start);}catch(java.io.IOException changed){throw changed;}catch(Exception unavailable){throw new java.io.IOException(unavailable);}});long sampled=System.nanoTime();DragonQuestVState.Field field=snapshot==null?null:snapshot.field;if(field==null){status(session,"Entering area");return;}
   DragonQuestVScene scene=session.atlas.scene(field,session.memory);if(scene==null){status(session,"Map unavailable in this area");return;}
   if(session.scene!=scene){session.scene=scene;session.camera=new DragonQuestVCamera(scene);session.sceneAddress=field.sceneAddress;}
   if(field.sceneAddress==transitionSceneAddress&&field.sceneId.equals(transitionSceneId)&&transitionActorsReadyNanos==0)transitionActorsReadyNanos=sampled;
   offer(session,new Update(field,scene,session.camera,session.atlas,session.atlas.pickups(snapshot.pickups),snapshot.actors,snapshot.sceneMeshes,secondaryLayers(session,snapshot),sampled,sampled-start));
  }catch(Exception unavailable){lastFailure=unavailable.toString();status(session,"Waiting for Dragon Quest V");}
 }
 static final class Layer{final DragonQuestVScene scene;final Map<String,float[]> matrices,weights;final Map<String,Map<String,DragonQuestVTextureFrames.Frame>> textures;final Map<String,Map<String,DragonQuestVMaterials.Value>> materials;final Map<String,DragonQuestVLighting.Light> lights;Layer(DragonQuestVScene scene,Map<String,float[]> matrices,Map<String,float[]> weights,Map<String,Map<String,DragonQuestVTextureFrames.Frame>> textures,Map<String,Map<String,DragonQuestVMaterials.Value>> materials,Map<String,DragonQuestVLighting.Light> lights){this.lights=Collections.unmodifiableMap(lights);this.materials=Collections.unmodifiableMap(materials);this.scene=scene;this.matrices=Collections.unmodifiableMap(matrices);this.weights=Collections.unmodifiableMap(weights);this.textures=Collections.unmodifiableMap(textures);}}
 List<Layer> secondaryLayers(Session session,DragonQuestVMemory.Snapshot snapshot)throws Exception{
  Map<Integer,List<DragonQuestVActors.SceneMesh>> sources=new LinkedHashMap<>();for(DragonQuestVActors.SceneMesh mesh:snapshot.sceneMeshes)if(mesh.sceneAddress!=snapshot.field.sceneAddress)sources.computeIfAbsent(mesh.sceneAddress,k->new ArrayList<>()).add(mesh);
  List<Layer> layers=new ArrayList<>();for(Map.Entry<Integer,List<DragonQuestVActors.SceneMesh>> entry:sources.entrySet()){DragonQuestVScene scene=session.atlas.scene(entry.getKey(),entry.getValue().get(0).nativeIdentity,session.memory);if(scene==null)continue;Map<String,float[]> matrices=new HashMap<>(),weights=new HashMap<>();Map<String,Map<String,DragonQuestVTextureFrames.Frame>> textures=new HashMap<>();Map<String,Map<String,DragonQuestVMaterials.Value>> materials=new HashMap<>();Map<String,DragonQuestVLighting.Light> lights=new HashMap<>();for(DragonQuestVActors.SceneMesh mesh:entry.getValue()){matrices.put(mesh.name,mesh.matrix);weights.put(mesh.name,mesh.weights);textures.put(mesh.name,mesh.textures);materials.put(mesh.name,mesh.materials);lights.put(mesh.name,mesh.light);}layers.add(new Layer(scene,matrices,weights,textures,materials,lights));}return Collections.unmodifiableList(layers);
 }
 void prepareScene(Session session,DragonQuestVState.Field field,long started)throws Exception{
  DragonQuestVScene scene=session.atlas.scene(field,session.memory);if(scene==null||session.scene==scene&&session.sceneAddress==field.sceneAddress)return;
  if(DragonQuestVActors.word(session.memory.read(0x72b694,4),0)!=field.sceneAddress)throw new java.io.IOException("Native map changed during load");
  session.scene=scene;session.sceneAddress=field.sceneAddress;session.camera=new DragonQuestVCamera(scene);long ready=System.nanoTime();transitionSceneId=field.sceneId;transitionSceneAddress=field.sceneAddress;transitionStartedNanos=started;transitionGeometryReadyNanos=ready;transitionActorsReadyNanos=transitionFirstFrameNanos=0;
  offer(session,new Update(field,scene,session.camera,session.atlas,Collections.emptyList(),Collections.emptyList(),Collections.emptyList(),Collections.emptyList(),ready,ready-started));
 }
 void offer(Session session,Update update){session.pending=update;if(session.posted.compareAndSet(false,true))post(()->{session.posted.set(false);if(active==session&&session.pending!=null)apply(session.pending);});}
 void status(Session session,String value){if(value.equals(session.status))return;session.status=value;post(()->{if(active==session){message=value;refreshReadiness();invalidate();}});}
 void apply(Update next){if(graphicsUnavailable)return;if(current==null||current.scene!=next.scene||current.field.playerX!=next.field.playerX||current.field.playerY!=next.field.playerY||current.field.playerZ!=next.field.playerZ){dragX=dragY=0;}current=next;pickupList.update(next.field.sceneId,next.pickups);readNanos=next.readNanos;surface.setVisibility(VISIBLE);surface.requestRender();}
 void rendered(Update update){if(update.field.sceneAddress==transitionSceneAddress&&update.field.sceneId.equals(transitionSceneId)&&transitionFirstFrameNanos==0)transitionFirstFrameNanos=System.nanoTime();renderer.lastProjection=renderer.projection.clone();renderer.presented=update;markers.postInvalidateOnAnimation();drawAgeNanos=System.nanoTime()-update.sampled;renderedFrames++;if(!detected)post(()->{if(current!=null){detected=true;message="Live";refreshReadiness();invalidate();}});}
 @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);if(!detected)waitingArt.draw(canvas,this);}
 public static void configureReadiness(View tracker,TextView message){if(tracker instanceof DragonQuestVTrackingView){DragonQuestVTrackingView view=(DragonQuestVTrackingView)tracker;view.waitingArt.configureReadiness(view,message);view.refreshReadiness();}}
 void refreshReadiness(){waitingArt.updateReadiness("Map package unavailable".equals(message)?"Download the Dragon Quest V maps, then reopen the companion.":graphicsUnavailable?"The map renderer could not open on this display. Try the other screen.":"");}
 void graphicsFailed(){graphicsUnavailable=true;post(()->{detected=false;surface.setVisibility(INVISIBLE);refreshReadiness();invalidate();});}
 public boolean hasDetectedGame(){return detected;}
 public long getReadNanos(){return readNanos;}public long getDrawAgeNanos(){return drawAgeNanos;}public long getRenderedFrames(){return renderedFrames;}
 @Override public boolean onInterceptTouchEvent(MotionEvent event){if(event.getActionMasked()==MotionEvent.ACTION_DOWN)listTouch=pickupList.getVisibility()==VISIBLE&&event.getX()>=pickupList.getLeft()&&event.getX()<pickupList.getRight()&&event.getY()>=pickupList.getTop()&&event.getY()<pickupList.getBottom();return !listTouch;}
 @Override protected void onMeasure(int widthSpec,int heightSpec){int width=View.MeasureSpec.getSize(widthSpec);if(pickupList!=null&&width>0)pickupList.maxWidthPixels=Math.min(Math.round(240*getResources().getDisplayMetrics().density),Math.round(width*.3f));super.onMeasure(widthSpec,heightSpec);}
 @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
 @Override public boolean performClick(){super.performClick();return true;}
 @Override public void setHudEmbedded(boolean value){}
 @Override public void onCompanionSettingsChanged(){surface.requestRender();}
 @Override public HudTelemetry hudTelemetry(){return new HudTelemetry(message,"Dragon Quest V","",new boolean[0],Collections.emptyList());}
 @Override protected void onDetachedFromWindow(){saveZoom();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
 final class Markers extends View{
  final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);final float density;
  Markers(Context context){super(context);density=getResources().getDisplayMetrics().density;setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);}
  @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);Update update=renderer.presented;float[] matrix=renderer.lastProjection;if(update==null||matrix==null||graphicsUnavailable)return;
   float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()/240.));
   for(DragonQuestVAtlas.Pickup pickup:update.pickups){
    float x=(matrix[0]*pickup.x+matrix[4]*pickup.y+matrix[8]*pickup.z+matrix[12]+1)*getWidth()/2;
    float y=(1-matrix[1]*pickup.x-matrix[5]*pickup.y-matrix[9]*pickup.z-matrix[13])*getHeight()/2;
    paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(4*density);paint.setColor(Color.BLACK);paint.setAlpha(210);canvas.drawCircle(x,y,(7+3*pulse)*density,paint);
    paint.setStrokeWidth(2*density);paint.setColor(pickup.color);paint.setAlpha(220);canvas.drawCircle(x,y,(7+3*pulse)*density,paint);paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);canvas.drawCircle(x,y,2*density,paint);
   }
   if(!update.pickups.isEmpty())postInvalidateOnAnimation();
  }
 }
 final class Surface extends GLSurfaceView{
  Surface(Context context){super(context);setEGLContextClientVersion(2);setEGLConfigChooser(8,8,8,8,16,0);setPreserveEGLContextOnPause(true);setRenderer(renderer);setRenderMode(RENDERMODE_WHEN_DIRTY);}
 }
 final class Renderer implements GLSurfaceView.Renderer{
  DragonQuestVScenePainter painter;final Map<DragonQuestVScene,DragonQuestVScenePainter> secondary=new LinkedHashMap<>();DragonQuestVActorPainter actors;Update shown;volatile Update presented;volatile float[] lastProjection;int width,height;final float[] projection=new float[16];
  @Override public void onSurfaceCreated(GL10 gl,EGLConfig config){try{secondary.clear();painter=new DragonQuestVScenePainter();painter.initialize();actors=new DragonQuestVActorPainter();actors.initialize();shown=null;graphicsUnavailable=false;}catch(RuntimeException unavailable){graphicsFailed();}}
  @Override public void onSurfaceChanged(GL10 gl,int width,int height){this.width=width;this.height=height;}
  @Override public void onDrawFrame(GL10 gl){
   if(graphicsUnavailable||painter==null||width<1||height<1)return;Update next=current;
   if(next==null){GLES20.glClearColor(0,0,0,1);GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT);return;}
   try{boolean changed=shown==null||shown.scene!=next.scene;long started=changed?System.nanoTime():0;painter.upload(next.scene,next.atlas);if(changed)lastSceneUploadNanos=System.nanoTime()-started;shown=next;}catch(Exception unavailable){if(shown==null){graphicsFailed();return;}}
   try{shown.camera.fitFollowing(shown.field.camera(),width,height,zoom,shown.field.playerX,shown.field.playerY,shown.field.playerZ,projection);if(!shown.camera.isSmallRoom()&&zoom>1){projection[12]+=2*dragX/width;projection[13]-=2*dragY/height;}
    painter.setNativeMatrices(shown.nativeMatrices);painter.setNativeWeights(shown.nativeWeights);painter.setNativeTextures(shown.nativeTextures);painter.setNativeMaterials(shown.nativeMaterials);painter.setNativeLights(shown.nativeLights);painter.drawBase(projection,0,width,height);
    Set<DragonQuestVScene> activeScenes=new HashSet<>();for(Layer layer:shown.layers){activeScenes.add(layer.scene);DragonQuestVScenePainter extra=secondary.get(layer.scene);if(extra==null){extra=new DragonQuestVScenePainter();extra.initialize();secondary.put(layer.scene,extra);}extra.upload(layer.scene,shown.atlas);extra.setNativeMatrices(layer.matrices);extra.setNativeWeights(layer.weights);extra.setNativeTextures(layer.textures);extra.setNativeMaterials(layer.materials);extra.setNativeLights(layer.lights);extra.drawAdditionalBase(projection,0,width,height);}
    Iterator<Map.Entry<DragonQuestVScene,DragonQuestVScenePainter>> oldScenes=secondary.entrySet().iterator();while(oldScenes.hasNext()){Map.Entry<DragonQuestVScene,DragonQuestVScenePainter> old=oldScenes.next();if(!activeScenes.contains(old.getKey())){old.getValue().close();oldScenes.remove();}}
    actors.draw(shown.actors,projection,shown.atlas);painter.drawEffects(projection,0,width,height);for(Layer layer:shown.layers)secondary.get(layer.scene).drawEffects(projection,0,width,height);rendered(shown);
   }catch(Exception unavailable){graphicsFailed();}
  }
 }
 static final class Update{
  final DragonQuestVState.Field field;final DragonQuestVScene scene;final DragonQuestVCamera camera;final DragonQuestVAtlas atlas;final long sampled,readNanos;final List<DragonQuestVAtlas.Pickup> pickups;final List<DragonQuestVActors.Actor> actors;final Map<String,float[]> nativeMatrices,nativeWeights;final Map<String,Map<String,DragonQuestVTextureFrames.Frame>> nativeTextures;final Map<String,Map<String,DragonQuestVMaterials.Value>> nativeMaterials;final Map<String,DragonQuestVLighting.Light> nativeLights;final List<Layer> layers;
  Update(DragonQuestVState.Field field,DragonQuestVScene scene,DragonQuestVCamera camera,DragonQuestVAtlas atlas,List<DragonQuestVAtlas.Pickup> pickups,List<DragonQuestVActors.Actor> actors,List<DragonQuestVActors.SceneMesh> sceneMeshes,List<Layer> layers,long sampled,long readNanos){this.field=field;this.scene=scene;this.camera=camera;this.atlas=atlas;this.pickups=pickups;this.actors=actors;this.layers=layers;Map<String,float[]> matrices=new HashMap<>(),weights=new HashMap<>();Map<String,Map<String,DragonQuestVTextureFrames.Frame>> textures=new HashMap<>();Map<String,Map<String,DragonQuestVMaterials.Value>> materials=new HashMap<>();Map<String,DragonQuestVLighting.Light> lights=new HashMap<>();for(DragonQuestVActors.SceneMesh mesh:sceneMeshes)if(mesh.sceneAddress==field.sceneAddress&&mesh.nativeIdentity.equals(field.nativeIdentity)){matrices.put(mesh.name,mesh.matrix);weights.put(mesh.name,mesh.weights);textures.put(mesh.name,mesh.textures);materials.put(mesh.name,mesh.materials);lights.put(mesh.name,mesh.light);}nativeMatrices=Collections.unmodifiableMap(matrices);nativeWeights=Collections.unmodifiableMap(weights);nativeTextures=Collections.unmodifiableMap(textures);nativeMaterials=Collections.unmodifiableMap(materials);nativeLights=Collections.unmodifiableMap(lights);this.sampled=sampled;this.readNanos=readNanos;}
 }
 static final class Session{
  final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();
  DragonQuestVMemory memory;DragonQuestVAtlas atlas;DragonQuestVActors actors;DragonQuestVPickups pickups;DragonQuestVScene scene;int sceneAddress;DragonQuestVCamera camera;volatile Update pending;volatile String status="";
  void close(){worker.shutdownNow();if(memory!=null)memory.close();}
 }
}
