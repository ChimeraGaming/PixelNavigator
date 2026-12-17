package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.hardware.display.DisplayManager;
import android.opengl.*;
import android.view.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.*;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;

/** Offscreen EGL replay of original geometry with actual R2 camera matrices. */
public final class Dq4CameraRenderAudit {
    static int checks;
    static void check(boolean condition,String label){checks++;if(!condition)throw new AssertionError(label);}
    static String hash(ByteBuffer buffer)throws Exception{MessageDigest hash=MessageDigest.getInstance("SHA-256");buffer.position(0);hash.update(buffer);StringBuilder text=new StringBuilder();for(byte value:hash.digest())text.append(String.format("%02x",value&255));buffer.position(0);return text.toString();}
    static byte[] file(File path)throws Exception{try(InputStream in=new FileInputStream(path)){return Dq4OffscreenAudit.bytes(in);}}
    static final class GPU implements AutoCloseable{
        final android.opengl.EGLDisplay display;final android.opengl.EGLContext context;final android.opengl.EGLSurface surface;final int width,height;
        GPU(int width,int height){
            this.width=width;this.height=height;display=EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY);check(display!=EGL14.EGL_NO_DISPLAY,"EGL display");int[] version=new int[2];check(EGL14.eglInitialize(display,version,0,version,1),"EGL initialization");
            android.opengl.EGLConfig[] configs=new android.opengl.EGLConfig[1];int[] count=new int[1];int[] attrs={EGL14.EGL_RENDERABLE_TYPE,EGL14.EGL_OPENGL_ES2_BIT,EGL14.EGL_SURFACE_TYPE,EGL14.EGL_PBUFFER_BIT,EGL14.EGL_RED_SIZE,8,EGL14.EGL_GREEN_SIZE,8,EGL14.EGL_BLUE_SIZE,8,EGL14.EGL_ALPHA_SIZE,8,EGL14.EGL_DEPTH_SIZE,16,EGL14.EGL_NONE};
            check(EGL14.eglChooseConfig(display,attrs,0,configs,0,1,count,0)&&count[0]>0,"EGL native color/depth config");
            context=EGL14.eglCreateContext(display,configs[0],EGL14.EGL_NO_CONTEXT,new int[]{EGL14.EGL_CONTEXT_CLIENT_VERSION,2,EGL14.EGL_NONE},0);check(context!=EGL14.EGL_NO_CONTEXT,"EGL context");
            surface=EGL14.eglCreatePbufferSurface(display,configs[0],new int[]{EGL14.EGL_WIDTH,width,EGL14.EGL_HEIGHT,height,EGL14.EGL_NONE},0);check(surface!=EGL14.EGL_NO_SURFACE,"Private pbuffer");check(EGL14.eglMakeCurrent(display,surface,surface,context),"Offscreen current context");
        }
        ByteBuffer pixels(){ByteBuffer buffer=ByteBuffer.allocateDirect(width*height*4).order(ByteOrder.LITTLE_ENDIAN);GLES20.glFinish();GLES20.glReadPixels(0,0,width,height,GLES20.GL_RGBA,GLES20.GL_UNSIGNED_BYTE,buffer);check(GLES20.glGetError()==GLES20.GL_NO_ERROR,"Native GPU draw/readback without errors");return buffer;}
        void png(ByteBuffer rgba,File path)throws Exception{
            int[] pixels=new int[width*height];int visible=0;for(int y=0;y<height;y++)for(int x=0;x<width;x++){int color=rgba.getInt(((height-1-y)*width+x)*4);int rgb=(color&0xff00ff00)|((color&255)<<16)|((color>>>16)&255);pixels[y*width+x]=rgb;if((rgb&0xffffff)!=0)visible++;}
            check(visible>width*height/100,"Original scene has visible pixels");Bitmap image=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);try(FileOutputStream out=new FileOutputStream(path)){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
        }
        @Override public void close(){EGL14.eglMakeCurrent(display,EGL14.EGL_NO_SURFACE,EGL14.EGL_NO_SURFACE,EGL14.EGL_NO_CONTEXT);EGL14.eglDestroySurface(display,surface);EGL14.eglDestroyContext(display,context);EGL14.eglTerminate(display);}
    }
    static DragonQuestIVScene.Group quad(int texture,int blend,float z){
        FloatBuffer data=DragonQuestIVScene.direct(6*44).asFloatBuffer();
        float[][] corners={{-80,-80,0,0},{80,-80,1,0},{-80,80,0,1},{80,80,1,1}};
        for(int n:new int[]{0,1,2,1,3,2}){float[] c=corners[n];data.put(c[0]).put(c[1]).put(z).put(0).put(0).put(0).put(c[2]).put(c[3]).put(1).put(1).put(1);}data.position(0);
        return new DragonQuestIVScene.Group(texture,0,6,data,blend,false);
    }
    static void pixel(GPU gpu,ByteBuffer pixels,DragonQuestIVScenePainter.Projection view,float x,float y,int r,int g,int b,String label){
        int px=Math.round(view.originX+x*view.scale),py=gpu.height-1-Math.round(view.originY+y*view.scale),at=(py*gpu.width+px)*4;
        check(Math.abs((pixels.get(at)&255)-r)<=2&&Math.abs((pixels.get(at+1)&255)-g)<=2&&Math.abs((pixels.get(at+2)&255)-b)<=2,label);
        check((pixels.get(at+3)&255)==255,"Opaque destination alpha survives "+label);
    }
    static void blendCases(GPU gpu){
        ByteBuffer background=DragonQuestIVScene.direct(4);background.put(new byte[]{64,96,(byte)128,(byte)255}).position(0);
        ByteBuffer foreground=DragonQuestIVScene.direct(16);foreground.put(new byte[]{0,0,0,127,64,0,0,127,0,96,0,(byte)255,0,0,0,0}).position(0);
        DragonQuestIVScene.Texture[] textures={new DragonQuestIVScene.Texture(1,1,background),new DragonQuestIVScene.Texture(2,2,foreground)};
        DragonQuestIVState.Actor player=new DragonQuestIVState.Actor(0,0,0,0,1,0,1,0,4096,4096,0,0);
        DragonQuestIVState.Snapshot state=new DragonQuestIVState.Snapshot(0,"numeric-material-test",player,Collections.singletonList(player),System.nanoTime());state.camera=new DragonQuestIVState.Camera(0,new float[]{1,0,0,0,1,0,0,0,1});
        DragonQuestIVScenePainter painter=new DragonQuestIVScenePainter();painter.initialize();
        int[][] red={{64,48,64},{128,96,128},{0,96,128},{80,96,128}};
        for(int mode=0;mode<4;mode++){
            DragonQuestIVScene scene=new DragonQuestIVScene("material-"+mode,new float[]{-100,-100,0,100,100,50},textures,new DragonQuestIVScene.Group[]{quad(0,-1,50),quad(1,mode,0)},0);
            painter.draw(scene,state,Collections.emptyList(),gpu.width,gpu.height,1,0,0,true);ByteBuffer pixels=gpu.pixels();
            pixel(gpu,pixels,painter.lastProjection,-40,-40,mode==0?32:64,mode==0?48:96,mode==0?64:128,"Native black STP texel blend mode "+mode);
            pixel(gpu,pixels,painter.lastProjection,40,-40,red[mode][0],red[mode][1],red[mode][2],"Native colored STP texel blend mode "+mode);
            pixel(gpu,pixels,painter.lastProjection,-40,40,0,96,0,"Non-STP texel stays opaque in semi-transparent primitive "+mode);
            pixel(gpu,pixels,painter.lastProjection,40,40,64,96,128,"Zero texel never covers the destination "+mode);
        }
        DragonQuestIVScene opaque=new DragonQuestIVScene("opaque-stp",new float[]{-100,-100,0,100,100,50},textures,new DragonQuestIVScene.Group[]{quad(0,-1,50),quad(1,-1,0)},0);
        painter.draw(opaque,state,Collections.emptyList(),gpu.width,gpu.height,1,0,0,true);pixel(gpu,gpu.pixels(),painter.lastProjection,-40,-40,0,0,0,"Opaque black is preserved when primitive blending is disabled");
        DragonQuestIVScene occluded=new DragonQuestIVScene("occluded-glow",new float[]{-100,-100,0,100,100,100},textures,new DragonQuestIVScene.Group[]{quad(0,-1,0),quad(1,1,50)},0);
        painter.draw(occluded,state,Collections.emptyList(),gpu.width,gpu.height,1,0,0,true);pixel(gpu,gpu.pixels(),painter.lastProjection,40,-40,64,96,128,"Opaque wall depth occludes additive glow");
    }
    public static void main(String[] args){try{audit(args);}catch(Throwable failure){failure.printStackTrace(System.out);System.exit(1);}System.exit(0);}
    static void audit(String[] args)throws Exception{
        Context shell=Dq4OffscreenAudit.shell();File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq4-camera-audit"),"Private fixture folder only");
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,new File(root,"fixtures.apk").getPath());
        Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"),clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");JSONArray results=new JSONArray();
        try(Dq4OffscreenAudit.Memory responder=new Dq4OffscreenAudit.Memory()){
            Object client=clientType.getConstructor(int.class,space).newInstance(responder.socket.getLocalPort(),space.getField("ACHIEVEMENT_RAM").get(null));
            try{
                for(int displayId:new int[]{0,4}){
                    Display display=((DisplayManager)shell.getSystemService(Context.DISPLAY_SERVICE)).getDisplay(displayId);Context base=shell.createDisplayContext(display);android.util.DisplayMetrics metrics=new android.util.DisplayMetrics();display.getRealMetrics(metrics);
                    Context wrapped=new ContextWrapper(base){@Override public AssetManager getAssets(){return assets;}@Override public Object getSystemService(String name){return "autofill".equals(name)?null:super.getSystemService(name);}};
                    DragonQuestIVCameraView view=new DragonQuestIVCameraView(wrapped);int width=metrics.widthPixels,height=metrics.heightPixels;
                    view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);
                    check(view.active==null&&!view.hasDetectedGame(),"Unattached camera View does not start a live reader");
                    android.widget.TextView readiness=new android.widget.TextView(wrapped);readiness.setText("Waiting for a walkable area...");DragonQuestIVCameraView.configureReadiness(view,readiness);check(readiness.getText().toString().contains("AYN Dashboard")== (displayId==0),"Correct shared waiting warning on both displays");
                    long touch=android.os.SystemClock.uptimeMillis();for(int i=0;i<4;i++){MotionEvent event=MotionEvent.obtain(touch,touch+i*20,i==0?MotionEvent.ACTION_DOWN:i==3?MotionEvent.ACTION_UP:MotionEvent.ACTION_MOVE,200+i*90,200+i*70,0);view.onTouchEvent(event);event.recycle();}
                    check(!view.following&&(view.dragX!=0||view.dragY!=0),"Camera map pan remains responsive");
                    DragonQuestIVAtlas atlas=new DragonQuestIVAtlas(wrapped);DragonQuestIVScene.Store scenes=new DragonQuestIVScene.Store(wrapped);DragonQuestIVState reader=new DragonQuestIVState(client);JSONArray angles=new JSONArray();String first=null;Set<String> backgrounds=new HashSet<>();
                    try(GPU gpu=new GPU(metrics.widthPixels,metrics.heightPixels)){
                        blendCases(gpu);DragonQuestIVScenePainter painter=new DragonQuestIVScenePainter();painter.initialize();
                        for(int index=0;index<9;index++){
                            responder.ram=file(new File(root,String.format("ram/camera-%02d.bin",index)));DragonQuestIVState.Snapshot state=reader.readNative();check(state!=null,"Native camera fixture "+index+" / "+reader.status);check(state.camera!=null&&state.camera.heading==(index%8)*512,"Exact native camera heading");
                            check(state.player.x==150&&state.player.z==-1000,"Camera turn does not move the player");DragonQuestIVScene scene=scenes.scene(state);check(scene!=null,"Original geometry resolves");List<DragonQuestIVScenePainter.Actor> actors=new ArrayList<>();
                            for(DragonQuestIVState.Actor actor:state.actors){DragonQuestIVAtlas.Sprite sprite=atlas.sprite(actor,state.fieldKey);check(sprite!=null,"Exact native actor source under rotation");actors.add(new DragonQuestIVScenePainter.Actor(actor,sprite));}
                            painter.draw(scene,state,Collections.emptyList(),gpu.width,gpu.height,1,0,0,true);String background=hash(gpu.pixels());if(index==0)first=background;if(index<8)check(backgrounds.add(background),"Each camera direction redraws different native geometry");else check(first.equals(background),"Full camera turn returns to identical native geometry");
                            long begin=System.nanoTime();painter.draw(scene,state,actors,gpu.width,gpu.height,1,0,0,true);ByteBuffer pixels=gpu.pixels();long draw=System.nanoTime()-begin;gpu.png(pixels,new File(root,String.format("camera-%02d-%d.png",index,displayId)));
                            angles.put(new JSONObject().put("heading",state.camera.heading).put("backgroundSha256",background).put("actors",actors.size()).put("drawReadbackNanos",draw));
                        }
                        responder.ram=file(new File(root,"ram/village.bin"));DragonQuestIVState.Snapshot state=reader.readNative();check(state!=null,"Second native field");DragonQuestIVScene scene=scenes.scene(state);check(scene!=null,"Second field geometry");List<DragonQuestIVScenePainter.Actor> actors=new ArrayList<>();for(DragonQuestIVState.Actor actor:state.actors){DragonQuestIVAtlas.Sprite sprite=atlas.sprite(actor,state.fieldKey);check(sprite!=null,"Offscreen village actor");actors.add(new DragonQuestIVScenePainter.Actor(actor,sprite));}
                        painter.draw(scene,state,actors,gpu.width,gpu.height,1,0,0,true);gpu.png(gpu.pixels(),new File(root,"village-"+displayId+".png"));check(scenes.cache.size()<=2,"Bounded native scene cache");
                        for(String name:new String[]{"unclaimed-02","claimed-02"}){
                            responder.ram=file(new File(root,"ram/pickup-"+name+".bin"));DragonQuestIVState.Snapshot pickup=reader.readNative();check(pickup!=null&&pickup.hasPickups&&pickup.pickups.size()==3,"All actual native item records remain available offscreen");
                            DragonQuestIVScene pickupScene=scenes.scene(pickup);painter.draw(pickupScene,pickup,Collections.emptyList(),gpu.width,gpu.height,1,0,0,true);
                            view.painter.scene.lastProjection=painter.lastProjection;view.apply(new DragonQuestIVCameraView.Update(pickup,pickupScene,Collections.emptyList()));
                            Bitmap overlay=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.markers.draw(new Canvas(overlay));int pending=0;
                            for(DragonQuestIVState.Pickup item:pickup.pickups){float[] point=view.markers.point(item);int px=Math.round(point[0]),py=Math.round(point[1]);check(px>=0&&py>=0&&px<width&&py<height,"Native item projection fits both displays");
                                if(!pickup.isClaimed(item.flag)){pending++;check(Color.alpha(overlay.getPixel(px,py))>0,"Unclaimed item marker is visible");}
                                else check(Color.alpha(overlay.getPixel(px,py))==0,"Collected Herb marker is absent");
                            }
                            check(pending==(name.startsWith("unclaimed")?3:2),"Claimed flag removes only the collected marker");
                            try(FileOutputStream out=new FileOutputStream(new File(root,"items-"+name+"-"+displayId+".png"))){overlay.compress(Bitmap.CompressFormat.PNG,100,out);}overlay.recycle();
                        }
                        JSONArray largest=new JSONArray(new String(Dq4OffscreenAudit.bytes(assets.open("largest-scenes.json")),java.nio.charset.StandardCharsets.UTF_8));
                        for(int n=0;n<largest.length();n++){JSONObject item=largest.getJSONObject(n);DragonQuestIVScene large=DragonQuestIVScene.read(wrapped,item.getString("key"),item.getString("file"));check(large.bytes<=96L*1024*1024,"Largest native scenes fit the decode budget");painter.draw(large,state,Collections.emptyList(),gpu.width,gpu.height,1,0,0,true);ByteBuffer pixels=gpu.pixels();check(pixels.remaining()==gpu.width*gpu.height*4,"Largest-scene GPU readback");}
                        results.put(new JSONObject().put("displayContext",displayId).put("width",gpu.width).put("height",gpu.height).put("gpu",GLES20.glGetString(GLES20.GL_RENDERER)).put("angles",angles));
                    }
                }
                check(responder.writes==0&&responder.failure==null,"Only private fixture RAM reads were used");
            }finally{clientType.getMethod("close").invoke(client);}
        }
        JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("displays",results).put("offscreenOnly",true).put("activityLaunches",0).put("liveEmulatorCommands",0);try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println("PASS "+checks+" native eight-camera GPU checks");
    }
}
