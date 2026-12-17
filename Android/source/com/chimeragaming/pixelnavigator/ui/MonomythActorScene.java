package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import java.lang.reflect.*;
import java.util.*;

/** Monomyth's live ObjectEvents and native indexed animation frames, including offscreen actors. */
public final class MonomythActorScene {
    private static final WeakHashMap<Object,Context> CONTEXTS=new WeakHashMap<>();
    private static final WeakHashMap<Object,List<?>> LAST=new WeakHashMap<>();
    private static final Map<String,Bitmap> BITMAPS=new LinkedHashMap<String,Bitmap>(64,.75f,true){protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>96;}};
    private MonomythActorScene() {}
    private static Constructor<?> pair;
    private static Method batchMethod;
    private static final LinkedHashMap<Long,byte[]> ROM=new LinkedHashMap<Long,byte[]>(128,.75f,true){protected boolean removeEldestEntry(Map.Entry<Long,byte[]> e){return size()>512;}};
    @SuppressWarnings("unchecked") private static Map<Long,byte[]> batch(Object client,long[] addresses,int[] sizes)throws Exception {
        Method method;Constructor<?> ctor;synchronized(MonomythActorScene.class){if(pair==null)pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);if(batchMethod==null)batchMethod=client.getClass().getMethod("readBatch",List.class,long.class);method=batchMethod;ctor=pair;}
        List<Object> requests=new ArrayList<>();for(int i=0;i<addresses.length;i++)requests.add(ctor.newInstance(addresses[i],sizes[i]));Map<Long,byte[]> values=(Map<Long,byte[]>)method.invoke(client,requests,120L);
        for(int i=0;i<addresses.length;i++){byte[] data=values.get(addresses[i]);if(data==null||data.length!=sizes[i])throw new IllegalStateException("Incomplete native actor batch");}return values;
    }
    private static byte[] immutable(Object client,long address,int count,boolean network)throws Exception {
        long block=address&~127L;byte[] data;synchronized(ROM){data=ROM.get(block);}if(data==null){if(!network||client==null)return null;data=read(client,block,128);synchronized(ROM){ROM.put(block,data);}}
        int at=(int)(address-block);if(at+count<=data.length)return Arrays.copyOfRange(data,at,at+count);byte[] second=immutable(client,block+128,count-(128-at),network);if(second==null)return null;byte[] result=new byte[count];System.arraycopy(data,at,result,0,128-at);System.arraycopy(second,0,result,128-at,second.length);return result;
    }
    /** Cached-only frame update for the separate fast native motion snapshot. */
    public static Bitmap frame(Object scene,int graphicsId,byte[] sprites,int spriteOffset,byte[] objPalettes) {
        Context context;synchronized(CONTEXTS){context=CONTEXTS.get(scene);}if(context==null)return null;
        try{return image(context,null,graphicsId,sprites,spriteOffset,objPalettes,false);}catch(Exception unavailable){return null;}
    }
    private static Bitmap image(Context context,Object client,int id,byte[] sprites,int spriteAt,byte[] palettes,boolean network)throws Exception {
        int attr0=half(sprites,spriteAt),attr1=half(sprites,spriteAt+2),attr2=half(sprites,spriteAt+4),frame=0;long animations=word(sprites,spriteAt+8);
        if(rom(animations)){int animation=sprites[spriteAt+42]&255,command=sprites[spriteAt+43]&255;byte[] pointer=immutable(client,animations+animation*4L,4,network);if(pointer==null)return null;long list=word(pointer,0);if(!rom(list))return null;byte[] cmd=immutable(client,list+command*4L,4,network);if(cmd==null)return null;frame=half(cmd,0);if(frame>=0xfffd){if(command==0)return null;cmd=immutable(client,list+(command-1)*4L,4,network);if(cmd==null)return null;frame=half(cmd,0);}}
        byte[] pixels=MonomythActorAssets.frame(context,id,frame);int[] dimensions=MonomythActorAssets.dimensions(context,id);if(pixels==null||dimensions==null)return null;int bank=(attr2>>>12)&15;byte[] palette=Arrays.copyOfRange(palettes,bank*32,bank*32+32);boolean empty=true;for(int b=2;b<32;b++)if(palette[b]!=0)empty=false;if(empty){palette=MonomythActorAssets.palette(context,id);if(palette==null)return null;}
        boolean flipX=(attr0&0x100)==0&&(attr1&0x1000)!=0,flipY=(attr0&0x100)==0&&(attr1&0x2000)!=0;return decode(id,frame,pixels,palette,dimensions[0],dimensions[1],flipX,flipY);
    }

    public static void register(Object tracker) {
        try {Object config=PokemonRamReader.field(tracker,"config");if(!MonomythTrackerConfig.GAME.equals(config.getClass().getMethod("getGameId").invoke(config)))return;
            Object scene=PokemonRamReader.field(tracker,"sceneReader");if(scene==null)return;Context context=((View)tracker).getContext().getApplicationContext();synchronized(CONTEXTS){CONTEXTS.put(scene,context);}
        }catch(Exception unavailable){}
    }
    private static byte[] read(Object client,long at,int count)throws Exception {byte[] data=(byte[])client.getClass().getMethod("read",long.class,int.class).invoke(client,at,count);if(data==null||data.length!=count)throw new IllegalStateException("Incomplete native actor frame");return data;}
    private static int value(Object value,String getter)throws Exception {return((Number)value.getClass().getMethod(getter).invoke(value)).intValue();}
    public static List<?> read(Object scene,Object location) {
        Context context;synchronized(CONTEXTS){context=CONTEXTS.get(scene);}if(context==null)return null;
        try {Object client=PokemonRamReader.field(scene,"client");Map<Long,byte[]> snapshot=batch(client,new long[]{0x02020601L,MonomythTrackerConfig.MAP_HEADER,MonomythTrackerConfig.SAVE1,0x05000200L,0x07000000L,0x020214d0L},new int[]{1,688,4,512,1024,64*68});if((snapshot.get(0x02020601L)[0]&2)!=0){synchronized(LAST){List<?> last=LAST.get(scene);return last==null?Collections.emptyList():last;}}
            int group=value(location,"getMapGroup"),map=value(location,"getMapNumber");byte[] field=snapshot.get(MonomythTrackerConfig.MAP_HEADER),header=Arrays.copyOfRange(field,0,28),ptr=snapshot.get(MonomythTrackerConfig.SAVE1);long save=word(ptr,0);
            if(save<0x02000000L||save+0x1ac4>0x02040000L)throw new IllegalStateException("Native map unavailable");
            byte[] events=Arrays.copyOfRange(field,0x70,0x70+16*36),palettes=snapshot.get(0x05000200L),oam=snapshot.get(0x07000000L),sprites=snapshot.get(0x020214d0L);List<Object> result=new ArrayList<>();Class<?> categoryType=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonclover.MapSpriteCategory"),spriteType=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite");Constructor<?> constructor=spriteType.getConstructor(int.class,int.class,Bitmap.class,boolean.class,categoryType,int.class,int.class);
            Method classify=scene.getClass().getDeclaredMethod("categoryFor",int.class);classify.setAccessible(true);Set<Integer> active=new HashSet<>();
            for(int i=0;i<16;i++){int at=i*36;if((events[at]&1)==0||(events[at+9]&255)!=map||(events[at+10]&255)!=group)continue;active.add(events[at+8]&255);if((events[at+1]&0x20)!=0)continue;
                int id=half(events,at+4),slot=events[at+35]&255;if(id>=592||slot>=64)continue;int spriteAt=slot*68;if((sprites[spriteAt+0x3e]&3)!=3||(short)half(sprites,spriteAt+0x2e)!=i)continue;int attr2=half(sprites,spriteAt+4);Bitmap bitmap=image(context,client,id,sprites,spriteAt,palettes,true);if(bitmap==null)continue;int[] dimensions={bitmap.getWidth(),bitmap.getHeight()};int x=(short)half(events,at+16)-7,y=(short)half(events,at+18)-7;boolean player=(events[at+2]&1)!=0;int local=events[at+8]&255;Object sprite=constructor.newInstance(x,y,bitmap,player,classify.invoke(scene,id),local,id);
                MonomythActorAssets.priority(sprite,(attr2>>>10)&3);int hardware=findSlot(oam,attr2,dimensions[0],dimensions[1]);if(hardware>=0)spriteType.getMethod("setLiveOamSlot",int.class).invoke(sprite,hardware);
                result.add(sprite);if(player){Field facing=scene.getClass().getDeclaredField("latestPlayerFacingDirection");facing.setAccessible(true);facing.set(scene,(events[at+24]&15));}
            }
            boolean hasPlayer=false;for(Object actor:result)if((Boolean)spriteType.getMethod("isPlayer").invoke(actor)){hasPlayer=true;break;}
            if(!hasPlayer){synchronized(LAST){List<?> last=LAST.get(scene);return last==null?Collections.emptyList():last;}}
            Map<Long,byte[]> guard=batch(client,new long[]{MonomythTrackerConfig.MAP_HEADER,save+8,MonomythTrackerConfig.SAVE1,save+0x1144},new int[]{28,2,4,0x980});byte[] where=guard.get(save+8);
            if(!Arrays.equals(header,guard.get(MonomythTrackerConfig.MAP_HEADER))||(where[0]&255)!=group||(where[1]&255)!=map||!Arrays.equals(ptr,guard.get(MonomythTrackerConfig.SAVE1)))throw new IllegalStateException("Native actors changed map during read");
            byte[] saved=guard.get(save+0x1144);long eventsAddress=word(header,4);byte[] counts=rom(eventsAddress)?immutable(client,eventsAddress,4,true):null;int count=counts==null?0:Math.min(80,counts[0]&255);
            for(int i=0;i<count;i++){int at=i*24,local=saved[at]&255;if(local==0||active.contains(local))continue;int flag=half(saved,at+20);if(flag!=0&&(flag>=4096||(saved[1920+flag/8]&(1<<(flag&7)))!=0))continue;
                int id=half(saved,at+2);if(id>=592)continue;byte[] pixels=MonomythActorAssets.frame(context,id,0),palette=MonomythActorAssets.palette(context,id);int[] dimensions=MonomythActorAssets.dimensions(context,id);if(pixels==null||palette==null||dimensions==null)continue;
                int x=(short)half(saved,at+4),y=(short)half(saved,at+6);if(x<0||y<0)continue;
                // Native active slots decide visibility inside the hardware viewport. Saved
                // templates supply distant actors without reviving a script-hidden object.
                int dx=(int)word(field,0x60),dy=(int)word(field,0x64);float cameraX=value(location,"getX")-7+dx/16f-Integer.signum(dx),cameraY=value(location,"getY")-7+dy/16f-Integer.signum(dy);
                float left=(x-cameraX)*16+(16-dimensions[0])/2f,top=(y-cameraY)*16+16-dimensions[1];if(left<240&&left+dimensions[0]>0&&top<160&&top+dimensions[1]>0)continue;
                Bitmap bitmap=decode(id,0,pixels,palette,dimensions[0],dimensions[1],false,false);Object category=word(saved,at+16)==0x082aa3e1L?categoryType.getField("PICKUP").get(null):classify.invoke(scene,id);
                Object actor=constructor.newInstance(x,y,bitmap,false,category,local,id);result.add(actor);
            }
            result.sort((a,b)->{try{return Integer.compare(value(a,"getMapY"),value(b,"getMapY"));}catch(Exception impossible){return 0;}});List<?> immutable=Collections.unmodifiableList(result);synchronized(LAST){LAST.put(scene,immutable);}return immutable;
        }catch(Exception unavailable){synchronized(LAST){List<?> last=LAST.get(scene);return last==null?Collections.emptyList():last;}}
    }
    private static int findSlot(byte[] oam,int nativeAttr2,int w,int h) {int[][][] sizes={{{8,8},{16,16},{32,32},{64,64}},{{16,8},{32,8},{32,16},{64,32}},{{8,16},{8,32},{16,32},{32,64}}};
        for(int i=0;i<128;i++){int a=i*8,a0=half(oam,a),a1=half(oam,a+2),a2=half(oam,a+4),shape=a0>>>14;if(shape==3||(a0&0x300)==0x200||(a2&0xf3ff)!=(nativeAttr2&0xf3ff))continue;int[] size=sizes[shape][a1>>>14];if(size[0]==w&&size[1]==h)return i;}return -1;
    }
    private static synchronized Bitmap decode(int id,int frame,byte[] raw,byte[] palette,int w,int h,boolean flipX,boolean flipY) {
        String key=id+":"+frame+":"+Arrays.toString(palette)+":"+flipX+":"+flipY;Bitmap cached=BITMAPS.get(key);if(cached!=null)return cached;int[] colors=new int[16],pixels=new int[w*h];for(int i=1;i<16;i++){int c=half(palette,i*2);colors[i]=0xff000000|((c&31)*255/31<<16)|(((c>>>5)&31)*255/31<<8)|(((c>>>10)&31)*255/31);}
        for(int y=0;y<h;y++)for(int x=0;x<w;x++){int pos=((y>>>3)*(w>>>3)+(x>>>3))*32+(y&7)*4+((x&7)>>>1),color=(raw[pos]>>>((x&1)*4))&15;pixels[(flipY?h-1-y:y)*w+(flipX?w-1-x:x)]=colors[color];}
        Bitmap image=Bitmap.createBitmap(pixels,w,h,Bitmap.Config.ARGB_8888);BITMAPS.put(key,image);return image;
    }
    private static boolean rom(long at){return at>=0x08000000L&&at<0x0a000000L;}
    private static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    private static long word(byte[] data,int at){return(half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
}
