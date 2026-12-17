package com.chimeragaming.pixelnavigator.games.zeldaoracleseasons;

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

/** Oracle of Seasons maps reconstructed from the game's room art and live memory. */
public final class OracleSeasonsTrackingView extends View implements HudTelemetrySource {
    private static final String PACKAGE="games/zelda_oracle_of_seasons/maps/oracle_of_seasons_maps_usa.zip";
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private final SharedPreferences preferences;
    private volatile Session active;
    private Update current;
    private float roomZoom,panX,panY;
    private boolean following=true,detected,embedded;
    private boolean dungeonFit;
    private boolean manualZoom;
    private boolean followAfterMovement;
    private boolean cameraAnimating;
    private int makuPendingGroup=-1,makuPendingRoom=-1,makuPendingX,makuPendingY;
    private long makuPendingSince,makuGuardUntil;
    private float targetPanX,targetPanY;
    private long cameraFrameTime;
    private String message="Waiting for Oracle of Seasons";
    private String itemPopupName;
    private Bitmap itemPopupIcon;
    private long itemPopupExpires;
    private Runnable onMapTap;
    private boolean mapOnly;

    public OracleSeasonsTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        preferences=context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);
        mapOnly=preferences.getBoolean("oracle_seasons.map_only",true);
        roomZoom=preferences.getFloat("oracle_seasons.room_zoom",1f);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float before=scale();
                if(dungeonFit){
                    dungeonFit=false;
                    float available=Math.max(1,getHeight()-mapTop());
                    roomZoom=before/Math.min(getWidth()/480f,available/384f);
                }
                roomZoom=clamp(roomZoom*detector.getScaleFactor(),.05f,12f);
                preferences.edit().putFloat("oracle_seasons.room_zoom",roomZoom).apply();
                float after=scale();
                float focusX=detector.getFocusX(),focusY=detector.getFocusY();
                panX=focusX-(focusX-panX)*after/before;
                panY=focusY-(focusY-panY)*after/before;
                manualZoom=true;
                following=false;followAfterMovement=true;cameraAnimating=false;
                invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onSingleTapConfirmed(MotionEvent e){
                if(mapOnly && onMapTap!=null){onMapTap.run();return true;}
                return showItemAt(e.getX(),e.getY());
            }
            @Override public void onLongPress(MotionEvent e){showItemAt(e.getX(),e.getY());}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){
                if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;
                    followAfterMovement=true;cameraAnimating=false;invalidate();}return true;
            }
            @Override public boolean onDoubleTap(MotionEvent e){following=true;
                followAfterMovement=false;center();invalidate();return true;}
        });
    }

    public void setOnMapTapListener(Runnable listener){onMapTap=listener;}
    public void setMapOnly(boolean enabled){
        if(mapOnly==enabled)return;
        mapOnly=enabled;
        preferences.edit().putBoolean("oracle_seasons.map_only",enabled).apply();
        if(current!=null)center();
        invalidate();
    }

    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try{
                android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
                try(GameAssetArchive zip=new GameAssetArchive(getContext(),PACKAGE)){
                    ZipEntry entry;byte[] buffer=new byte[8192];
                    while((entry=zip.getNextEntry())!=null){
                        if(!entry.getName().startsWith("maps/"))continue;
                        ByteArrayOutputStream out=new ByteArrayOutputStream();
                        for(int n;(n=zip.read(buffer))!=-1;)out.write(buffer,0,n);
                        session.assets.put(entry.getName(),out.toByteArray());
                    }
                }
                byte[] catalog=session.assets.get("maps/catalog.json");
                if(catalog==null)throw new IOException("Missing Oracle catalog");
                JSONObject data=new JSONObject(new String(catalog,"UTF-8"));
                JSONArray rooms=data.getJSONArray("rooms");
                for(int index=0;index<rooms.length();index++){
                    JSONObject room=rooms.getJSONObject(index);
                    session.rooms.put(room.getInt("group")*256+room.getInt("room"),room);
                }
                JSONArray chests=data.optJSONArray("chests");
                if(chests!=null)for(int index=0;index<chests.length();index++){
                    JSONObject chest=chests.getJSONObject(index);
                    int key=chest.getInt("group")*256+chest.getInt("room");
                    ArrayList<Chest> list=session.chests.get(key);
                    if(list==null){list=new ArrayList<>();session.chests.put(key,list);}
                    boolean hidden=chest.optBoolean("hidden",false);
                    Bitmap preview=null;
                    if(hidden){
                        int tileset=chest.optInt("tileset",-1);
                        preview=session.chestIcons.get(tileset);
                        if(preview==null){
                            Bitmap sheet=bitmap(session.assets.get(String.format(Locale.ROOT,
                                "maps/tilesets/%02x.png",tileset)));
                            if(sheet==null)sheet=bitmap(session.assets.get(String.format(Locale.ROOT,
                                "maps/tilesets/%02x_0.png",tileset)));
                            if(sheet!=null){preview=Bitmap.createBitmap(sheet,16,240,16,16);
                                session.chestIcons.put(tileset,preview);sheet.recycle();}
                        }
                    }
                    list.add(new Chest(chest.getInt("x"),chest.getInt("y"),
                        chest.getString("item"),chest.optString("name",chest.getString("item")),
                        preview));
                }
                JSONArray placed=data.optJSONArray("placedActors");
                if(placed!=null)for(int index=0;index<placed.length();index++){
                    JSONObject actor=placed.getJSONObject(index);
                    int key=actor.getInt("group")*256+actor.getInt("room");
                    ArrayList<Placement> list=session.placements.get(key);
                    if(list==null){list=new ArrayList<>();session.placements.put(key,list);}
                    list.add(new Placement(actor.getInt("x"),actor.getInt("y"),
                        actor.getInt("kind"),actor.getInt("id"),actor.getInt("subId")));
                    if(actor.getInt("kind")==1 && visiblePlacement(actor.getInt("id"))){
                        int id=actor.getInt("id"),group=actor.getInt("group"),room=actor.getInt("room");
                        int subId=actor.getInt("subId"),iconKey=(id<<8)|subId;
                        Bitmap icon=session.actorIcons.get(iconKey);
                        if(icon==null){icon=bitmap(session.assets.get(String.format(Locale.ROOT,
                            "maps/actors/interaction_%02x_%02x.png",id,subId)));
                            if(icon==null)icon=bitmap(session.assets.get(String.format(Locale.ROOT,
                                "maps/actors/interaction_%02x.png",id)));
                            if(icon!=null)session.actorIcons.put(iconKey,icon);}
                        if(icon==null)icon=session.npcMarker;
                        session.npcPreviews[group].add(new EnemyPreview(room,
                            (group<2?(room&15)*160:0)+actor.getInt("x"),
                            (group<2?(room>>4)*128:0)+actor.getInt("y"),icon));
                    }else if(actor.getInt("kind")==2 && actor.getInt("id")!=0x5a){
                        int id=actor.getInt("id"),group=actor.getInt("group"),room=actor.getInt("room");
                        Bitmap icon=session.enemyIcons.get(id);
                        if(icon==null){icon=bitmap(session.assets.get(String.format(Locale.ROOT,
                            "maps/actors/enemy_%02x.png",id)));
                            if(icon!=null)session.enemyIcons.put(id,icon);}
                        if(icon==null)icon=session.enemyMarker;
                        session.enemyPreviews[group].add(new EnemyPreview(room,
                            (group<2?(room&15)*160:0)+actor.getInt("x"),
                            (group<2?(room>>4)*128:0)+actor.getInt("y"),icon));
                    }
                    if(actor.getInt("kind")==1 && actor.getInt("id")==0xe1 &&
                            actor.getInt("group")<2){
                        int group=actor.getInt("group"),room=actor.getInt("room");
                        session.portals[group].add(new Portal(room,
                            (room&15)*160+actor.getInt("x"),
                            (room>>4)*128+actor.getInt("y"),true));
                    }
                }
                JSONArray hearts=data.optJSONArray("heartPlacements");
                if(hearts!=null)for(int index=0;index<hearts.length();index++){
                    JSONObject heart=hearts.getJSONObject(index);
                    int group=heart.getInt("group"),room=heart.getInt("room");
                    session.hearts[group].add(new Heart(room,
                        (group<2?(room&15)*160:0)+heart.getInt("x"),
                        (group<2?(room>>4)*128:0)+heart.getInt("y")));
                }
                JSONArray floors=data.optJSONArray("dungeonFloors");
                if(floors!=null)for(int index=0;index<floors.length();index++){
                    JSONObject floor=floors.getJSONObject(index);
                    session.dungeonFloors.add(new DungeonFloor(floor));
                }
                JSONArray trees=data.optJSONArray("seedTrees");
                if(trees!=null)for(int index=0;index<trees.length();index++){
                    JSONObject tree=trees.getJSONObject(index);
                    int group=tree.getInt("group"),type=tree.getInt("type");
                    Bitmap icon=session.seedIcons.get(type);
                    if(icon==null){icon=bitmap(session.assets.get("maps/seeds/"+type+".png"));
                        if(icon!=null)session.seedIcons.put(type,icon);}
                    if(icon!=null)session.seedTrees[group].add(new SeedTree(tree.getInt("x"),
                        tree.getInt("y"),tree.getString("name"),tree.optInt("season",-1),icon));
                }
                JSONArray previews=data.optJSONArray("enemyPreviews");
                if(previews!=null)for(int index=0;index<previews.length();index++){
                    JSONObject preview=previews.getJSONObject(index);
                    int group=preview.getInt("group"),room=preview.getInt("room");
                    int enemy=preview.getInt("id");
                    Bitmap icon=session.enemyIcons.get(enemy);
                    if(icon==null){icon=bitmap(session.assets.get(String.format(Locale.ROOT,
                        "maps/actors/enemy_%02x.png",enemy)));
                        if(icon!=null)session.enemyIcons.put(enemy,icon);}
                    if(icon==null)icon=session.enemyMarker;
                    session.randomEnemyPreviews[group].add(new EnemyPreview(room,
                        group<2?(room&15)*160+80:128,
                        group<2?(room>>4)*128+64:88,icon));
                }
                session.names=data.optJSONObject("objectNames");
                session.treasureNames=data.optJSONObject("treasureNames");
                session.bossHealth=data.optJSONObject("bossHealth");
                session.linkOamAnchors=data.optJSONArray("linkOamAnchors");
                session.swordTiles=bitmap(session.assets.get("maps/sword_tiles.png"));
                session.portalIcon=bitmap(session.assets.get("maps/portal.png"));
                session.makuTreePreview=bitmap(session.assets.get("maps/maku_tree_atlas.png"));
                try(InputStream saved=getContext().openFileInput("oracle_seasons_maku_tree.png")){
                    Bitmap remembered=BitmapFactory.decodeStream(saved);
                    if(remembered!=null && remembered.getWidth()==160 && remembered.getHeight()==128)
                        session.makuTreePreview=remembered;
                }catch(IOException ignored){ }
                JSONArray itemIcons=data.optJSONArray("itemIcons");
                if(itemIcons!=null)for(int index=0;index<itemIcons.length();index++){
                    String name=itemIcons.getString(index);
                    String path="maps/items/"+iconKey(name)+".png";
                    Bitmap icon=bitmap(session.assets.get(path));
                    if(icon!=null)session.itemIcons.put(iconKey(name),icon);
                }
                for(int direction=0;direction<4;direction++)for(int frame=0;frame<2;frame++){
                    String name=new String[]{"up","right","down","left"}[direction];
                    session.link[direction][frame]=bitmap(session.assets.get("maps/link_"+name+"_"+frame+".png"));
                }
                Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
                session.client=type.getConstructor().newInstance();
                session.read=type.getMethod("readBatch",List.class,long.class);
                session.pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
                session.worker.scheduleWithFixedDelay(()->poll(session),0,12,TimeUnit.MILLISECONDS);
            }catch(Exception error){post(()->{if(active==session){message="Oracle maps unavailable";invalidate();}});}
        });
    }

    private static Bitmap bitmap(byte[] bytes){return bytes==null?null:BitmapFactory.decodeByteArray(bytes,0,bytes.length);}
    private static Bitmap previewMarker(int color){
        Bitmap result=Bitmap.createBitmap(8,8,Bitmap.Config.ARGB_8888);
        Canvas canvas=new Canvas(result);Paint marker=new Paint();
        marker.setColor(Color.BLACK);canvas.drawRect(0,0,8,8,marker);
        marker.setColor(color);canvas.drawRect(1,1,7,7,marker);
        marker.setColor(Color.WHITE);canvas.drawRect(3,3,5,5,marker);
        return result;
    }
    private static String iconKey(String name){return name.toLowerCase(Locale.ROOT).replace(' ','_');}
    private static String itemIconKey(String name){
        String lower=name.toLowerCase(Locale.ROOT);
        if(lower.contains("rupee"))return "rupees";
        if(lower.endsWith("ring") || lower.contains(" ring l"))return "ring";
        return iconKey(name);
    }
    private static int u(byte[] data,int offset){return data[offset]&255;}
    private static float clamp(float value,float minimum,float maximum){return Math.max(minimum,Math.min(maximum,value));}
    private static String treasureName(int id,int subId,Session session){
        if(session.treasureNames!=null){
            String exact=session.treasureNames.optString(id+":"+subId,"");
            if(!exact.isEmpty())return exact;
        }
        switch(id){
            case 0x03:return "bombs";
            case 0x07:return "rod of seasons";
            case 0x08:return "magnet gloves";
            case 0x13:return "slingshot";
            case 0x15:return "shovel";
            case 0x16:return "bracelet";
            case 0x17:return "feather";
            case 0x28:return "rupees";
            case 0x2b:return "heart piece";
            case 0x2d:return "ring";
            case 0x30:return "small key";
            case 0x31:return "boss key";
            case 0x32:return "compass";
            case 0x33:return "map";
            case 0x34:return "gasha seed";
            default:return "";
        }
    }
    private static boolean mobileCharacter(int id){
        switch(id){
            case 0x29:case 0x31:case 0x36:case 0x37:case 0x4d:case 0x4f:
            case 0x53:case 0x54:case 0x59:case 0x5a:case 0x5b:case 0x5c:
            case 0x5d:case 0x5f:case 0x6a:case 0x89:case 0x8b:case 0x9d:
            case 0xad:case 0xb8:case 0xba:case 0xc8:case 0xcc:case 0xcd:
                return true;
            default:return false;
        }
    }
    private static boolean npcCharacter(int id){
        switch(id){
            case 0x10:case 0x28:case 0x29:case 0x2e:case 0x31:case 0x36:case 0x37:
            case 0x38:case 0x39:case 0x3a:case 0x3b:case 0x3c:case 0x3d:case 0x3f:
            case 0x40:case 0x41:case 0x42:case 0x43:case 0x44:case 0x45:case 0x46:
            case 0x48:case 0x49:case 0x4b:case 0x4c:case 0x4d:case 0x4e:case 0x4f:
            case 0x51:case 0x52:case 0x53:case 0x54:case 0x55:case 0x57:case 0x58:
            case 0x59:case 0x5a:case 0x5b:case 0x5c:case 0x5d:case 0x5f:case 0x65:
            case 0x66:case 0x68:case 0x69:case 0x6a:case 0x6d:case 0x72:case 0x73:
            case 0x83:case 0x88:case 0x89:case 0x8b:case 0x94:case 0x9a:case 0x9c:
            case 0x9d:case 0xab:case 0xad:case 0xb8:case 0xba:case 0xbf:case 0xc4:
            case 0xc8:case 0xc9:case 0xca:case 0xcb:case 0xcc:case 0xcd:
            case 0xd5:case 0xd6:case 0xe3:return true;
            default:return false;
        }
    }

    private static boolean visiblePlacement(int id){
        // These interactions are represented by map tiles or dedicated overlays.
        return id!=0x21 && id!=0x22 && id!=0x60 && id!=0xdc && id!=0xe1;
    }

    @SuppressWarnings("unchecked") private void poll(Session session){
        if(active!=session || !isShown())return;
        try{
            List<Object> requests=new ArrayList<>();
            requests.add(session.pair.newInstance(0x134L,16));
            requests.add(session.pair.newInstance(0xcc49L,18));
            requests.add(session.pair.newInstance(0xd000L,256));
            requests.add(session.pair.newInstance(0xcf00L,176));
            if(session.lastGroup<4)
                requests.add(session.pair.newInstance((session.lastGroup==0?0xc700L:0xc800L),256));
            else if(session.lastGroup>=4)
                requests.add(session.pair.newInstance((session.lastGroup==4 || session.lastGroup==6?
                    0xc900L:0xca00L),256));
            int firstSlot=session.scanSlot;
            for(int index=0;index<2;index++){
                int slot=1+(firstSlot-1+index)%15;
                requests.add(session.pair.newInstance(0xd000L+slot*256L,256));
            }
            session.scanSlot=1+(firstSlot+1)%15;
            Map<Long,byte[]> values=(Map<Long,byte[]>)session.read.invoke(session.client,requests,250L);
            byte[] header=values.get(0x134L),state=values.get(0xcc49L),first=values.get(0xd000L);
            if(header==null || header.length<16 || header[0]!='Z' || header[1]!='E' ||
                    header[2]!='L' || header[3]!='D' || header[6]!='D'){
                post(()->{if(active==session){detected=false;current=null;message="Start Oracle of Seasons";invalidate();}});return;
            }
            if(state==null || state.length<18 || first==null || first.length<64)return;
            int group=u(state,0),room=u(state,3),x=u(first,13),y=u(first,11),direction=u(first,8)&3;
            int season=u(state,5)&3;
            boolean makuAtlas=group==2 && room==0x0b;
            if(group==0)session.lastOverworldSeason=season;
            if(makuAtlas && session.lastOverworldSeason>=0)season=session.lastOverworldSeason;
            if(group>7 || u(first,0)==0 || (group>=2 && y>192))return;
            if((makuAtlas || (group==0 && (room==0xc9 || room==0xd9))) &&
                    (x>=160 || y>=128))return;
            session.lastGroup=group;
            if(group<4){
                byte[] flags=values.get(group==0?0xc700L:0xc800L);
                if(flags!=null && flags.length==256){
                    int flagGroup=group==0?0:1;
                    byte[] previousFlags=session.roomFlags[flagGroup];
                    if(previousFlags!=null)for(int index=0;index<256;index++)
                        if(((previousFlags[index]^flags[index])&0xef)!=0){
                            if(flagGroup==0)session.remembered.remove(index);
                            else for(int memoryGroup=1;memoryGroup<=3;memoryGroup++)
                                session.remembered.remove(memoryGroup*256+index);
                        }
                    session.roomFlags[flagGroup]=flags;
                }
            }
            boolean newRoom=session.objectRoom!=group*256+room;
            if(newRoom){session.objectData.clear();session.spritePages.clear();session.objectRoom=group*256+room;}
            for(int index=0;index<2;index++){
                int slot=1+(firstSlot-1+index)%15;
                long address=0xd000L+slot*256L;
                byte[] object=values.get(address);
                if(object!=null)session.objectData.put(address,object);
            }
            if(newRoom){
                try{
                    List<Object> objectRequests=new ArrayList<>();
                    objectRequests.add(session.pair.newInstance(0xcc49L,18));
                    for(int slot=1;slot<16;slot++)
                        objectRequests.add(session.pair.newInstance(0xd000L+slot*256L,256));
                    Map<Long,byte[]> roomObjects=(Map<Long,byte[]>)session.read.invoke(
                        session.client,objectRequests,400L);
                    byte[] roomState=roomObjects.get(0xcc49L);
                    if(roomState!=null && roomState.length>=4 &&
                            u(roomState,0)==group && u(roomState,3)==room)
                        for(int slot=1;slot<16;slot++){
                            long address=0xd000L+slot*256L;
                            byte[] object=roomObjects.get(address);
                            if(object!=null && object.length==256)
                                session.objectData.put(address,object);
                        }
                }catch(Exception ignored){ }
            }
            int assetGroup=group>=6?group-2:group;
            JSONObject entry=session.rooms.get(assetGroup*256+room);
            if(entry==null){post(()->{if(active==session){message="Room map unavailable";invalidate();}});return;}
            int mapKey=assetGroup*1024+room*4+(group==0?season:0);
            Bitmap map=session.maps.get(mapKey);
            if(map==null){
                JSONArray variants=entry.optJSONArray("seasonImages");
                String mapPath=variants!=null && variants.length()>season && group==0?
                    variants.getString(season):entry.getString("image");
                map=bitmap(session.assets.get(mapPath));
                if(map==null)return;
                if(session.maps.size()>16)session.maps.clear();session.maps.put(mapKey,map);}
            Bitmap overview=null;
            DungeonAtlas dungeonAtlas=null;
            int mapOffsetX=0,mapOffsetY=0;
            if(group<2 || makuAtlas){int worldKey=group==1?4:season;
                overview=session.worlds[worldKey];
                if(overview==null){overview=bitmap(session.assets.get(group!=1?
                    "maps/world_0_"+season+".png":"maps/world_1.png"));
                    session.worlds[worldKey]=overview;}
                if(makuAtlas){mapOffsetX=9*160;mapOffsetY=12*128;}}
            else{
                int dungeon=assetGroup>=4?u(state,12):-1;
                int floorNumber=assetGroup>=4?u(state,14):0;
                DungeonFloor floor=null;
                if(session.dungeonAtlas!=null && session.dungeonAtlas.group==assetGroup)
                    for(DungeonFloor candidate:session.dungeonFloors)
                        if(candidate.group==assetGroup &&
                                candidate.dungeon==session.dungeonAtlas.dungeon &&
                                candidate.positions.containsKey(room)){floor=candidate;break;}
                for(DungeonFloor candidate:session.dungeonFloors)
                    if(floor==null && candidate.group==assetGroup && candidate.dungeon==dungeon &&
                            candidate.floor==floorNumber && candidate.positions.containsKey(room)){
                        floor=candidate;break;
                    }
                if(floor==null)for(DungeonFloor candidate:session.dungeonFloors)
                    if(candidate.group==assetGroup && candidate.positions.containsKey(room)){
                        floor=candidate;break;
                    }
                if(floor!=null){
                    DungeonAtlas atlas=session.dungeonAtlas;
                    if(atlas==null || atlas.group!=assetGroup || atlas.dungeon!=floor.dungeon){
                        atlas=buildDungeonMap(session,assetGroup,floor.dungeon);
                        session.dungeonAtlas=atlas;
                    }
                    overview=atlas.image;
                    dungeonAtlas=atlas;
                    int[] position=atlas.positions.get((floor.floor<<8)|room);
                    mapOffsetX=position[0];mapOffsetY=position[1];
                }
            }
            ArrayList<TileChange> tileChanges=new ArrayList<>();
            Bitmap metatiles=null;
            byte[] liveLayout=values.get(0xcf00L);
            String originalLayout=entry.optString("layout","");
            JSONArray seasonLayouts=entry.optJSONArray("seasonLayouts");
            if(group==0 && seasonLayouts!=null && seasonLayouts.length()>season)
                originalLayout=seasonLayouts.optString(season,originalLayout);
            int columns=group>=4?16:10,rows=group>=4?11:8;
            if(!newRoom && liveLayout!=null && liveLayout.length>=rows*16 &&
                    originalLayout.length()>=columns*rows*2){
                for(int row=0;row<rows;row++)for(int column=0;column<columns;column++){
                    int index=row*columns+column;
                    int original=Integer.parseInt(originalLayout.substring(index*2,index*2+2),16);
                    int live=u(liveLayout,row*16+column);
                    if(live!=original)tileChanges.add(new TileChange(
                        (group<2?(room&15)*160:mapOffsetX)+column*16,
                        (group<2?(room>>4)*128:mapOffsetY)+row*16,live));
                }
                if(tileChanges.size()>(group>=4?96:24))tileChanges.clear();
                if(!tileChanges.isEmpty()){
                    int tileset=entry.getInt("tileset");
                    int sheetKey=tileset*4+(entry.optBoolean("seasonal")?season:0);
                    metatiles=session.metatiles.get(sheetKey);
                    if(metatiles==null){metatiles=bitmap(session.assets.get(String.format(Locale.ROOT,
                        entry.optBoolean("seasonal")?"maps/tilesets/%02x_%d.png":"maps/tilesets/%02x.png",
                        tileset,season)));
                        if(metatiles!=null)session.metatiles.put(sheetKey,metatiles);}
                }
            }
            if(!newRoom && liveLayout!=null && liveLayout.length>=rows*16){
                for(TileChange change:tileChanges)change.sheet=metatiles;
                session.tileMemory.put(group*256+room,new ArrayList<>(tileChanges));
            }
            if(group<2 || overview!=null){
                ArrayList<TileChange> visibleChanges=new ArrayList<>();
                if(group<2){
                    for(int otherRoom=0;otherRoom<256;otherRoom++){
                        ArrayList<TileChange> remembered=session.tileMemory.get(group*256+otherRoom);
                        if(remembered!=null)visibleChanges.addAll(remembered);
                    }
                    if(group==0 && session.roomFlags[0]!=null &&
                            (u(session.roomFlags[0],0xd9)&0x80)!=0){
                        JSONObject gate=session.rooms.get(0xd9);
                        if(gate!=null){
                            int tileset=gate.optInt("tileset",-1);
                            int sheetKey=tileset*4+season;
                            Bitmap sheet=session.metatiles.get(sheetKey);
                            if(sheet==null){
                                sheet=bitmap(session.assets.get(String.format(Locale.ROOT,
                                    "maps/tilesets/%02x_%d.png",tileset,season)));
                                if(sheet!=null)session.metatiles.put(sheetKey,sheet);
                            }
                            if(sheet!=null){
                                int[] replacements={0xbf,0xbf,0xa9,0xaa};
                                for(int index=0;index<replacements.length;index++){
                                    TileChange change=new TileChange((0xd9&15)*160+(4+index%2)*16,
                                        (0xd9>>4)*128+(1+index/2)*16,replacements[index]);
                                    change.sheet=sheet;visibleChanges.add(change);
                                }
                            }
                        }
                    }
                }else if(dungeonAtlas!=null){
                    for(int key:dungeonAtlas.positions.keySet()){
                        ArrayList<TileChange> remembered=session.tileMemory.get(group*256+(key&255));
                        if(remembered!=null)visibleChanges.addAll(remembered);
                    }
                    byte[] dungeonFlags=assetGroup>=4?
                        values.get(assetGroup==4?0xc900L:0xca00L):null;
                    if(dungeonFlags!=null)for(Map.Entry<Integer,int[]> position:dungeonAtlas.positions.entrySet()){
                        int otherRoom=position.getKey()&255;
                        int opened=u(dungeonFlags,otherRoom)&15;
                        if(opened==0)continue;
                        JSONObject roomEntry=session.rooms.get(assetGroup*256+otherRoom);
                        if(roomEntry==null)continue;
                        String layout=roomEntry.optString("layout","");
                        if(layout.length()<16*11*2)continue;
                        int tileset=roomEntry.optInt("tileset",-1);
                        Bitmap sheet=session.metatiles.get(tileset*4);
                        if(sheet==null){
                            sheet=bitmap(session.assets.get(String.format(Locale.ROOT,
                                "maps/tilesets/%02x.png",tileset)));
                            if(sheet!=null)session.metatiles.put(tileset*4,sheet);
                        }
                        if(sheet==null)continue;
                        for(int row=0;row<11;row++)for(int column=0;column<16;column++){
                            int index=row*16+column;
                            int tile=Integer.parseInt(layout.substring(index*2,index*2+2),16);
                            if(tile>=0x70 && tile<=0x77 && (opened&(1<<(tile&3)))!=0){
                                TileChange passage=new TileChange(position.getValue()[0]+column*16,
                                    position.getValue()[1]+row*16,0xa0);
                                passage.sheet=sheet;visibleChanges.add(passage);
                            }
                        }
                    }
                }
                tileChanges=visibleChanges;
            }
            ArrayList<Actor> actors=new ArrayList<>();
            for(int slot=0;slot<16;slot++){
                byte[] data=slot==0?first:session.objectData.get(0xd000L+slot*256L);
                if(data==null || data.length<256)continue;
                for(int kind=0;kind<4;kind++){
                    int offset=kind*64;
                    if(slot==0 && kind==0)continue;
                    int enabled=u(data,offset),id=u(data,offset+1),subId=u(data,offset+2);
                    int ax=u(data,offset+13),ay=u(data,offset+11),visible=u(data,offset+26);
                    if(enabled==0 || (visible&0x80)==0)continue;
                    if(ax>=map.getWidth() || ay>=map.getHeight()){
                        if(group>=2 || Math.abs(ax-x)>80 || Math.abs(ay-y)>72)continue;
                    }
                    if(ax==0 && ay==0)continue;
                    String type=kind==1?"interaction":kind==2?"enemy":kind==0?"item":"part";
                    String name=type;
                    JSONObject groupNames=session.names==null?null:session.names.optJSONObject(type);
                    if(groupNames!=null)name=groupNames.optString(String.valueOf(id),type);
                    name=name.replaceFirst("^(INTERAC|ENEMY|ITEM|TREASURE)_","").replace('_',' ').toLowerCase(Locale.ROOT);
                    if(kind==1 && id==0x60)name=treasureName(u(data,offset+3),
                        u(data,offset+0x30),session);
                    int displayKind=(kind==0 && slot>=6) || (kind==1 && id==0x60)
                        ? 0 : kind==2 ? 2 : 1;
                    int maximum=kind==2 && session.bossHealth!=null
                        ?session.bossHealth.optInt(id+":"+subId,session.bossHealth.optInt(String.valueOf(id),0)):0;
                    int health=maximum>0?u(data,offset+0x29):0;
                    actors.add(new Actor(ax,ay,displayKind,kind,id,subId,slot,name,health,maximum));
                }
            }
            ArrayList<Chest> unopened=new ArrayList<>();
            if(group<2){
                long address=group==0?0xc700L:0xc800L;
                byte[] flags=values.get(address);
                if(flags==null || flags.length<256){
                    List<Object> flagRequest=new ArrayList<>();
                    flagRequest.add(session.pair.newInstance(address,256));
                    Map<Long,byte[]> result=(Map<Long,byte[]>)session.read.invoke(session.client,flagRequest,100L);
                    flags=result.get(address);
                }
                for(int roomIndex=0;roomIndex<256;roomIndex++){
                    ArrayList<Chest> roomChests=session.chests.get(group*256+roomIndex);
                    if(roomChests==null || (flags!=null && flags.length>roomIndex && (u(flags,roomIndex)&0x20)!=0))continue;
                    for(Chest chest:roomChests)unopened.add(new Chest((roomIndex&15)*160+chest.x,
                        (roomIndex>>4)*128+chest.y,chest.item,chest.name,chest.preview));
                }
            }else if(dungeonAtlas!=null){
                int flagHigh=assetGroup<4?0xc8:assetGroup==4?0xc9:0xca;
                byte[] flags=values.get((long)flagHigh<<8);
                for(int key:dungeonAtlas.positions.keySet()){
                    int otherRoom=key&255;
                    if(flags!=null && (u(flags,otherRoom)&0x20)!=0)continue;
                    ArrayList<Chest> roomChests=session.chests.get(assetGroup*256+otherRoom);
                    if(roomChests==null)continue;
                    int[] position=dungeonAtlas.positions.get(key);
                    for(Chest chest:roomChests)unopened.add(new Chest(
                        position[0]+chest.x,position[1]+chest.y,
                        chest.item,chest.name,chest.preview));
                }
            }else{
                ArrayList<Chest> roomChests=session.chests.get(assetGroup*256+room);
                if(roomChests!=null){
                    int flagHigh=assetGroup==4?0xc9:0xca;
                    byte[] flags=values.get((long)flagHigh<<8);
                    if(flags==null || (u(flags,room)&0x20)==0)unopened.addAll(roomChests);
                }
            }
            ArrayList<Heart> visibleHearts=new ArrayList<>();
            if(group<2){
                byte[] flags=session.roomFlags[group];
                for(Heart heart:session.hearts[group])
                    if(flags==null || (u(flags,heart.room)&0x20)==0)visibleHearts.add(heart);
            }else if(dungeonAtlas!=null){
                byte[] flags=values.get(assetGroup<4?0xc800L:
                    assetGroup==4?0xc900L:0xca00L);
                for(Map.Entry<Integer,int[]> position:dungeonAtlas.positions.entrySet()){
                    int otherRoom=position.getKey()&255;
                    if(flags!=null && (u(flags,otherRoom)&0x20)!=0)continue;
                    for(Heart heart:session.hearts[assetGroup])if(heart.room==otherRoom)
                        visibleHearts.add(new Heart(otherRoom,position.getValue()[0]+heart.x,
                            position.getValue()[1]+heart.y));
                }
            }else{
                byte[] flags=assetGroup>=4?values.get(assetGroup==4?0xc900L:0xca00L):null;
                for(Heart heart:session.hearts[assetGroup])if(heart.room==room &&
                    (flags==null || (u(flags,room)&0x20)==0))visibleHearts.add(heart);
            }
            int animation=u(first,0x32);
            Bitmap avatar=session.linkFrames.get(animation);
            if(avatar==null){
                avatar=bitmap(session.assets.get(String.format(Locale.ROOT,
                    "maps/link_frame_%03d.png",animation)));
                if(avatar!=null)session.linkFrames.put(animation,avatar);
            }
            ArrayList<Sprite> swords=new ArrayList<>();
            ArrayList<Sprite> sprites=spriteSnapshot(session,first,x,y,animation,
                map.getWidth(),map.getHeight(),swords);
            if(group==2 && room==0x0b)
                captureMakuTree(session,map,sprites);
            if(group<2)for(Portal portal:session.portals[group])if(portal.room==room){
                int px=portal.x-(room&15)*160,py=portal.y-(room>>4)*128;
                sprites.removeIf(sprite->Math.abs(sprite.x+4-px)<=10 &&
                    Math.abs(sprite.y+8-py)<=12);
            }
            ArrayList<ProjectedActor> offscreen=new ArrayList<>();
            ArrayList<EnemyPreview> previews=new ArrayList<>();
            if(group<2 || dungeonAtlas!=null){
                int previewGroup=group<2?group:assetGroup;
                if(session.objectData.size()==15)
                    rememberActors(session,previewGroup,room,actors,sprites);
                for(EnemyPreview preview:session.enemyPreviews[previewGroup]){
                    if(preview.room==room || session.remembered.containsKey(previewGroup*256+preview.room))continue;
                    if(dungeonAtlas!=null){
                        int[] position=dungeonAtlas.roomPosition(preview.room);
                        if(position!=null)previews.add(new EnemyPreview(preview.room,
                            position[0]+preview.x,position[1]+preview.y,preview.icon));
                    }else previews.add(preview);
                }
                for(EnemyPreview preview:session.npcPreviews[previewGroup]){
                    if(preview.room==room || session.remembered.containsKey(previewGroup*256+preview.room))continue;
                    if(dungeonAtlas!=null){
                        int[] position=dungeonAtlas.roomPosition(preview.room);
                        if(position!=null)previews.add(new EnemyPreview(preview.room,
                            position[0]+preview.x,position[1]+preview.y,preview.icon));
                    }else previews.add(preview);
                }
                for(EnemyPreview preview:session.randomEnemyPreviews[previewGroup]){
                    if(dungeonAtlas!=null){
                        int[] position=dungeonAtlas.roomPosition(preview.room);
                        if(position!=null)previews.add(new EnemyPreview(preview.room,
                            position[0]+preview.x,position[1]+preview.y,preview.icon));
                    }else previews.add(preview);
                }
                for(int otherRoom=0;otherRoom<256;otherRoom++){
                    if(otherRoom==room)continue;
                    int key=previewGroup*256+otherRoom;
                    ArrayList<ActorMemory> seen=session.remembered.get(key);
                    if(seen==null)continue;
                    int[] position=dungeonAtlas==null?null:dungeonAtlas.roomPosition(otherRoom);
                    if(dungeonAtlas!=null && position==null)continue;
                    for(ActorMemory actor:seen){
                        offscreen.add(new ProjectedActor(
                            (position==null?(otherRoom&15)*160:position[0])+actor.x,
                            (position==null?(otherRoom>>4)*128:position[1])+actor.y,
                            actor.frames,actor.icon));
                    }
                }
            }
            Bitmap entranceOverlay=null;
            if(group==0 && overview!=null &&
                    (session.roomFlags[0]==null || (u(session.roomFlags[0],0x96)&0x80)==0)){
                entranceOverlay=session.closedEntrance[season];
                if(entranceOverlay==null){
                    JSONObject entrance=session.rooms.get(0x96);
                    JSONArray images=entrance==null?null:entrance.optJSONArray("closedSeasonImages");
                    if(images!=null && images.length()>season){
                        entranceOverlay=bitmap(session.assets.get(images.getString(season)));
                        session.closedEntrance[season]=entranceOverlay;
                    }
                }
            }
            if(makuAtlas && session.lastOverworldUpdate!=null){
                Update world=session.lastOverworldUpdate;
                ArrayList<TileChange> joinedChanges=new ArrayList<>(world.tileChanges);
                joinedChanges.addAll(tileChanges);tileChanges=joinedChanges;
                unopened.addAll(world.chests);
                visibleHearts.addAll(world.hearts);
                offscreen.addAll(world.offscreen);
                previews.addAll(world.previews);
                entranceOverlay=world.entranceOverlay;
            }
            Update update=new Update(group,room,season,x,y,direction,animation,avatar,
                overview!=null?overview:map,actors,unopened,visibleHearts,sprites,swords,offscreen,previews,
                metatiles,tileChanges,group<2?session.seedTrees[group]:
                    makuAtlas?session.seedTrees[0]:Collections.emptyList(),
                entranceOverlay,(group<2 || makuAtlas)?session.roomFlags[group==1?1:0]:null,
                mapOffsetX,mapOffsetY,dungeonAtlas!=null);
            if(group==0)session.lastOverworldUpdate=update;
            session.pending=update;
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{
                Update pending=session.pending;session.queued.set(false);
                if(active==session && pending!=null)apply(pending);
            });
        }catch(Exception disconnected){ }
    }

    @SuppressWarnings("unchecked") private ArrayList<Sprite> spriteSnapshot(Session session,
            byte[] link,int linkX,int linkY,int frame,int width,int height,
            ArrayList<Sprite> swords){
        ArrayList<Sprite> sprites=new ArrayList<>();
        try{
            List<Object> requests=new ArrayList<>();
            requests.add(session.pair.newInstance(0xfe00L,160));
            requests.add(session.pair.newInstance(0x10f40L,64));
            Map<Long,byte[]> values=(Map<Long,byte[]>)session.read.invoke(session.client,requests,180L);
            byte[] oam=values.get(0xfe00L),palette=values.get(0x10f40L);
            if(oam==null || oam.length<160 || palette==null || palette.length<64)return sprites;
            int offsetX=0,offsetY=16;
            JSONArray anchor=session.linkOamAnchors==null?null:session.linkOamAnchors.optJSONArray(frame);
            if(anchor!=null && anchor.length()>=3){
                int tile=(u(link,0x1d)+anchor.optInt(2))&255;
                for(int index=0;index<40;index++){
                    int base=index*4,oy=u(oam,base),ox=u(oam,base+1);
                    if(oy<16 || oy>=160 || ox==0 || (u(oam,base+3)&8)==0 || u(oam,base+2)!=tile)continue;
                    offsetX=ox-linkX-signed(anchor.optInt(1));
                    offsetY=oy-linkY-signed(anchor.optInt(0));
                    break;
                }
            }
            TreeSet<Integer> needed=new TreeSet<>();
            for(int index=0;index<40;index++){
                int base=index*4,oy=u(oam,base),ox=u(oam,base+1),flags=u(oam,base+3);
                int sx=ox-8-offsetX,sy=oy-16-offsetY;
                if(oy<16 || oy>=160 || ox==0 || (flags&0x88)!=0 ||
                        sx>=width || sx+8<=0 || sy>=height || sy+16<=0)continue;
                needed.add((u(oam,base+2)&0xfe)/16);
            }
            List<Object> pageRequests=new ArrayList<>();
            ArrayList<Integer> selectedPages=new ArrayList<>();
            for(int page:needed)if(!session.spritePages.containsKey(page) && selectedPages.size()<3)
                selectedPages.add(page);
            ArrayList<Integer> pages=new ArrayList<>(needed);
            if(!pages.isEmpty())for(int index=0;index<pages.size() && selectedPages.size()<3;index++){
                int page=pages.get((session.pageCursor+index)%pages.size());
                if(!selectedPages.contains(page))selectedPages.add(page);
            }
            session.pageCursor++;
            for(int page:selectedPages)pageRequests.add(session.pair.newInstance(0x8000L+page*256L,256));
            if(!pageRequests.isEmpty()){
                Map<Long,byte[]> tileData=(Map<Long,byte[]>)session.read.invoke(session.client,pageRequests,180L);
                for(int page:selectedPages){byte[] data=tileData.get(0x8000L+page*256L);
                    if(data!=null && data.length==256)session.spritePages.put(page,data);}
            }
            int[][] colors=new int[8][4];
            for(int color=0;color<8;color++)for(int shade=1;shade<4;shade++)
                colors[color][shade]=gbcColor(palette,color*8+shade*2);
            for(int index=0;index<40;index++){
                int base=index*4,oy=u(oam,base),ox=u(oam,base+1),flags=u(oam,base+3);
                int sx=ox-8-offsetX,sy=oy-16-offsetY;
                if(oy<16 || oy>=160 || ox==0 || (flags&0x80)!=0 ||
                        sx>=width || sx+8<=0 || sy>=height || sy+16<=0)continue;
                int tile=u(oam,base+2)&0xfe,page=tile/16;
                if((flags&8)!=0){
                    if(tile>=0x52 && tile<=0x68 && session.swordTiles!=null){
                        Bitmap sword=swordSprite(session,tile,flags,colors[flags&7]);
                        if(sword!=null)swords.add(new Sprite(sx,sy,sword));
                    }
                    continue;
                }
                byte[] data=session.spritePages.get(page);
                if(data==null)continue;
                long key=tile|((long)(flags&0x67)<<8);
                for(int row=0;row<16;row++){
                    int address=(tile%16+row/8)*16+(row%8)*2;
                    key=key*1099511628211L^u(data,address);
                    key=key*1099511628211L^u(data,address+1);
                }
                for(int shade=1;shade<4;shade++)key=key*1099511628211L^colors[flags&7][shade];
                Bitmap image=session.spriteImages.get(key);
                if(image==null){
                    int[] pixels=new int[128];
                    for(int py=0;py<16;py++){
                        int sourceY=(flags&0x40)!=0?15-py:py;
                        int address=(tile%16+sourceY/8)*16+(sourceY%8)*2;
                        int low=u(data,address),high=u(data,address+1);
                        for(int px=0;px<8;px++){
                            int bit=(flags&0x20)!=0?px:7-px;
                            int shade=((high>>bit)&1)*2+((low>>bit)&1);
                            if(shade!=0)pixels[py*8+px]=colors[flags&7][shade];
                        }
                    }
                    image=Bitmap.createBitmap(pixels,8,16,Bitmap.Config.ARGB_8888);
                    if(session.spriteImages.size()>=256)session.spriteImages.clear();
                    session.spriteImages.put(key,image);
                }
                sprites.add(new Sprite(sx,sy,image));
            }
        }catch(Exception unavailable){ }
        return sprites;
    }

    private static Bitmap swordSprite(Session session,int tile,int flags,int[] colors){
        long key=Long.MIN_VALUE|tile|((long)(flags&0x67)<<8);
        for(int shade=1;shade<4;shade++)key=key*1099511628211L^colors[shade];
        Bitmap image=session.spriteImages.get(key);
        if(image!=null)return image;
        int[] pixels=new int[8*16];
        int sourceX=((tile-0x52)/2)*8;
        for(int y=0;y<16;y++)for(int x=0;x<8;x++){
            int sample=session.swordTiles.getPixel(sourceX+((flags&0x20)!=0?7-x:x),
                (flags&0x40)!=0?15-y:y);
            int shade=Color.red(sample)/85;
            pixels[y*8+x]=shade==0?Color.TRANSPARENT:colors[Math.min(3,shade)];
        }
        image=Bitmap.createBitmap(pixels,8,16,Bitmap.Config.ARGB_8888);
        if(session.spriteImages.size()>=256)session.spriteImages.clear();
        session.spriteImages.put(key,image);
        return image;
    }

    private static void rememberActors(Session session,int group,int room,
            ArrayList<Actor> actors,ArrayList<Sprite> sprites){
        int roomKey=group*256+room;
        ArrayList<Placement> placements=session.placements.get(roomKey);
        ArrayList<Actor> fixed=new ArrayList<>();
        HashSet<Integer> placedSlots=new HashSet<>();
        for(Actor actor:actors){
            if(actor.sourceKind==3)continue;
            if(actor.sourceKind==2 && actor.id==0x5a)continue;
            if(actor.x>=(group>=4?256:160) || actor.y>=(group>=4?176:128))continue;
            if(actor.sourceKind==0 && "heart piece".equalsIgnoreCase(actor.name))continue;
            if(actor.sourceKind==1 && !visiblePlacement(actor.id))continue;
            boolean placed=false;
            if(placements!=null && !npcCharacter(actor.id) && !mobileCharacter(actor.id))for(Placement candidate:placements)
                if(candidate.kind==actor.sourceKind && candidate.id==actor.id &&
                        candidate.subId==actor.subId &&
                        Math.abs(candidate.x-actor.x)<=4 && Math.abs(candidate.y-actor.y)<=4){
                    fixed.add(new Actor(candidate.x,candidate.y,actor.kind,actor.sourceKind,
                        actor.id,actor.subId,actor.slot,actor.name,actor.health,actor.maxHealth));
                    placedSlots.add(actor.slotKey());placed=true;break;
                }
            if(!placed)fixed.add(actor);
        }
        ArrayList<ActorMemory> previous=session.remembered.get(roomKey);
        HashMap<Integer,ActorMemory> old=new HashMap<>();
        if(previous!=null)for(ActorMemory actor:previous)old.put(actor.slotKey(),actor);
        HashMap<Integer,ArrayList<Sprite>> parts=new HashMap<>();
        for(Sprite sprite:sprites){
            Actor nearest=null;int distance=18*18;
            for(Actor actor:fixed){
                int dx=sprite.x+4-actor.x,dy=sprite.y+8-actor.y;
                int candidate=dx*dx+dy*dy;
                if(candidate<distance){distance=candidate;nearest=actor;}
            }
            if(nearest!=null){
                int key=nearest.slotKey();
                ArrayList<Sprite> list=parts.get(key);
                if(list==null){list=new ArrayList<>();parts.put(key,list);}
                list.add(new Sprite(sprite.x-nearest.x,sprite.y-nearest.y,sprite.image));
            }
        }
        ArrayList<ActorMemory> updated=new ArrayList<>();
        for(Actor actor:fixed){
            boolean dynamic=!placedSlots.contains(actor.slotKey());
            ActorMemory memory=old.get(actor.slotKey());
            if(memory==null || memory.id!=actor.id || memory.subId!=actor.subId ||
                    memory.dynamic!=dynamic)
                memory=new ActorMemory(actor.x,actor.y,actor.sourceKind,actor.id,
                    actor.subId,actor.slot,dynamic);
            memory.x=actor.x;memory.y=actor.y;
            if(actor.sourceKind==1){
                memory.icon=session.actorIcons.get((actor.id<<8)|actor.subId);
                if(memory.icon==null)memory.icon=session.npcMarker;
            }else if(actor.sourceKind==0){
                memory.icon=session.itemIcons.get(itemIconKey(actor.name));
            }else if(actor.sourceKind==2){
                memory.icon=session.enemyIcons.get(actor.id);
                if(memory.icon==null)memory.icon=session.enemyMarker;
            }
            ArrayList<Sprite> frame=parts.get(actor.slotKey());
            if(frame!=null && !frame.isEmpty() && !memory.hasFrame(frame)){
                if(memory.frames.size()==4)memory.frames.remove(0);
                memory.frames.add(frame);
            }
            if(!memory.frames.isEmpty() || memory.icon!=null){
                if(dynamic && group<2)for(int otherKey:session.remembered.keySet()){
                    if(otherKey==roomKey)continue;
                    ArrayList<ActorMemory> other=session.remembered.get(otherKey);
                    if(other==null)continue;
                    for(int index=other.size()-1;index>=0;index--){
                        ActorMemory prior=other.get(index);
                        if(prior.dynamic && prior.kind==memory.kind && prior.id==memory.id &&
                                prior.subId==memory.subId && prior.slot==memory.slot &&
                                (otherKey>>8)==group &&
                                Math.abs((otherKey&15)*160+prior.x-(room&15)*160-memory.x)<=32 &&
                                Math.abs(((otherKey&255)>>4)*128+prior.y-(room>>4)*128-memory.y)<=32)
                            other.remove(index);
                    }
                }
                updated.add(memory);
            }
        }
        session.remembered.put(roomKey,updated);
    }

    private static DungeonAtlas buildDungeonMap(Session session,int group,int dungeon){
        ArrayList<DungeonFloor> floors=new ArrayList<>();
        boolean interior=dungeon>=0x100;
        int roomWidth=group>=4?256:160,roomHeight=group>=4?176:128;
        int inset=interior?0:48,spacing=interior?0:24;
        int left=8,right=0;
        for(DungeonFloor floor:session.dungeonFloors)
            if(floor.group==group && floor.dungeon==dungeon){
                floors.add(floor);
                left=Math.min(left,floor.minColumn);right=Math.max(right,floor.maxColumn);
            }
        floors.sort((a,b)->Integer.compare(b.floor,a.floor));
        int height=0;
        for(DungeonFloor floor:floors)height+=(floor.maxRow-floor.minRow+1)*roomHeight+spacing;
        int width=(right-left+1)*roomWidth+inset;
        Bitmap image=Bitmap.createBitmap(width,height,Bitmap.Config.RGB_565);
        Canvas canvas=new Canvas(image);
        canvas.drawColor(Color.rgb(2,7,17));
        Paint paint=new Paint();paint.setFilterBitmap(false);
        DungeonAtlas atlas=new DungeonAtlas(group,dungeon,image);
        int top=0;
        for(DungeonFloor floor:floors){
            if(!interior){
                Paint label=new Paint();label.setColor(Color.WHITE);
                label.setTypeface(Typeface.create("monospace",Typeface.BOLD));label.setTextSize(20);
                int number=floor.baseFloor+floor.floor;
                String name=number<3?"B"+(3-number):(number-2)+"F";
                canvas.drawText(name,4,top+28,label);
            }
            for(Map.Entry<Integer,int[]> entry:floor.positions.entrySet()){
                int room=entry.getKey();
                int[] cell=entry.getValue();
                int x=inset+(cell[0]-left)*roomWidth,y=top+(cell[1]-floor.minRow)*roomHeight;
                atlas.positions.put((floor.floor<<8)|room,new int[]{x,y});
                byte[] bytes=session.assets.get(String.format(Locale.ROOT,
                    "maps/rooms/%1x%02x.png",floor.group,room));
                Bitmap tile=bitmap(bytes);
                if(tile==null)continue;
                canvas.drawBitmap(tile,x,y,paint);
                tile.recycle();
            }
            top+=(floor.maxRow-floor.minRow+1)*roomHeight+spacing;
        }
        return atlas;
    }

    private static Bitmap paletteOverlay(Bitmap indices,byte[] palette){
        if(indices==null)return null;
        int width=indices.getWidth(),height=indices.getHeight();
        int[] pixels=new int[width*height];
        indices.getPixels(pixels,0,width,0,0,width,height);
        int[][] colors=new int[8][4];
        for(int slot=0;slot<8;slot++)for(int shade=0;shade<4;shade++)
            colors[slot][shade]=gbcColor(palette,slot*8+shade*2);
        for(int index=0;index<pixels.length;index++){
            int pixel=pixels[index];
            pixels[index]=colors[(pixel>>16)&7][(pixel>>8)&3];
        }
        return Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);
    }

    private void captureMakuTree(Session session,Bitmap room,ArrayList<Sprite> sprites){
        long now=android.os.SystemClock.uptimeMillis();
        if(now-session.lastTreeCapture<500 || room.getWidth()!=160 || room.getHeight()!=128)return;
        int parts=0;
        for(Sprite sprite:sprites)if(sprite.x>=20 && sprite.x<140 &&
                sprite.y>=0 && sprite.y<72)parts++;
        if(parts<8)return;
        Bitmap preview=room.copy(Bitmap.Config.ARGB_8888,true);
        Canvas canvas=new Canvas(preview);
        Paint spritePaint=new Paint();
        spritePaint.setFilterBitmap(false);
        for(Sprite sprite:sprites)if(sprite.x>=20 && sprite.x<140 &&
                sprite.y>=0 && sprite.y<72)
            canvas.drawBitmap(sprite.image,sprite.x,sprite.y,spritePaint);
        session.makuTreePreview=preview;
        session.lastTreeCapture=now;
        if(now-session.lastTreeSave>=2000){
            try(OutputStream saved=getContext().openFileOutput(
                    "oracle_seasons_maku_tree.png",Context.MODE_PRIVATE)){
                preview.compress(Bitmap.CompressFormat.PNG,100,saved);
                session.lastTreeSave=now;
            }catch(IOException ignored){ }
        }
    }

    private static int signed(int value){return value<128?value:value-256;}

    private static int gbcColor(byte[] palette,int offset){
        int value=u(palette,offset)|(u(palette,offset+1)<<8);
        double r=Math.pow((value&31)/31d,1.7),g=Math.pow(((value>>5)&31)/31d,1.7);
        double b=Math.pow(((value>>10)&31)/31d,1.7);
        return Color.rgb(gbcChannel(.94*(.82*r+.24*g-.06*b)),
            gbcChannel(.94*(.125*r+.665*g+.21*b)),
            gbcChannel(.94*(.195*r+.075*g+.73*b)));
    }

    private static int gbcChannel(double value){
        int channel=(int)Math.round(Math.pow(Math.max(0,value),1/2.2)*31);
        channel=Math.max(0,Math.min(31,channel));return channel*8+channel/4;
    }

    private void apply(Update update){
        Update previous=current;
        float previousLinkX=0,previousLinkY=0;
        if(previous!=null){
            float previousScale=scale();
            previousLinkX=panX+previous.worldX*previousScale;
            previousLinkY=panY+previous.worldY*previousScale;
        }
        boolean changed=previous==null || previous.group!=update.group || previous.room!=update.room;
        boolean moved=changed || previous.x!=update.x || previous.y!=update.y;
        boolean horizontalMoved=previous==null || previous.x!=update.x;
        boolean verticalMoved=previous==null || previous.y!=update.y;
        boolean adjacent=previous!=null && previous.atlas() && update.atlas() &&
            previous.group==update.group &&
            Math.abs((previous.room&15)-(update.room&15))+
            Math.abs((previous.room>>4)-(update.room>>4))==1;
        long now=android.os.SystemClock.uptimeMillis();
        if(update.atlas()){
            int rawX=update.group<2?(update.room&15)*160+update.x:update.worldX;
            int rawY=update.group<2?(update.room>>4)*128+update.y:update.worldY;
            boolean continuing=!update.makuAtlas() && previous!=null && previous.atlas() && previous.group==update.group &&
                (previous.worldX!=(previous.room&15)*160+previous.x ||
                 previous.worldY!=(previous.room>>4)*128+previous.y);
            if(!update.makuAtlas() && (adjacent || continuing)){
                update.worldX=continuousPosition(previous.worldX,rawX,160);
                update.worldY=continuousPosition(previous.worldY,rawY,128);
            }else{update.worldX=rawX;update.worldY=rawY;}
        }else if(update.dungeonAtlas && previous!=null && previous.dungeonAtlas &&
                previous.group==update.group && previous.map==update.map){
            update.worldX=continuousPosition(previous.worldX,update.worldX,
                update.group>=4?256:160);
            update.worldY=continuousPosition(previous.worldY,update.worldY,
                update.group>=4?176:128);
        }
        boolean makuBoundary=previous!=null && previous.group!=update.group &&
            (previous.makuAtlas() && update.group==0 ||
             previous.group==0 && update.makuAtlas());
        if(makuBoundary){
            int dx=Math.abs(update.worldX-previous.worldX);
            int dy=Math.abs(update.worldY-previous.worldY);
            boolean distant=dx>72 || dy>72;
            if(makuPendingGroup!=update.group || makuPendingRoom!=update.room ||
                    Math.abs(update.worldX-makuPendingX)>12 ||
                    Math.abs(update.worldY-makuPendingY)>12){
                makuPendingGroup=update.group;makuPendingRoom=update.room;
                makuPendingX=update.worldX;makuPendingY=update.worldY;
                makuPendingSince=now;return;
            }
            if(now-makuPendingSince<(distant?350:100))return;
            makuPendingGroup=-1;makuGuardUntil=now+350;
        }else if(previous!=null && now<makuGuardUntil &&
                previous.group==update.group && previous.room==update.room &&
                (Math.abs(update.worldX-previous.worldX)>24 ||
                 Math.abs(update.worldY-previous.worldY)>24))return;
        current=update;detected=true;message="Live";
        if(previous==null || previous.map!=update.map)
            dungeonFit=!manualZoom && update.dungeonAtlas && update.map.getWidth()>256;
        if(changed && previous!=null){
            cameraAnimating=false;
            if(previous.map!=update.map){
                if(previousLinkX>=0 && previousLinkX<=getWidth() &&
                    previousLinkY>=mapTop() && previousLinkY<=getHeight()){
                    float factor=scale();
                    panX=previousLinkX-update.worldX*factor;
                    panY=previousLinkY-update.worldY*factor;
                }else if(following){
                    float factor=scale();
                    panX=clamp(previousLinkX,0,getWidth())-update.worldX*factor;
                    panY=clamp(previousLinkY,mapTop(),getHeight())-update.worldY*factor;
                }
            }
            if(following){
                targetPanX=desiredPanX();targetPanY=desiredPanY();
                cameraAnimating=true;cameraFrameTime=now;
            }
        }
        boolean resumeFollow=!changed && moved && followAfterMovement;
        if(resumeFollow){following=true;followAfterMovement=false;}
        if(following){
            if(previous==null)center();
            else if(resumeFollow){
                targetPanX=desiredPanX();targetPanY=desiredPanY();
                cameraAnimating=true;cameraFrameTime=now;
            }else if(cameraAnimating){
                targetPanX=desiredPanX();targetPanY=desiredPanY();
            }else if(moved && !update.atlas()){
                targetPanX=desiredPanX();targetPanY=desiredPanY();
                cameraAnimating=true;cameraFrameTime=now;
            }
            else if(update.atlas()){
                if(horizontalMoved)centerX();
                if(verticalMoved)centerY();
            }
        }
        invalidate();
    }

    private static int continuousPosition(int previous,int raw,int roomSize){
        int best=raw,distance=Math.abs(raw-previous);
        for(int roomShift=-1;roomShift<=1;roomShift++)
            for(int byteShift=-1;byteShift<=1;byteShift++){
                int candidate=raw+roomShift*roomSize+byteShift*256;
                int delta=Math.abs(candidate-previous);
                if(delta<distance){best=candidate;distance=delta;}
            }
        return distance<=72?best:raw;
    }

    private float dp(float value){return value*getResources().getDisplayMetrics().density;}
    private float mapTop(){return mapOnly?0f:dp(42);}
    private float scale(){
        if(current==null)return 1;
        float available=Math.max(1,getHeight()-mapTop());
        if(dungeonFit)return .92f*Math.min(getWidth()/(float)current.map.getWidth(),
            available/current.map.getHeight());
        float preferred=Math.min(getWidth()/480f,available/384f)*roomZoom;
        if(!manualZoom && current.map.getWidth()*preferred<=getWidth() &&
                current.map.getHeight()*preferred<=available)
            return Math.min(getWidth()/(float)current.map.getWidth(),available/current.map.getHeight());
        return preferred;
    }
    private void center(){
        if(current==null)return;
        cameraAnimating=false;
        centerX();
        centerY();
    }
    private void centerY(){
        if(current!=null)panY=desiredPanY();
    }
    private float desiredPanY(){
        float factor=scale();
        float y=current.worldY;
        Bitmap image=current.map;
        float mapHeight=image.getHeight()*factor;
        return mapHeight<=getHeight()-mapTop()
            ?mapTop()+(getHeight()-mapTop()-mapHeight)/2f
            :mapTop()+(getHeight()-mapTop())/2f-y*factor;
    }
    private void centerX(){
        if(current!=null)panX=desiredPanX();
    }
    private float desiredPanX(){
        float factor=scale();
        float x=current.worldX;
        float mapWidth=current.map.getWidth()*factor;
        return mapWidth<=getWidth()?(getWidth()-mapWidth)/2f:getWidth()/2f-x*factor;
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){super.onSizeChanged(w,h,oldW,oldH);if(following)center();}

    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);
        if(current==null){if(mapOnly || !embedded)
            label(canvas,message,dp(20),getHeight()/2f,Color.LTGRAY,16);return;}
        if(cameraAnimating){
            long now=android.os.SystemClock.uptimeMillis();
            float elapsed=Math.max(1,Math.min(64,now-cameraFrameTime));
            float blend=1f-(float)Math.exp(-elapsed/70f);
            panX+=(targetPanX-panX)*blend;panY+=(targetPanY-panY)*blend;
            cameraFrameTime=now;
            if(Math.abs(targetPanX-panX)<.5f && Math.abs(targetPanY-panY)<.5f){
                panX=targetPanX;panY=targetPanY;cameraAnimating=false;
            }else postInvalidateOnAnimation();
        }
        float factor=scale();Bitmap image=current.map;
        paint.setColor(Color.WHITE);paint.setAlpha(255);paint.setFilterBitmap(false);paint.setStyle(Paint.Style.FILL);
        canvas.save();canvas.clipRect(0,mapTop(),getWidth(),getHeight());
        canvas.drawBitmap(image,null,new RectF(panX,panY,panX+image.getWidth()*factor,panY+image.getHeight()*factor),paint);
        Session session=active;
        if((current.group==0 || current.makuAtlas()) && session!=null && session.makuTreePreview!=null){
            float tx=panX+9*160*factor,ty=panY+12*128*factor;
            canvas.drawBitmap(session.makuTreePreview,null,
                new RectF(tx,ty,tx+160*factor,ty+128*factor),paint);
        }
        if(current.entranceOverlay!=null && (current.group==0 || current.makuAtlas())){
            float tx=panX+6*160*factor,ty=panY+9*128*factor;
            canvas.drawBitmap(current.entranceOverlay,null,
                new RectF(tx,ty,tx+160*factor,ty+128*factor),paint);
        }
        paint.setColor(Color.WHITE);
        for(TileChange change:current.tileChanges){
            Bitmap sheet=change.sheet!=null?change.sheet:current.metatiles;
            if(sheet==null)continue;
            float sx=panX+change.x*factor,sy=panY+change.y*factor;
            if(sx+16*factor<0 || sx>getWidth() || sy+16*factor<mapTop() || sy>getHeight())continue;
            int sourceX=(change.tile&15)*16,sourceY=(change.tile>>4)*16;
            canvas.drawBitmap(sheet,
                new Rect(sourceX,sourceY,sourceX+16,sourceY+16),
                new RectF(sx,sy,sx+16*factor,sy+16*factor),paint);
        }
        for(EnemyPreview preview:current.previews){
            float sx=panX+preview.x*factor,sy=panY+preview.y*factor;
            if(sx<0 || sx>getWidth() || sy<mapTop() || sy>getHeight())continue;
            float size=16*factor;
            float ratio=Math.min(size/preview.icon.getWidth(),size/preview.icon.getHeight());
            float width=preview.icon.getWidth()*ratio,height=preview.icon.getHeight()*ratio;
            paint.setColor(Color.WHITE);paint.setAlpha(165);
            canvas.drawBitmap(preview.icon,null,new RectF(sx-width/2,sy-height/2,
                sx+width/2,sy+height/2),paint);
        }
        paint.setAlpha(255);
        for(ProjectedActor actor:current.offscreen){
            if(actor.frames.isEmpty()){
                if(actor.icon!=null){
                    float sx=panX+actor.x*factor,sy=panY+actor.y*factor;
                    float size=16*factor;
                    canvas.drawBitmap(actor.icon,null,new RectF(sx-size/2,sy-size/2,
                        sx+size/2,sy+size/2),paint);
                }
                continue;
            }
            ArrayList<Sprite> frame=actor.frames.get((int)(android.os.SystemClock.uptimeMillis()/180L%actor.frames.size()));
            for(Sprite sprite:frame){
                float sx=panX+(actor.x+sprite.x)*factor;
                float sy=panY+(actor.y+sprite.y)*factor;
                float width=sprite.image.getWidth()*factor;
                float height=sprite.image.getHeight()*factor;
                if(sx+width<0 || sx>getWidth() || sy+height<mapTop() || sy>getHeight())continue;
                canvas.drawBitmap(sprite.image,null,new RectF(sx,sy,sx+width,sy+height),paint);
            }
        }
        if(session!=null && current.group<2 && current.flags!=null && session.portalIcon!=null)
            for(Portal portal:session.portals[current.group]){
                int flags=current.flags[portal.room]&255;
                Bitmap portalImage=(flags&8)!=0?session.portalIcon:null;
                if(portalImage==null)continue;
                float sx=panX+portal.x*factor,sy=panY+portal.y*factor;
                if(sx+8*factor<0 || sx-8*factor>getWidth() ||
                        sy+8*factor<mapTop() || sy-8*factor>getHeight())continue;
                paint.setColor(Color.WHITE);paint.setAlpha(255);
                canvas.drawBitmap(portalImage,null,new RectF(sx-8*factor,sy-8*factor,
                    sx+8*factor,sy+8*factor),paint);
            }
        int originX=current.worldX-current.x;
        int originY=current.worldY-current.y;
        for(Sprite sword:current.swords){
            float sx=panX+(originX+sword.x)*factor;
            float sy=panY+(originY+sword.y)*factor;
            if(sx+8*factor<0 || sx>getWidth() || sy+16*factor<mapTop() || sy>getHeight())continue;
            canvas.drawBitmap(sword.image,null,
                new RectF(sx,sy,sx+8*factor,sy+16*factor),paint);
        }
        Bitmap link=current.avatar;
        float lx=panX+current.worldX*factor,ly=panY+current.worldY*factor;
        if(link!=null){paint.setColor(Color.WHITE);canvas.drawBitmap(link,null,
            new RectF(lx-32*factor,ly-32*factor,lx+32*factor,ly+32*factor),paint);}
        else if(active!=null && active.link[current.direction][0]!=null){
            paint.setColor(Color.WHITE);canvas.drawBitmap(active.link[current.direction][0],null,
                new RectF(lx-8*factor,ly-8*factor,lx+8*factor,ly+8*factor),paint);
        }
        else {paint.setColor(Color.rgb(72,189,103));canvas.drawCircle(lx,ly,Math.max(dp(6),factor*5),paint);}
        paint.setColor(Color.WHITE);
        for(Sprite sprite:current.sprites){
            float sx=panX+(originX+sprite.x)*factor,sy=panY+(originY+sprite.y)*factor;
            if(sx+8*factor<0 || sx>getWidth() || sy+16*factor<mapTop() || sy>getHeight())continue;
            canvas.drawBitmap(sprite.image,null,new RectF(sx,sy,sx+8*factor,sy+16*factor),paint);
        }
        if(session!=null)for(Chest chest:current.chests){
            float sx=panX+chest.x*factor,sy=panY+chest.y*factor;
            if(sx<0 || sx>getWidth() || sy<mapTop() || sy>getHeight())continue;
            drawChest(canvas,image,chest,sx,sy,factor);
            if("Heart Piece".equalsIgnoreCase(chest.item)){
                Bitmap heart=session.itemIcons.get("heart_piece");
                if(heart!=null)drawItem(canvas,heart,sx+8*factor,sy-8*factor,factor,true);
            }
        }
        if(session!=null){
            Bitmap heartIcon=session.itemIcons.get("heart_piece");
            if(heartIcon!=null)for(Heart heart:current.hearts){
                float sx=panX+heart.x*factor,sy=panY+heart.y*factor;
                if(sx<0 || sx>getWidth() || sy<mapTop() || sy>getHeight())continue;
                drawItem(canvas,heartIcon,sx,sy,factor,true);
            }
        }
        for(Actor actor:current.actors){
            if(actor.kind!=0 || session==null ||
                    (actor.sourceKind==1 && actor.id==0x60))continue;
            float sx=panX+(originX+actor.x)*factor,sy=panY+(originY+actor.y)*factor;
            if(sx<0 || sx>getWidth() || sy<mapTop() || sy>getHeight())continue;
            Bitmap icon=session.itemIcons.get(itemIconKey(actor.name));
            if(icon!=null)drawItem(canvas,icon,sx,sy,factor,"heart piece".equalsIgnoreCase(actor.name));
            else for(Sprite sprite:current.sprites)if(Math.abs(sprite.x+4-actor.x)<12 &&
                    Math.abs(sprite.y+8-actor.y)<14){
                float spriteX=panX+(originX+sprite.x+4)*factor;
                float spriteY=panY+(originY+sprite.y+8)*factor;
                drawItem(canvas,sprite.image,spriteX,spriteY,factor,false);
            }
        }
        for(Actor actor:current.actors){
            if(actor.maxHealth<=0 || actor.health<=0 || actor.health>actor.maxHealth)continue;
            float sx=panX+(originX+actor.x)*factor,sy=panY+(originY+actor.y-20)*factor;
            float width=28*factor,height=3*factor;
            if(sx+width/2<0 || sx-width/2>getWidth() || sy<mapTop() || sy>getHeight())continue;
            paint.setColor(Color.BLACK);
            canvas.drawRect(sx-width/2-1,sy-1,sx+width/2+1,sy+height+1,paint);
            paint.setColor(0xff672d2d);
            canvas.drawRect(sx-width/2,sy,sx+width/2,sy+height,paint);
            paint.setColor(0xffe34b50);
            canvas.drawRect(sx-width/2,sy,sx-width/2+width*actor.health/actor.maxHealth,
                sy+height,paint);
        }
        for(SeedTree tree:current.seedTrees){
            if(tree.season>=0 && tree.season!=current.season)continue;
            float sx=panX+tree.x*factor,sy=panY+tree.y*factor;
            if(sx<0 || sx>getWidth() || sy<mapTop() || sy>getHeight())continue;
            float height=Math.max(24*factor,dp(48));
            float width=height*tree.icon.getWidth()/tree.icon.getHeight();
            paint.setColor(Color.WHITE);paint.setAlpha(255);
            canvas.drawBitmap(tree.icon,null,new RectF(sx-width/2,sy-height/2,
                sx+width/2,sy+height/2),paint);
        }
        canvas.restore();
        if(!mapOnly){
            paint.setColor(Color.rgb(2,7,17));canvas.drawRect(0,0,getWidth(),dp(42),paint);
            paint.setColor(Color.rgb(45,96,142));canvas.drawRect(0,dp(41),getWidth(),dp(42),paint);
            String era=current.group==0?"Holodrum":current.group==1?"Subrosia":"Interior";
            String title=era+" Room "+String.format(Locale.ROOT,"%02X",current.room)+"  "+message;
            label(canvas,title,dp(12),dp(27),Color.WHITE,14);
        }
        drawItemPopup(canvas);
    }

    private void drawChest(Canvas canvas,Bitmap map,Chest chest,float x,float y,float factor){
        if(chest.preview!=null){
            float pulse=1f+.07f*(float)Math.sin(android.os.SystemClock.uptimeMillis()*.007);
            float size=Math.max(16*factor,dp(16))*pulse;
            paint.setColor(Color.WHITE);paint.setAlpha(255);
            canvas.drawBitmap(chest.preview,null,new RectF(x-size/2,y-size/2,
                x+size/2,y+size/2),paint);
            return;
        }
        int left=Math.max(0,chest.x-8),top=Math.max(0,chest.y-8);
        int right=Math.min(map.getWidth(),chest.x+8),bottom=Math.min(map.getHeight(),chest.y+8);
        if(right<=left || bottom<=top)return;
        float pulse=1f+.07f*(float)Math.sin(android.os.SystemClock.uptimeMillis()*.007);
        float size=Math.max(16*factor,dp(16))*pulse;
        paint.setColor(Color.WHITE);paint.setAlpha(255);
        canvas.drawBitmap(map,new Rect(left,top,right,bottom),
            new RectF(x-size/2,y-size/2,x+size/2,y+size/2),paint);
    }

    private void drawItem(Canvas canvas,Bitmap icon,float x,float y,float factor,boolean heart){
        float iconScale=Math.max(factor,dp(16)/Math.max(icon.getWidth(),icon.getHeight()));
        iconScale*=1f+(heart?.10f:.07f)*(float)Math.sin(android.os.SystemClock.uptimeMillis()*.008);
        float width=icon.getWidth()*iconScale,height=icon.getHeight()*iconScale;
        RectF destination=new RectF(x-width/2,y-height/2,x+width/2,y+height/2);
        paint.setColor(Color.WHITE);paint.setAlpha(255);
        canvas.drawBitmap(icon,null,destination,paint);
    }

    private void drawItemPopup(Canvas canvas){
        if(itemPopupName==null || android.os.SystemClock.uptimeMillis()>=itemPopupExpires)return;
        float baseIcon=dp(40),baseGap=dp(14),baseDivider=dp(1),baseText=dp(20);
        paint.setTypeface(Typeface.create("monospace",Typeface.BOLD));
        paint.setTextSize(baseText);
        float baseWidth=baseIcon+baseGap*2+baseDivider+paint.measureText(itemPopupName);
        float scale=Math.min(2.5f,getWidth()*.88f/baseWidth);
        float iconSize=baseIcon*scale,gap=baseGap*scale,divider=baseDivider*scale;
        paint.setTextSize(baseText*scale);
        float textWidth=paint.measureText(itemPopupName);
        float width=iconSize+gap+divider+gap+textWidth;
        float left=(getWidth()-width)/2f;
        float top=mapTop()+(getHeight()-mapTop()-iconSize)/2f;
        paint.setColor(Color.WHITE);paint.setAlpha(255);paint.setFilterBitmap(false);
        if(itemPopupIcon!=null){
            float iconScale=Math.min(iconSize/itemPopupIcon.getWidth(),iconSize/itemPopupIcon.getHeight());
            float w=itemPopupIcon.getWidth()*iconScale,h=itemPopupIcon.getHeight()*iconScale;
            canvas.drawBitmap(itemPopupIcon,null,new RectF(left+(iconSize-w)/2,top+(iconSize-h)/2,
                left+(iconSize+w)/2,top+(iconSize+h)/2),paint);
        }
        paint.setColor(0xff777777);
        canvas.drawRect(left+iconSize+gap,top,left+iconSize+gap+divider,top+iconSize,paint);
        float textX=left+iconSize+gap+divider+gap;
        float baseline=top+iconSize/2-(paint.ascent()+paint.descent())/2;
        paint.setColor(Color.rgb(35,35,35));canvas.drawText(itemPopupName,textX+dp(1),baseline+dp(1),paint);
        paint.setColor(Color.WHITE);canvas.drawText(itemPopupName,textX,baseline,paint);
    }

    private boolean showItemAt(float touchX,float touchY){
        if(current==null || touchY<mapTop())return false;
        float factor=scale(),limit=dp(28)*dp(28),closest=limit;
        String name=null;
        Bitmap icon=null;
        Session session=active;
        for(Chest chest:current.chests){
            float x=panX+chest.x*factor,y=panY+chest.y*factor;
            float distance=(touchX-x)*(touchX-x)+(touchY-y)*(touchY-y);
            if(distance<closest){closest=distance;name=chest.name;
                icon=session==null?null:session.itemIcons.get(iconKey(chest.item));}
        }
        int originX=current.worldX-current.x,originY=current.worldY-current.y;
        for(Actor actor:current.actors){
            if(actor.kind!=0 || (actor.sourceKind==1 && actor.id==0x60))continue;
            float x=panX+(originX+actor.x)*factor,y=panY+(originY+actor.y)*factor;
            float distance=(touchX-x)*(touchX-x)+(touchY-y)*(touchY-y);
            if(distance<closest){
                closest=distance;name=actor.name;
                icon=session==null?null:session.itemIcons.get(itemIconKey(name));
                if(icon==null)for(Sprite sprite:current.sprites)
                    if(Math.abs(sprite.x+4-actor.x)<12 && Math.abs(sprite.y+8-actor.y)<14){
                        icon=sprite.image;break;
                    }
            }
        }
        if(session!=null)
            for(Heart heart:current.hearts){
                float x=panX+heart.x*factor,y=panY+heart.y*factor;
                float distance=(touchX-x)*(touchX-x)+(touchY-y)*(touchY-y);
                if(distance<closest){closest=distance;name="Heart Piece";
                    icon=session.itemIcons.get("heart_piece");}
            }
        for(SeedTree tree:current.seedTrees){
            if(tree.season>=0 && tree.season!=current.season)continue;
            float x=panX+tree.x*factor,y=panY+tree.y*factor;
            float distance=(touchX-x)*(touchX-x)+(touchY-y)*(touchY-y);
            if(distance<closest){closest=distance;name=tree.name;icon=tree.icon;}
        }
        if(name==null)return false;
        itemPopupName=name.isEmpty()?"Item":Character.toUpperCase(name.charAt(0))+name.substring(1);
        itemPopupIcon=icon;
        itemPopupExpires=android.os.SystemClock.uptimeMillis()+2500;
        invalidate();postInvalidateDelayed(2500);
        performClick();return true;
    }

    private void label(Canvas canvas,String text,float x,float y,int color,float size){
        paint.setColor(color);paint.setTypeface(Typeface.create("sans-serif-medium",Typeface.NORMAL));
        paint.setTextSize(dp(size));canvas.drawText(text,x,y,paint);
    }
    @Override public boolean onTouchEvent(MotionEvent e){pinch.onTouchEvent(e);gestures.onTouchEvent(e);if(e.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        if(current==null)return new HudTelemetry(message,"","",new boolean[0],Collections.emptyList());
        int items=0,npcs=0;
        for(Actor actor:current.actors){
            if(actor.sourceKind==1 && actor.id==0x60)continue;
            if(actor.kind==0)items++;else npcs++;
        }
        items+=current.chests.size();
        String era=current.group==0?"Holodrum":current.group==1?"Subrosia":"Interior "+current.group;
        return new HudTelemetry(message,era+" Room "+String.format(Locale.ROOT,"%02X",current.room)+
            " | Items "+items+" / NPCs "+npcs,"X "+current.x+"  Y "+current.y,new boolean[0],Collections.emptyList());
    }
    private static final class Actor{
        final int x,y,kind,sourceKind,id,subId,slot,health,maxHealth;final String name;
        Actor(int x,int y,int kind,int sourceKind,int id,int subId,int slot,String name,
              int health,int maxHealth){
            this.x=x;this.y=y;this.kind=kind;this.sourceKind=sourceKind;
            this.id=id;this.subId=subId;this.slot=slot;this.name=name;
            this.health=health;this.maxHealth=maxHealth;}
        int slotKey(){return (sourceKind<<24)|(slot<<16)|(id<<8)|subId;}
    }
    private static final class Placement{
        final int x,y,kind,id,subId;
        Placement(int x,int y,int kind,int id,int subId){
            this.x=x;this.y=y;this.kind=kind;this.id=id;this.subId=subId;}
    }
    private static final class ActorMemory{
        int x,y;final int kind,id,subId,slot;final boolean dynamic;
        Bitmap icon;
        final ArrayList<ArrayList<Sprite>> frames=new ArrayList<>();
        ActorMemory(int x,int y,int kind,int id,int subId,int slot,boolean dynamic){
            this.x=x;this.y=y;this.kind=kind;this.id=id;this.subId=subId;
            this.slot=slot;this.dynamic=dynamic;}
        int slotKey(){return (kind<<24)|(slot<<16)|(id<<8)|subId;}
        boolean hasFrame(ArrayList<Sprite> frame){
            for(ArrayList<Sprite> known:frames){
                if(known.size()!=frame.size())continue;
                boolean equal=true;
                for(int index=0;index<frame.size();index++){
                    Sprite a=known.get(index),b=frame.get(index);
                    if(a.x!=b.x || a.y!=b.y || a.image!=b.image){equal=false;break;}
                }
                if(equal)return true;
            }
            return false;
        }
    }
    private static final class ProjectedActor{
        final int x,y;final ArrayList<ArrayList<Sprite>> frames;final Bitmap icon;
        ProjectedActor(int x,int y,ArrayList<ArrayList<Sprite>> frames){
            this(x,y,frames,null);}
        ProjectedActor(int x,int y,ArrayList<ArrayList<Sprite>> frames,Bitmap icon){
            this.x=x;this.y=y;this.frames=new ArrayList<>(frames);this.icon=icon;}
    }
    private static final class Chest{
        final int x,y;final String item,name;final Bitmap preview;
        Chest(int x,int y,String item,String name,Bitmap preview){
            this.x=x;this.y=y;this.item=item;this.name=name;this.preview=preview;}
    }
    private static final class SeedTree{
        final int x,y,season;final String name;final Bitmap icon;
        SeedTree(int x,int y,String name,int season,Bitmap icon){
            this.x=x;this.y=y;this.name=name;this.season=season;this.icon=icon;}
    }
    private static final class EnemyPreview{
        final int room,x,y;final Bitmap icon;
        EnemyPreview(int room,int x,int y,Bitmap icon){
            this.room=room;this.x=x;this.y=y;this.icon=icon;}
    }
    private static final class Heart{
        final int room,x,y;
        Heart(int room,int x,int y){this.room=room;this.x=x;this.y=y;}
    }
    private static final class DungeonFloor{
        final int dungeon,group,floor,baseFloor,minColumn,minRow,maxColumn,maxRow;
        final HashMap<Integer,int[]> positions=new HashMap<>();
        DungeonFloor(JSONObject data)throws JSONException{
            dungeon=data.getInt("dungeon");group=data.getInt("group");
            floor=data.getInt("floor");baseFloor=data.getInt("baseFloor");
            int left=8,top=8,right=0,bottom=0;
            JSONArray rooms=data.getJSONArray("rooms");
            for(int index=0;index<rooms.length();index++){
                JSONObject room=rooms.getJSONObject(index);
                int column=room.getInt("column"),row=room.getInt("row");
                positions.put(room.getInt("room"),new int[]{column,row});
                left=Math.min(left,column);top=Math.min(top,row);
                right=Math.max(right,column);bottom=Math.max(bottom,row);
            }
            minColumn=left;minRow=top;maxColumn=right;maxRow=bottom;
        }
    }
    private static final class DungeonAtlas{
        final int group,dungeon;final Bitmap image;
        final HashMap<Integer,int[]> positions=new HashMap<>();
        DungeonAtlas(int group,int dungeon,Bitmap image){
            this.group=group;this.dungeon=dungeon;this.image=image;}
        int[] roomPosition(int room){
            for(Map.Entry<Integer,int[]> entry:positions.entrySet())
                if((entry.getKey()&255)==room)return entry.getValue();
            return null;
        }
    }
    private static final class Portal{
        final int room,x,y;final boolean visibleSpot;
        Portal(int room,int x,int y,boolean visibleSpot){
            this.room=room;this.x=x;this.y=y;this.visibleSpot=visibleSpot;}
    }
    private static final class Sprite{
        final int x,y;final Bitmap image;
        Sprite(int x,int y,Bitmap image){this.x=x;this.y=y;this.image=image;}
    }
    private static final class TileChange{
        final int x,y,tile;Bitmap sheet;
        TileChange(int x,int y,int tile){this.x=x;this.y=y;this.tile=tile;}
    }
    private static final class Update{
        final int group,room,season,x,y,direction,animation;final Bitmap avatar,map;
        final boolean dungeonAtlas;
        int worldX,worldY;
        final ArrayList<Actor> actors;final ArrayList<Chest> chests;final ArrayList<Heart> hearts;
        final ArrayList<Sprite> sprites,swords;
        final ArrayList<ProjectedActor> offscreen;
        final ArrayList<EnemyPreview> previews;
        final Bitmap metatiles;final ArrayList<TileChange> tileChanges;
        final List<SeedTree> seedTrees;
        final Bitmap entranceOverlay;final byte[] flags;
        Update(int group,int room,int season,int x,int y,int direction,int animation,Bitmap avatar,Bitmap map,
                ArrayList<Actor> actors,ArrayList<Chest> chests,ArrayList<Heart> hearts,ArrayList<Sprite> sprites,
                ArrayList<Sprite> swords,ArrayList<ProjectedActor> offscreen,
                ArrayList<EnemyPreview> previews,
                Bitmap metatiles,ArrayList<TileChange> tileChanges,List<SeedTree> seedTrees,
                Bitmap entranceOverlay,byte[] flags,int mapOffsetX,int mapOffsetY,
                boolean dungeonAtlas){
            this.group=group;this.room=room;this.season=season;this.x=x;this.y=y;this.direction=direction;this.animation=animation;
            this.dungeonAtlas=dungeonAtlas;
            this.worldX=(group<2?(room&15)*160:mapOffsetX)+x;
            this.worldY=(group<2?(room>>4)*128:mapOffsetY)+y;
            this.avatar=avatar;this.map=map;this.actors=actors;this.chests=chests;this.hearts=hearts;this.sprites=sprites;
            this.swords=swords;this.offscreen=offscreen;this.previews=previews;
            this.metatiles=metatiles;this.tileChanges=tileChanges;this.seedTrees=seedTrees;
            this.entranceOverlay=entranceOverlay;this.flags=flags;
        }
        boolean makuAtlas(){return group==2 && room==0x0b;}
        boolean atlas(){return group<2 || makuAtlas();}
    }
    private static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();
        final AtomicBoolean queued=new AtomicBoolean();
        final HashMap<String,byte[]> assets=new HashMap<>();
        final HashMap<Integer,JSONObject> rooms=new HashMap<>();
        final HashMap<Integer,ArrayList<Chest>> chests=new HashMap<>();
        final HashMap<Integer,ArrayList<Placement>> placements=new HashMap<>();
        final ArrayList<Portal>[] portals=new ArrayList[]{new ArrayList<>(),new ArrayList<>()};
        final ArrayList<SeedTree>[] seedTrees=new ArrayList[]{new ArrayList<>(),new ArrayList<>()};
        final HashMap<Integer,Bitmap> seedIcons=new HashMap<>();
        final ArrayList<EnemyPreview>[] enemyPreviews=new ArrayList[8];
        final ArrayList<EnemyPreview>[] npcPreviews=new ArrayList[8];
        final ArrayList<EnemyPreview>[] randomEnemyPreviews=new ArrayList[8];
        final ArrayList<Heart>[] hearts=new ArrayList[]{new ArrayList<>(),new ArrayList<>(),
            new ArrayList<>(),new ArrayList<>(),new ArrayList<>(),new ArrayList<>(),
            new ArrayList<>(),new ArrayList<>()};
        final ArrayList<DungeonFloor> dungeonFloors=new ArrayList<>();
        DungeonAtlas dungeonAtlas;
        final HashMap<Integer,Bitmap> actorIcons=new HashMap<>();
        final Bitmap npcMarker=previewMarker(0xff52b9ca),enemyMarker=previewMarker(0xffbd615b);
        final HashMap<Integer,Bitmap> chestIcons=new HashMap<>();
        final HashMap<Integer,Bitmap> enemyIcons=new HashMap<>();
        Bitmap portalIcon,portalSpotIcon;
        volatile Bitmap makuTreePreview;
        long lastTreeCapture,lastTreeSave;
        JSONObject bossHealth;
        final HashMap<Integer,ArrayList<ActorMemory>> remembered=new HashMap<>();
        final HashMap<Integer,ArrayList<TileChange>> tileMemory=new HashMap<>();
        final byte[][] roomFlags=new byte[2][];
        final HashMap<Integer,Bitmap> maps=new HashMap<>();
        final HashMap<Integer,Bitmap> metatiles=new HashMap<>();
        final Bitmap[] worlds=new Bitmap[5];
        final Bitmap[] closedEntrance=new Bitmap[4];
        Update lastOverworldUpdate;
        int lastOverworldSeason=-1;
        Bitmap swordTiles;
        final HashMap<String,Bitmap> itemIcons=new HashMap<>();
        JSONObject treasureNames;
        final Bitmap[][] link=new Bitmap[4][2];
        final HashMap<Integer,Bitmap> linkFrames=new HashMap<>();
        final HashMap<Integer,byte[]> spritePages=new HashMap<>();
        final HashMap<Long,Bitmap> spriteImages=new HashMap<>();
        final HashMap<Long,byte[]> objectData=new HashMap<>();
        int objectRoom=-1,scanSlot=1,pageCursor,lastGroup=-1;
        volatile Object client;volatile Update pending;Method read;Constructor<?> pair;
        JSONObject names;JSONArray linkOamAnchors;
        Session(){for(int index=0;index<8;index++){
            enemyPreviews[index]=new ArrayList<>();npcPreviews[index]=new ArrayList<>();
            randomEnemyPreviews[index]=new ArrayList<>();}}
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
