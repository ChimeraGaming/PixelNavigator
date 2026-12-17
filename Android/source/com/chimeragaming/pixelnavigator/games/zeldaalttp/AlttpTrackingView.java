package com.chimeragaming.pixelnavigator.games.zeldaalttp;

import android.app.AlertDialog;
import android.content.Context;
import com.chimeragaming.pixelnavigator.ui.GameAssetArchive;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import org.json.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.*;

/** Native GBA room art with live slots and separately identified placements. */
public final class AlttpTrackingView extends View implements HudTelemetrySource {
    private static final String PACKAGE="games/zelda_a_link_to_the_past_gba/maps/zelda_a_link_to_the_past_gba_maps_usa_definitive.zip";
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final GestureDetector gestures;
    private final ScaleGestureDetector pinch;
    private volatile Session active;
    private volatile String browse;
    private volatile int filter;
    private volatile int refresh;
    private volatile Update current;
    private boolean detected,following=true,embedded;
    private float zoom=1,panX,panY;
    private String message="Waiting for A Link to the Past GBA";
    private final ArrayList<Hit> hits=new ArrayList<>();
    private String itemPopupName;
    private Bitmap itemPopupIcon;
    private long itemPopupExpires;

    public AlttpTrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector d){
                float before=scale();zoom=Math.max(.25f,Math.min(12,zoom*d.getScaleFactor()));
                float ratio=scale()/before;
                panX=d.getFocusX()-(d.getFocusX()-panX)*ratio;
                panY=d.getFocusY()-(d.getFocusY()-panY)*ratio;
                following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){
                if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;invalidate();}return true;
            }
            @Override public boolean onDoubleTap(MotionEvent e){browse=null;following=true;zoom=1;center();invalidate();return true;}
            @Override public boolean onSingleTapConfirmed(MotionEvent e){
                if(e.getY()>getHeight()-dp(42)){
                    if(e.getX()<getWidth()/3f)showMaps();
                    else if(e.getX()<getWidth()*2/3f){filter=(filter+1)%4;invalidate();}
                    else{browse=null;following=true;refresh++;center();invalidate();}
                    return true;
                }
                return showActor(e.getX(),e.getY());
            }
            @Override public void onLongPress(MotionEvent e){if(!showItemAt(e.getX(),e.getY()))showActor(e.getX(),e.getY());}
        });
    }
    @Override public boolean onTouchEvent(MotionEvent e){pinch.onTouchEvent(e);gestures.onTouchEvent(e);return true;}
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                try(GameAssetArchive zip=new GameAssetArchive(getContext(),PACKAGE)){
                    for(ZipEntry entry;(entry=zip.getNextEntry())!=null;){
                        if(!entry.getName().startsWith("maps/") || entry.isDirectory())continue;
                        ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];
                        for(int count;(count=zip.read(buffer))!=-1;)out.write(buffer,0,count);
                        session.assets.put(entry.getName(),out.toByteArray());
                    }
                }
                session.catalog=new JSONObject(new String(session.assets.get("maps/catalog.json"),"UTF-8"));
                JSONArray rooms=session.catalog.getJSONArray("rooms"),worlds=session.catalog.getJSONArray("worlds");
                for(int i=0;i<rooms.length();i++){JSONObject row=rooms.getJSONObject(i);session.maps.put("room:"+row.getInt("room"),row);}
                for(int i=0;i<worlds.length();i++){JSONObject row=worlds.getJSONObject(i);session.maps.put("world:"+row.getInt("area"),row);}
                JSONArray atlases=session.catalog.getJSONArray("atlases");
                for(int i=0;i<atlases.length();i++)session.maps.put("atlas:"+i,atlases.getJSONObject(i));
                session.types=session.catalog.getJSONArray("actorTypes");
                JSONArray chests=session.catalog.optJSONArray("chests");
                if(chests!=null)for(int i=0;i<chests.length();i++){
                    JSONObject chest=chests.getJSONObject(i);int room=chest.getInt("room");
                    ArrayList<JSONObject> list=session.chests.get(room);
                    if(list==null){list=new ArrayList<>();session.chests.put(room,list);}list.add(chest);
                }
                JSONArray icons=session.catalog.optJSONArray("itemIcons");
                if(icons!=null)for(int i=0;i<icons.length();i++){
                    JSONObject icon=icons.getJSONObject(i);byte[] bytes=session.assets.get(icon.getString("image"));
                    if(bytes!=null)session.itemIcons.put(icon.getInt("itemId"),BitmapFactory.decodeByteArray(bytes,0,bytes.length));
                }
                session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
                session.reader=new AlttpState(session.client);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,12,TimeUnit.MILLISECONDS);
            }catch(Exception error){publishMessage(session,"Zelda map package unavailable");}
        });
    }
    private void publishMessage(Session session,String text){post(()->{if(active==session){detected=false;message=text;invalidate();}});}
    private void poll(Session session){
        if(active!=session || !isShown())return;
        try{
            AlttpState.Snapshot snapshot=session.reader.read();
            if(snapshot==null){
                if(session.reader.recognizedGame && current!=null)return;
                if(++session.misses==8)publishMessage(session,"Waiting for a stable USA Zelda game screen");return;
            }
            session.misses=0;
            String key=browse==null?displayKey(snapshot):browse;
            JSONObject map=session.maps.get(key);
            if(map==null){publishMessage(session,"Map record unavailable");return;}
            Bitmap image=session.images.get(key);
            if(image==null){byte[] data=session.assets.get(map.getString("image"));
                BitmapFactory.Options options=new BitmapFactory.Options();options.inPreferredConfig=Bitmap.Config.RGB_565;
                image=BitmapFactory.decodeByteArray(data,0,data.length,options);
                if(image==null)throw new IOException("Invalid map image");
                if(session.images.size()>=4)session.images.clear();session.images.put(key,image);
            }
            int ox=map.getInt("originX"),oy=map.getInt("originY");
            boolean atlas=key.startsWith("atlas:"),live=key.equals(displayKey(snapshot));
            JSONObject liveMap=atlas?session.maps.get(snapshot.key()):map;
            Bitmap overlay=null;
            if(live){
                String captureKey=snapshot.key()+":"+snapshot.theme+":"+refresh+":"+session.reader.backgroundRevision;
                if(!captureKey.equals(session.captureKey)){
                    int size=liveMap.getInt("width");int[] pixels=session.reader.background(snapshot,size);
                    if(pixels!=null){session.liveImage=Bitmap.createBitmap(pixels,size,size,Bitmap.Config.ARGB_8888);session.captureKey=captureKey;}
                }
                if(session.liveImage!=null && captureKey.equals(session.captureKey)){
                    if(atlas)overlay=session.liveImage;else image=session.liveImage;
                }
            }else session.captureKey="";
            ArrayList<Marker> markers=new ArrayList<>();
            for(Marker actor:placements(session,key,map,snapshot.phase)){
                int x=actor.x,y=actor.y,type=actor.type;
                boolean loaded=false;
                if(live)for(AlttpState.Actor a:snapshot.actors)
                    if(a.type==type && Math.abs(a.x-ox-x)<40 && Math.abs(a.y-oy-y)<40){loaded=true;break;}
                if(!loaded)markers.add(actor);
            }
            if(key.startsWith("room:")){
                ArrayList<JSONObject> chests=session.chests.get(map.getInt("room"));
                if(chests!=null)for(JSONObject chest:chests){
                    int x=chest.optInt("x",-1),y=chest.optInt("y",-1),index=chest.getInt("index");
                    if(live && index<6){int loc=snapshot.chestLocations[index];
                        if(loc!=0 && (loc&0x8000)==0){x=(loc&127)/2*8;y=((loc&0x1fff)>>7)*8;}}
                    if(x<0 || y<0)continue;
                    markers.add(new Marker(-1,x,y,-1,"chest",chest.getString("name"),"chest",chest.optInt("floor",0),chest.getInt("itemId"),chest.optBoolean("big",false)?32:16));
                }
            }
            String zone=snapshot.key();
            HashMap<Integer,AlttpState.Actor> remembered=session.remembered.get(zone);
            if(remembered==null){remembered=new HashMap<>();session.remembered.put(zone,remembered);}
            HashSet<Integer> loaded=new HashSet<>();
            if(live){
                for(AlttpState.Actor actor:snapshot.actors){
                    loaded.add(actor.slot);remembered.put(actor.slot,actor);
                    JSONObject type=session.types.getJSONObject(actor.type);
                    markers.add(new Marker(actor.type,actor.x-ox,actor.y-oy,actor.hp,"live",type.getString("name"),type.getString("category"),-1));
                }
            }
            for(Map.Entry<String,HashMap<Integer,AlttpState.Actor>> entry:session.remembered.entrySet()){
                if(!entry.getKey().equals(key) && !(atlas && entry.getKey().startsWith("world:") &&
                        Integer.parseInt(entry.getKey().substring(6))/64==Integer.parseInt(key.substring(6))))continue;
                for(AlttpState.Actor actor:entry.getValue().values())if(!live || !entry.getKey().equals(zone) || !loaded.contains(actor.slot)){
                    JSONObject type=session.types.getJSONObject(actor.type);
                    markers.add(new Marker(actor.type,actor.x-ox,actor.y-oy,-1,"last seen",type.getString("name"),type.getString("category"),-1));
                }
            }
            Update update=new Update(key,map,image,overlay,liveMap,snapshot,live,markers);
            session.pending=update;
            if(session.queued.compareAndSet(false,true))post(()->{
                session.queued.set(false);if(active!=session)return;
                Update next=session.pending;boolean changed=current==null || !current.key.equals(next.key);
                current=next;detected=true;message="A Link to the Past GBA";
                if(changed){zoom=1;following=true;}if(following)center();invalidate();
            });
        }catch(Exception error){if(++session.misses==8)publishMessage(session,"Waiting for RetroArch memory connection");}
    }
    private static String displayKey(AlttpState.Snapshot snapshot){return snapshot.displayKey();}
    private static List<Marker> placements(Session session,String key,JSONObject map,int story) throws JSONException {
        int phase=story==3?3:story==2?2:0;
        String cacheKey=key+":"+phase;List<Marker> cached=session.placements.get(cacheKey);if(cached!=null)return cached;
        ArrayList<Marker> result=new ArrayList<>();
        if(key.startsWith("room:"))addPlacements(result,map.getJSONArray("actors"),0,0);
        else{
            JSONArray areas=session.catalog.getJSONObject("overworldSpawns").getJSONArray(""+phase);
            if(key.startsWith("atlas:")){
                int first=Integer.parseInt(key.substring(6))*64;
                for(int area=first;area<Math.min(first+64,areas.length());area++){
                    JSONObject region=session.maps.get("world:"+area);
                    addPlacements(result,areas.getJSONObject(area).getJSONArray("actors"),region.getInt("originX"),region.getInt("originY"));
                }
            }else{
                int area=map.getInt("canonical");
                if(area<areas.length())addPlacements(result,areas.getJSONObject(area).getJSONArray("actors"),0,0);
            }
        }
        session.placements.put(cacheKey,result);return result;
    }
    private static void addPlacements(List<Marker> result,JSONArray actors,int ox,int oy) throws JSONException {
        for(int i=0;i<actors.length();i++){
            JSONObject actor=actors.getJSONObject(i);if(actor.optBoolean("special",false))continue;
            result.add(new Marker(actor.getInt("type"),ox+actor.getInt("x"),oy+actor.getInt("y"),-1,"spawn",actor.getString("name"),actor.getString("category"),actor.optInt("floor",0)));
        }
    }
    private float dp(float value){return value*getResources().getDisplayMetrics().density;}
    private float mapTop(){return embedded?0:dp(30);}
    private float mapBottom(){return getHeight()-dp(42);}
    private float scale(){return current==null?1:zoom*Math.min(getWidth()/(float)current.map.optInt("width",512),(mapBottom()-mapTop())/current.map.optInt("height",512));}
    private void center(){
        if(current==null)return;float scale=scale();
        float x=current.live?current.snapshot.x-current.map.optInt("originX"):current.map.optInt("width")/2f;
        float y=current.live?current.snapshot.y-current.map.optInt("originY"):current.map.optInt("height")/2f;
        // At fit zoom keep the whole map visible; closer views follow Link.
        if(zoom<=1){x=current.map.optInt("width")/2f;y=current.map.optInt("height")/2f;}
        panX=getWidth()/2f-x*scale;panY=(mapTop()+mapBottom())/2f-y*scale;
    }
    @Override protected void onSizeChanged(int w,int h,int oldw,int oldh){center();}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);hits.clear();
        if(current==null){paint.setColor(Color.WHITE);paint.setTextSize(dp(18));canvas.drawText(message,dp(18),dp(36),paint);return;}
        float scale=scale();canvas.save();canvas.clipRect(0,mapTop(),getWidth(),mapBottom());
        paint.setFilterBitmap(false);paint.setAlpha(255);
        canvas.drawBitmap(current.image,null,new RectF(panX,panY,panX+current.map.optInt("width")*scale,panY+current.map.optInt("height")*scale),paint);
        int ox=current.map.optInt("originX"),oy=current.map.optInt("originY");
        if(current.overlay!=null){
            float x=panX+(current.overlayMap.optInt("originX")-ox)*scale,y=panY+(current.overlayMap.optInt("originY")-oy)*scale;
            canvas.drawBitmap(current.overlay,null,new RectF(x,y,x+current.overlayMap.optInt("width")*scale,y+current.overlayMap.optInt("height")*scale),paint);
        }
        if(current.live){
            paint.setStyle(Paint.Style.STROKE);paint.setColor(0x99ffffff);paint.setStrokeWidth(dp(1));
            float x=panX+(current.snapshot.cameraX-ox)*scale,y=panY+(current.snapshot.cameraY-oy)*scale;
            canvas.drawRect(x,y,x+240*scale,y+160*scale,paint);paint.setStyle(Paint.Style.FILL);
        }
        for(Marker marker:current.markers){
            if(filter==1 && !marker.category.equals("npc"))continue;
            if(filter==2 && !marker.status.equals("live"))continue;
            if(filter==3 && !marker.category.equals("item") && !marker.category.equals("puzzle") && !marker.category.equals("chest"))continue;
            float x=panX+(marker.x+marker.size/2f)*scale,y=panY+(marker.y+marker.size/2f)*scale;
            if(x<0 || x>getWidth() || y<mapTop() || y>mapBottom())continue;
            paint.setColor(marker.category.equals("npc")?0xff5ddfff:marker.category.equals("item") || marker.category.equals("chest")?0xffffdf60:marker.category.equals("puzzle")?0xffc4a0ff:0xffff8a76);
            paint.setAlpha(marker.status.equals("last seen")?100:255);
            paint.setStyle(marker.status.equals("live")?Paint.Style.FILL:Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));
            canvas.drawCircle(x,y,dp(marker.status.equals("live")?4:5),paint);
            paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);
            hits.add(new Hit(x,y,marker,marker.size*scale));
        }
        if(current.live){
            float x=panX+(current.snapshot.x-ox+8)*scale,y=panY+(current.snapshot.y-oy+8)*scale;
            paint.setColor(Color.BLACK);canvas.drawCircle(x,y,dp(7),paint);
            paint.setColor(0xff67ff83);canvas.drawCircle(x,y,dp(5),paint);
        }
        canvas.restore();paint.setColor(0xff020711);canvas.drawRect(0,mapBottom(),getWidth(),getHeight(),paint);
        paint.setColor(Color.WHITE);paint.setTextSize(dp(12));
        String[] labels={"Maps",new String[]{"All actors","NPCs","Live actors","Items / puzzles"}[filter],"Follow / Refresh"};
        for(int i=0;i<3;i++)canvas.drawText(labels[i],getWidth()*i/3f+dp(10),getHeight()-dp(23),paint);
        paint.setTextSize(dp(10));paint.setColor(0xffb7c4d5);
        canvas.drawText("Filled: live   Ring: spawn   Faded: last seen",dp(10),getHeight()-dp(7),paint);
        if(!embedded){paint.setColor(Color.WHITE);paint.setTextSize(dp(13));canvas.drawText(title(current.key)+"  Riddle "+current.snapshot.riddle,dp(10),dp(21),paint);}
        drawItemPopup(canvas);
    }
    private static String title(String key){String[] p=key.split(":");if(p[0].equals("atlas"))return p[1].equals("0")?"Light World":"Dark World";return (p[0].equals("room")?"Interior ":"Special area ")+String.format(Locale.ROOT,"%03X",Integer.parseInt(p[1]));}
    private boolean showActor(float x,float y){
        if(showItemAt(x,y))return true;
        for(int i=hits.size()-1;i>=0;i--){Hit hit=hits.get(i);if(Math.hypot(hit.x-x,hit.y-y)>dp(18))continue;
            Marker a=hit.actor;
            new AlertDialog.Builder(getContext()).setTitle(a.name).setMessage(
                "Type "+String.format(Locale.ROOT,"%02X",a.type)+" | "+a.status+"\n"+
                "Map X "+a.x+", Y "+a.y+(a.hp>=0?"\nHP "+a.hp:"")+"\n"+
                (a.status.equals("live")?"Current loaded actor, including actors outside the camera.":
                 a.status.equals("spawn")?"ROM placement. Story, room and defeated-state flags can change whether it appears.":
                 "Last observed position. This actor may have moved, despawned or been defeated."))
                .setPositiveButton("Close",null).show();return true;
        }return false;
    }
    private static int pickupItem(int type){
        switch(type){
            case 0xd8:return 0x42;case 0xd9:return 0x34;case 0xda:return 0x35;
            case 0xdb:return 0x36;case 0xdc:case 0xdd:return 0x27;case 0xde:return 0x28;
            case 0xdf:case 0xe0:return 0x45;case 0xe1:case 0xe2:return 0x44;
            case 0xe4:return 0x24;case 0xe5:return 0x32;case 0xea:return 0x3e;case 0xeb:return 0x17;
            default:return -1;
        }
    }
    private boolean showItemAt(float touchX,float touchY){
        Hit closest=null;float distance=Float.MAX_VALUE;
        for(Hit hit:hits){
            if(!hit.actor.category.equals("item") && !hit.actor.category.equals("chest"))continue;
            float dx=Math.max(0,Math.abs(touchX-hit.x)-hit.size/2),dy=Math.max(0,Math.abs(touchY-hit.y)-hit.size/2);
            float d=dx*dx+dy*dy,center=(touchX-hit.x)*(touchX-hit.x)+(touchY-hit.y)*(touchY-hit.y);
            if(d<=dp(20)*dp(20) && center<distance){closest=hit;distance=center;}
        }
        if(closest==null)return false;
        itemPopupName=closest.actor.name;
        int item=closest.actor.itemId>=0?closest.actor.itemId:pickupItem(closest.actor.type);
        Session session=active;itemPopupIcon=session==null?null:session.itemIcons.get(item);
        itemPopupExpires=android.os.SystemClock.uptimeMillis()+2500;
        invalidate();postInvalidateDelayed(2500);performClick();return true;
    }
    private void drawItemPopup(Canvas canvas){
        if(itemPopupName==null || android.os.SystemClock.uptimeMillis()>=itemPopupExpires)return;
        paint.setTypeface(Typeface.create("monospace",Typeface.BOLD));paint.setTextSize(dp(20));
        float baseIcon=dp(40),baseGap=dp(14),baseDivider=dp(1);
        float factor=Math.min(2.5f,getWidth()*.82f/(baseIcon+baseGap*2+baseDivider+paint.measureText(itemPopupName)));
        float icon=baseIcon*factor,gap=baseGap*factor,divider=baseDivider*factor;
        paint.setTextSize(dp(20)*factor);float width=icon+gap*2+divider+paint.measureText(itemPopupName);
        float left=(getWidth()-width)/2,top=(mapTop()+mapBottom()-icon)/2,pad=dp(12);
        paint.setStyle(Paint.Style.FILL);paint.setColor(0x99020711);
        canvas.drawRoundRect(left-pad,top-pad,left+width+pad,top+icon+pad,dp(8),dp(8),paint);
        paint.setColor(Color.WHITE);paint.setFilterBitmap(false);
        if(itemPopupIcon!=null){
            float scale=Math.min(icon/itemPopupIcon.getWidth(),icon/itemPopupIcon.getHeight());
            float w=itemPopupIcon.getWidth()*scale,h=itemPopupIcon.getHeight()*scale;
            canvas.drawBitmap(itemPopupIcon,null,new RectF(left+(icon-w)/2,top+(icon-h)/2,left+(icon+w)/2,top+(icon+h)/2),paint);
        }
        paint.setColor(0xff777777);canvas.drawRect(left+icon+gap,top,left+icon+gap+divider,top+icon,paint);
        float textX=left+icon+gap+divider+gap,baseline=top+icon/2-(paint.ascent()+paint.descent())/2;
        paint.setColor(0xff232323);canvas.drawText(itemPopupName,textX+dp(1),baseline+dp(1),paint);
        paint.setColor(Color.WHITE);canvas.drawText(itemPopupName,textX,baseline,paint);paint.setTypeface(Typeface.DEFAULT);
    }
    private void showMaps(){
        Session session=active;if(session==null || session.catalog==null)return;
        String[] keys=new String[402],labels=new String[402];int n=0;
        for(int i=0;i<2;i++){keys[n]="atlas:"+i;labels[n]=title(keys[n]);n++;}
        for(int i=128;i<144;i++){keys[n]="world:"+i;labels[n]=title(keys[n]);n++;}
        for(int i=0;i<384;i++){keys[n]="room:"+i;labels[n]=title(keys[n]);n++;}
        new AlertDialog.Builder(getContext()).setTitle("Zelda maps").setItems(labels,(dialog,index)->{browse=keys[index];following=true;zoom=1;})
            .setNegativeButton("Close",null).show();
    }
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();current=null;detected=false;super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;invalidate();}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){return new HudTelemetry(message,current==null?"":title(current.key),current==null?"":"X "+current.snapshot.x+" Y "+current.snapshot.y,new boolean[0],Collections.emptyList());}
    private static final class Marker {
        final int type,x,y,hp,floor,itemId,size;final String status,name,category;
        Marker(int type,int x,int y,int hp,String status,String name,String category,int floor){this(type,x,y,hp,status,name,category,floor,-1,16);}
        Marker(int type,int x,int y,int hp,String status,String name,String category,int floor,int itemId,int size){this.type=type;this.x=x;this.y=y;this.hp=hp;this.status=status;this.name=name;this.category=category;this.floor=floor;this.itemId=itemId;this.size=size;}
    }
    private static final class Hit {final float x,y,size;final Marker actor;Hit(float x,float y,Marker actor,float size){this.x=x;this.y=y;this.actor=actor;this.size=size;}}
    private static final class Update {
        final String key;final JSONObject map,overlayMap;final Bitmap image,overlay;final AlttpState.Snapshot snapshot;final boolean live;final ArrayList<Marker> markers;
        Update(String key,JSONObject map,Bitmap image,Bitmap overlay,JSONObject overlayMap,AlttpState.Snapshot snapshot,boolean live,ArrayList<Marker> markers){this.key=key;this.map=map;this.image=image;this.overlay=overlay;this.overlayMap=overlayMap;this.snapshot=snapshot;this.live=live;this.markers=markers;}
    }
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();
        final AtomicBoolean queued=new AtomicBoolean();
        final HashMap<String,byte[]> assets=new HashMap<>();
        final HashMap<String,JSONObject> maps=new HashMap<>();
        final HashMap<String,Bitmap> images=new HashMap<>();
        final HashMap<String,List<Marker>> placements=new HashMap<>();
        final HashMap<Integer,ArrayList<JSONObject>> chests=new HashMap<>();
        final HashMap<Integer,Bitmap> itemIcons=new HashMap<>();
        final HashMap<String,HashMap<Integer,AlttpState.Actor>> remembered=new HashMap<>();
        JSONObject catalog;JSONArray types;Object client;AlttpState reader;int misses;
        String captureKey="";Bitmap liveImage;
        volatile Update pending;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
