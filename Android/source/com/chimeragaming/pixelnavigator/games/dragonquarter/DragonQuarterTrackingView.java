package com.chimeragaming.pixelnavigator.games.dragonquarter;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONObject;

/** Dragon Quarter USA room outlines, enemy records and read-only live state. */
public final class DragonQuarterTrackingView extends View implements HudTelemetrySource {
    private static final String GAME="breath_of_fire_dragon_quarter";
    private static final String BASE="games/"+GAME+"/";
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Map<String,Integer> signatures=new HashMap<>();
    private final Map<String,Integer> signatureCounts=new HashMap<>();
    private final Map<String,Integer> probes=new HashMap<>();
    private final Map<String,Integer> probeCounts=new HashMap<>();
    private volatile Session session;
    private volatile JSONArray maps;
    private volatile JSONObject renders;
    private volatile JSONObject topdowns;
    private volatile Map<Integer,Bitmap> actorRenderings=Collections.emptyMap();
    private volatile Map<Integer,Bitmap> actorOverheads=Collections.emptyMap();
    private volatile int liveMap=-1;
    private volatile boolean liveShared;
    private volatile boolean detected;
    private volatile float playerX=Float.NaN,playerY=Float.NaN,playerElevation=Float.NaN;
    private volatile int cameraYawIndex=-1;
    private volatile SceneActor[] sceneActors=new SceneActor[0];
    private volatile DragonQuarterState.Snapshot liveState;
    private volatile long lastConfirmedAt;
    private volatile String status="Waiting for Dragon Quarter";
    private volatile Bitmap shownMap;
    private volatile String shownKey="";
    private final java.util.Set<String> unavailableImages=Collections.synchronizedSet(new java.util.HashSet<>());
    private final Map<String,Bitmap> imageCache=Collections.synchronizedMap(
            new LinkedHashMap<String,Bitmap>(8,.75f,true){
                @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> eldest){return size()>4;}
            });
    private boolean embedded;

    public DragonQuarterTrackingView(Context context){super(context);setBackgroundColor(Color.rgb(2,7,17));}

    private byte[] asset(String path)throws Exception {
        InputStream stream;
        try{stream=getContext().getAssets().open(BASE+path);}catch(java.io.IOException absent){
            Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry");
            Object pack=registry.getMethod("find",Context.class,String.class).invoke(registry.getField("INSTANCE").get(null),getContext(),GAME);
            Class<?> packClass=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack");
            Class<?> store=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore");
            stream=(InputStream)store.getMethod("open",Context.class,packClass,String.class,String.class)
                    .invoke(store.getField("INSTANCE").get(null),getContext(),pack,path,BASE+path);
        }
        try(InputStream in=stream;ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] block=new byte[8192];for(int n;(n=in.read(block))!=-1;)out.write(block,0,n);return out.toByteArray();
        }
    }

    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session next=new Session();session=next;
        next.worker.execute(()->{
            try{
                JSONArray catalog=new JSONArray(new String(asset("maps/catalog.json"),StandardCharsets.UTF_8));
                for(int i=0;i<catalog.length();i++){
                    JSONObject entry=catalog.getJSONObject(i);
                    String signature=entry.getLong("address")+":"+entry.getString("signature");
                    signatures.put(signature,i);
                    Integer count=signatureCounts.get(signature);
                    signatureCounts.put(signature,count==null?1:count+1);
                    String probe=entry.getLong("address")+":"+entry.getString("probeSignature");
                    probes.put(probe,i);
                    count=probeCounts.get(probe);
                    probeCounts.put(probe,count==null?1:count+1);
                }
                maps=catalog;status="Waiting for Dragon Quarter";
                try{renders=new JSONObject(new String(asset("maps/rendering/catalog.json"),StandardCharsets.UTF_8));}
                catch(Exception unavailable){renders=new JSONObject();}
                try{topdowns=new JSONObject(new String(asset("maps/topdown/catalog.json"),StandardCharsets.UTF_8));}
                catch(Exception unavailable){topdowns=new JSONObject();}
                try{
                    JSONArray actors=new JSONArray(new String(asset("maps/actors/catalog.json"),StandardCharsets.UTF_8));
                    Map<Integer,Bitmap> renderings=new HashMap<>(),overheads=new HashMap<>();
                    for(int i=0;i<actors.length();i++){
                        JSONObject actor=actors.getJSONObject(i);
                        int pointer=(int)actor.getLong("pointer");
                        String front=actor.getString("threeDimensional");
                        String above=actor.getString("topdown");
                        byte[] frontBytes=asset(front);
                        byte[] aboveBytes=asset(above);
                        Bitmap frontImage=BitmapFactory.decodeByteArray(frontBytes,0,frontBytes.length);
                        Bitmap aboveImage=BitmapFactory.decodeByteArray(aboveBytes,0,aboveBytes.length);
                        if(frontImage!=null&&aboveImage!=null){renderings.put(pointer,frontImage);overheads.put(pointer,aboveImage);}
                    }
                    actorRenderings=Collections.unmodifiableMap(renderings);
                    actorOverheads=Collections.unmodifiableMap(overheads);
                }catch(Exception unavailable){actorRenderings=Collections.emptyMap();actorOverheads=Collections.emptyMap();}
                postInvalidate();
                Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
                Object memory=space.getField("ACHIEVEMENT_RAM").get(null);
                next.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class,space).newInstance(55355,memory);
                next.reader=new DragonQuarterState(next.client);
                next.worker.scheduleWithFixedDelay(()->poll(next),0,4,TimeUnit.MILLISECONDS);
            }catch(Exception error){status="Map package unavailable";postInvalidate();}
        });
    }

    @Override protected void onDetachedFromWindow(){
        Session old=session;session=null;if(old!=null)old.close();
        super.onDetachedFromWindow();
    }

    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();
        Object client;DragonQuarterState reader;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }

    private static final class SceneActor {
        final float x,elevation,y;
        final int pointer,type;
        SceneActor(float x,float elevation,float y,int pointer,int type){
            this.x=x;this.elevation=elevation;this.y=y;this.pointer=pointer;this.type=type;
        }
    }

    private static SceneActor[] parseActors(byte[] data,JSONArray bounds){
        if(data==null||bounds==null||bounds.length()!=4)return new SceneActor[0];
        ByteBuffer memory=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        java.util.ArrayList<SceneActor> found=new java.util.ArrayList<>();
        for(int slot=0;slot<DragonQuarterState.FIELD_COUNT;slot++){
            int at=slot*DragonQuarterState.FIELD_SIZE,pose=at+16;
            if(at+DragonQuarterState.FIELD_SIZE>data.length)break;
            if((data[at]&2)==0)continue;
            float x=memory.getFloat(pose),elevation=memory.getFloat(pose+4),y=memory.getFloat(pose+8);
            int pointer=memory.getInt(at+0xb0);
            if(pointer<0x1000000||pointer>=0x2000000||!Float.isFinite(x)||!Float.isFinite(elevation)||!Float.isFinite(y)
                    ||x<bounds.optDouble(0)-5||x>bounds.optDouble(2)+5
                    ||y<bounds.optDouble(1)-5||y>bounds.optDouble(3)+5)continue;
            found.add(new SceneActor(x,elevation,y,pointer,data[at+2]&255));
        }
        return found.toArray(new SceneActor[0]);
    }

    private static String hash(byte[] bytes)throws Exception {
        MessageDigest digest=MessageDigest.getInstance("SHA-256");
        StringBuilder out=new StringBuilder();for(byte b:digest.digest(bytes))out.append(String.format(Locale.US,"%02x",b&255));
        return out.toString();
    }

    private void poll(Session current){
        if(session!=current||!isShown())return;
        try{
            DragonQuarterState.Snapshot state=current.reader.readNative();
            if(state==null){
                if("Different game".equals(current.reader.status)){detected=false;liveState=null;liveMap=-1;sceneActors=new SceneActor[0];postInvalidate();}
                else connectionUnavailable(current.reader.status);
                return;
            }
            detected=true;lastConfirmedAt=SystemClock.elapsedRealtime();status="Breath of Fire: Dragon Quarter connected";
            int found=-1;boolean shared=false;
            for(int bank=0;bank<2;bank++){
                long address=bank==0?0x1ec4000L:0x1eca000L;byte[] geometry=state.geometry[bank];
                if(geometry==null)continue;
                byte[] prefix=java.util.Arrays.copyOf(geometry,64);String probe=address+":"+hash(prefix);
                Integer match=probes.get(probe);if(match==null)continue;
                if(probeCounts.get(probe)==1){found=match;break;}
                String signature=address+":"+hash(geometry);match=signatures.get(signature);
                if(match!=null){found=match;shared=signatureCounts.get(signature)>1;break;}
            }
            if(found<0&&liveMap>=0){found=liveMap;shared=liveShared;}
            liveShared=shared;
            if(found>=0){
                JSONObject room=maps.optJSONObject(found);JSONArray bounds=room==null?null:room.optJSONArray("bounds");
                if(bounds!=null&&bounds.length()==4&&Float.isFinite(state.x)&&Float.isFinite(state.elevation)&&Float.isFinite(state.z)
                        &&state.x>=bounds.optDouble(0)-5&&state.x<=bounds.optDouble(2)+5
                        &&state.z>=bounds.optDouble(1)-5&&state.z<=bounds.optDouble(3)+5){playerX=state.x;playerY=state.z;playerElevation=state.elevation;}
                else if(found!=liveMap){playerX=playerY=playerElevation=Float.NaN;}
                sceneActors=parseActors(state.actors,bounds);
            }
            int nextYaw=found==liveMap?cameraYawIndex:-1;
            if(found>=0&&renders!=null){
                JSONObject room=maps.optJSONObject(found);String key=room==null?"":room.optString("key");
                String area=key.contains("-")?key.substring(0,key.indexOf('-')):key;JSONObject render=renders.optJSONObject(area);
                if(render!=null&&render.optJSONArray("views")!=null){
                    float length=state.forwardX*state.forwardX+state.forwardZ*state.forwardZ;
                    if(Float.isFinite(length)&&Float.isFinite(state.pitch)&&length>.25f&&length<1.2f){
                        double degrees=Math.toDegrees(Math.atan2(state.forwardZ,state.forwardX));nextYaw=((int)Math.round((degrees+135.0)/90.0))&3;
                    }
                }else nextYaw=-1;
            }
            cameraYawIndex=nextYaw;
            if(found!=liveMap){liveMap=found;shownKey="";}
            liveState=state;postInvalidate();
        }catch(Exception unavailable){connectionUnavailable("RetroArch memory unavailable");}
    }

    private void connectionUnavailable(String message){
        if(lastConfirmedAt!=0&&SystemClock.elapsedRealtime()-lastConfirmedAt<1000)return;
        detected=false;liveMap=-1;playerX=Float.NaN;playerY=Float.NaN;playerElevation=Float.NaN;cameraYawIndex=-1;sceneActors=new SceneActor[0];liveState=null;status=message;postInvalidate();
    }

    private void text(Canvas canvas,String value,float x,float y,float size,int color){
        paint.setColor(color);paint.setStyle(Paint.Style.FILL);paint.setTextSize(size);paint.setTypeface(android.graphics.Typeface.MONOSPACE);
        canvas.drawText(value,x,y,paint);
    }

    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);float w=getWidth(),h=getHeight(),scale=Math.min(w/1240f,h/900f);
        canvas.drawColor(Color.rgb(2,7,17));
        DragonQuarterState.Snapshot state=liveState;
        if(state!=null&&state.mode==2&&!state.enemies.isEmpty())drawBattle(canvas,w,h,state);
        else drawMap(canvas,w,h,scale);
    }

    private void drawBattle(Canvas canvas,float w,float h,DragonQuarterState.Snapshot state){
        int count=state.enemies.size(),columns=count<=2?count:count<=6?3:4,rows=(count+columns-1)/columns;
        float scale=Math.min(w/1240f,h/1080f),margin=48*scale,gap=24*scale;
        float cellW=(w-2*margin-gap*(columns-1))/columns,cellH=Math.min(330*scale,(h-2*margin-gap*(rows-1))/rows);
        float fullH=rows*cellH+(rows-1)*gap,top=(h-fullH)/2;
        for(int i=0;i<count;i++){
            DragonQuarterState.Enemy enemy=state.enemies.get(i);int row=i/columns,column=i%columns;
            int rowCount=Math.min(columns,count-row*columns);float rowW=rowCount*cellW+(rowCount-1)*gap;
            float x=(w-rowW)/2+column*(cellW+gap),y=top+row*(cellH+gap);
            float cx=x+cellW/2,cy=y+cellH/2,nameSize=Math.min(38*scale,cellH*.18f);
            paint.setTypeface(android.graphics.Typeface.MONOSPACE);paint.setTextSize(nameSize);
            while(paint.measureText(enemy.name)>cellW-16*scale&&nameSize>16*scale){nameSize-=scale;paint.setTextSize(nameSize);}
            centered(canvas,enemy.name,cx,cy-46*scale,nameSize,Color.WHITE);
            centered(canvas,"Level "+enemy.level,cx,cy-8*scale,24*scale,Color.rgb(170,186,199));
            centered(canvas,"HP "+enemy.hp+" / "+enemy.maxHp,cx,cy+38*scale,30*scale,Color.rgb(100,224,241));
            float barW=Math.min(cellW-32*scale,330*scale),barY=cy+60*scale;
            paint.setColor(Color.rgb(32,47,62));canvas.drawRect(cx-barW/2,barY,cx+barW/2,barY+8*scale,paint);
            paint.setColor(Color.rgb(100,224,241));canvas.drawRect(cx-barW/2,barY,cx-barW/2+barW*enemy.hp/enemy.maxHp,barY+8*scale,paint);
        }
    }
    private void centered(Canvas canvas,String value,float x,float baseline,float size,int color){
        paint.setColor(color);paint.setStyle(Paint.Style.FILL);paint.setTypeface(android.graphics.Typeface.MONOSPACE);paint.setTextSize(size);
        canvas.drawText(value,x-paint.measureText(value)/2,baseline,paint);
    }

    private void drawMap(Canvas canvas,float w,float h,float scale){
        JSONArray catalog=maps;
        JSONObject entry=catalog==null?null:catalog.optJSONObject(liveMap);
        float left=28*scale,top=28*scale,bottom=h-30*scale;
        if(entry==null){text(canvas,catalog==null?"Loading room map":"Waiting for a playable room",left,top+35*scale,23*scale,Color.WHITE);return;}
        String key=entry.optString("key");
        String area=key.contains("-")?key.substring(0,key.indexOf('-')):key;
        JSONObject rendering=renders==null?null:renders.optJSONObject(area);
        JSONObject topdown=topdowns==null?null:topdowns.optJSONObject(key);
        boolean usableRendering=rendering!=null&&rendering.optBoolean("usable",true);
        boolean usableTopdown=topdown!=null&&topdown.optBoolean("usable",false);
        String style=DragonQuarterMapStyle.style(getContext());
        boolean threeDimensional="rendering".equals(style)&&usableRendering;
        boolean overhead="topdown".equals(style)&&usableTopdown;
        if(threeDimensional&&cameraYawIndex>=0){
            JSONArray views=rendering.optJSONArray("views");
            JSONObject selected=views==null?null:views.optJSONObject(cameraYawIndex);
            if(selected!=null&&selected.optBoolean("usable",false))rendering=selected;
        }
        if(threeDimensional&&unavailableImages.contains("rendering/"+rendering.optString("image",area))){
            rendering=renders.optJSONObject(area);
            if(unavailableImages.contains("rendering/"+rendering.optString("image",area)))threeDimensional=false;
        }
        if(overhead&&unavailableImages.contains("topdown/"+key))overhead=false;
        boolean mirrored3D=threeDimensional&&rendering.optBoolean("mirrored",false);
        String imageKey=threeDimensional?"rendering/"+rendering.optString("image",area)
                :overhead?"topdown/"+key:"collision/"+key;
        if(!imageKey.equals(shownKey)){
            shownKey=imageKey;shownMap=imageCache.get(imageKey);
            Session current=session;
            if(shownMap==null&&current!=null)current.worker.execute(()->{
                try{byte[] data=asset("maps/"+imageKey+".png");Bitmap image=BitmapFactory.decodeByteArray(data,0,data.length);
                    if(image==null)throw new java.io.IOException("Unable to decode map image");
                    imageCache.put(imageKey,image);
                    if(imageKey.equals(shownKey)){shownMap=image;postInvalidate();}
                }catch(Exception unavailable){
                    unavailableImages.add(imageKey);
                    if(imageKey.equals(shownKey)){shownKey="";postInvalidate();}
                }
            });
        }
        text(canvas,liveShared?"SHARED LAYOUT  "+key:key,left,top+25*scale,25*scale,Color.WHITE);
        if("rendering".equals(style)&&!usableRendering)
            text(canvas,"3D view unavailable for this room",left,top+48*scale,17*scale,Color.rgb(170,186,199));
        if("topdown".equals(style)&&!usableTopdown)
            text(canvas,"Top down view unavailable for this room",left,top+48*scale,17*scale,Color.rgb(170,186,199));
        Bitmap image=shownMap;
        boolean positionShown=false;
        if(image!=null){
            float availableW=w-2*left,availableH=bottom-top-38*scale;
            float ratio=Math.min(availableW/image.getWidth(),availableH/image.getHeight());
            float width=image.getWidth()*ratio,height=image.getHeight()*ratio;
            paint.setColor(Color.WHITE);paint.setFilterBitmap(threeDimensional||overhead);
            RectF destination=new RectF((w-width)/2,top+33*scale+(availableH-height)/2,(w+width)/2,top+33*scale+(availableH+height)/2);
            if(mirrored3D){
                canvas.save();canvas.scale(-1f,1f,destination.centerX(),destination.centerY());
                canvas.drawBitmap(image,null,destination,paint);canvas.restore();
            }else canvas.drawBitmap(image,null,destination,paint);
            JSONArray bounds=entry.optJSONArray("bounds");
            for(SceneActor actor:sceneActors){
                float[] marker=project(actor.x,actor.elevation,actor.y,threeDimensional,overhead,rendering,topdown,bounds,destination,ratio);
                if(marker==null||!destination.contains(marker[0],marker[1]))continue;
                float[] visible=marker;
                if(threeDimensional&&actorRenderings.containsKey(actor.pointer)){
                    float lift=(float)rendering.optDouble("actorLift",0);
                    if(lift>0){
                        float[] raised=project(actor.x,actor.elevation+lift,actor.y,true,false,
                                rendering,topdown,bounds,destination,ratio);
                        if(raised!=null&&destination.contains(raised[0],raised[1])){
                            paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2*scale);
                            paint.setColor(Color.rgb(100,224,241));
                            canvas.drawLine(marker[0],marker[1],raised[0],raised[1],paint);
                            paint.setStyle(Paint.Style.FILL);visible=raised;
                        }
                    }
                }
                drawActor(canvas,actor,visible[0],visible[1],scale,threeDimensional,overhead);
            }
            float[] marker=project(playerX,playerElevation,playerY,threeDimensional,overhead,rendering,topdown,bounds,destination,ratio);
            if(marker!=null&&destination.contains(marker[0],marker[1])){
                drawPlayer(canvas,marker[0],marker[1],scale);
                positionShown=true;
            }
        }
        if(image!=null&&!positionShown)text(canvas,"Position unavailable",left,h-12*scale,18*scale,Color.rgb(170,186,199));
    }

    private static float[] project(float x,float elevation,float y,boolean rendering,boolean overhead,
            JSONObject renderInfo,JSONObject topInfo,JSONArray bounds,RectF destination,float ratio){
        if(!Float.isFinite(x)||!Float.isFinite(y))return null;
        float pixelX,pixelY;
        if(rendering){
            if(!Float.isFinite(elevation))return null;
            float mapScale=(float)renderInfo.optDouble("scale");
            float minX=(float)renderInfo.optDouble("minX"),minY=(float)renderInfo.optDouble("minY");
            float worldX=x,worldY=y;
            if(renderInfo.has("viewForwardX")&&renderInfo.has("viewForwardZ")){
                float forwardX=(float)renderInfo.optDouble("viewForwardX");
                float forwardZ=(float)renderInfo.optDouble("viewForwardZ");
                float rightX=-forwardZ,rightZ=forwardX;
                float factor=.70710678f;
                worldX=-factor*((rightX+forwardX)*x+(rightZ+forwardZ)*y);
                worldY=-factor*((rightX-forwardX)*x+(rightZ-forwardZ)*y);
            }else if("left".equals(renderInfo.optString("viewYaw"))){worldX=y;worldY=-x;}
            pixelX=16f+(2.4f*(worldX+worldY)-minX)*mapScale;
            float planeYScale=(float)renderInfo.optDouble("planeYScale",1.35);
            float heightScale=(float)renderInfo.optDouble("heightScale",2.0);
            pixelY=16f+(planeYScale*(worldX-worldY)-heightScale*elevation-minY)*mapScale;
            if(renderInfo.optBoolean("mirrored",false))
                pixelX=(float)renderInfo.optDouble("width")-1f-pixelX;
        }else if(overhead){
            float mapScale=(float)topInfo.optDouble("scale");
            float minX=(float)topInfo.optDouble("minX"),minY=(float)topInfo.optDouble("minY");
            pixelX=16f+(x-minX)*mapScale;
            pixelY=16f+(y-minY)*mapScale;
            if(topInfo.optBoolean("rotated",false)){
                float oldX=pixelX;
                pixelX=(float)topInfo.optDouble("width")-1f-pixelY;
                pixelY=oldX;
            }
        }else{
            if(bounds==null||bounds.length()!=4)return null;
            float minX=(float)bounds.optDouble(0),minY=(float)bounds.optDouble(1);
            float rangeX=(float)bounds.optDouble(2)-minX,rangeY=(float)bounds.optDouble(3)-minY;
            if(rangeX<=0||rangeY<=0)return null;
            float mapScale=Math.min(5f,1800f/Math.max(rangeX,rangeY));
            pixelX=16f+(x-minX)*mapScale;
            pixelY=16f+(y-minY)*mapScale;
        }
        return new float[]{destination.left+pixelX*ratio,destination.top+pixelY*ratio};
    }

    private void drawActor(Canvas canvas,SceneActor actor,float x,float y,float scale,
            boolean threeDimensional,boolean overhead){
        Bitmap sprite=threeDimensional?actorRenderings.get(actor.pointer)
                :overhead?actorOverheads.get(actor.pointer):null;
        if(sprite!=null){
            float height=(threeDimensional?68f:45f)*scale;
            float width=height*sprite.getWidth()/sprite.getHeight();
            paint.setColor(Color.WHITE);paint.setFilterBitmap(true);paint.setStyle(Paint.Style.FILL);
            RectF destination=threeDimensional?new RectF(x-width/2f,y-height,x+width/2f,y)
                    :new RectF(x-width/2f,y-height/2f,x+width/2f,y+height/2f);
            canvas.drawBitmap(sprite,null,destination,paint);
            paint.setColor(Color.rgb(2,7,17));canvas.drawCircle(x,y,6*scale,paint);
            paint.setColor(Color.rgb(100,224,241));canvas.drawCircle(x,y,4*scale,paint);
            return;
        }
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.rgb(2,7,17));
        if(actor.type==1||actor.type==0x11){
            canvas.drawCircle(x,y,10*scale,paint);
            paint.setColor(Color.rgb(100,224,241));
            canvas.drawCircle(x,y,7*scale,paint);
        }else{
            canvas.drawRect(x-7*scale,y-7*scale,x+7*scale,y+7*scale,paint);
            paint.setColor(Color.rgb(192,184,150));
            canvas.drawRect(x-4*scale,y-4*scale,x+4*scale,y+4*scale,paint);
        }
    }

    private void drawPlayer(Canvas canvas,float x,float y,float scale){
        paint.setColor(Color.rgb(2,7,17));canvas.drawCircle(x,y,13*scale,paint);
        paint.setColor(Color.WHITE);canvas.drawCircle(x,y,10*scale,paint);
        paint.setColor(Color.rgb(255,180,62));canvas.drawCircle(x,y,7*scale,paint);
        text(canvas,"RYU",x+16*scale,y-12*scale,17*scale,Color.WHITE);
    }

    public boolean hasDetectedGame(){return detected;}
    @Override public HudTelemetry hudTelemetry(){
        return new HudTelemetry(status,"","",new boolean[0],Collections.emptyList());
    }
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    @Override public void onCompanionSettingsChanged(){shownKey="";invalidate();}
}
