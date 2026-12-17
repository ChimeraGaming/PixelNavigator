package com.chimeragaming.pixelnavigator.games.megamanbn1;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.content.Context;
import java.lang.reflect.*;
import java.util.*;

/** Match the player against native frame entries, independent of GPU draw order. */
public final class MegaManBn1Sprites {
    private static final int[][] WIDTH={{8,16,32,64},{16,32,32,64},{8,8,16,32}};
    private static final int[][] HEIGHT={{8,16,32,64},{8,8,16,32},{16,32,32,64}};
    private static final Map<Object,Reader> READERS=new WeakHashMap<>();
    private static synchronized Reader reader(Object client)throws Exception {
        Reader result=READERS.get(client);
        if(result==null){result=new Reader();READERS.put(client,result);}
        return result;
    }
    public static Object readState(Object client) {
        try {
            Reader reader=reader(client);
            long[] addresses=new long[7+reader.ramPages.size()];int[] lengths=new int[addresses.length];
            long[] base={0x02000210L,0x020063f0L,0x02004950L,0x020013a0L,0x02004cd0L,0x02008410L,0x020066b0L};int[] sizes={80,176,68,3072,5632,5632,1536};
            System.arraycopy(base,0,addresses,0,7);System.arraycopy(sizes,0,lengths,0,7);
            int next=7;for(long page:reader.ramPages){addresses[next]=page;lengths[next++]=4096;}
            Map<Long,byte[]> values=reader.batch(client,addresses,lengths);
            reader.ram.clear();for(long page:reader.ramPages)if(valid(values.get(page),4096))reader.ram.put(page,values.get(page));
            reader.ramPages.clear();
            byte[] world=values.get(0x02000210L),player=values.get(0x020063f0L),camera=values.get(0x02004950L);
            if(!valid(world,80) || !valid(player,176) || !valid(camera,68) || world[0]!=8
                || word(world,40)!=0x020063f0L || (player[0]&1)==0 || (player[2]&255)!=128)return null;
            int x=(int)word(player,36),y=(int)word(player,40),z=(int)word(player,44);
            int projectedX=(short)half(camera,4)+(short)half(player,128+12)-120;
            int projectedY=(short)half(camera,6)+(player[128+15]&255)-80;
            reader.mapId=half(world,4);reader.projectedX=projectedX;reader.projectedY=projectedY;
            reader.camera=camera;reader.npcs=values.get(0x020013a0L);reader.effects=values.get(0x02004cd0L);
            reader.attacks=values.get(0x02008410L);
            reader.actors=values.get(0x020066b0L);
            return Class.forName("com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1LiveState")
                .getConstructor(int.class,int.class,int.class,int.class,int.class,int.class)
                .newInstance(half(world,4),x,y,z,projectedX,projectedY);
        }catch(Exception missing){return null;}
    }
    public static Object readPlayer(Object client) {
        try {
            Reader reader=reader(client);reader.capture(client);
            Snapshot state=reader.latest;
            if(state==null || state.owned.isEmpty())return null;
            List<Part> parts=new ArrayList<>();for(Part part:state.parts)if(state.owned.contains(part.index))parts.add(part);
            int left=512,top=256,right=-512,bottom=-256;
            for(Part part:parts){left=Math.min(left,part.x);top=Math.min(top,part.y);right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);}
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=parts.size()-1;i>=0;i--)draw(image,parts.get(i),state,left,top);
            reader.hero=new Drawing(-1,reader.projectedX,reader.projectedY,left-state.x,top-state.y,image,true,false);
            return Class.forName("com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1PlayerFrame")
                .getConstructor(Bitmap.class,int.class,int.class).newInstance(image,state.x-left,state.y-top);
        } catch(Exception missing){return null;}
    }
    public static List<Object> readObjects(Object client) {
        try {
            Snapshot state=reader(client).latest;
            if(state==null || state.owned.isEmpty())return Collections.emptyList();
            Constructor<?> ctor=Class.forName("com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1LiveObject")
                .getConstructor(int.class,int.class,Bitmap.class);
            List<Object> result=new ArrayList<>();
            for(Part part:state.parts)if(!state.owned.contains(part.index)) {
                Bitmap image=Bitmap.createBitmap(part.width,part.height,Bitmap.Config.ARGB_8888);
                draw(image,part,state,part.x,part.y);
                result.add(ctor.newInstance(part.x-state.x,part.y-state.y,image));
            }
            return result;
        }catch(Exception missing){return Collections.emptyList();}
    }
    /** Current world objects include those outside the emulator's sprite viewport. */
    public static Scene readScene(Object client) {
        try {
            if(readState(client)==null || readPlayer(client)==null)return null;
            Reader reader=reader(client);List<Drawing> drawings=new ArrayList<>();
            reader.entities(client,reader.npcs,16,192,0,drawings);
            reader.entities(client,reader.effects,32,176,16,drawings);
            reader.entities(client,reader.attacks,32,176,48,drawings);
            reader.entities(client,reader.actors,8,192,80,drawings);
            drawings.add(reader.hero);
            drawings.sort(Comparator.comparingInt(d->d.y));
            return new Scene(reader.mapId,reader.projectedX,reader.projectedY,drawings);
        }catch(Exception missing){return null;}
    }
    /** Battle Network 2 retains the same sprite format but moves the world and player records. */
    public static Scene readSceneBn2(Object client,Context context) {
        try {
            Reader reader=reader(client);
            Map<Long,byte[]> values=reader.batch(client,
                new long[]{0x02000dc0L,0x020087d0L,0x0200c1f8L,0x02002d80L,0x020068d0L},new int[]{80,176,4,3072,5632});
            byte[] world=values.get(0x02000dc0L),player=values.get(0x020087d0L),archive=values.get(0x0200c1f8L),npcs=values.get(0x02002d80L),effects=values.get(0x020068d0L);
            if(!valid(world,80) || !valid(player,176) || !valid(archive,4) || !valid(npcs,3072) || world[0]!=8
                || word(world,40)!=0x020087d0L || (player[0]&1)==0 || (player[2]&255)!=128
                || word(archive,0)<0x08000000L || word(archive,0)>=0x09000000L)return null;
            int x=(int)word(player,36)>>15,y=(int)word(player,40)>>15,z=(int)word(player,44)>>16;
            int projectedX=(x+y)>>1,projectedY=((y-x)>>2)-z+2;
            reader.capture(client,0x02008850L);
            Snapshot state=reader.latest;
            if(state==null || state.owned.isEmpty())return null;
            List<Part> parts=new ArrayList<>();for(Part part:state.parts)if(state.owned.contains(part.index))parts.add(part);
            int left=512,top=256,right=-512,bottom=-256;
            for(Part part:parts){left=Math.min(left,part.x);top=Math.min(top,part.y);right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);}
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=parts.size()-1;i>=0;i--)draw(image,parts.get(i),state,left,top);
            Drawing hero=new Drawing(-1,projectedX,projectedY,left-state.x,top-state.y,image,true,false);
            reader.camera=new byte[68];
            List<Drawing> drawings=new ArrayList<>();
            reader.entities(client,npcs,16,192,0,drawings,false,true);
            reader.screenEffects(effects,32,176,hero,drawings);
            reader.screenExtras(client,npcs,16,192,effects,32,176,hero,drawings,context);
            drawings.add(hero);
            drawings.sort(Comparator.comparingInt(d->d.y));
            return new Scene(half(world,4),projectedX,projectedY,drawings);
        }catch(Exception missing){return null;}
    }
    /** Battle Network 3 Blue uses a wider entity record and a different sprite offset. */
    public static Scene readSceneBn3Blue(Object client) {
        try {
            Reader reader=reader(client);
            Map<Long,byte[]> values=reader.batch(client,
                new long[]{0x02001880L,0x02009560L,0x0200c708L,0x02004560L,0x0200a840L},new int[]{80,196,4,3136,5760});
            byte[] world=values.get(0x02001880L),player=values.get(0x02009560L),archive=values.get(0x0200c708L),npcs=values.get(0x02004560L),effects=values.get(0x0200a840L);
            if(!valid(world,80) || !valid(player,196) || !valid(archive,4) || !valid(npcs,3136) || world[0]!=8
                || word(world,40)!=0x02009560L || (player[0]&1)==0 || (player[2]&0xf0)!=0x70
                || word(archive,0)<0x08000000L || word(archive,0)>=0x08800000L)return null;
            int x=(int)word(player,36)>>15,y=(int)word(player,40)>>15,z=(int)word(player,44)>>16;
            int projectedX=(x+y)>>1,projectedY=((y-x)>>2)-z+2;
            reader.capture(client,0x020095d0L);
            Snapshot state=reader.latest;
            if(state==null || state.owned.isEmpty())return null;
            List<Part> parts=new ArrayList<>();for(Part part:state.parts)if(state.owned.contains(part.index))parts.add(part);
            int left=512,top=256,right=-512,bottom=-256;
            for(Part part:parts){left=Math.min(left,part.x);top=Math.min(top,part.y);right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);}
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=parts.size()-1;i>=0;i--)draw(image,parts.get(i),state,left,top);
            Drawing hero=new Drawing(-1,projectedX,projectedY,left-state.x,top-state.y,image,true,false);
            reader.camera=new byte[68];
            List<Drawing> drawings=new ArrayList<>();
            reader.entities(client,npcs,16,196,0,drawings,true);
            reader.screenEffects(effects,32,180,hero,drawings);
            drawings.add(hero);
            drawings.sort(Comparator.comparingInt(d->d.y));
            return new Scene(half(world,4),projectedX,projectedY,drawings);
        }catch(Exception missing){return null;}
    }
    /** Red Sun stores map objects in 216-byte records and uses the later sprite layout. */
    public static Scene readSceneBn4RedSun(Object client) {
        try {
            Reader reader=reader(client);
            Map<Long,byte[]> values=reader.batch(client,
                new long[]{0x02002000L,0x0200a610L,0x02006140L,0x0200b820L},new int[]{1024,216,3456,2944});
            byte[] worldArea=values.get(0x02002000L),player=values.get(0x0200a610L),npcs=values.get(0x02006140L),effects=values.get(0x0200b820L);
            if(!valid(worldArea,1024) || !valid(player,216) || !valid(npcs,3456)
                || (player[0]&3)!=3 || (player[2]&0xf0)!=0x70)return null;
            byte[] world=null;
            for(int at=0;at+128<=worldArea.length;at+=4)if(worldArea[at]==4 && word(worldArea,at+40)==0x0200a610L) {
                world=Arrays.copyOfRange(worldArea,at,at+128);break;
            }
            if(world==null)return null;
            int x=(int)word(player,36)>>15,y=(int)word(player,40)>>15,z=(int)word(player,44)>>16;
            int projectedX=(x+y)>>1,projectedY=((y-x)>>2)-z+2;
            // Red Sun keeps cars and some other room actors in mutable RAM sprite pages.
            // Those pages are reused when changing rooms, so cached graphics must be refreshed.
            reader.ram.clear();
            reader.ramPages.clear();
            reader.capture(client,0x0200a680L);
            Snapshot state=reader.latest;
            if(state==null || state.owned.isEmpty())return null;
            List<Part> parts=new ArrayList<>();for(Part part:state.parts)if(state.owned.contains(part.index))parts.add(part);
            int left=512,top=256,right=-512,bottom=-256;
            for(Part part:parts){left=Math.min(left,part.x);top=Math.min(top,part.y);right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);}
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=parts.size()-1;i>=0;i--)draw(image,parts.get(i),state,left,top);
            Drawing hero=new Drawing(-1,projectedX,projectedY,left-state.x,top-state.y,image,true,false);
            reader.camera=new byte[68];
            List<Drawing> drawings=new ArrayList<>();
            reader.entities(client,npcs,16,216,0,drawings,false,true,true);
            reader.entities(client,effects,16,184,16,drawings,false,true,true,52);
            drawings.add(hero);
            drawings.sort(Comparator.comparingInt(d->d.y));
            return new Scene(half(world,4),projectedX,projectedY,drawings);
        }catch(Exception missing){return null;}
    }
    public static Scene readSceneBn5TeamColonel(Object client,Context context) {
        try {
            Reader reader=reader(client);
            Map<Long,byte[]> values=reader.batch(client,
                new long[]{0x02002800L,0x0200ae30L,0x02006590L,0x0200c8d0L,0x02013960L},new int[]{1024,216,3456,16,6720});
            byte[] worldArea=values.get(0x02002800L),player=values.get(0x0200ae30L),npcs=values.get(0x02006590L);
            byte[] archive=values.get(0x0200c8d0L),roomObjects=values.get(0x02013960L);
            if(!valid(worldArea,1024) || !valid(player,216) || !valid(npcs,3456)
                || !valid(archive,16) || !valid(roomObjects,6720)
                || (player[0]&3)!=3 || (player[2]&0xf0)!=0x80)return null;
            int archivePointer=(int)word(archive,8);
            if(archivePointer<0x08000000 || archivePointer>=0x08800000)return null;
            byte[] world=null;
            for(int at=0;at+64<=worldArea.length;at+=4)if(worldArea[at]==4 && word(worldArea,at+24)==0x0200ae30L) {
                world=Arrays.copyOfRange(worldArea,at,at+64);break;
            }
            if(world==null)return null;
            int x=(int)word(player,40)>>15,y=(int)word(player,44)>>15,z=(int)word(player,48)>>16;
            int projectedX=(x+y)>>1,projectedY=((y-x)>>2)-z+2;
            reader.ram.clear();
            reader.ramPages.clear();
            reader.capture(client,0x0200aeb0L);
            Snapshot state=reader.latest;
            if(state==null || state.owned.isEmpty())return null;
            List<Part> parts=new ArrayList<>();for(Part part:state.parts)if(state.owned.contains(part.index))parts.add(part);
            int left=512,top=256,right=-512,bottom=-256;
            for(Part part:parts){left=Math.min(left,part.x);top=Math.min(top,part.y);right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);}
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=parts.size()-1;i>=0;i--)draw(image,parts.get(i),state,left,top);
            Drawing hero=new Drawing(-1,projectedX,projectedY,left-state.x,top-state.y,image,true,false);
            reader.camera=new byte[68];
            List<Drawing> drawings=new ArrayList<>();
            reader.entities(client,npcs,16,216,0,drawings,false,true,true,36,true);
            reader.roomObjectsBn5(client,roomObjects,context,drawings);
            drawings.add(hero);
            drawings.sort(Comparator.comparingInt(d->d.y));
            return new Scene(archivePointer,projectedX,projectedY,drawings);
        }catch(Exception missing){return null;}
    }
    public static Scene readSceneBn6CybeastGregar(Object client,Context context) {
        try {
            Reader reader=reader(client);
            Map<Long,byte[]> values=reader.batch(client,
                new long[]{0x02001800L,0x02009f40L,0x020057b0L,0x0200be70L,0x02011ee0L},new int[]{1024,216,3456,16,6720});
            byte[] worldArea=values.get(0x02001800L),player=values.get(0x02009f40L),npcs=values.get(0x020057b0L);
            byte[] archive=values.get(0x0200be70L),roomObjects=values.get(0x02011ee0L);
            if(!valid(worldArea,1024) || !valid(player,216) || !valid(npcs,3456)
                || !valid(archive,16) || !valid(roomObjects,6720)
                || (player[0]&3)!=3 || (player[2]&0xf0)!=0x90)return null;
            int archivePointer=(int)word(archive,8);
            if(archivePointer<0x08032a20 || archivePointer>=0x08032f6c)return null;
            boolean worldFound=false;
            for(int at=0;at+64<=worldArea.length;at+=4)if(worldArea[at]==4 && word(worldArea,at+24)==0x02009f40L){worldFound=true;break;}
            if(!worldFound)return null;
            int x=(int)word(player,40)>>15,y=(int)word(player,44)>>15,z=(int)word(player,48)>>16;
            int projectedX=(x+y)>>1,projectedY=((y-x)>>2)-z+2;
            reader.ram.clear();reader.ramPages.clear();
            reader.capture(client,0x02009fd0L);
            Snapshot state=reader.latest;
            if(state==null || state.owned.isEmpty())return null;
            List<Part> parts=new ArrayList<>();for(Part part:state.parts)if(state.owned.contains(part.index))parts.add(part);
            int left=512,top=256,right=-512,bottom=-256;
            for(Part part:parts){left=Math.min(left,part.x);top=Math.min(top,part.y);right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);}
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=parts.size()-1;i>=0;i--)draw(image,parts.get(i),state,left,top);
            Drawing hero=new Drawing(-1,projectedX,projectedY,left-state.x,top-state.y,image,true,false);
            reader.camera=new byte[68];
            List<Drawing> drawings=new ArrayList<>();
            reader.entities(client,npcs,16,216,0,drawings,false,true,true,36,true);
            reader.roomObjectsBn6(client,roomObjects,drawings);
            drawings.add(hero);
            drawings.sort(Comparator.comparingInt(d->d.y));
            return new Scene(archivePointer,projectedX,projectedY,drawings);
        }catch(Exception missing){return null;}
    }
    private static void draw(Bitmap image,Part part,Snapshot state,int left,int top) {
        for(int y=0;y<part.height;y++)for(int x=0;x<part.width;x++) {
            int sx=part.flipX?part.width-1-x:x,sy=part.flipY?part.height-1-y:y;
            int offset=(part.tile+(sy/8)*(part.width/8)+sx/8)*32+sy%8*4+sx%8/2-state.graphicsStart;
            if(offset<0 || offset>=state.graphics.length)continue;
            int index=((state.graphics[offset]&255)>>(sx%2*4))&15;
            if(index==0)continue;
            int color=half(state.palette,(part.palette*16+index)*2);
            int r=(color&31)*255/31,g=((color>>5)&31)*255/31,b=((color>>10)&31)*255/31;
            image.setPixel(part.x-left+x,part.y-top+y,0xff000000|(r<<16)|(g<<8)|b);
        }
    }
    private static int half(byte[] bytes,int at){return (bytes[at]&255)|((bytes[at+1]&255)<<8);}
    private static long word(byte[] bytes,int at){return half(bytes,at)|((long)half(bytes,at+2)<<16);}
    private static boolean valid(byte[] bytes,int length){return bytes!=null && bytes.length==length;}
    private static final class Reader {
        final Constructor<?> pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        final Map<Long,byte[]> rom=new LinkedHashMap<Long,byte[]>(64,.75f,true){
            @Override protected boolean removeEldestEntry(Map.Entry<Long,byte[]> entry){return size()>128;}
        };
        Snapshot latest;
        final Map<Long,byte[]> ram=new HashMap<>();final Set<Long> ramPages=new LinkedHashSet<>();
        int mapId,projectedX,projectedY;byte[] camera,npcs,effects,attacks,actors;Drawing hero;
        final Map<String,Bitmap> images=new LinkedHashMap<String,Bitmap>(64,.75f,true){
            @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>192;}
        };
        byte[] cubePositions;
        Bitmap cubeImage;
        Bitmap bn5CubeImage;
        Reader()throws Exception{}
        @SuppressWarnings("unchecked") Map<Long,byte[]> batch(Object client,long[] addresses,int[] lengths)throws Exception {
            List<Object> requests=new ArrayList<>();for(int i=0;i<addresses.length;i++)requests.add(pair.newInstance(addresses[i],lengths[i]));
            return (Map<Long,byte[]>)client.getClass().getMethod("readBatch",List.class,long.class).invoke(client,requests,180L);
        }
        byte[] bytes(Object client,long pointer,int length)throws Exception {
            if(pointer>=0x02000000L && pointer+length<=0x02040000L) {
                byte[] result=new byte[length];
                for(int i=0;i<length;) {
                    long page=(pointer+i)&~4095L;ramPages.add(page);byte[] data=ram.get(page);
                    if(data==null){data=batch(client,new long[]{page},new int[]{4096}).get(page);if(!valid(data,4096))throw new IllegalStateException("Missing RAM sprite data");ram.put(page,data);}
                    int at=(int)(pointer+i-page),count=Math.min(length-i,4096-at);System.arraycopy(data,at,result,i,count);i+=count;
                }return result;
            }
            if(pointer<0x08000000L || pointer+length>0x08800000L)throw new IllegalArgumentException("Invalid sprite pointer");
            byte[] result=new byte[length];
            for(int i=0;i<length;) {
                long page=(pointer+i)&~4095L;byte[] data=rom.get(page);
                if(data==null){data=batch(client,new long[]{page},new int[]{4096}).get(page);if(!valid(data,4096))throw new IllegalStateException("Missing sprite page");rom.put(page,data);}
                int at=(int)(pointer+i-page),count=Math.min(length-i,4096-at);System.arraycopy(data,at,result,i,count);i+=count;
            }return result;
        }
        void entities(Object client,byte[] entities,int count,int stride,int first,List<Drawing> result)throws Exception {
            entities(client,entities,count,stride,first,result,false,false);
        }
        void entities(Object client,byte[] entities,int count,int stride,int first,List<Drawing> result,boolean bn3Blue)throws Exception {
            entities(client,entities,count,stride,first,result,bn3Blue,false);
        }
        void entities(Object client,byte[] entities,int count,int stride,int first,List<Drawing> result,boolean bn3Blue,boolean bn2)throws Exception {
            entities(client,entities,count,stride,first,result,bn3Blue,bn2,false);
        }
        void entities(Object client,byte[] entities,int count,int stride,int first,List<Drawing> result,boolean bn3Blue,boolean bn2,boolean bn4)throws Exception {
            entities(client,entities,count,stride,first,result,bn3Blue,bn2,bn4,first==0?36:40);
        }
        void entities(Object client,byte[] entities,int count,int stride,int first,List<Drawing> result,boolean bn3Blue,boolean bn2,boolean bn4,int positionOffset)throws Exception {
            entities(client,entities,count,stride,first,result,bn3Blue,bn2,bn4,positionOffset,false);
        }
        void entities(Object client,byte[] entities,int count,int stride,int first,List<Drawing> result,boolean bn3Blue,boolean bn2,boolean bn4,int positionOffset,boolean bn5)throws Exception {
            if(!valid(entities,count*stride))return;
            int cx=(int)word(camera,56),cy=(int)word(camera,60),cz=(int)word(camera,64);
            for(int slot=0;slot<count;slot++) {
                int at=slot*stride,flags=entities[at]&255,spriteAt=(entities[at+2]&0xf0);
                if((flags&11)!=3 || spriteAt<64 || spriteAt+48>stride)continue;
                int routine=entities[at+1]&255;
                // The Power Plant hides empty battery slots without freeing their objects.
                if(first==48 && routine==64 && (flags&2)==0)continue;
                byte[] sprite=Arrays.copyOfRange(entities,at+spriteAt,at+spriteAt+48);
                long start=word(sprite,24),frame=word(sprite,28),sub=word(sprite,32);
                if(start==0 || frame==0 || sub==0)continue;
                int position=at+positionOffset;
                int ex=(int)word(entities,position),ey=(int)word(entities,position+4),ez=(int)word(entities,position+8);
                int shift=15;
                int dx=(ex>>shift)-(cx>>shift),dy=(ey>>shift)-(cy>>shift);
                int sx=((dx+dy)>>1)+120,sy=((dy-dx)>>2)-(ez>>16)+(cz>>16)+82;
                int x=(short)half(camera,4)+sx-120,y=(short)half(camera,6)+sy-80;
                try {
                    byte[] program=bytes(client,frame,20);
                    long lists=start+word(program,12);
                    int subIndex=bytes(client,sub,1)[0]&255;
                    long entries=lists+word(bytes(client,lists+subIndex*4,4),0);
                    byte[] objects=bytes(client,entries,165);
                    boolean offscreen=sx<0 || sx>=240 || sy<0 || sy>=160;
                    int mask=bn2 || bn3Blue?-1:offscreen?-1:(int)word(sprite,40);
                    if(!bn2 && !bn3Blue) {
                        mask&=~(int)word(sprite,44);
                        if((sprite[4]&12)==0)mask&=0x7fffffff;
                    }
                    if(mask==0)continue;
                    boolean fx=(sprite[19]&16)!=0,fy=(sprite[19]&32)!=0;
                    List<Part> parts=new ArrayList<>();int left=128,top=128,right=-128,bottom=-128;
                    for(int n=0;n<32 && (objects[n*5]&255)!=255;n++) {
                        if((mask&(0x80000000>>>n))==0 || (!bn2 && !bn3Blue && n==0 && (sprite[4]&12)==0))continue;
                        int o=n*5,shape=objects[o+4]&3,size=objects[o+3]&3;if(shape>=3)continue;
                        int w=WIDTH[shape][size],h=HEIGHT[shape][size],px=objects[o+1],py=objects[o+2];
                        if(fx)px=-px-w;if(fy)py=-py-h;
                        parts.add(new Part(n,px,py,w,h,objects[o]&255,0,((objects[o+3]&64)!=0)^fx,((objects[o+3]&128)!=0)^fy));
                        left=Math.min(left,px);top=Math.min(top,py);right=Math.max(right,px+w);bottom=Math.max(bottom,py+h);
                    }
                    if(parts.isEmpty() || right-left>256 || bottom-top>256)continue;
                    long tiles=start+word(program,0);int length=(int)word(bytes(client,tiles,4),0);
                    if(length<=0 || length>0x8000)continue;
                    int id=first==0?half(entities,at+60):-1;
                    int paletteIndex=bn5 && start<0x08000000L?(sprite[5]&255)+(sprite[6]&255):((bn3Blue && id==1) || bn2?(sprite[4]&3):(sprite[5]&255)+(sprite[6]&255));
                    byte[] palette=new byte[512];System.arraycopy(bytes(client,start+word(program,4)+4+paletteIndex*32,32),0,palette,0,32);
                    byte[] graphics=bytes(client,tiles+4,length);
                    String key=frame+":"+sub+":"+paletteIndex+":"+fx+":"+fy+":"+mask+":"+Arrays.hashCode(graphics)+":"+Arrays.hashCode(palette);
                    Bitmap image=images.get(key);
                    if(image==null) {
                        image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
                        Snapshot decoded=new Snapshot(0,0,0,graphics,palette,parts,Collections.emptySet());
                        // Native entries are emitted in this order, with later entries drawn in front.
                        for(Part part:parts)draw(image,part,decoded,left,top);
                        images.put(key,image);
                    }
                    boolean item=bn5?id==2 || id==8:bn4?id==8:bn3Blue?id==1:bn2?id==24:id==224 || id==227 || id==232 || (first==16 && routine==56) || (first==48 && routine==64);
                    result.add(new Drawing(first+slot,x,y,left,top,image,false,item));
                }catch(IllegalArgumentException|IllegalStateException transition){ }
            }
        }
        void roomObjectsBn5(Object client,byte[] objects,Context context,List<Drawing> result)throws Exception {
            if(bn5CubeImage==null) {
                try(java.io.InputStream stream=context.getAssets().open("games/mega_man_battle_network_5_team_colonel/security_cube.png")) {
                    bn5CubeImage=BitmapFactory.decodeStream(stream);
                }
            }
            byte[] records=new byte[56*216];
            boolean[] cubes=new boolean[56];
            for(int slot=0;slot<56;slot++) {
                int at=slot*120;
                int type=objects[at+4]&255;
                if((objects[at]&3)!=3)continue;
                long start=word(objects,at+88),frame=word(objects,at+92),sub=word(objects,at+96);
                if(!bn5SpritePointer(start) || !bn5SpritePointer(frame) || !bn5SpritePointer(sub))continue;
                cubes[slot]=type==10 || type==12;
                int target=slot*216;
                records[target]=3;
                records[target+2]=(byte)0xa0;
                System.arraycopy(objects,at+12,records,target+36,12);
                records[target+60]=(byte)type;
                System.arraycopy(objects,at+64,records,target+160,48);
            }
            List<Drawing> nativeObjects=new ArrayList<>();
            entities(client,records,56,216,0,nativeObjects,false,true,true,36,true);
            Set<Integer> rendered=new HashSet<>();
            for(Drawing object:nativeObjects){result.add(object);rendered.add(object.id);}
            if(bn5CubeImage==null)return;
            for(int slot=0;slot<56;slot++) {
                if(!cubes[slot] || rendered.contains(slot))continue;
                int at=slot*120;
                int x=(int)word(objects,at+12)>>15,y=(int)word(objects,at+16)>>15,z=(int)word(objects,at+20)>>16;
                int px=(x+y)>>1,py=((y-x)>>2)-z+2;
                result.add(new Drawing(100+slot,px,py,-31,-37,bn5CubeImage,false,false));
            }
        }
        void roomObjectsBn6(Object client,byte[] objects,List<Drawing> result)throws Exception {
            byte[] records=new byte[56*216];
            for(int slot=0;slot<56;slot++) {
                int at=slot*120;
                if((objects[at]&3)!=3)continue;
                long start=word(objects,at+88),frame=word(objects,at+92),sub=word(objects,at+96);
                if(!bn5SpritePointer(start) || !bn5SpritePointer(frame) || !bn5SpritePointer(sub))continue;
                int target=slot*216;
                records[target]=3;
                records[target+2]=(byte)0xa0;
                System.arraycopy(objects,at+12,records,target+36,12);
                records[target+60]=objects[at+4];
                System.arraycopy(objects,at+64,records,target+160,48);
            }
            entities(client,records,56,216,0,result,false,true,true,36,true);
        }
        private boolean bn5SpritePointer(long pointer) {
            return (pointer>=0x02000000L && pointer<0x02040000L)
                || (pointer>=0x08000000L && pointer<0x08800000L);
        }
        void screenEffects(byte[] effects,int count,int stride,Drawing hero,List<Drawing> result) {
            Snapshot state=latest;
            if(!valid(effects,count*stride) || state==null)return;
            for(int slot=0;slot<count;slot++) {
                int at=slot*stride,spriteAt=effects[at+2]&0xf0;
                if((effects[at]&11)!=3 || spriteAt<64 || spriteAt+48>stride)continue;
                byte[] sprite=Arrays.copyOfRange(effects,at+spriteAt,at+spriteAt+48);
                long start=word(sprite,24),frame=word(sprite,28),sub=word(sprite,32);
                if(start<0x08000000L || start>=0x08800000L || frame<0x08000000L || frame>=0x08800000L
                    || sub<0x08000000L || sub>=0x08800000L)continue;
                int sx=(short)half(sprite,12),sy=sprite[15]&255;
                if(sx<0 || sx>=240 || sy>=160)continue;
                int tileBase=half(sprite,8),bank=half(sprite,20)>>12;
                int seed=-1;
                for(int i=0;i<state.parts.size();i++) {
                    Part part=state.parts.get(i);
                    if(part.tile==tileBase && part.palette==bank && near(part,sx,sy)){seed=i;break;}
                }
                if(seed<0)continue;
                int first=seed,last=seed;
                while(first>0 && attached(state.parts.get(first-1),state.parts.get(first),bank,tileBase,sx,sy))first--;
                while(last+1<state.parts.size() && attached(state.parts.get(last+1),state.parts.get(last),bank,tileBase,sx,sy))last++;
                int left=240,top=160,right=0,bottom=0;
                for(int i=first;i<=last;i++) {
                    Part part=state.parts.get(i);
                    left=Math.min(left,part.x);top=Math.min(top,part.y);
                    right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);
                }
                if(right<=left || bottom<=top || right-left>128 || bottom-top>128)continue;
                Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
                for(int i=last;i>=first;i--)draw(image,state.parts.get(i),state,left,top);
                result.add(new Drawing(16+slot,hero.x+sx-state.x,hero.y+sy-state.y,left-sx,top-sy,image,false,false));
            }
        }
        void screenExtras(Object client,byte[] npcs,int npcCount,int npcStride,byte[] effects,int effectCount,int effectStride,
            Drawing hero,List<Drawing> result,Context context)throws Exception {
            Snapshot state=latest;
            if(state==null || !valid(effects,effectCount*effectStride))return;
            if(cubePositions==null) {
                byte[] positions=bytes(client,0x080baad0L,240);
                cubePositions=half(positions,0)==246 && half(positions,8)==(0xffff&-276)
                    && half(positions,16)==(0xffff&-102)?positions:new byte[0];
            }
            if(cubeImage==null) {
                try(java.io.InputStream stream=context.getAssets().open("games/mega_man_battle_network_2/security_cube.png")) {
                    cubeImage=BitmapFactory.decodeStream(stream);
                }
            }
            Set<Integer> claimed=new HashSet<>(state.owned);
            claimScreenParts(npcs,npcCount,npcStride,state,claimed);
            claimScreenParts(effects,effectCount,effectStride,state,claimed);
            List<Part> group=new ArrayList<>();
            List<Drawing> visible=new ArrayList<>();
            for(Part part:state.parts) {
                if(claimed.contains(part.index) || part.palette>=8)continue;
                if(!group.isEmpty() && (part.index!=group.get(group.size()-1).index+1
                    || part.palette!=group.get(0).palette || Math.abs(part.x-group.get(0).x)>80
                    || Math.abs(part.y-group.get(0).y)>80)) {
                    if(securityCube(group))addScreenGroup(state,group,hero,visible);
                    group.clear();
                }
                group.add(part);
            }
            if(securityCube(group))addScreenGroup(state,group,hero,visible);
            Set<Drawing> used=new HashSet<>();
            for(int slot=0;slot<effectCount;slot++) {
                int at=slot*effectStride;
                if(half(effects,at+0x53)!=9 || word(effects,at+0x6c)==0)continue;
                int x=(short)half(effects,at+6),y=(short)half(effects,at+10),z=(short)half(effects,at+14);
                boolean cube=false;
                for(int i=0;i+8<=cubePositions.length;i+=8) {
                    if((short)half(cubePositions,i)==x && (short)half(cubePositions,i+2)==y
                        && (short)half(cubePositions,i+4)==z){cube=true;break;}
                }
                if(!cube)continue;
                int px=x+y-24,py=(y-x)/2-z+13;
                Drawing best=null;int distance=32;
                for(Drawing candidate:visible) {
                    int delta=Math.abs(candidate.x-px)+Math.abs(candidate.y-py);
                    if(!used.contains(candidate) && delta<distance){best=candidate;distance=delta;}
                }
                if(best!=null){result.add(best);used.add(best);continue;}
                if(cubeImage==null)continue;
                int sx=px+state.x-hero.x,sy=py-45+state.y-hero.y;
                if(sx>=16 && sy>=16 && sx+cubeImage.getWidth()<=224
                    && sy+cubeImage.getHeight()<=144)continue;
                result.add(new Drawing(100+slot,px,py,0,-45,cubeImage,false,false));
            }
            for(Drawing candidate:visible)if(!used.contains(candidate))result.add(candidate);
        }
        private boolean securityCube(List<Part> parts) {
            if(parts.size()!=10)return false;
            int base=1024;
            for(Part part:parts)base=Math.min(base,part.tile);
            int[] counts=new int[23];
            for(Part part:parts) {
                int offset=part.tile-base;
                if(offset<0 || offset>=counts.length)return false;
                counts[offset]++;
            }
            return counts[0]==2 && counts[8]==2 && counts[12]==2
                && counts[20]==2 && counts[22]==2;
        }
        private long extraKey(Drawing drawing) {
            long x=Math.round(drawing.x/8f),y=Math.round(drawing.y/8f);
            return (x<<32)^(y&0xffffffffL);
        }
        private void claimScreenParts(byte[] records,int count,int stride,Snapshot state,Set<Integer> claimed) {
            if(!valid(records,count*stride))return;
            for(int slot=0;slot<count;slot++) {
                int at=slot*stride,spriteAt=records[at+2]&0xf0;
                if((records[at]&11)!=3 || spriteAt<64 || spriteAt+48>stride)continue;
                byte[] sprite=Arrays.copyOfRange(records,at+spriteAt,at+spriteAt+48);
                int sx=(short)half(sprite,12),sy=sprite[15]&255,bank=half(sprite,20)>>12;
                if(sx<0 || sx>=240 || sy>=160)continue;
                for(Part part:state.parts)if(part.palette==bank && near(part,sx,sy))claimed.add(part.index);
            }
        }
        private void addScreenGroup(Snapshot state,List<Part> group,Drawing hero,List<Drawing> result) {
            if(group.isEmpty())return;
            int left=240,top=160,right=0,bottom=0;
            for(Part part:group) {
                left=Math.min(left,part.x);top=Math.min(top,part.y);
                right=Math.max(right,part.x+part.width);bottom=Math.max(bottom,part.y+part.height);
            }
            if(right<=left || bottom<=top || right-left>128 || bottom-top>128)return;
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);
            for(int i=group.size()-1;i>=0;i--)draw(image,group.get(i),state,left,top);
            result.add(new Drawing(100+group.get(0).index,hero.x+left-state.x,hero.y+bottom-state.y,
                0,top-bottom,image,false,false));
        }
        private boolean near(Part part,int x,int y) {
            return part.x>=x-64 && part.x<x+64 && part.y>=y-80 && part.y<y+32;
        }
        private boolean attached(Part part,Part neighbor,int bank,int base,int x,int y) {
            return part.index+1==neighbor.index || neighbor.index+1==part.index
                ?part.palette==bank && part.tile>=base && part.tile<base+128 && near(part,x,y):false;
        }
        void capture(Object client)throws Exception {capture(client,0x02006470L);}
        void capture(Object client,long spriteAddress)throws Exception {
            latest=null;
            Map<Long,byte[]> values=batch(client,new long[]{spriteAddress,0x07000000L,0x05000200L},new int[]{48,1024,512});
            byte[] sprite=values.get(spriteAddress),oam=values.get(0x07000000L),palette=values.get(0x05000200L);
            if(!valid(sprite,48) || !valid(oam,1024) || !valid(palette,512))return;
            int x=(short)half(sprite,12),y=sprite[15]&255;
            if(x<0 || x>=240 || y>=160)return;
            long start=word(sprite,24),frame=word(sprite,28),sub=word(sprite,32);
            long lists=start+word(bytes(client,frame+12,4),0);
            int subIndex=bytes(client,sub,1)[0]&255;
            long entries=lists+word(bytes(client,lists+subIndex*4,4),0);
            byte[] objects=bytes(client,entries,165);
            int bits=(int)(word(sprite,40)&~word(sprite,44)),tileBase=half(sprite,8),attributes=half(sprite,20);
            boolean flipX=(sprite[19]&16)!=0,flipY=(sprite[19]&32)!=0;
            List<Part> parts=new ArrayList<>();
            for(int i=0;i<128;i++) {
                int a=half(oam,i*8),b=half(oam,i*8+2),c=half(oam,i*8+4),shape=a>>14,size=b>>14;
                if(shape>=3 || (a&0x300)!=0 || (a&0x2000)!=0 || (c&1023)==0)continue;
                int px=b&511,py=a&255;if(px>=256)px-=512;if(py>=160)py-=256;
                int w=WIDTH[shape][size],h=HEIGHT[shape][size];if(px+w<=0 || px>=240 || py+h<=0 || py>=160)continue;
                parts.add(new Part(i,px,py,w,h,c&1023,c>>12,(b&0x1000)!=0,(b&0x2000)!=0));
            }
            Set<Integer> owned=new HashSet<>();
            int expected=0;
            for(int i=0;i<32 && (objects[i*5]&255)!=255;i++) {
                int at=i*5,number=objects[at]&255;
                if((bits&(0x80000000>>>i))==0)continue;
                int shape=objects[at+4]&3,size=objects[at+3]&3;if(shape>=3)continue;
                int w=WIDTH[shape][size],h=HEIGHT[shape][size];
                int dx=objects[at+1],dy=objects[at+2];if(flipX)dx=-dx-w;if(flipY)dy=-dy-h;
                if(x+dx+w<=0 || x+dx>=240 || y+dy+h<=0 || y+dy>=160)continue;
                expected++;
                int tile=(tileBase+number)|(attributes&1023),bank=attributes>>12;
                boolean fx=((objects[at+3]&64)!=0)^flipX,fy=((objects[at+3]&128)!=0)^flipY;
                for(Part part:parts)if(part.tile==tile && part.palette==bank && part.width==w && part.height==h
                    && part.x==x+dx && part.y==y+dy && part.flipX==fx && part.flipY==fy)owned.add(part.index);
            }
            if(owned.isEmpty() || owned.size()!=expected)return;
            int first=0x8000,end=0;for(Part part:parts){first=Math.min(first,part.tile*32);end=Math.max(end,part.tile*32+part.width*part.height/2);}
            if(end>0x8000 || end<=first)return;
            int count=(end-first+0x3fff)/0x4000;long[] addresses=new long[count];int[] lengths=new int[count];
            for(int n=0;n<count;n++){addresses[n]=0x06010000L+first+n*0x4000;lengths[n]=Math.min(0x4000,end-first-n*0x4000);}
            Map<Long,byte[]> chunks=batch(client,addresses,lengths);byte[] graphics=new byte[end-first];
            for(int n=0;n<count;n++){byte[] chunk=chunks.get(addresses[n]);if(!valid(chunk,lengths[n]))return;System.arraycopy(chunk,0,graphics,n*0x4000,chunk.length);}
            latest=new Snapshot(x,y,first,graphics,palette,parts,owned);
        }
    }
    public static final class Scene {
        public final int mapId,x,y,originX,originY;public final List<Drawing> drawings;
        Scene(int mapId,int x,int y,List<Drawing> drawings){this(mapId,x,y,drawings,0,0);}
        Scene(int mapId,int x,int y,List<Drawing> drawings,int originX,int originY){this.mapId=mapId;this.x=x;this.y=y;this.originX=originX;this.originY=originY;this.drawings=Collections.unmodifiableList(drawings);}
    }
    public static final class Drawing {
        public final int id,x,y,left,top;public final Bitmap image;public final boolean player,item;
        Drawing(int id,int x,int y,int left,int top,Bitmap image,boolean player,boolean item){this.id=id;this.x=x;this.y=y;this.left=left;this.top=top;this.image=image;this.player=player;this.item=item;}
    }
    private static final class Snapshot {
        final int x,y,graphicsStart;final byte[] graphics,palette;final List<Part> parts;final Set<Integer> owned;
        Snapshot(int x,int y,int start,byte[] graphics,byte[] palette,List<Part> parts,Set<Integer> owned){this.x=x;this.y=y;graphicsStart=start;this.graphics=graphics;this.palette=palette;this.parts=parts;this.owned=owned;}
    }
    private static final class Part {
        final int index,x,y,width,height,tile,palette;final boolean flipX,flipY;
        Part(int index,int x,int y,int width,int height,int tile,int palette,boolean flipX,boolean flipY){this.index=index;this.x=x;this.y=y;this.width=width;this.height=height;this.tile=tile;this.palette=palette;this.flipX=flipX;this.flipY=flipY;}
    }
}
