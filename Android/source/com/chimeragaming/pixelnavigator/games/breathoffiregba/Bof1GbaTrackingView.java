package com.chimeragaming.pixelnavigator.games.breathoffiregba;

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
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;

/** Live cartridge layers and native character animations for BOF1 GBA USA. */
public final class Bof1GbaTrackingView extends View implements HudTelemetrySource {
    private static final String BASE="games/breath_of_fire_gba/";
    private static final String WORLD_ZOOM="game.breath_of_fire_gba.world_map_zoom";
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session session;
    private Update current,lastField;
    private int selectedEnemy;
    private float textScale=1;
    private boolean embedded,following=true;
    private volatile boolean showHidden=true,showPickups=true,showEntrances=true;
    private float zoom=1,panX,panY;
    private float worldZoom=1;
    private volatile Bof1GbaMap.Bounds requestedDetail;
    private String message="Waiting for gameplay";

    public Bof1GbaTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        refreshSettings();
        float saved=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).getFloat(WORLD_ZOOM,1);
        if(!Float.isNaN(saved)&&!Float.isInfinite(saved))worldZoom=Math.max(1,Math.min(16,saved));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();zoom=Math.max(1,Math.min(16,zoom*detector.getScaleFactor()));
                float ratio=scale()/old;panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;
                panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float x,float y){
                if(!pinch.isInProgress()){panX-=x;panY-=y;following=false;invalidate();}return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event){zoom=1;saveWorldZoom();following=true;center();invalidate();return true;}
        });
    }
    private byte[] asset(String name)throws Exception {
        InputStream stream;
        try{stream=getContext().getAssets().open(BASE+name);}catch(java.io.IOException absent){
            Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry");
            Object pack=registry.getMethod("find",Context.class,String.class).invoke(registry.getField("INSTANCE").get(null),getContext(),"breath_of_fire_gba");
            Class<?> store=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore");
            stream=(InputStream)store.getMethod("open",Context.class,Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack"),String.class,String.class)
                    .invoke(store.getField("INSTANCE").get(null),getContext(),pack,name,BASE+name);
        }
        try(InputStream input=stream;ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session next=new Session();session=next;
        next.worker.execute(()->{
            try{
                JSONObject catalog=new JSONObject(new String(asset("maps/catalog.json"),"UTF-8"));
                JSONArray banks=catalog.getJSONArray("banks");
                for(int i=0;i<banks.length();i++){
                    JSONObject bank=banks.getJSONObject(i);next.banks[i]=new Bof1GbaMap(asset(bank.getString("file")));
                    next.counts[i]=next.banks[i].layout.length;
                    JSONArray pointers=bank.getJSONArray("pointers");for(int j=0;j<4;j++)next.pointers[i][j]=pointers.getLong(j)+(j<2?2:0);
                }
                JSONArray areas=catalog.getJSONArray("maps");for(int i=0;i<areas.length();i++){
                    next.areas[i]=areas.getJSONObject(i);JSONArray treasures=next.areas[i].getJSONArray("treasures");
                    next.treasures[i]=new Bof1GbaMap.Treasure[treasures.length()];
                    for(int j=0;j<treasures.length();j++){
                        JSONObject item=treasures.getJSONObject(j);next.treasures[i][j]=new Bof1GbaMap.Treasure(item.getInt("x"),item.getInt("y"),item.getInt("flagByte"),item.getInt("flagBit"),item.getBoolean("wide"),item.getBoolean("openedTiles"));
                    }
                }
                JSONArray opened=catalog.getJSONArray("openedChestTiles");for(int i=0;i<4;i++)next.opened[i]=opened.getInt(i);
                next.templates=asset("sprites/templates.bin");
                JSONArray enemies=new JSONObject(new String(asset("battle/enemies.json"),"UTF-8")).getJSONArray("enemies");
                for(int i=0;i<enemies.length();i++)next.dex[i]=enemies.getJSONObject(i);
                next.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                if(session!=next){next.close();return;}next.reader=new Bof1GbaState(next.client);
                next.worker.scheduleWithFixedDelay(()->poll(next),0,12,TimeUnit.MILLISECONDS);
            }catch(Exception unavailable){publish(next,new Update("Map package unavailable"));}
        });
    }
    private static boolean bankMatches(Session session,Bof1GbaState.Snapshot state)throws Exception {
        JSONObject area=session.areas[state.map];
        if(area.getInt("bank")!=state.bank||area.getInt("type")!=state.type)return false;
        for(int i=0;i<4;i++){
            int offset=0xfc+i*4;long pointer=Bof1GbaState.half(state.globals,offset)|((long)Bof1GbaState.half(state.globals,offset+2)<<16);
            if(pointer!=session.pointers[state.bank][i])return false;
        }
        return true;
    }
    private void poll(Session next){
        if(session!=next)return;
        try{
            Bof1GbaState.Snapshot state=next.reader.readScene(next.counts);
            if(state==null){
                if(next.reader.status.equals("Game menu")||next.reader.status.startsWith("Loading")||android.os.SystemClock.uptimeMillis()-next.lastValid>350)publish(next,new Update(next.reader.status));return;
            }
            if(state.battle){
                if(next.battleLast==null||!Arrays.equals(next.battleLast.vram,state.vram)||!Arrays.equals(next.battleLast.palette,state.palette)||!Arrays.equals(next.battleLast.io,state.io)
                    ||next.battleLast.cameraX!=state.cameraX||next.battleLast.cameraY!=state.cameraY)
                    next.battleScene=new Scene(Bof1GbaBattle.arena(state),new int[0]);
                next.battleLast=state;List<DrawActor> actors=new ArrayList<>();
                for(Bof1GbaState.Actor actor:state.actors){Bof1GbaMap.Sprite sprite=Bof1GbaMap.sprite(state,actor,next.templates);if(sprite!=null)actors.add(new DrawActor(actor,sprite));}
                Collections.sort(actors,Comparator.comparingInt(actor->actor.state.y));
                next.lastValid=android.os.SystemClock.uptimeMillis();publish(next,new Update(state,next.battleScene,actors,next.dex));return;
            }
            if(!bankMatches(next,state)){publish(next,new Update("Loading map"));return;}
            next.battleLast=null;next.battleScene=null;
            Bof1GbaMap map=next.banks[state.bank];
            boolean variant=map.captureWorld(state);
            int[] animated=map.animatedTiles(state);
            boolean changed=next.last==null||next.last.map!=state.map||next.last.bank!=state.bank;
            Bof1GbaMap.Bounds bounds=changed?map.bounds(state):next.scene.bounds;
            if(!bounds.contains(state.x,state.y)){bounds=map.bounds(state);changed=true;}
            if(changed||variant||!sameMapResources(next.last,state)||!Arrays.equals(next.scene.animated,animated)){
                Bof1GbaMap.Raster raster=map.render(state,bounds,animated,next.treasures[state.map],next.opened);
                next.scene=new Scene(raster,animated);next.last=state;
            }
            Bof1DrWarp.poll(getContext(),next.client,state);
            Bof1GbaMap.Bounds detailBounds=state.map==0?requestedDetail:null;
            if(detailBounds==null){next.detail=null;next.detailLast=null;}
            else if(next.detail==null||variant||!sameBounds(next.detail.bounds,detailBounds)||!sameMapResources(next.detailLast,state)||!Arrays.equals(next.detail.animated,animated)){
                next.detail=new Scene(map.render(state,detailBounds,animated,next.treasures[state.map],next.opened),animated);next.detailLast=state;
            }
            List<DrawActor> actors=new ArrayList<>();
            for(Bof1GbaState.Actor actor:state.actors){
                if(!bounds.contains(actor.x,actor.y))continue;
                Bof1GbaMap.Sprite sprite=Bof1GbaMap.sprite(state,actor,next.templates);
                if(sprite!=null)actors.add(new DrawActor(actor,sprite));
            }
            Collections.sort(actors,Comparator.comparingInt(actor->actor.state.y));
            List<Pickup> items=new ArrayList<>();JSONArray pickups=next.areas[state.map].getJSONArray("pickups");
            for(int i=0;i<pickups.length();i++){
                JSONObject value=pickups.getJSONObject(i);int flag=value.getInt("flag"),x=value.getInt("x"),y=value.getInt("y");
                if(showHidden&&bounds.contains(x,y)&&!state.collected(flag))items.add(new Pickup(x,y,16));
            }
            if(showPickups)for(Bof1GbaMap.Treasure treasure:next.treasures[state.map])if(bounds.contains(treasure.x,treasure.y)&&!state.treasureCollected(treasure.flagByte,treasure.flagBit))items.add(new Pickup(treasure.x,treasure.y,treasure.width));
            next.lastValid=android.os.SystemClock.uptimeMillis();Update update=new Update(state,next.scene,actors,items);update.detail=next.detail;
            update.entrances=next.areas[state.map].optJSONArray("exits");publish(next,update);
        }catch(Exception unavailable){if(android.os.SystemClock.uptimeMillis()-next.lastValid>350)publish(next,new Update("Connection interrupted"));}
    }
    private static boolean sameMapResources(Bof1GbaState.Snapshot a,Bof1GbaState.Snapshot b){
        return Arrays.equals(a.tiles,b.tiles)&&Arrays.equals(a.low,b.low)&&Arrays.equals(a.patches,b.patches)
            &&Arrays.equals(a.changes,b.changes)&&Arrays.equals(a.grid,b.grid)&&Arrays.equals(a.treasureFlags,b.treasureFlags)
            &&Arrays.equals(Arrays.copyOf(a.palette,512),Arrays.copyOf(b.palette,512))
            &&a.globals[0x176]==b.globals[0x176]&&a.globals[0x1e8c]==b.globals[0x1e8c]
            &&((Bof1GbaState.half(a.globals,0x132)-Bof1GbaState.half(a.globals,0xe2))&8191)==((Bof1GbaState.half(b.globals,0x132)-Bof1GbaState.half(b.globals,0xe2))&8191)
            &&((Bof1GbaState.half(a.globals,0x136)-Bof1GbaState.half(a.globals,0xe6))&65535)==((Bof1GbaState.half(b.globals,0x136)-Bof1GbaState.half(b.globals,0xe6))&65535);
    }
    private void publish(Session next,Update update){
        next.pending=update;
        if(next.queued.compareAndSet(false,true))postOnAnimation(()->{
            Update latest=next.pending;next.queued.set(false);if(session!=next)return;
            apply(latest);
        });
    }
    private void apply(Update latest){
            if(latest.state==null){
                message=latest.message;
                if(message.startsWith("Loading")){
                    if(current!=null&&current.state.battle&&message.equals("Loading map")){current=lastField;zoom=isWorldMap()?worldZoom:1;following=true;center();}
                }else if(message.equals("Game menu")){
                    if(current!=null&&current.state.battle){current=lastField;zoom=isWorldMap()?worldZoom:1;following=true;center();}
                }else if(!message.equals("Connection interrupted")){saveWorldZoom();current=null;lastField=null;}
                invalidate();return;
            }
            boolean transition=current==null||current.state.map!=latest.state.map||current.state.battle!=latest.state.battle;
            boolean moved=current==null||current.state.x!=latest.state.x||current.state.y!=latest.state.y;
            int selectedSlot=-1;
            if(!transition&&latest.state.battle&&selectedEnemy<current.state.enemies.size())selectedSlot=current.state.enemies.get(selectedEnemy).slot;
            if(transition)saveWorldZoom();
            current=latest;message=latest.state.battle?"Battle":"Live";
            selectedEnemy=Math.max(0,Math.min(selectedEnemy,latest.state.enemies.size()-1));
            if(selectedSlot>=0)for(int i=0;i<latest.state.enemies.size();i++)if(latest.state.enemies.get(i).slot==selectedSlot){selectedEnemy=i;break;}
            if(!latest.state.battle)lastField=latest;
            if(transition){zoom=isWorldMap()?worldZoom:1;following=true;selectedEnemy=0;}if(moved)following=true;if(following)center();invalidate();
    }
    private static boolean sameBounds(Bof1GbaMap.Bounds a,Bof1GbaMap.Bounds b){return a.x==b.x&&a.y==b.y&&a.width==b.width&&a.height==b.height;}
    private void requestWorldDetail(Bof1GbaMap.Bounds bounds,float scale){
        if(!isWorldMap()||zoom<=1){requestedDetail=null;return;}
        int x=Math.max(bounds.x,((int)Math.floor(-panX/scale)-16)&~7);
        int y=Math.max(bounds.y,((int)Math.floor((dp(36)-panY)/scale)-16)&~7);
        int right=Math.min(bounds.x+bounds.width,((int)Math.ceil((getWidth()-panX)/scale)+23)&~7);
        int bottom=Math.min(bounds.y+bounds.height,((int)Math.ceil((getHeight()-panY)/scale)+23)&~7);
        if(right<=x||bottom<=y||Math.max(right-x,bottom-y)>4096){requestedDetail=null;return;}
        Bof1GbaMap.Bounds next=new Bof1GbaMap.Bounds(x,y,right-x,bottom-y);
        if(requestedDetail==null||!sameBounds(requestedDetail,next))requestedDetail=next;
    }
    private void drawDetail(Canvas canvas,boolean front,float scale,Bof1GbaMap.Bounds bounds){
        Scene detail=current.detail;if(detail==null)return;
        float x=panX+(detail.bounds.x-bounds.x)*scale,y=panY+(detail.bounds.y-bounds.y)*scale;
        canvas.drawBitmap(front?detail.front:detail.back,null,new RectF(x,y,x+detail.bounds.width*scale,y+detail.bounds.height*scale),paint);
    }
    private boolean isWorldMap(){return current!=null&&!current.state.battle&&current.state.map==0;}
    private void saveWorldZoom(){
        if(!isWorldMap()||worldZoom==zoom)return;
        worldZoom=zoom;
        getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).edit().putFloat(WORLD_ZOOM,worldZoom).apply();
    }
    private float dp(float value){return value*getResources().getDisplayMetrics().density;}
    private float scale(){return current==null?1:zoom*Math.min(getWidth()/(float)current.scene.bounds.width,Math.max(1,getHeight()-dp(36))/(float)current.scene.bounds.height);}
    private void center(){
        if(current==null)return;Bof1GbaMap.Bounds b=current.scene.bounds;float s=scale();
        if(zoom<=1.001f){panX=(getWidth()-b.width*s)/2;panY=dp(36)+(getHeight()-dp(36)-b.height*s)/2;}
        else{panX=getWidth()/2f-(current.state.x-b.x)*s;panY=getHeight()/2f-(current.state.y-b.y-12)*s;}
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);if(current==null){
            if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(18));paint.setTextAlign(Paint.Align.CENTER);canvas.drawText(message,getWidth()/2f,getHeight()/2f,paint);}return;
        }
        if(current.state.battle){drawBattle(canvas);postInvalidateOnAnimation();return;}
        Bof1GbaMap.Bounds b=current.scene.bounds;float s=scale();
        requestWorldDetail(b,s);
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setFilterBitmap(false);
        canvas.save();canvas.clipRect(0,dp(36),getWidth(),getHeight());
        RectF map=new RectF(panX,panY,panX+b.width*s,panY+b.height*s);
        canvas.drawBitmap(current.scene.back,null,map,paint);
        drawDetail(canvas,false,s,b);
        for(DrawActor actor:current.actors){
            float x=panX+(actor.state.x+actor.art.x-b.x)*s,y=panY+(actor.state.y+actor.art.y-b.y)*s;
            canvas.drawBitmap(actor.image,null,new RectF(x,y,x+actor.art.width*s,y+actor.art.height*s),paint);
        }
        canvas.save();
        if(current.detail!=null){Bof1GbaMap.Bounds detail=current.detail.bounds;float dx=panX+(detail.x-b.x)*s,dy=panY+(detail.y-b.y)*s;canvas.clipOutRect(dx,dy,dx+detail.width*s,dy+detail.height*s);}
        canvas.drawBitmap(current.scene.front,null,map,paint);canvas.restore();
        drawDetail(canvas,true,s,b);
        float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setAlpha((int)(100+100*pulse));
        for(DrawActor actor:current.actors)if(actor.state.player){
            paint.setColor(Color.rgb(86,224,245));paint.setAlpha((int)(100+100*pulse));
            float x=panX+(actor.state.x+actor.art.x+actor.art.width/2f-b.x)*s;
            float y=panY+(actor.state.y+actor.art.y+actor.art.height/2f-b.y)*s;
            canvas.drawCircle(x,y,Math.max(dp(10),Math.max(actor.art.width,actor.art.height)*s/2)+dp(2*pulse),paint);
        }
        paint.setColor(Color.rgb(255,210,70));paint.setAlpha((int)(100+100*pulse));
        for(Pickup item:current.items)canvas.drawCircle(panX+(item.x+item.width/2f-b.x)*s,panY+(item.y+8-b.y)*s,Math.max(dp(7),item.width/2f*s)+dp(2*pulse),paint);
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);canvas.restore();
        if(showEntrances)drawEntrances(canvas,b,s);
        paint.setColor(Color.rgb(2,7,17));canvas.drawRect(0,0,getWidth(),dp(36),paint);
        paint.setColor(Color.WHITE);paint.setTextAlign(Paint.Align.LEFT);paint.setTextSize(dp(14));
        canvas.drawText(name(current.state.map),dp(12),dp(23),paint);
        paint.setTextAlign(Paint.Align.RIGHT);paint.setTextSize(dp(10));paint.setColor(Color.rgb(162,191,204));
        if(getWidth()>dp(360))canvas.drawText("Pinch to zoom - double-tap to fit",getWidth()-dp(12),dp(23),paint);
        postInvalidateOnAnimation();
    }
    private List<Bof1GbaState.Enemy> groups(){
        List<Bof1GbaState.Enemy> result=new ArrayList<>();boolean[] seen=new boolean[128];
        for(Bof1GbaState.Enemy enemy:current.state.enemies)if(!seen[enemy.id]){seen[enemy.id]=true;result.add(enemy);}return result;
    }
    private float panelLeft(){return getWidth()-Math.min(dp(250),getWidth()*.34f);}
    private void text(Canvas canvas,String value,float x,float y,float size,int color){
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setTextAlign(Paint.Align.LEFT);paint.setTextSize(dp(size*textScale));paint.setColor(color);
        canvas.drawText(value,x,y,paint);
    }
    private void drawBattle(Canvas canvas){
        textScale=1;float left=panelLeft(),top=dp(36),width=left,height=getHeight()-top;
        float scale=Math.min(width/240f,height/160f),x=(width-240*scale)/2,y=top+(height-160*scale)/2;
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setFilterBitmap(false);
        canvas.drawBitmap(current.scene.back,null,new RectF(x,y,x+240*scale,y+160*scale),paint);
        Bof1GbaMap.Bounds bounds=current.scene.bounds;
        canvas.save();canvas.clipRect(x,y,x+240*scale,y+160*scale);
        for(DrawActor actor:current.actors){
            float ax=x+(actor.state.x+actor.art.x-bounds.x)*scale,ay=y+(actor.state.y+actor.art.y-bounds.y)*scale;
            canvas.drawBitmap(actor.image,null,new RectF(ax,ay,ax+actor.art.width*scale,ay+actor.art.height*scale),paint);
        }
        for(DrawActor actor:current.actors)if(actor.state.enemySlot>=0){
            for(Bof1GbaState.Enemy enemy:current.state.enemies)if(enemy.slot==actor.state.enemySlot){
                drawHpBar(canvas,actor,enemy,x,y,scale,bounds);break;
            }
        }
        canvas.restore();
        paint.setColor(Color.rgb(2,7,17));canvas.drawRect(0,0,getWidth(),top,paint);
        text(canvas,"BATTLEDEX",dp(12),dp(23),14,Color.WHITE);
        paint.setColor(Color.argb(235,16,24,29));canvas.drawRect(left,top,getWidth(),getHeight(),paint);
        textScale=Math.max(.65f,Math.min(1,(height-dp(76))/dp(344)));
        List<Bof1GbaState.Enemy> enemies=current.state.enemies;if(enemies.isEmpty()){text(canvas,"Battle ending",left+dp(12),top+dp(28),14,Color.WHITE);return;}
        selectedEnemy=Math.min(selectedEnemy,enemies.size()-1);Bof1GbaState.Enemy enemy=enemies.get(selectedEnemy);
        int count=0;for(Bof1GbaState.Enemy other:enemies)if(other.id==enemy.id)count++;
        float px=left+dp(12),py=top+dp(28)*textScale,line=dp(28)*textScale;int muted=Color.rgb(172,195,203);
        text(canvas,enemy.name+"  x"+count,px,py,15,Color.WHITE);py+=line;
        text(canvas,"LVL "+enemy.level+"    ENEMY "+(selectedEnemy+1)+" / "+enemies.size(),px,py,11,muted);py+=line;
        text(canvas,"HP   "+enemy.hp+" / "+enemy.maxHp,px,py,12,Color.WHITE);py+=line;
        text(canvas,"AP   "+enemy.ap+" / "+enemy.maxAp,px,py,12,Color.WHITE);py+=line*1.4f;
        text(canvas,"PWR "+enemy.power+"   DEF "+enemy.defense,px,py,11,muted);py+=line;
        text(canvas,"AGI "+enemy.speed,px,py,11,muted);py+=line*1.4f;
        JSONObject entry=current.dex==null?null:current.dex[enemy.id];
        if(entry!=null){
            text(canvas,"EXP EACH   "+entry.optInt("xp"),px,py,12,Color.WHITE);py+=line;
            text(canvas,"Zenny EACH   "+entry.optInt("zenny"),px,py,12,Color.WHITE);py+=line*1.4f;
            text(canvas,"POSSIBLE DROPS",px,py,11,muted);py+=line;
            JSONArray drops=entry.optJSONArray("drops");
            if(drops==null||drops.length()==0){text(canvas,"None",px,py,12,Color.WHITE);py+=line;}
            else for(int i=0;i<drops.length();i++){text(canvas,drops.optString(i),px,py,12,Color.WHITE);py+=line;}
        }
        if(enemies.size()>1){
            float buttonY=getHeight()-dp(54);paint.setColor(Color.rgb(38,66,79));canvas.drawRoundRect(new RectF(px,buttonY,getWidth()-dp(12),getHeight()-dp(12)),dp(5),dp(5),paint);
            text(canvas,"NEXT ENEMY",px+dp(10),getHeight()-dp(27),12,Color.WHITE);
        }
    }
    private String name(int map){return Bof1DrWarp.label(getContext(),map);}
    private void drawHpBar(Canvas canvas,DrawActor actor,Bof1GbaState.Enemy enemy,float x,float y,float scale,Bof1GbaMap.Bounds bounds){
        float width=Math.max(dp(44),Math.min(dp(76),actor.art.width*scale));
        float center=x+(actor.state.x+actor.art.x+actor.art.width/2f-bounds.x)*scale;
        float left=Math.max(x+dp(2),Math.min(x+240*scale-width-dp(2),center-width/2));
        float top=Math.max(y+dp(13),y+(actor.state.y+actor.art.y-bounds.y)*scale-dp(8));
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setColor(Color.rgb(18,23,27));
        canvas.drawRect(left-dp(1),top-dp(1),left+width+dp(1),top+dp(5),paint);
        paint.setColor(Color.rgb(75,25,28));canvas.drawRect(left,top,left+width,top+dp(4),paint);
        float fraction=enemy.maxHp>0?Math.max(0,Math.min(1,enemy.hp/(float)enemy.maxHp)):0;
        paint.setColor(Color.rgb(227,45,49));canvas.drawRect(left,top,left+width*fraction,top+dp(4),paint);
        String label=enemy.hp+" / "+enemy.maxHp;
        paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(dp(9));paint.setStrokeWidth(dp(2));
        paint.setStyle(Paint.Style.STROKE);paint.setColor(Color.BLACK);canvas.drawText(label,left+width/2,top-dp(3),paint);
        paint.setStyle(Paint.Style.FILL);paint.setColor(Color.WHITE);canvas.drawText(label,left+width/2,top-dp(3),paint);
    }
    private void drawEntrances(Canvas canvas,Bof1GbaMap.Bounds bounds,float scale){
        if(current.entrances==null)return;
        canvas.save();canvas.clipRect(0,dp(36),getWidth(),getHeight());
        List<float[]> placed=new ArrayList<>();
        for(int i=0;i<current.entrances.length();i++){
            JSONObject entry=current.entrances.optJSONObject(i);if(entry==null)continue;
            int wx=entry.optInt("x"),wy=entry.optInt("y");if(!bounds.contains(wx,wy))continue;
            float x=panX+(wx-bounds.x)*scale,y=panY+(wy-8-bounds.y)*scale;
            boolean duplicate=false;for(float[] point:placed)if(Math.abs(x-point[0])<dp(12)&&Math.abs(y-point[1])<dp(12)){duplicate=true;break;}
            if(duplicate)continue;placed.add(new float[]{x,y});
            paint.setStyle(Paint.Style.FILL);paint.setAlpha(235);paint.setColor(Color.rgb(2,7,17));canvas.drawCircle(x,y,dp(8),paint);
            paint.setAlpha(255);paint.setColor(Color.rgb(86,224,245));paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(dp(11));
            canvas.drawText("E",x,y+dp(4),paint);
        }canvas.restore();
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(current!=null&&current.state.battle){if(event.getActionMasked()==MotionEvent.ACTION_UP){
            if(event.getX()>=panelLeft()&&event.getY()>=getHeight()-dp(60)){int size=current.state.enemies.size();if(size>1)selectedEnemy=(selectedEnemy+1)%size;invalidate();}performClick();}return true;}
        pinch.onTouchEvent(event);gestures.onTouchEvent(event);
        if(event.getActionMasked()==MotionEvent.ACTION_UP||event.getActionMasked()==MotionEvent.ACTION_CANCEL)saveWorldZoom();
        if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){saveWorldZoom();Session old=session;session=null;if(old!=null)old.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return current!=null;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    private void refreshSettings(){
        android.content.SharedPreferences preferences=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);
        showHidden=preferences.getBoolean("game.breath_of_fire_gba.show_hidden_items",true);
        showPickups=preferences.getBoolean("game.breath_of_fire_gba.show_pickup_items",true);
        showEntrances=preferences.getBoolean("game.breath_of_fire_gba.show_entrances",true);
    }
    @Override public void onCompanionSettingsChanged(){refreshSettings();invalidate();}
    @Override public HudTelemetry hudTelemetry(){return new HudTelemetry(message,current==null?"":current.state.battle?battleNames():name(current.state.map)+" X "+current.state.x+" Y "+current.state.y,current==null?"":current.state.battle?current.state.enemies.size()+(current.state.enemies.size()==1?" Enemy":" Enemies"):current.items.size()+" Items Unclaimed",new boolean[0],Collections.emptyList());}
    private String battleNames(){StringBuilder names=new StringBuilder();for(Bof1GbaState.Enemy enemy:groups()){if(names.length()>0)names.append(", ");names.append(enemy.name);}return names.toString();}
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        final Bof1GbaMap[] banks=new Bof1GbaMap[9];final int[] counts=new int[9];final long[][] pointers=new long[9][4];final JSONObject[] areas=new JSONObject[496];
        final Bof1GbaMap.Treasure[][] treasures=new Bof1GbaMap.Treasure[496][];final int[] opened=new int[4];
        final JSONObject[] dex=new JSONObject[128];Bof1GbaState.Snapshot battleLast;Scene battleScene;
        Object client;Bof1GbaState reader;byte[] templates;Bof1GbaState.Snapshot last,detailLast;Scene scene,detail;long lastValid;volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
    private static final class Scene {
        final Bof1GbaMap.Bounds bounds;final Bitmap back,front;final int[] animated;
        Scene(Bof1GbaMap.Raster raster,int[] animated){bounds=raster.bounds;this.animated=animated;back=Bitmap.createBitmap(raster.back,raster.width,raster.height,Bitmap.Config.ARGB_8888);front=Bitmap.createBitmap(raster.front,raster.width,raster.height,Bitmap.Config.ARGB_8888);}
    }
    private static final class DrawActor {
        final Bof1GbaState.Actor state;final Bof1GbaMap.Sprite art;final Bitmap image;
        DrawActor(Bof1GbaState.Actor state,Bof1GbaMap.Sprite art){this.state=state;this.art=art;image=Bitmap.createBitmap(art.pixels,art.width,art.height,Bitmap.Config.ARGB_8888);}
    }
    private static final class Pickup {final int x,y,width;Pickup(int x,int y,int width){this.x=x;this.y=y;this.width=width;}}
    private static final class Update {
        Scene detail;
        JSONArray entrances;
        final Bof1GbaState.Snapshot state;final Scene scene;final List<DrawActor> actors;final List<Pickup> items;final String message;final JSONObject[] dex;
        Update(String message){dex=null;state=null;scene=null;actors=Collections.emptyList();items=Collections.emptyList();this.message=message;}
        Update(Bof1GbaState.Snapshot state,Scene scene,List<DrawActor> actors,List<Pickup> items){dex=null;this.state=state;this.scene=scene;this.actors=actors;this.items=items;message="Live";}
        Update(Bof1GbaState.Snapshot state,Scene scene,List<DrawActor> actors,JSONObject[] dex){this.state=state;this.scene=scene;this.actors=actors;this.dex=dex;items=Collections.emptyList();message="Battle";}
    }
}
