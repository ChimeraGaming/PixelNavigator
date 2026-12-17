package com.chimeragaming.pixelnavigator.games.pokemoncrystalawakening;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONObject;

/** Original cartridge maps, live block changes, objects and enemy records. */
public final class CrystalAwakeningTrackingView extends View implements HudTelemetrySource {
    private static final String GAME="pokemon_crystal_awakening",BASE="games/"+GAME+"/";
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session session;
    private volatile byte[] latestRam;
    private volatile int linkMode=-1;
    private volatile int textboxFrame;
    private Frame current;
    private Frame preview;
    private String browseKey,browseBaseline;
    private int previewRequest;
    private Item itemPreview;
    private long itemPreviewUntil;
    private String message="Waiting for gameplay";
    private float zoom=1,panX,panY;
    private boolean showHidden=true,showPickups=true,showWild=true;
    private final RectF catchSelect=new RectF();
    private String catchChoice="";
    private boolean choosingCatch;
    public CrystalAwakeningTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,7,17));paint.setFilterBitmap(false);refreshSettings();
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){zoom=Math.max(1,Math.min(16,zoom*detector.getScaleFactor()));invalidate();return true;}
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){if(zoom>1){panX-=dx;panY-=dy;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent event){zoom=1;panX=panY=0;invalidate();return true;}
            @Override public boolean onSingleTapConfirmed(MotionEvent event){
                Frame frame=browseKey==null?current:preview;if(frame==null||frame.battle!=null)return true;
                float scale=scale(frame),left=(getWidth()-frame.map.getWidth()*scale)/2+panX,top=(getHeight()-frame.map.getHeight()*scale)/2+panY;
                for(Item item:frame.items)if(visible(item)&&Math.hypot(left+item.x*scale-event.getX(),top+item.y*scale-event.getY())<24*density()){
                    itemPreview=item;itemPreviewUntil=android.os.SystemClock.uptimeMillis()+3000;invalidate();performClick();return true;
                }
                ExitTarget target=exitAt(frame,event.getX(),event.getY(),left,top,scale);
                if(target!=null){openMap(target.key);performClick();return true;}
                if(itemPreview!=null){itemPreview=null;invalidate();}
                return true;
            }
        });
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();textboxFrame=0;Session next=new Session();session=next;
        next.worker.execute(()->{try{load(next);}catch(Exception error){status(next,"Map package unavailable");}});
        next.worker.scheduleWithFixedDelay(()->poll(next),0,16,TimeUnit.MILLISECONDS);
    }
    private byte[] asset(String name)throws Exception{try(InputStream input=getContext().getAssets().open(BASE+name)){
        ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)output.write(buffer,0,n);return output.toByteArray();}}
    private JSONObject json(String name)throws Exception{return new JSONObject(new String(asset(name),"UTF-8"));}
    private void load(Session next)throws Exception{
        next.catalog=json("maps/maps.json");next.runtime=json("maps/runtime.json");next.sprites=json("overworld/sprites.json");next.encounters=json("maps/encounters.json");
        next.header=asset("maps/header.bin");next.spriteColors=new JSONArray(new String(asset("overworld/palettes.json"),"UTF-8"));
        next.itemPicture=actorSprite(next,83,0,next.sprites.getJSONObject("83").getInt("palette"));
        JSONArray species=new JSONArray(new String(asset("battle_dex/species.json"),"UTF-8"));
        for(int i=0;i<species.length();i++){JSONObject mon=species.getJSONObject(i);next.species.put(mon.getInt("id"),mon);}
        next.itemNames=json("maps/items.json");
        Class<?> client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");next.client=client.getConstructor().newInstance();
        next.read=client.getMethod("read",long.class,int.class);next.write=client.getMethod("write",long.class,byte[].class);
        Class<?> member=Class.forName("com.chimeragaming.pixelnavigator.ui.HudPartyMember");next.member=member.getConstructor(int.class,String.class,Bitmap.class,boolean.class);
        Class<?> panel=Class.forName("com.chimeragaming.pixelnavigator.ui.BattleDexPanel");Object companion=panel.getField("Companion").get(null);
        next.panel=companion.getClass().getMethod("shared",Context.class).invoke(companion,getContext());next.drawBattle=panel.getMethod("draw",Canvas.class,Paint.class,List.class,int.class);
        next.entry=Class.forName("com.chimeragaming.pixelnavigator.ui.BattleDexEntry").getConstructor(int.class,String.class,int.class,int.class,int.class,boolean.class,Bitmap.class);
        Class<?> catches=Class.forName("com.chimeragaming.pixelnavigator.ui.PossibleCatchesPanel");next.catches=catches.getConstructor(float.class,float.class).newInstance(density(),getResources().getDisplayMetrics().scaledDensity);catches.getMethod("attach",catches,View.class).invoke(null,next.catches,this);
        next.drawCatches=catches.getMethod("draw",Canvas.class,Paint.class,String.class,List.class);next.catchTouch=catches.getMethod("onTouchEvent",MotionEvent.class);next.hideCatches=catches.getMethod("hide");
        next.catchRow=Class.forName("com.chimeragaming.pixelnavigator.ui.PossibleCatchRow").getConstructor(String.class,String.class,Bitmap.class,boolean.class);
    }
    private void status(Session next,String text){post(()->{if(session==next){message=text;invalidate();}});}
    private byte[] read(Session next,long address,int length)throws Exception{return (byte[])next.read.invoke(next.client,address,length);}
    private void poll(Session next){
        if(session!=next||next.client==null)return;
        try{
            if(android.os.SystemClock.uptimeMillis()-next.verifiedAt>1000){
                if(!Arrays.equals(next.header,read(next,0x100,next.header.length))){latestRam=null;textboxFrame=0;status(next,"Waiting for Crystal Awakening 1.2.8");return;}
                next.verifiedAt=android.os.SystemClock.uptimeMillis();
            }
            byte[] ram=read(next,0xd000,4096);if(ram==null||ram.length!=4096){latestRam=null;status(next,"Reconnecting to RetroArch");return;}
            enforceShinyStarter(next,ram);
            latestRam=ram.clone();
            boolean[] badges=new boolean[16];for(int i=0;i<16;i++)badges[i]=(u(ram,0x857+i/8)&(1<<(i%8)))!=0;
            List<Object> party=party(next,ram);Battle battle=battle(next,ram);
            if(battle!=null){Frame frame=new Frame(next.lastField,battle,badges,party);publish(next,frame,"Battle");return;}
            String key=u(ram,0xcb7)+":"+u(ram,0xcb8);JSONObject metadata=next.catalog.optJSONObject(key);
            if(metadata==null){status(next,"Loading map");return;}
            byte[] fixed=read(next,0xc000,4096);if(fixed==null||fixed.length!=4096)return;
            linkMode=u(fixed,0x2dc);
            textboxFrame=Math.min(8,u(fixed,0xfce)&15);
            boolean menu=(u(ram,0xed)&1)==0||com.chimeragaming.pixelnavigator.ui.CrystalNativeInput.kind(Arrays.copyOfRange(fixed,0x4a0,0x608))==com.chimeragaming.pixelnavigator.ui.CrystalNativeInput.START;
            if(menu&&next.lastField!=null){publish(next,new Frame(next.lastField,null,badges,party),"Game menu");return;}
            int width=metadata.getInt("width"),height=metadata.getInt("height");
            if(width!=u(ram,0x19f)||height!=u(ram,0x19e)||metadata.getInt("tileset")!=u(ram,0x199)){
                status(next,"Loading map");return;
            }
            int x=u(ram,0xcba),y=u(ram,0xcb9);if(x>=width*2||y>=height*2){status(next,"Loading map");return;}
            byte[] vram=menu?null:read(next,0x9000,2048);if(!menu&&(vram==null||vram.length!=2048))return;
            Scene scene=scene(next,key,metadata);byte[] blocks=scene.blocks.clone();int stride=width+6;
            if(stride*(height+6)<=2048)for(int by=0;by<height;by++)for(int bx=0;bx<width;bx++){
                int value=u(fixed,0x800+(by+3)*stride+bx+3);if(value*16+16<=scene.meta.length)blocks[by*width+bx]=(byte)value;
            }
            // The current VRAM bank contains the animated first-bank tiles. Static second-bank tiles remain in the ROM graphics.
            byte[] gfx=scene.gfx.clone();if(vram!=null)System.arraycopy(vram,0,gfx,0,2048);
            Bitmap map;
            if(next.lastField!=null&&next.lastField.key.equals(key)&&Arrays.equals(next.lastBlocks,blocks)&&Arrays.equals(next.lastGfx,gfx))map=next.lastField.map;
            else map=render(scene,blocks,gfx);
            List<Actor> actors=actors(next,ram);List<Item> items=items(next,metadata,ram);
            Frame frame=new Frame(key,metadata.getString("name"),map,metadata,actors,items,x*16+8,y*16+8,badges,party,menu?new CatchList():encounters(next,key,ram,scene,blocks,metadata));
            next.lastBlocks=blocks;next.lastGfx=gfx;next.lastField=frame;publish(next,frame,menu?"Game menu":"Live");
        }catch(Exception error){latestRam=null;status(next,"Reconnecting to RetroArch");}
    }
    private Scene scene(Session next,String key,JSONObject metadata)throws Exception{
        Scene scene=next.scenes.get(key);if(scene!=null)return scene;
        scene=new Scene();scene.width=metadata.getInt("width");scene.height=metadata.getInt("height");int id=metadata.getInt("tileset");
        scene.gfx=asset("tilesets/"+id+".gfx");scene.meta=asset("tilesets/"+id+".meta");scene.palmap=asset("tilesets/"+id+".palmap");
        scene.collision=asset("tilesets/"+id+".collision");
        scene.blocks=new byte[scene.width*scene.height];JSONArray blocks=metadata.getJSONArray("blocks");for(int i=0;i<blocks.length();i++)scene.blocks[i]=(byte)blocks.getInt(i);
        scene.colors=colors(metadata.getJSONArray("palettes"));next.scenes.clear();next.scenes.put(key,scene);return scene;
    }
    static Bitmap render(Scene scene,byte[] blocks,byte[] gfx){
        int width=scene.width*32,height=scene.height*32;int[] pixels=new int[width*height];
        for(int by=0;by<scene.height;by++)for(int bx=0;bx<scene.width;bx++)for(int ty=0;ty<4;ty++)for(int tx=0;tx<4;tx++){
            int tile=u(scene.meta,u(blocks,by*scene.width+bx)*16+ty*4+tx),palette=(u(scene.palmap,tile/2)>>(tile%2*4))&15;
            int at=((tile&127)+((palette&8)!=0?128:0))*16;
            for(int py=0;py<8;py++)for(int px=0;px<8;px++){int value=((u(gfx,at+py*2)>>(7-px))&1)|(((u(gfx,at+py*2+1)>>(7-px))&1)<<1);
                pixels[(by*32+ty*8+py)*width+bx*32+tx*8+px]=scene.colors[(palette&7)*4+value];}
        }return Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);
    }
    private List<Actor> actors(Session next,byte[] ram)throws Exception{
        List<Actor> list=new ArrayList<>();Map<Integer,Actor> byIndex=new HashMap<>();
        for(int i=0;i<18;i++){
            int at=0x6fc+i*16,id=u(ram,at+1);if(id==0||u(ram,0x81c+i)!=0||collected(next,ram,half(ram,at+12)))continue;
            if(id>=0xf0)id=u(ram,0x82e+id-0xf0);
            int time=u(ram,at+7);if(u(ram,at+6)==255&&time!=255&&(time&(1<<Math.min(2,u(ram,0x269))))==0)continue;
            Actor actor=new Actor();actor.index=i;actor.id=id;actor.x=(u(ram,at+3)-4)*16+8;actor.y=(u(ram,at+2)-4)*16+8;actor.direction=0;
            int palette=u(ram,at+8)>>4;actor.palette=palette>=8?palette&7:-1;byIndex.put(i,actor);
        }
        for(int i=0;i<13;i++){
            int at=0x4d6+i*40,id=u(ram,at),index=u(ram,at+1);if(id==0||index>=18)continue;
            if((u(ram,at+4)&1)!=0){byIndex.remove(index);continue;}
            Actor actor=byIndex.get(index);if(actor==null){actor=new Actor();actor.index=index;byIndex.put(index,actor);}
            actor.id=id;actor.x=(u(ram,at+18)-4)*16+8;actor.y=(u(ram,at+19)-4)*16+8;
            actor.direction=(u(ram,at+8)>>2)&3;actor.walking=(u(ram,at+13)&1)!=0;actor.flip=actor.direction==3||((u(ram,at+13)&3)==3&&actor.direction<2);actor.palette=u(ram,at+6)&7;
        }
        for(Actor actor:byIndex.values()){
            JSONObject info=next.sprites.optJSONObject(Integer.toString(actor.id));if(info==null)continue;
            int direction=actor.direction==3?2:actor.direction,frame=info.getInt("frames")==1?0:direction;
            if(actor.walking&&info.getInt("frames")>=6)frame+=3;frame=Math.min(info.getInt("frames")-1,frame);
            if(actor.palette<0)actor.palette=info.getInt("palette");actor.sprite=actorSprite(next,actor.id,frame,actor.palette);list.add(actor);
        }Collections.sort(list,Comparator.comparingDouble(actor->actor.y));return list;
    }
    private Bitmap actorSprite(Session next,int id,int frame,int palette)throws Exception{
        String key=id+":"+frame+":"+palette;Bitmap bitmap=next.actorCache.get(key);if(bitmap!=null)return bitmap;
        byte[] raw=asset("overworld/"+id+".2bpp");int[] colors=colors(next.spriteColors),pixels=new int[256];
        for(int ty=0;ty<2;ty++)for(int tx=0;tx<2;tx++)for(int y=0;y<8;y++)for(int x=0;x<8;x++){
            int at=frame*64+(ty*2+tx)*16+y*2,value=((u(raw,at)>>(7-x))&1)|(((u(raw,at+1)>>(7-x))&1)<<1);
            pixels[(ty*8+y)*16+tx*8+x]=value==0?0:colors[32+(palette&7)*4+value];
        }bitmap=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);next.actorCache.put(key,bitmap);return bitmap;
    }
    private List<Item> items(Session next,JSONObject map,byte[] ram)throws Exception{
        List<Item> result=new ArrayList<>();JSONArray definitions=map.getJSONArray("items");
        for(int i=0;i<definitions.length();i++){JSONObject object=definitions.getJSONObject(i);if(collected(next,ram,object.getInt("flag")))continue;
            Item item=new Item();item.x=object.getInt("x")*16+8;item.y=object.getInt("y")*16+8;item.hidden=object.getBoolean("hidden");item.name=next.itemNames.optString(Integer.toString(object.getInt("item")),"Item "+object.getInt("item"));result.add(item);
        }return result;
    }
    private boolean collected(Session next,byte[] ram,int flag)throws Exception{return flag!=65535&&flag<2048&&(u(ram,next.runtime.getInt("eventFlags")-0xd000+flag/8)&(1<<(flag%8)))!=0;}
    private List<Object> party(Session next,byte[] ram)throws Exception{
        List<Object> result=new ArrayList<>();int count=u(ram,0xcd9);if(count>6)return result;
        for(int i=0;i<count;i++){int at=0xce1+i*48,id=u(ram,at);if(id<1||id>251)continue;boolean shiny=shiny(u(ram,at+21),u(ram,at+22));
            JSONObject data=next.species.get(id);result.add(next.member.newInstance(id,data==null?"#"+id:data.getString("name"),monSprite(next,id,shiny),shiny));
        }return result;
    }
    private void enforceShinyStarter(Session next,byte[] ram)throws Exception{
        android.content.SharedPreferences prefs=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);
        if(!prefs.getBoolean("game."+GAME+".force_shiny_starter",prefs.getBoolean("force_shiny_starter",true))||u(ram,0xcd9)!=1||u(ram,0x22d)!=0)return;
        int id=u(ram,0xce1);
        if(u(ram,0xcb7)!=24||u(ram,0xcb8)!=5||u(ram,0xd00)!=5||(id!=152&&id!=155&&id!=158)||shiny(u(ram,0xcf6),u(ram,0xcf7)))return;
        // Restrict the existing option to a freshly received level-five starter in Elm's lab.
        next.write.invoke(next.client,0xdcf6L,new byte[]{(byte)170,(byte)170});
    }
    private Bitmap monSprite(Session next,int id,boolean shiny)throws Exception{
        String key=id+":"+shiny;Bitmap bitmap=next.monCache.get(key);if(bitmap==null){byte[] raw=asset("battle_dex/"+(shiny?"shiny/":"")+id+".png");bitmap=BitmapFactory.decodeByteArray(raw,0,raw.length);if(bitmap!=null)next.monCache.put(key,bitmap);}return bitmap;
    }
    private CatchList encounters(Session next,String key,byte[] ram,Scene scene,byte[] blocks,JSONObject metadata)throws Exception{
        CatchList result=new CatchList();JSONObject map=next.encounters.getJSONObject("maps").optJSONObject(key);
        int x=u(ram,0xcba),y=u(ram,0xcb9),standing=collision(scene,blocks,x,y),direction=(u(ram,0x4de)>>2)&3;
        int facing=collision(scene,blocks,x+(direction==2?-1:direction==3?1:0),y+(direction==0?1:direction==1?-1:0));
        JSONArray waterTiles=next.encounters.getJSONArray("waterTiles");boolean water=standing>=0&&waterTiles.getBoolean(standing);
        int time=Math.min(2,u(ram,0x269)),environment=metadata.getInt("environment");
        boolean grass=standing==0x08||standing==0x18||standing==0x14||standing==0x28||(standing>=0x48&&standing<=0x4c);
        boolean cave=environment==4||environment==7;
        if(map!=null&&(water||grass||cave)){
            JSONObject data=map.optJSONObject(water?"water":"grass");
            if(data!=null){appendCatches(next,result,ram,data.getJSONArray("times").getJSONArray(water?0:time),water?4:0,"");
                result.label=water?"Surfing":new String[]{"Morning","Day","Night"}[time]+(cave?" - Cave":" - Grass");result.methods.add(result.label);result.groups.add(new ArrayList<>(result.rows));}
        }
        if(facing>=0&&waterTiles.getBoolean(facing)){
            int fishGroup=metadata.optInt("fishGroup"),swarm=u(ram,next.encounters.getInt("fishingSwarm")-0xd000);
            if((u(ram,next.encounters.getInt("dailyFlags")-0xd000)&4)!=0){if(fishGroup==11&&swarm==1)fishGroup=6;else if(fishGroup==12&&swarm==2)fishGroup=7;}
            JSONObject fishing=next.encounters.getJSONObject("fishing").optJSONObject(Integer.toString(fishGroup));
            if(fishing!=null){JSONArray rods=fishing.getJSONArray("rods");for(int rod=0;rod<3;rod++){int start=result.rows.size();String name=new String[]{"Old Rod","Good Rod","Super Rod"}[rod];appendCatches(next,result,ram,rods.getJSONArray(rod).getJSONArray(time==2?1:0),0,"");result.methods.add(name);result.groups.add(new ArrayList<>(result.rows.subList(start,result.rows.size())));}
                result.label=result.label.isEmpty()?"Fishing":result.label+" / Fishing";}
        }
        return result;
    }
    private static int collision(Scene scene,byte[] blocks,int x,int y){if(x<0||y<0||x>=scene.width*2||y>=scene.height*2)return -1;int at=u(blocks,(y/2)*scene.width+x/2)*4+(y&1)*2+(x&1);return at<scene.collision.length?u(scene.collision,at):-1;}
    private void appendCatches(Session next,CatchList result,byte[] ram,JSONArray slots,int range,String prefix)throws Exception{
        Map<Integer,double[]> groups=new HashMap<>();
        for(int i=0;i<slots.length();i++){JSONObject slot=slots.getJSONObject(i);int id=slot.getInt("id"),level=slot.getInt("level");double chance=slot.getDouble("chance");double[] values=groups.get(id);
            if(values==null)groups.put(id,new double[]{level,level+range,chance});else{values[0]=Math.min(values[0],level);values[1]=Math.max(values[1],level+range);values[2]+=chance;}}
        List<Integer> ids=new ArrayList<>(groups.keySet());ids.sort((a,b)->Double.compare(groups.get(b)[2],groups.get(a)[2]));
        for(int id:ids){double[] values=groups.get(id);JSONObject mon=next.species.get(id);boolean caught=(u(ram,0xe9b+(id-1)/8)&(1<<((id-1)%8)))!=0;
            String chance=String.format(java.util.Locale.US,"%.1f",values[2]).replace(".0","");
            Object row=next.catchRow.newInstance(mon.getString("name"),prefix+"Lv "+(int)values[0]+(values[1]==values[0]?"":"-"+(int)values[1])+"  "+chance+"%",monSprite(next,id,false),caught);com.chimeragaming.pixelnavigator.ui.PossibleCatchesPanel.pokemon(row,id);result.rows.add(row);}
    }
    private Battle battle(Session next,byte[] ram)throws Exception{
        int mode=u(ram,0x22d);if(mode!=1&&mode!=2)return null;
        int at=0x206,id=u(ram,at),level=u(ram,at+13),hp=big(ram,at+16),max=big(ram,at+18);
        if(id<1||id>251||level<1||level>100||max<1||hp>max)return null;
        JSONObject data=next.species.get(id);boolean shiny=shiny(u(ram,at+6),u(ram,at+7));Battle battle=new Battle();
        battle.name=data==null?"#"+id:data.getString("name");battle.hp=hp;battle.maximum=max;battle.attack=big(ram,at+20);battle.defense=big(ram,at+22);battle.speed=big(ram,at+24);
        boolean caught=(u(ram,0xe9b+(id-1)/8)&(1<<((id-1)%8)))!=0;
        battle.entry=next.entry.newInstance(id,battle.name,type(u(ram,at+30)),type(u(ram,at+31)),level,caught,monSprite(next,id,shiny));return battle;
    }
    private static int type(int value){return value>=20&&value<=27?value-10:value>=7&&value<=9?value-1:value<=5?value:9;}
    private static boolean shiny(int a,int b){return (a&15)==10&&b==170&&((0xcc>>((a>>4)&7))&1)!=0;}
    private static String position(Frame frame){return frame.key+":"+(int)frame.x+":"+(int)frame.y;}
    private void clearPreview(){if(preview!=null){preview.map.recycle();preview=null;}}
    public void returnToLive(){browseKey=null;browseBaseline=null;clearPreview();previewRequest++;itemPreview=null;zoom=1;panX=panY=0;invalidate();}
    private void openMap(String key){
        Session next=session;if(next==null||next.catalog==null||current==null)return;
        JSONObject metadata=next.catalog.optJSONObject(key);if(metadata==null)return;
        if(browseBaseline==null)browseBaseline=position(current);
        browseKey=key;clearPreview();itemPreview=null;zoom=1;panX=panY=0;
        int request=++previewRequest;invalidate();
        next.previewWorker.execute(()->{
            Frame result=null;
            try{
                String[] parts=key.split(":");byte[] raw=asset("maps/map_"+parts[0]+"_"+parts[1]+".png");
                Bitmap bitmap=BitmapFactory.decodeByteArray(raw,0,raw.length);
                if(bitmap==null)throw new IllegalStateException("Map picture unavailable");
                byte[] ram=latestRam;List<Item> found=ram==null?Collections.emptyList():items(next,metadata,ram);
                List<Actor> figures=ram==null?Collections.emptyList():previewActors(next,metadata,ram);
                Frame live=current;result=new Frame(key,metadata.getString("name"),bitmap,metadata,figures,found,0,0,live.badges,live.party,new CatchList());
            }catch(Exception error){android.util.Log.w("CrystalMap","Could not load "+key,error);}
            Frame loaded=result;post(()->{if(session!=next||request!=previewRequest){if(loaded!=null)loaded.map.recycle();return;}if(loaded==null){returnToLive();return;}preview=loaded;invalidate();});
        });
    }
    private List<Actor> previewActors(Session next,JSONObject metadata,byte[] ram)throws Exception{
        List<Actor> result=new ArrayList<>();JSONArray objects=metadata.optJSONArray("objects");if(objects==null)return result;
        for(int i=0;i<objects.length();i++){
            JSONObject object=objects.getJSONObject(i);int flag=object.optInt("flag",65535);
            if(collected(next,ram,flag))continue;
            int id=object.optInt("sprite");JSONObject sprite=next.sprites.optJSONObject(Integer.toString(id));if(sprite==null)continue;
            Actor actor=new Actor();actor.id=id;actor.index=object.optInt("index");actor.x=object.optInt("x")*16+8;actor.y=object.optInt("y")*16+8;
            int palette=object.optInt("palette",8);actor.palette=palette>=8?sprite.optInt("palette"):palette;
            actor.sprite=actorSprite(next,id,0,actor.palette);result.add(actor);
        }
        result.sort(Comparator.comparingDouble(actor->actor.y));return result;
    }
    private ExitTarget exitAt(Frame frame,float tapX,float tapY,float left,float top,float scale){
        JSONArray warps=frame.metadata.optJSONArray("warps"),connections=frame.metadata.optJSONArray("connections");
        ExitTarget found=null;float nearest=Float.MAX_VALUE;
        if(warps!=null)for(int i=0;i<warps.length();i++){
            JSONObject warp=warps.optJSONObject(i);if(warp==null)continue;
            float x=left+(warp.optInt("x")+.5f)*16*scale,y=top+(warp.optInt("y")+.5f)*16*scale;
            float distance=(float)Math.hypot(tapX-x,tapY-y),radius=Math.max(16*density(),Math.min(32*density(),10*scale));
            if(distance<=radius&&distance<nearest){nearest=distance;found=new ExitTarget(warp.optInt("group")+":"+warp.optInt("number"));}
        }
        if(found!=null)return found;
        if(connections!=null)for(int i=0;i<connections.length();i++){
            JSONObject edge=connections.optJSONObject(i);if(edge==null)continue;
            JSONObject target=session==null||session.catalog==null?null:session.catalog.optJSONObject(edge.optString("target"));if(target==null)continue;
            int offset=edge.optInt("offset"),width=frame.metadata.optInt("width"),height=frame.metadata.optInt("height");
            float inset=Math.max(14*density(),12*scale);RectF bounds=new RectF();String direction=edge.optString("direction");
            if(direction.equals("north")||direction.equals("south")){
                int start=Math.max(0,offset),end=Math.min(width,offset+target.optInt("width"));if(end<=start)continue;
                float y=top+(direction.equals("north")?0:height*32)*scale;
                bounds.set(left+start*32*scale,y-inset,left+end*32*scale,y+inset);
            }else{
                int start=Math.max(0,offset),end=Math.min(height,offset+target.optInt("height"));if(end<=start)continue;
                float x=left+(direction.equals("west")?0:width*32)*scale;
                bounds.set(x-inset,top+start*32*scale,x+inset,top+end*32*scale);
            }
            if(bounds.contains(tapX,tapY))return new ExitTarget(edge.optString("target"));
        }
        return null;
    }
    private void publish(Session next,Frame frame,String text){post(()->{if(session!=next)return;
        if(browseBaseline!=null&&(frame.battle!=null||!browseBaseline.equals(position(frame))))returnToLive();
        if(current==null||!current.key.equals(frame.key)){if(browseKey==null){zoom=1;panX=panY=0;}}
        current=frame;message=text;invalidate();});}
    private float density(){return getResources().getDisplayMetrics().density;}
    private float scale(Frame frame){return zoom*Math.min((getWidth()-4f)/frame.map.getWidth(),(getHeight()-4f)/frame.map.getHeight());}
    private boolean visible(Item item){return item.hidden?showHidden:showPickups;}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);Frame frame=browseKey==null?current:preview;Session next=session;
        if(frame==null){paint.setColor(Color.WHITE);paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(18*density());canvas.drawText(browseKey==null?"Waiting for a walkable area...":"Loading connected map...",getWidth()/2f,getHeight()/2f,paint);return;}
        if(frame.battle!=null&&next!=null){try{next.hideCatches.invoke(next.catches);
            next.drawBattle.invoke(next.panel,canvas,paint,Collections.singletonList(frame.battle.entry),0);
        }catch(Exception unavailable){message="Battle display unavailable";}return;}
        float scale=scale(frame),left=(getWidth()-frame.map.getWidth()*scale)/2+panX,top=(getHeight()-frame.map.getHeight()*scale)/2+panY;
        canvas.save();canvas.translate(left,top);canvas.scale(scale,scale);paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);canvas.drawBitmap(frame.map,0,0,paint);
        for(Actor actor:frame.actors){canvas.save();canvas.translate(actor.x,actor.y);if(actor.flip)canvas.scale(-1,1);canvas.drawBitmap(actor.sprite,-8,-12,paint);canvas.restore();}
        float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()/200.0));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(Math.max(.7f,1.5f/scale));paint.setColor(Color.rgb(240,75,52));paint.setAlpha((int)(130+100*pulse));
        if(browseKey==null){Actor player=null;for(Actor actor:frame.actors)if(actor.index==0)player=actor;canvas.drawCircle(player==null?frame.x:player.x,player==null?frame.y-4:player.y-4,9+2*pulse,paint);}
        paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);paint.setTextAlign(Paint.Align.LEFT);canvas.restore();
        drawExits(canvas,frame,left,top,scale);
        drawItems(canvas,frame,next,left,top,scale,pulse);
        if(browseKey!=null){paint.setColor(Color.WHITE);paint.setTypeface(Typeface.DEFAULT_BOLD);paint.setTextSize(14*density());canvas.drawText(frame.name+" - tap Map to return",12*density(),23*density(),paint);}
        catchSelect.setEmpty();if(next!=null)try{CatchList list=frame.encounters;
            if(showWild&&latestRam!=null&&message.equals("Live")&&!list.methods.isEmpty()){
                int index=list.methods.indexOf(catchChoice);if(index<0)index=0;catchChoice=list.methods.get(index);
                next.drawCatches.invoke(next.catches,canvas,paint,catchChoice+(list.methods.size()>1?"  "+(index+1)+"/"+list.methods.size():""),list.groups.get(index));
                if(list.methods.size()>1){RectF bounds=(RectF)next.catches.getClass().getMethod("getBounds").invoke(next.catches);float size=26*density();catchSelect.set(bounds.right-size,bounds.top,bounds.right,bounds.top+34*density());paint.setColor(Color.rgb(187,223,230));paint.setTextSize(18*density());canvas.drawText(">",catchSelect.centerX()-5*density(),catchSelect.top+21*density(),paint);}
            }else next.hideCatches.invoke(next.catches);
        }catch(Exception ignored){}
        drawItemPreview(canvas,next);
        postInvalidateDelayed(32);
    }
    private void drawExits(Canvas canvas,Frame frame,float left,float top,float scale){
        JSONArray warps=frame.metadata.optJSONArray("warps");if(warps==null)return;
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(Math.max(1.5f,1.5f*density()));paint.setColor(Color.rgb(82,211,225));paint.setAlpha(190);
        float radius=5*density();for(int i=0;i<warps.length();i++){
            JSONObject warp=warps.optJSONObject(i);if(warp==null)continue;
            float x=left+(warp.optInt("x")+.5f)*16*scale,y=top+(warp.optInt("y")+.5f)*16*scale;
            if(x>=0&&x<=getWidth()&&y>=0&&y<=getHeight())canvas.drawCircle(x,y,radius,paint);
        }paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);
    }
    private void drawItems(Canvas canvas,Frame frame,Session next,float left,float top,float scale,float pulse){
        float unit=density(),radius=(10+3*pulse)*unit;
        for(Item item:frame.items)if(visible(item)){
            float x=left+item.x*scale,y=top+(item.y-4)*scale;
            if(x<-radius||y<-radius||x>getWidth()+radius||y>getHeight()+radius)continue;
            paint.setColor(Color.rgb(17,18,15));paint.setAlpha(220);canvas.drawCircle(x,y,radius+2*unit,paint);
            paint.setAlpha(255);paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2.5f*unit);paint.setColor(Color.rgb(255,216,49));canvas.drawCircle(x,y,radius,paint);paint.setStyle(Paint.Style.FILL);
            if(next!=null&&next.itemPicture!=null){paint.setFilterBitmap(false);canvas.drawBitmap(next.itemPicture,null,new RectF(x-8*unit,y-8*unit,x+8*unit,y+8*unit),paint);}
        }
    }
    private void drawItemPreview(Canvas canvas,Session next){
        if(itemPreview==null||android.os.SystemClock.uptimeMillis()>=itemPreviewUntil){itemPreview=null;return;}
        float unit=density(),textSize=18*unit,padding=14*unit,image=48*unit;
        paint.setTypeface(Typeface.DEFAULT_BOLD);paint.setTextSize(textSize);
        float width=Math.min(getWidth()-20*unit,Math.max(190*unit,paint.measureText(itemPreview.name)+image+padding*3));
        float height=76*unit,left=(getWidth()-width)/2,top=(getHeight()-height)/2;
        paint.setColor(Color.BLACK);canvas.drawRoundRect(new RectF(left-3*unit,top-3*unit,left+width+3*unit,top+height+3*unit),4*unit,4*unit,paint);
        paint.setColor(Color.rgb(248,246,224));canvas.drawRoundRect(new RectF(left,top,left+width,top+height),2*unit,2*unit,paint);
        if(next!=null&&next.itemPicture!=null){paint.setFilterBitmap(false);canvas.drawBitmap(next.itemPicture,null,new RectF(left+padding,top+14*unit,left+padding+image,top+14*unit+image),paint);}
        paint.setColor(Color.BLACK);paint.setTextAlign(Paint.Align.LEFT);paint.setTextSize(textSize);
        canvas.drawText(itemPreview.name,left+image+padding*2,top+36*unit,paint);
        if(itemPreview.hidden){paint.setTypeface(Typeface.DEFAULT);paint.setTextSize(12*unit);canvas.drawText("Hidden item",left+image+padding*2,top+56*unit,paint);}
        paint.setTypeface(Typeface.DEFAULT);
    }
    private void refreshSettings(){android.content.SharedPreferences prefs=getContext().getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);
        showHidden=prefs.getBoolean("game."+GAME+".show_hidden_items",prefs.getBoolean("show_hidden_items",true));showPickups=prefs.getBoolean("game."+GAME+".show_pickup_items",prefs.getBoolean("show_pickup_items",true));showWild=prefs.getBoolean("game."+GAME+".show_wild_encounters",prefs.getBoolean("show_wild_encounters",true));}
    @Override public void onCompanionSettingsChanged(){refreshSettings();invalidate();}
    @Override public boolean onTouchEvent(MotionEvent event){if(event.getActionMasked()==MotionEvent.ACTION_DOWN)choosingCatch=catchSelect.contains(event.getX(),event.getY());if(choosingCatch){if(event.getActionMasked()==MotionEvent.ACTION_UP){if(catchSelect.contains(event.getX(),event.getY())&&current!=null){List<String> methods=current.encounters.methods;if(!methods.isEmpty())catchChoice=methods.get((methods.indexOf(catchChoice)+1)%methods.size());invalidate();performClick();}choosingCatch=false;}else if(event.getActionMasked()==MotionEvent.ACTION_CANCEL)choosingCatch=false;return true;}Session next=session;if(next!=null&&showWild&&current!=null&&current.battle==null)try{if((boolean)next.catchTouch.invoke(next.catches,event)){invalidate();return true;}}catch(Exception ignored){}pinch.onTouchEvent(event);return gestures.onTouchEvent(event)||super.onTouchEvent(event);}
    @Override public boolean performClick(){super.performClick();return true;}
    public boolean hasDetectedGame(){return current!=null;}
    public byte[] pokemonRam(){byte[] ram=latestRam;return ram==null?null:ram.clone();}
    public int pokemonLinkMode(){return latestRam==null?-1:linkMode;}
    public int pokemonTextboxFrame(){return textboxFrame;}
    @Override public void setHudEmbedded(boolean enabled){}
    @Override public HudTelemetry hudTelemetry(){Frame frame=preview!=null?preview:current;int visible=0;if(frame!=null)for(Item item:frame.items)if(visible(item))visible++;
        String itemStatus=frame==null?"":frame.battle!=null?"1 Enemy":frame.items.size()+(frame.items.size()==1?" Item Unclaimed":" Items Unclaimed")+(visible==0&&!frame.items.isEmpty()?" (markers hidden)":"");
        return new HudTelemetry(browseKey==null?message:"Browsing map",frame==null?"":frame.battle!=null?frame.battle.name:frame.name+(browseKey==null?" X "+((int)frame.x/16)+" Y "+((int)frame.y/16):""),itemStatus,frame==null?new boolean[16]:frame.badges.clone(),frame==null?Collections.emptyList():frame.party);}
    @Override protected void onDetachedFromWindow(){Session old=session;session=null;latestRam=null;textboxFrame=0;clearPreview();browseKey=null;if(old!=null){old.worker.shutdownNow();old.previewWorker.shutdownNow();try{if(old.client!=null)old.client.getClass().getMethod("close").invoke(old.client);}catch(Exception ignored){}}super.onDetachedFromWindow();}
    static int u(byte[] bytes,int at){return at>=0&&at<bytes.length?bytes[at]&255:0;}
    static int half(byte[] bytes,int at){return u(bytes,at)|(u(bytes,at+1)<<8);}
    static int big(byte[] bytes,int at){return (u(bytes,at)<<8)|u(bytes,at+1);}
    static int[] colors(JSONArray data)throws Exception{int[] colors=new int[data.length()];for(int i=0;i<colors.length;i++){JSONArray color=data.getJSONArray(i);colors[i]=Color.rgb(color.getInt(0),color.getInt(1),color.getInt(2));}return colors;}
    static final class Scene{int width,height;byte[] gfx,meta,palmap,blocks,collision;int[] colors;}
    static final class Actor{int id,index,direction,palette;float x,y;boolean walking,flip;Bitmap sprite;}
    static final class ExitTarget{final String key;ExitTarget(String key){this.key=key;}}
    static final class Item{float x,y;boolean hidden;String name;}
    static final class Battle{String name;int hp,maximum,attack,defense,speed;Object entry;}
    static final class CatchList{String label="";final List<Object> rows=new ArrayList<>();final List<String> methods=new ArrayList<>();final List<List<Object>> groups=new ArrayList<>();}
    static final class Frame{
        final String key,name;final Bitmap map;final JSONObject metadata;final List<Actor> actors;final List<Item> items;final float x,y;final boolean[] badges;final List<?> party;final Battle battle;final CatchList encounters;
        Frame(String key,String name,Bitmap map,JSONObject metadata,List<Actor> actors,List<Item> items,float x,float y,boolean[] badges,List<?> party,CatchList encounters){this.key=key;this.name=name;this.map=map;this.metadata=metadata;this.actors=actors;this.items=items;this.x=x;this.y=y;this.badges=badges;this.party=party;this.battle=null;this.encounters=encounters;}
        Frame(Frame field,Battle battle,boolean[] badges,List<?> party){key=field==null?"":field.key;name=field==null?"":field.name;map=field==null?null:field.map;metadata=field==null?null:field.metadata;actors=field==null?Collections.emptyList():field.actors;items=field==null?Collections.emptyList():field.items;x=field==null?0:field.x;y=field==null?0:field.y;this.badges=badges;this.party=party;this.battle=battle;encounters=field==null?new CatchList():field.encounters;}
    }
    static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();Object client,panel,catches;Method read,write,drawBattle,drawCatches,catchTouch,hideCatches;java.lang.reflect.Constructor<?> member,entry,catchRow;
        final ExecutorService previewWorker=Executors.newSingleThreadExecutor();Bitmap itemPicture;
        JSONObject catalog,runtime,sprites,itemNames,encounters;JSONArray spriteColors;byte[] header,lastBlocks,lastGfx;long verifiedAt;Frame lastField;
        final Map<Integer,JSONObject> species=new HashMap<>();final Map<String,Scene> scenes=new HashMap<>();final Map<String,Bitmap> actorCache=new ConcurrentHashMap<>(),monCache=new HashMap<>();
    }
}
