package com.chimeragaming.pixelnavigator.games.supermariodeluxe;

import android.content.Context;
import com.chimeragaming.pixelnavigator.ui.GameAssetArchive;
import android.content.SharedPreferences;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.*;

/** Original Deluxe stage maps and live Game Boy level position. */
public final class MarioDeluxeTrackingView extends View implements HudTelemetrySource {
    private static final String PACKAGE="games/super_mario_bros_deluxe/maps/super_mario_bros_deluxe_maps_v1.1.zip";
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private Update current;
    private boolean embedded,detected,worldView=true,following=true;
    private String message="Waiting for Super Mario Bros. Deluxe",detail="";
    private float levelZoom,worldZoom,panX,panY;
    private Bitmap selectedMap,worldMap,mario;
    private final Bitmap[][] marioFrames=new Bitmap[2][4];
    private final Bitmap[][] actorFrames=new Bitmap[256][2];
    private final HashMap<String,Bitmap> itemIcons=new HashMap<>();
    private Bitmap poleFlag,castleFlag;
    private boolean facingLeft;
    private long lastMoveAt;
    private final SharedPreferences preferences;

    public MarioDeluxeTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        preferences=context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);
        levelZoom=preferences.getFloat("mario_deluxe.level_zoom",1f);
        worldZoom=preferences.getFloat("mario_deluxe.world_zoom",1f);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();
                if(worldView){worldZoom=Math.max(.5f,Math.min(8f,worldZoom*detector.getScaleFactor()));
                    preferences.edit().putFloat("mario_deluxe.world_zoom",worldZoom).apply();}
                else{levelZoom=Math.max(.35f,Math.min(12f,levelZoom*detector.getScaleFactor()));
                    preferences.edit().putFloat("mario_deluxe.level_zoom",levelZoom).apply();}
                float ratio=scale()/old;panX=detector.getFocusX()-(detector.getFocusX()-panX)*ratio;
                panY=detector.getFocusY()-(detector.getFocusY()-panY)*ratio;
                if(!worldView)center();else following=false;
                invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){
                if(pinch.isInProgress())return true;
                if(worldView){panX-=dx;panY-=dy;following=false;}
                invalidate();return true;
            }
            @Override public boolean onDoubleTap(MotionEvent e){
                if(worldView){worldZoom=1f;preferences.edit().putFloat("mario_deluxe.world_zoom",1f).apply();}
                else{levelZoom=1f;preferences.edit().putFloat("mario_deluxe.level_zoom",1f).apply();}
                following=true;center();invalidate();
                return true;
            }
        });
    }

    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try {
                android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
                byte[] catalog=readPackage("maps/catalog.json");
                if(catalog==null)throw new IOException("No Mario map package");
                JSONArray levels=new JSONObject(new String(catalog,"UTF-8")).getJSONArray("levels");
                for(int i=0;i<levels.length();i++){
                    JSONObject level=levels.getJSONObject(i);
                    session.levels.put(key(level.getString("group"),level.getInt("id")),level);
                }
                JSONArray rooms=new JSONObject(new String(catalog,"UTF-8")).optJSONArray("sublevels");
                if(rooms!=null)for(int i=0;i<rooms.length();i++){
                    JSONObject room=rooms.getJSONObject(i);
                    session.rooms.put(key(room.getString("group"),room.getInt("id")),room);
                }
                loadSpriteFrames();
                Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
                session.client=type.getConstructor().newInstance();
                session.read=type.getMethod("readBatch",List.class,long.class);
                session.pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,12,TimeUnit.MILLISECONDS);
            }catch(Exception error){post(()->{if(active==session){message="Mario maps unavailable";invalidate();}});}
        });
    }

    private static String key(String group,int id){return group+":"+id;}
    private void loadSpriteFrames()throws IOException {
        HashMap<String,Bitmap> images=new HashMap<>();
        try(GameAssetArchive zip=new GameAssetArchive(getContext(),PACKAGE)){
            ZipEntry entry;
            while((entry=zip.getNextEntry())!=null){
                String name=entry.getName();
                if(!name.endsWith(".png") || !(name.startsWith("maps/mario") || name.startsWith("maps/actors/") || name.startsWith("maps/items/") || name.startsWith("maps/flags/")))continue;
                ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[4096];
                for(int n;(n=zip.read(buffer))!=-1;)out.write(buffer,0,n);
                byte[] data=out.toByteArray();
                Bitmap bitmap=BitmapFactory.decodeByteArray(data,0,data.length);
                if(bitmap==null)continue;
                if(name.equals("maps/flags/pole.png")){poleFlag=bitmap;continue;}
                if(name.equals("maps/flags/castle.png")){castleFlag=bitmap;continue;}
                if(name.startsWith("maps/items/")){
                    itemIcons.put(name.substring("maps/items/".length(),name.length()-4),bitmap);
                    continue;
                }
                if(!name.startsWith("maps/actors/")){images.put(name,bitmap);continue;}
                String stem=name.substring("maps/actors/".length(),name.length()-4);
                int separator=stem.indexOf('_');if(separator<1)continue;
                try{
                    int id=Integer.parseInt(stem.substring(0,separator));
                    int pose=Integer.parseInt(stem.substring(separator+1));
                    if(id<0 || id>=actorFrames.length || pose<0 || pose>=2)continue;
                    actorFrames[id][pose]=bitmap;
                }catch(NumberFormatException ignored){}
            }
        }
        mario=images.get("maps/mario.png");
        for(int size=0;size<2;size++)for(int pose=0;pose<4;pose++){
            String name=(size==0?"small":"big")+"_"+(pose==0?"idle":pose==3?"jump":"walk_"+(pose-1));
            marioFrames[size][pose]=images.get("maps/mario_"+name+".png");
        }
    }
    private byte[] readPackage(String name)throws IOException {
        try(GameAssetArchive zip=new GameAssetArchive(getContext(),PACKAGE)){
            ZipEntry entry;
            while((entry=zip.getNextEntry())!=null)if(entry.getName().equals(name)){
                ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];
                for(int n;(n=zip.read(buffer))!=-1;)out.write(buffer,0,n);
                return out.toByteArray();
            }
        }
        return null;
    }

    @SuppressWarnings("unchecked") private void poll(Session session){
        if(active!=session || !isShown())return;
        try {
            List<Object> requests=new ArrayList<>();
            requests.add(session.pair.newInstance(0x134L,16));
            requests.add(session.pair.newInstance(0xC160L,160));
            requests.add(session.pair.newInstance(0xFFA7L,20));
            requests.add(session.pair.newInstance(0xFF70L,1));
            requests.add(session.pair.newInstance(0xD000L,90));
            requests.add(session.pair.newInstance(0xD11DL,15));
            requests.add(session.pair.newInstance(0xC1C1L,16));
            Map<Long,byte[]> values=(Map<Long,byte[]>)session.read.invoke(session.client,requests,180L);
            byte[] header=values.get(0x134L),ram=values.get(0xC160L),high=values.get(0xFFA7L);
            if(header==null || header.length<16 || header[0]!='M' || header[1]!='A' || header[2]!='R' || header[3]!='I' || header[4]!='O'){
                post(()->{if(active==session){detected=false;message="Start Super Mario Bros. Deluxe";invalidate();}});return;
            }
            if(ram==null || ram.length<160 || high==null || high.length<20)return;
            int mode=u(high,14),stage=u(ram,3),sublevel=u(ram,2),x=u(high,0)|(u(high,1)<<8);
            int y=u(high,2)|(u(high,3)<<8),cameraX=u(high,17)|(u(high,18)<<8),cameraY=u(high,19);
            byte[] bank=values.get(0xFF70L),sprites=values.get(0xD000L),itemTypes=values.get(0xD11DL),player=values.get(0xC1C1L);
            boolean spriteBank=bank!=null && bank.length>0 && (u(bank,0)&7)<=1;
            JSONArray liveSprites=new JSONArray();
            if(spriteBank && sprites!=null && sprites.length>=90 && mode==0x0B){
                for(int i=0;i<15;i++){
                    int status=u(sprites,i),id=u(sprites,15+i);
                    if((status==0 && id!=10) || id==0 || id==1 || id==13 || id==14 || id==29)continue;
                    int sx=u(sprites,30+i)|(u(sprites,45+i)<<8);
                    int sy=u(sprites,60+i)|(u(sprites,75+i)<<8);
                    if(sx<mapXFloor(x) || sx>x+512 || sy>255)continue;
                    JSONObject actor=new JSONObject();actor.put("x",sx);actor.put("y",sy);actor.put("id",id);
                    if(id==12 && itemTypes!=null && itemTypes.length>=15)actor.put("itemType",u(itemTypes,i));
                    liveSprites.put(actor);
                }
            }
            String group=u(ram,0)==0?"original":"super_players";
            if(stage>= (group.equals("original")?32:52))return;
            JSONObject entry=session.rooms.get(key(group,sublevel));
            if(entry==null)entry=session.levels.get(key(group,stage));
            if(entry==null)return;
            String mapKey=key(group,entry.getInt("id"));
            Bitmap map=session.maps.get(mapKey);
            if(map==null){byte[] png=readPackage(entry.getString("image"));if(png==null)return;
                map=BitmapFactory.decodeByteArray(png,0,png.length);if(map==null)return;
                if(session.maps.size()>3)session.maps.clear();session.maps.put(mapKey,map);}
            Bitmap tileAtlas=session.tileAtlases.get(mapKey);
            if(tileAtlas==null){byte[] png=readPackage(entry.getString("image").replaceFirst("^maps/","maps/tiles/"));
                if(png!=null){tileAtlas=BitmapFactory.decodeByteArray(png,0,png.length);
                    if(tileAtlas!=null){if(session.tileAtlases.size()>3)session.tileAtlases.clear();session.tileAtlases.put(mapKey,tileAtlas);}}}
            byte[][] tilePages=null;
            if(mode==0x0B){
                int screens=entry.optInt("screens",0);
                if(screens>0 && screens<=32){
                    if(!mapKey.equals(session.tileKey) || session.tilePages==null || session.tilePages.length!=screens){
                        session.tileKey=mapKey;session.tilePages=new byte[screens][];
                    }
                    List<Object> tileRequests=new ArrayList<>();
                    int playerScreen=Math.min(screens-1,Math.max(0,x/256));
                    for(int screen=Math.max(0,playerScreen-2);screen<=Math.min(screens-1,playerScreen+2);screen++)
                        tileRequests.add(session.pair.newInstance(0x14000L+screen*256L,256));
                    for(int screen=0;screen<screens && tileRequests.size()<8;screen++){
                        if(session.tilePages[screen]!=null || Math.abs(screen-playerScreen)<=2)continue;
                        tileRequests.add(session.pair.newInstance(0x14000L+screen*256L,256));
                    }
                    Map<Long,byte[]> pageValues=(Map<Long,byte[]>)session.read.invoke(session.client,tileRequests,180L);
                    for(int screen=0;screen<screens;screen++){
                        byte[] page=pageValues.get(0x14000L+screen*256L);
                        if(page!=null && page.length==256)session.tilePages[screen]=page;
                    }
                    tilePages=session.tilePages.clone();
                }
            }else{session.tileKey="";session.tilePages=null;}
            JSONObject stageEntry=session.levels.get(key(group,stage));
            Bitmap world=session.worlds.get(key(group,stage));
            if(world==null && stageEntry!=null){byte[] png=readPackage(stageEntry.getString("worldImage"));
                if(png!=null){world=BitmapFactory.decodeByteArray(png,0,png.length);
                    if(session.worlds.size()>3)session.worlds.clear();session.worlds.put(key(group,stage),world);}}
            Update update=new Update(group,stage,sublevel,x,y,cameraX,cameraY,mode,map,tileAtlas,tilePages,world,entry,
                    liveSprites,spriteBank && sprites!=null && sprites.length>=90,
                    player==null || player.length<16?0:u(player,4),player==null || player.length<16?0:u(player,0));
            session.pending=update;
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{
                Update next=session.pending;session.queued.set(false);if(active==session && next!=null)apply(next);
            });
        }catch(Exception ignored){}
    }

    private void apply(Update next){
        boolean first=current==null,changed=first || next.stage!=current.stage || next.sublevel!=current.sublevel || !next.group.equals(current.group);
        if(!first && next.mode==0x0B && next.x!=current.x){facingLeft=next.x<current.x;lastMoveAt=android.os.SystemClock.uptimeMillis();}
        boolean onWorld=next.mode==0x03 || next.mode==0x05 || next.mode==0x07 || next.mode==0x08 || next.mode==0x3C;
        current=next;detected=true;message=next.mode==0x0B?"Live":onWorld?"World map":"Paused";
        boolean wasWorld=worldView;
        if(onWorld)worldView=true;
        else if(next.mode==0x0B)worldView=false;
        if(changed){selectedMap=next.map;worldMap=next.overview;following=true;detail="";}
        if(changed || wasWorld!=worldView)center();
        else if(!worldView && next.mode==0x0B)center();
        invalidate();
    }

    private static int u(byte[] bytes,int at){return bytes[at]&255;}
    private static int mapXFloor(int x){return Math.max(0,x-256);}
    private float dp(float value){return value*getResources().getDisplayMetrics().density;}
    private float scale(){
        if(worldView){if(worldMap==null)return 1;
            float fit=Math.min((getWidth()-dp(24))/worldMap.getWidth(),(getHeight()-dp(52))/worldMap.getHeight());
            return fit*worldZoom;}
        return Math.min(3.4f,Math.max(1.1f,(getHeight()-dp(70))/300f))*levelZoom;
    }
    private void center(){if(getWidth()==0)return;
        float s=scale();
        if(worldView){if(worldMap==null)return;
            panX=(getWidth()-worldMap.getWidth()*s)/2;panY=dp(22)+(getHeight()-dp(34)-worldMap.getHeight()*s)/2;return;}
        if(selectedMap==null || current==null)return;
        float mapWidth=selectedMap.getWidth()*s;
        float target=getWidth()/2f-(current.x+8)*s;
        panX=mapWidth<=getWidth()?(getWidth()-mapWidth)/2f:Math.min(0,Math.max(getWidth()-mapWidth,target));
        panY=dp(22)+(getHeight()-dp(34)-selectedMap.getHeight()*s)/2;
    }
    @Override protected void onSizeChanged(int w,int h,int ow,int oh){super.onSizeChanged(w,h,ow,oh);if(following)center();}

    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);paint.setStyle(Paint.Style.FILL);paint.setFilterBitmap(false);
        if(current==null){if(!embedded)label(canvas,message,dp(18),getHeight()/2f,Color.LTGRAY,18);return;}
        if(worldView)drawWorld(canvas);else drawLevel(canvas);
        drawCaption(canvas);
    }
    private void drawWorld(Canvas canvas){
        if(worldMap==null)return;
        float s=scale();paint.setColor(Color.WHITE);
        canvas.save();canvas.clipRect(0,dp(35),getWidth(),getHeight());
        canvas.drawBitmap(worldMap,null,new RectF(panX,panY,panX+worldMap.getWidth()*s,panY+worldMap.getHeight()*s),paint);
        canvas.restore();
    }
    private void drawLevel(Canvas canvas){
        if(selectedMap==null)return;
        float s=scale();paint.setColor(Color.WHITE);
        canvas.save();canvas.clipRect(0,dp(35),getWidth(),getHeight()-dp(24));
        canvas.drawBitmap(selectedMap,null,new RectF(panX,panY,panX+selectedMap.getWidth()*s,panY+selectedMap.getHeight()*s),paint);
        JSONObject entry=current.entry;
        if(entry!=null){drawItems(canvas,entry.optJSONArray("items"),s);
            drawPipes(canvas,entry.optJSONArray("pipes"),s);
            drawActors(canvas,entry.optJSONArray("objects"),current.liveSprites,s);}
        drawFlags(canvas,entry==null?null:entry.optJSONArray("objects"),current.liveSprites,s);
        drawLiveItems(canvas,current.liveSprites,s);
        if(current.mode==0x0B && mario!=null){
            float px=panX+(current.x+8)*s,feet=panY+(current.y+33)*s;
            boolean big=current.playerSize!=0;
            float width=Math.max(16*s,dp(20)),height=big?width*2:width;
            RectF sprite=new RectF(px-width/2,feet-height,px+width/2,feet);
            boolean moving=android.os.SystemClock.uptimeMillis()-lastMoveAt<160;
            int pose=current.playerState==1 || current.playerState==13?3:moving?1+(int)(android.os.SystemClock.uptimeMillis()/110)%2:0;
            Bitmap frame=marioFrames[big?1:0][pose];
            if(frame==null)frame=mario;
            if(facingLeft){canvas.save();canvas.scale(-1,1,px,feet);}
            paint.setColor(Color.WHITE);canvas.drawBitmap(frame,null,sprite,paint);
            if(facingLeft)canvas.restore();
        }
        canvas.restore();
    }
    private void drawFlags(Canvas canvas,JSONArray spawns,JSONArray live,float s){
        boolean livePole=false;
        if(current.mode==0x0B && live!=null)for(int i=0;i<live.length();i++){
            JSONObject actor=live.optJSONObject(i);
            if(actor==null)continue;
            int id=actor.optInt("id");
            if(id==9){livePole=true;drawFlag(canvas,poleFlag,actor.optInt("x")-16,actor.optInt("y")-16,s);}
            else if(id==10)drawFlag(canvas,castleFlag,actor.optInt("x"),actor.optInt("y")-16,s);
        }
        if(!livePole && spawns!=null)for(int i=0;i<spawns.length();i++){
            JSONObject actor=spawns.optJSONObject(i);
            if(actor!=null && actor.optInt("id")==9)
                drawFlag(canvas,poleFlag,actor.optInt("x")-8,actor.optInt("y")-16,s);
        }
    }
    private void drawFlag(Canvas canvas,Bitmap flag,int x,int y,float s){
        if(flag==null)return;
        float left=panX+x*s,top=panY+y*s;
        if(left+16*s<0 || left>getWidth() || top+16*s<dp(35) || top>getHeight()-dp(24))return;
        paint.setColor(Color.WHITE);
        canvas.drawBitmap(flag,null,new RectF(left,top,left+16*s,top+16*s),paint);
    }
    private void drawItems(Canvas canvas,JSONArray items,float s){
        if(items==null)return;
        for(int i=0;i<items.length();i++){
            JSONObject item=items.optJSONObject(i);if(item==null)continue;
            int liveTile=liveItemTile(current,item);
            int originalTile=item.optInt("tile",-1);
            if(liveTile>=0 && liveTile!=originalTile){
                if(current.tileAtlas!=null){
                    int x=item.optInt("x"),y=item.optInt("y");
                    Rect source=new Rect((liveTile%16)*16,(liveTile/16)*16,(liveTile%16+1)*16,(liveTile/16+1)*16);
                    RectF target=new RectF(panX+x*s,panY+y*s,panX+(x+16)*s,panY+(y+16)*s);
                    paint.setColor(Color.WHITE);canvas.drawBitmap(current.tileAtlas,source,target,paint);
                }
                continue;
            }
            int kind=item.optInt("kind");
            if(kind==4 || kind==11)continue;
            String name=item.optString("name","");
            String iconName;
            switch(name){
                case "Coin":iconName="coin";break;
                case "Multiple coins":iconName="multiple_coins";break;
                case "Mushroom / Fire Flower":iconName=current.playerSize==0?"mushroom":"flower";break;
                case "Star":iconName="star";break;
                case "1-Up Mushroom":iconName="one_up";break;
                case "Poison Mushroom":iconName="poison";break;
                case "Vine":iconName="vine";break;
                default:continue;
            }
            Bitmap icon=itemIcons.get(iconName);if(icon==null)continue;
            float x=panX+item.optInt("x")*s,y=panY+item.optInt("y")*s;
            if(x+16*s<0||x>getWidth()||y+16*s<dp(36)||y>getHeight()-dp(24))continue;
            RectF box=new RectF(x,y,x+16*s,y+16*s);
            paint.setColor(Color.rgb(93,49,15));canvas.drawRect(box,paint);
            paint.setColor(Color.rgb(233,160,67));paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1f,s));canvas.drawRect(box,paint);
            paint.setStyle(Paint.Style.FILL);paint.setColor(Color.WHITE);
            canvas.drawBitmap(icon,null,box,paint);
        }
    }
    private static int liveItemTile(Update update,JSONObject item){
        if(update==null || update.tilePages==null)return -1;
        int x=item.optInt("x",-1),y=item.optInt("y",-1);
        if(x<0 || y<0 || y>=256)return -1;
        int screen=x/256;
        if(screen>=update.tilePages.length || update.tilePages[screen]==null)return -1;
        return update.tilePages[screen][(y/16)*16+(x%256)/16]&255;
    }
    private void drawLiveItems(Canvas canvas,JSONArray actors,float s){
        if(actors==null || current.mode!=0x0B)return;
        for(int i=0;i<actors.length();i++){
            JSONObject actor=actors.optJSONObject(i);if(actor==null)continue;
            String iconName;
            if(actor.optInt("id")==11)iconName="coin";
            else if(actor.optInt("id")==12){
                switch(actor.optInt("itemType",-1)){
                    case 0:iconName="mushroom";break;
                    case 1:iconName="flower";break;
                    case 2:iconName="star";break;
                    case 3:iconName="one_up";break;
                    case 5:iconName="poison";break;
                    default:continue;
                }
            }else continue;
            Bitmap icon=itemIcons.get(iconName);if(icon==null)continue;
            float x=panX+(actor.optInt("x")-(actor.optInt("id")==11?4:0))*s;
            float y=panY+actor.optInt("y")*s;
            if(x+16*s<0 || x>getWidth() || y+16*s<dp(35) || y>getHeight()-dp(24))continue;
            paint.setColor(Color.WHITE);
            canvas.drawBitmap(icon,null,new RectF(x,y,x+16*s,y+16*s),paint);
        }
    }
    private void drawPipes(Canvas canvas,JSONArray pipes,float s){
        if(pipes==null)return;
        for(int i=0;i<pipes.length();i++){
            JSONObject pipe=pipes.optJSONObject(i);if(pipe==null)continue;
            float x=panX+pipe.optInt("x")*s,y=panY+(pipe.optInt("y")-6)*s;
            if(x<0||x>getWidth()||y<dp(36)||y>getHeight()-dp(24))continue;
            boolean right="right".equals(pipe.optString("direction"));
            Path arrow=new Path();
            if(right){arrow.moveTo(x-dp(5),y-dp(5));arrow.lineTo(x+dp(5),y);arrow.lineTo(x-dp(5),y+dp(5));}
            else{arrow.moveTo(x-dp(5),y-dp(5));arrow.lineTo(x+dp(5),y-dp(5));arrow.lineTo(x,y+dp(5));}
            arrow.close();paint.setColor(Color.BLACK);canvas.drawPath(arrow,paint);
            paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1));paint.setColor(Color.RED);canvas.drawPath(arrow,paint);paint.setStyle(Paint.Style.FILL);
        }
    }
    private static String actorLabel(int id){
        switch(id){case 2:case 3:return "KOOPA";case 4:return "GOOMBA";
            case 5:case 6:case 7:case 8:return "CHEEP";case 25:case 71:return "PLANT";
            case 26:return "BOWSER";case 23:return "HAMMER";case 44:return "BLOOPER";
            case 46:return "LAKITU";case 47:return "EGG";case 48:return "SPINY";case 49:return "BEETLE";
            case 37:return "BILL";case 38:return "PARA";case 28:return "TOAD";case 70:return "BOO";default:return "";}
    }
    private void drawActors(Canvas canvas,JSONArray spawns,JSONArray live,float s){
        if(spawns!=null)for(int i=0;i<spawns.length();i++){
            JSONObject actor=spawns.optJSONObject(i);if(actor==null)continue;
            int ax=actor.optInt("x");
            int id=actor.optInt("id");
            if(current.mode==0x0B && current.liveValid && id!=25 && id!=71 && ax>=current.cameraX-16 && ax<current.cameraX+176)continue;
            if(current.mode==0x0B && live!=null){
                boolean activeVersion=false;
                for(int j=0;j<live.length();j++){
                    JSONObject moving=live.optJSONObject(j);
                    if(moving!=null && moving.optInt("id")==id && Math.abs(moving.optInt("x")-ax)<192){activeVersion=true;break;}
                }
                if(activeVersion)continue;
            }
            drawActor(canvas,actor,s,false);
        }
        if(live!=null)for(int i=0;i<live.length();i++)drawActor(canvas,live.optJSONObject(i),s,true);
    }
    private void drawActor(Canvas canvas,JSONObject actor,float s,boolean live){
        if(actor==null)return;String name=actorLabel(actor.optInt("id"));if(name.isEmpty())return;
        int id=actor.optInt("id");
        if(id>=0 && id<actorFrames.length && actorFrames[id][0]!=null){
            int pose=(int)(android.os.SystemClock.uptimeMillis()/190)%2;
            Bitmap frame=actorFrames[id][pose];if(frame==null)frame=actorFrames[id][0];
            float left=panX+(actor.optInt("x")-16)*s,top=panY+(actor.optInt("y")-32)*s;
            paint.setColor(Color.WHITE);paint.setAlpha(live?255:185);
            canvas.drawBitmap(frame,null,new RectF(left,top,left+64*s,top+64*s),paint);
            paint.setAlpha(255);
            return;
        }
        float x=panX+(actor.optInt("x")+8)*s,y=panY+(actor.optInt("y")-8)*s;
        if(x<0||x>getWidth()||y<dp(36)||y>getHeight()-dp(24))return;
        paint.setColor(live?Color.rgb(134,38,31):Color.rgb(46,34,34));
        float half=Math.max(dp(13),name.length()*dp(3.4f));
        canvas.drawRoundRect(new RectF(x-half-2,y-dp(11),x+half+2,y+dp(4)),dp(4),dp(4),paint);
        paint.setColor(Color.WHITE);paint.setTextSize(dp(9));paint.setTypeface(Typeface.DEFAULT_BOLD);
        canvas.drawText(name,x-paint.measureText(name)/2,y,paint);
    }
    private void drawCaption(Canvas canvas){
        paint.setColor(Color.rgb(2,7,17));canvas.drawRect(0,0,getWidth(),dp(35),paint);
        paint.setColor(Color.rgb(45,96,142));canvas.drawRect(0,dp(34),getWidth(),dp(35),paint);
        String name=(current.stage/4+1)+"-"+(current.stage%4+1);
        String title=worldView?"World "+(current.stage/4+1):"Level "+name;
        if(!worldView && current.sublevel!=current.stage)title+="  Room "+Integer.toHexString(current.sublevel).toUpperCase(Locale.ROOT);
        label(canvas,title+"  "+message,dp(12),dp(24),Color.WHITE,14);
        if(!detail.isEmpty())label(canvas,detail,dp(12),getHeight()-dp(9),Color.WHITE,12);
    }
    private void label(Canvas canvas,String value,float x,float y,int color,float size){
        paint.setColor(color);paint.setTextSize(dp(size));paint.setTypeface(Typeface.create("sans-serif-medium",Typeface.NORMAL));
        canvas.drawText(value,x,y,paint);
    }

    @Override public boolean onTouchEvent(MotionEvent event){
        pinch.onTouchEvent(event);gestures.onTouchEvent(event);
        return true;
    }
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        if(current==null)return new HudTelemetry(message,"","",new boolean[0],Collections.emptyList());
        JSONObject entry=current.entry;
        int items=entry==null?0:entry.optJSONArray("items").length(),objects=entry==null?0:entry.optJSONArray("objects").length();
        String group=current.group.equals("original")?"Original 1985":"For Super Players";
        if(worldView)return new HudTelemetry(message,group+" | World "+(current.stage/4+1),"",new boolean[0],Collections.emptyList());
        String room=current.sublevel==current.stage?"":" Room "+Integer.toHexString(current.sublevel).toUpperCase(Locale.ROOT);
        int remaining=items;
        if(entry!=null && current.tilePages!=null){
            JSONArray list=entry.optJSONArray("items");
            for(int i=0;i<list.length();i++){
                JSONObject item=list.optJSONObject(i);
                if(item!=null){int tile=liveItemTile(current,item);
                    if(tile>=0 && tile!=item.optInt("tile",-1))remaining--;}
            }
        }
        String location=group+" | Level "+(current.stage/4+1)+"-"+(current.stage%4+1)+room+" | Items "+remaining+"/"+items+" / NPCs "+objects;
        return new HudTelemetry(message,location,"X "+current.x+"  Y "+current.y,new boolean[0],Collections.emptyList());
    }
    private static final class Update {
        final String group;final int stage,sublevel,x,y,cameraX,cameraY,mode,playerSize,playerState;final boolean liveValid;final Bitmap map,tileAtlas,overview;final byte[][] tilePages;final JSONObject entry;final JSONArray liveSprites;
        Update(String group,int stage,int sublevel,int x,int y,int cameraX,int cameraY,int mode,Bitmap map,Bitmap tileAtlas,byte[][] tilePages,Bitmap overview,JSONObject entry,JSONArray liveSprites,boolean liveValid,int playerSize,int playerState){
            this.group=group;this.stage=stage;this.sublevel=sublevel;this.x=x;this.y=y;this.cameraX=cameraX;this.cameraY=cameraY;
            this.mode=mode;this.map=map;this.tileAtlas=tileAtlas;this.tilePages=tilePages;this.overview=overview;this.entry=entry;this.liveSprites=liveSprites;this.liveValid=liveValid;this.playerSize=playerSize;this.playerState=playerState;
        }
    }
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        final Map<String,JSONObject> levels=new HashMap<>(),rooms=new HashMap<>();
        final Map<String,Bitmap> maps=new HashMap<>(),tileAtlases=new HashMap<>(),worlds=new HashMap<>();
        String tileKey="";byte[][] tilePages;
        volatile Object client;volatile Update pending;Method read;Constructor<?> pair;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
