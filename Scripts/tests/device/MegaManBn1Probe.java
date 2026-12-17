import android.content.*;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1Sprites;
import com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1TrackingView;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

public class MegaManBn1Probe {
    public static class Replay {
        final Map<Long,byte[]> regions=new LinkedHashMap<>();
        Replay(String root,int frame)throws Exception {
            long[] bases={0x02000000L,0x03000000L,0x05000000L,0x06000000L,0x07000000L};
            String[] names={"ram","iram","pal","vram","oam"};
            for(int i=0;i<bases.length;i++)regions.put(bases[i],Files.readAllBytes(Paths.get(root+"/"+frame+"-"+names[i]+".bin")));
            regions.put(0x08000000L,Files.readAllBytes(Paths.get("/data/local/tmp/megaman-rom.gba")));
        }
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
            Map<Long,byte[]> result=new HashMap<>();
            for(Object request:requests){long address=((Number)request.getClass().getMethod("getFirst").invoke(request)).longValue();
                int length=((Number)request.getClass().getMethod("getSecond").invoke(request)).intValue();
                for(Map.Entry<Long,byte[]> region:regions.entrySet())if(address>=region.getKey() && address+length<=region.getKey()+region.getValue().length){
                    int at=(int)(address-region.getKey());result.put(address,Arrays.copyOfRange(region.getValue(),at,at+length));break;}}
            return result;
        }
    }
    static void check(boolean yes,String message){if(!yes)throw new AssertionError(message);}
    public static class LimitedReplay extends Replay {
        LimitedReplay(String root,int frame)throws Exception{super(root,frame);}
        @Override public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
            List<Object> allowed=new ArrayList<>();
            for(Object request:requests)if(((Number)request.getClass().getMethod("getSecond").invoke(request)).intValue()<=0x4000)allowed.add(request);
            return super.readBatch(allowed,timeout);
        }
    }
    static int half(byte[] bytes,int at){return (bytes[at]&255)|((bytes[at+1]&255)<<8);}
    static int word(byte[] bytes,int at){return half(bytes,at)|(half(bytes,at+2)<<16);}
    static void putWord(byte[] bytes,int at,int value){for(int n=0;n<4;n++)bytes[at+n]=(byte)(value>>>(n*8));}
    static int nativeEntity(Replay replay,int at,int spriteOffset,int spriteId,int routine,int palette)throws Exception {
        return nativeEntity(replay,at,spriteOffset,spriteId,routine,palette,0);
    }
    static int nativeEntity(Replay replay,int at,int spriteOffset,int spriteId,int routine,int palette,int animation)throws Exception {
        byte[] rom=replay.regions.get(0x08000000L),ram=replay.regions.get(0x02000000L);
        int pointer=word(rom,0x12690+spriteId*4),source=pointer&0xffffff,start;
        if(pointer<0) {
            check((rom[source]&255)==16,"Invalid native compressed sprite");
            int length=(word(rom,source)>>>8),input=source+4,count=0;byte[] archive=new byte[length];
            while(count<length){int flags=rom[input++]&255;for(int bit=7;bit>=0 && count<length;bit--){
                if((flags&(1<<bit))==0)archive[count++]=rom[input++];
                else{int a=rom[input++]&255,b=rom[input++]&255,distance=((a&15)<<8)+b+1;
                    for(int n=0;n<(a>>>4)+3 && count<length;n++){archive[count]=archive[count-distance];count++;}}}}
            int archiveAt=spriteId==291?0x28000:spriteId==284?0x2a000:0x30000;
            check(length<=65536,"Native test archive exceeds reserved replay RAM");System.arraycopy(archive,0,ram,archiveAt,length);start=0x02000000+archiveAt+8;
        }else start=0x08000000+source+4;
        byte[] data=start<0x08000000?ram:rom;int base=start-(start<0x08000000?0x02000000:0x08000000);
        int frameCount=data[base-1]&255;check(animation<frameCount,"Native frame index exceeds archive");
        int frame=start+word(data,base+animation*4),frameAt=base+word(data,base+animation*4),subs=start+word(data,frameAt+8);
        int subAt=subs-(start<0x08000000?0x02000000:0x08000000),sub=subs+word(data,subAt);
        Arrays.fill(ram,at,at+(spriteOffset==144?192:176),(byte)0);ram[at]=3;ram[at+1]=(byte)routine;ram[at+2]=(byte)spriteOffset;
        if(spriteOffset==144){ram[at+60]=(byte)spriteId;ram[at+61]=(byte)(spriteId>>>8);}
        int sprite=at+spriteOffset;ram[sprite]=(byte)animation;ram[sprite+4]=9;ram[sprite+5]=(byte)palette;
        putWord(ram,sprite+24,start);putWord(ram,sprite+28,frame);putWord(ram,sprite+32,sub);putWord(ram,sprite+40,-1);
        // Place the original sprite beyond the game camera to exercise native archive decoding.
        int pos=at+(spriteOffset==144?36:40);putWord(ram,pos,512<<16);putWord(ram,pos+4,512<<16);
        return frameCount;
    }
    static void pickupChecks()throws Exception {
        Set<Integer> colors=new HashSet<>();
        for(int palette=0;palette<3;palette++) {
            Replay replay=new Replay("/data/local/tmp/megaman-start",0);nativeEntity(replay,0x13a0,144,227,0,palette);
            MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);MegaManBn1Sprites.Drawing item=null;
            for(MegaManBn1Sprites.Drawing d:scene.drawings)if(d.id==0)item=d;
            check(item!=null && item.item,"Mystery Data palette missing: "+palette);int hash=1,pixels=0;
            for(int y=0;y<item.image.getHeight();y++)for(int x=0;x<item.image.getWidth();x++){int color=item.image.getPixel(x,y);hash=31*hash+color;if(color>>>24!=0)pixels++;}
            check(pixels>20,"Original Mystery Data sprite is empty");colors.add(hash);
            replay.regions.get(0x02000000L)[0x13a0]=0;scene=MegaManBn1Sprites.readScene(replay);
            for(MegaManBn1Sprites.Drawing d:scene.drawings)check(d.id!=0,"Collected Mystery Data remains");
        }
        check(colors.size()==3,"Mystery Data colors did not follow native palettes");
        for(int kind=0;kind<2;kind++) {
            Replay replay=new Replay("/data/local/tmp/megaman-start",0);int at=kind==0?0x4cd0+31*176:0x8410,id=kind==0?47:48;
            nativeEntity(replay,at,128,kind==0?291:284,kind==0?56:64,0);
            MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);boolean found=false;
            for(MegaManBn1Sprites.Drawing d:scene.drawings)if(d.id==id){check(d.item,"World pickup lacks pulse classification");found=true;}
            check(found,"Original WWW pass/battery sprite not decoded, kind "+kind);
            replay.regions.get(0x02000000L)[at]=(byte)(kind==0?0:1);scene=MegaManBn1Sprites.readScene(replay);
            for(MegaManBn1Sprites.Drawing d:scene.drawings)check(d.id!=id,"Collected pass or empty battery slot remains");
        }
        System.out.println("PASS: original blue/green/purple Mystery Data palettes, WWW pass and Power Plant battery sprites, item classification and native removal states.");
    }
    static void npcArchiveChecks()throws Exception {
        int[] ids={3,4,5,6,7,8,9,10,11,12,14,15,19,21,22,23,24,25,26,27,28,29,30,35,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,62,64,78,79,80,84,85,86,87,88,92,93,94,102};
        for(int id:ids) {
            Replay replay=new Replay("/data/local/tmp/megaman-start",0);int frames=nativeEntity(replay,0x13a0,144,id,0,0);boolean found=false;
            for(int animation=0;animation<frames && !found;animation++) {
                nativeEntity(replay,0x13a0,144,id,0,0,animation);MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);
                for(MegaManBn1Sprites.Drawing d:scene.drawings)if(d.id==0) {
                    check(!d.item,"NPC incorrectly marked as pickup: "+id);int pixels=0;
                    for(int y=0;y<d.image.getHeight();y++)for(int x=0;x<d.image.getWidth();x++)if(d.image.getPixel(x,y)>>>24!=0)pixels++;
                    found=pixels>10;
                }
            }
            check(found,"Original NPC archive not decoded: "+id);
        }
        System.out.println("PASS: original visible animation frames for 53 named NPC sprite archives beyond the camera.");
    }
    static void fullSpriteAudit()throws Exception {
        org.json.JSONObject inventory=new org.json.JSONObject(new String(Files.readAllBytes(Paths.get("/data/local/tmp/megaman-inventory.json")),"UTF-8"));
        Set<Integer> npcs=new HashSet<>();org.json.JSONArray ids=inventory.getJSONArray("npc_sprites");for(int n=0;n<ids.length();n++)npcs.add(ids.getInt(n));
        org.json.JSONArray cases=new org.json.JSONArray(new String(Files.readAllBytes(Paths.get("/data/local/tmp/megaman-sprite-cases.json")),"UTF-8"));
        Replay replay=new Replay("/data/local/tmp/megaman-start",0);byte[] ram=replay.regions.get(0x02000000L),rom=replay.regions.get(0x08000000L);
        Method readerMethod=MegaManBn1Sprites.class.getDeclaredMethod("reader",Object.class);readerMethod.setAccessible(true);Object reader=readerMethod.invoke(null,replay);
        Method entities=reader.getClass().getDeclaredMethod("entities",Object.class,byte[].class,int.class,int.class,int.class,List.class);entities.setAccessible(true);
        int previous=-1,at=0,spriteOffset=0,first=0,stride=0,start=0;Set<Integer> covered=new HashSet<>();
        int[] pixels=new int[256*256];byte[] bytes=new byte[pixels.length*4];java.util.zip.CRC32 crc=new java.util.zip.CRC32();
        for(int n=0;n<cases.length();n++) {
            org.json.JSONArray c=cases.getJSONArray(n);int id=c.getInt(0);
            if(id!=previous) {
                first=npcs.contains(id)?0:id==13 || id==18?80:id==284?48:16;
                at=first==0?0x13a0:first==80?0x66b0:first==48?0x8410:0x4cd0;
                spriteOffset=first==0 || first==80?144:128;stride=spriteOffset+48;
                nativeEntity(replay,at,spriteOffset,id,first==80?8:first==48?64:id==291?56:1,0);
                start=word(ram,at+spriteOffset+24);previous=id;covered.add(id);
            }
            int sprite=at+spriteOffset,base=start-(start<0x08000000?0x02000000:0x08000000);byte[] data=start<0x08000000?ram:rom;
            int frame=start+word(data,base+c.getInt(1)*4)+20*c.getInt(2),frameAt=frame-(start<0x08000000?0x02000000:0x08000000);
            int subTable=start+word(data,frameAt+8),subAt=subTable-(start<0x08000000?0x02000000:0x08000000);
            int sub=subTable+word(data,subAt+c.getInt(3)*4)+3*c.getInt(4);
            ram[sprite]=(byte)c.getInt(1);ram[sprite+1]=(byte)c.getInt(3);ram[sprite+5]=(byte)c.getInt(5);ram[sprite+6]=0;
            ram[sprite+4]=(byte)c.getInt(6);ram[sprite+19]=(byte)(c.getInt(7)<<4);
            putWord(ram,sprite+28,frame);putWord(ram,sprite+32,sub);putWord(ram,sprite+44,c.getInt(8));
            int pos=at+(first==0?36:40);putWord(ram,pos,512<<16);putWord(ram,pos+4,512<<16);putWord(ram,pos+8,0);
            check(MegaManBn1Sprites.readState(replay)!=null,"Full audit lost native world state");
            List<MegaManBn1Sprites.Drawing> drawings=new ArrayList<>();entities.invoke(reader,replay,Arrays.copyOfRange(ram,at,at+stride),1,stride,first,drawings);
            String label="sprite "+id+", animation "+c.getInt(1)+", frame "+c.getInt(2)+", mini "+c.getInt(4)+", palette "+c.getInt(5)+", shadow "+c.getInt(6)+", flip "+c.getInt(7);
            if(c.getInt(11)==0){check(drawings.isEmpty(),"Blank native frame rendered: "+label);continue;}
            check(drawings.size()==1,"Native frame absent: "+label);MegaManBn1Sprites.Drawing drawing=drawings.get(0);
            check(drawing.left==c.getInt(9) && drawing.top==c.getInt(10) && drawing.image.getWidth()==c.getInt(11) && drawing.image.getHeight()==c.getInt(12),"Native frame geometry differs: "+label);
            int width=drawing.image.getWidth(),height=drawing.image.getHeight(),count=width*height;drawing.image.getPixels(pixels,0,width,0,0,width,height);
            for(int p=0;p<count;p++){int color=pixels[p];bytes[p*4]=(byte)(color>>>24);bytes[p*4+1]=(byte)(color>>>16);bytes[p*4+2]=(byte)(color>>>8);bytes[p*4+3]=(byte)color;}
            crc.reset();crc.update(bytes,0,count*4);check(crc.getValue()==c.getLong(13),"Original native pixels differ: "+label);
            check(drawing.item==(first==0 && (id==224 || id==227 || id==232) || first==48 || id==291),"Pickup classification differs: "+label);
            if(n%2000==0)System.out.println("AUDIT: "+n+"/"+cases.length()+" original frame cases");
        }
        System.out.println("PASS: every original animation step/palette in "+covered.size()+" audited world sprite archives; "+cases.length()+" pixel comparisons including flips and shadow states.");
    }
    static void storyStateAudit()throws Exception {
        org.json.JSONArray states=new org.json.JSONArray(new String(Files.readAllBytes(Paths.get("/data/local/tmp/megaman-story-states.json")),"UTF-8"));
        Replay replay=new Replay("/data/local/tmp/megaman-start",0);byte[] ram=replay.regions.get(0x02000000L);Set<Integer> programs=new HashSet<>();int pickups=0,hidden=0;
        Method readerMethod=MegaManBn1Sprites.class.getDeclaredMethod("reader",Object.class);readerMethod.setAccessible(true);Object reader=readerMethod.invoke(null,replay);
        Method entities=reader.getClass().getDeclaredMethod("entities",Object.class,byte[].class,int.class,int.class,int.class,List.class);entities.setAccessible(true);
        java.util.zip.CRC32 crc=new java.util.zip.CRC32();
        for(int n=0;n<states.length();n++) {
            org.json.JSONArray c=states.getJSONArray(n);programs.add(c.getInt(0));int id=c.getInt(2),at=0x13a0,sprite=at+144;
            nativeEntity(replay,at,144,id<0?3:id,0,c.getInt(4),c.getInt(3));
            ram[at]=(byte)c.getInt(5);ram[sprite+4]=(byte)c.getInt(6);ram[sprite+6]=(byte)c.getInt(11);putWord(ram,sprite+44,c.getInt(7));
            for(int axis=0;axis<3;axis++)putWord(ram,at+36+axis*4,c.getInt(8+axis)<<16);
            check(MegaManBn1Sprites.readState(replay)!=null,"Story audit lost native world state");List<MegaManBn1Sprites.Drawing> drawings=new ArrayList<>();
            entities.invoke(reader,replay,Arrays.copyOfRange(ram,at,at+192),1,192,0,drawings);
            String label="NPC program "+Integer.toHexString(c.getInt(0))+", command "+Integer.toHexString(c.getInt(1));
            if(c.getInt(14)==0){check(drawings.isEmpty(),"Hidden/destroyed NPC retained sprite/pulse: "+label);hidden++;continue;}
            check(drawings.size()==1,"Story NPC/pickup missing: "+label);MegaManBn1Sprites.Drawing d=drawings.get(0);
            check(d.left==c.getInt(12) && d.top==c.getInt(13) && d.image.getWidth()==c.getInt(14) && d.image.getHeight()==c.getInt(15),"Story NPC geometry differs: "+label);
            int[] pixels=new int[d.image.getWidth()*d.image.getHeight()];d.image.getPixels(pixels,0,d.image.getWidth(),0,0,d.image.getWidth(),d.image.getHeight());
            byte[] bytes=new byte[pixels.length*4];for(int p=0;p<pixels.length;p++){for(int b=0;b<4;b++)bytes[p*4+b]=(byte)(pixels[p]>>>(24-8*b));}
            crc.reset();crc.update(bytes);check(crc.getValue()==c.getLong(16),"Story NPC original pixels differ: "+label);
            check(d.item==(id==224 || id==227 || id==232),"Story pickup pulse classification differs: "+label);if(d.item)pickups++;
            // Check authored positions, including elevated pickups and negative coordinates.
            int cx=word(ram,0x4950+56),cy=word(ram,0x4950+60),cz=word(ram,0x4950+64);
            int dx=c.getInt(8)*2-(cx>>15),dy=c.getInt(9)*2-(cy>>15);
            int expectedX=(short)half(ram,0x4950+4)+Math.floorDiv(dx+dy,2);
            int expectedY=(short)half(ram,0x4950+6)+Math.floorDiv(dy-dx,4)-c.getInt(10)+(cz>>16)+2;
            check(d.x==expectedX && d.y==expectedY,"Story NPC position differs: "+label);
        }
        System.out.println("PASS: "+states.length()+" native visual states across "+programs.size()+" NPC programs, including "+pickups+" visible pickup states and "+hidden+" hidden/destroyed states.");
    }
    static void allSlotAudit()throws Exception {
        Replay replay=new Replay("/data/local/tmp/megaman-start",0);byte[] ram=replay.regions.get(0x02000000L);
        int[][] pools={{0x13a0,16,192,144,227,0,0},{0x4cd0,32,176,128,291,56,16},{0x8410,32,176,128,284,64,48},{0x66b0,8,192,144,13,8,80}};
        for(int[] pool:pools)for(int slot=0;slot<pool[1];slot++) {
            int at=pool[0]+slot*pool[2];nativeEntity(replay,at,pool[3],pool[4],pool[5],0);
            int pos=at+(pool[6]==0?36:40);putWord(ram,pos,((slot%8)*40-120)<<16);putWord(ram,pos+4,((slot/8)*40-120)<<16);putWord(ram,pos+8,0);
        }
        MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);check(scene!=null && scene.drawings.size()==89,"Full native pools lost actors");
        Set<Integer> ids=new HashSet<>();int items=0;for(MegaManBn1Sprites.Drawing d:scene.drawings){ids.add(d.id);if(d.item)items++;}
        check(items==80,"Full pools lost item classifications: "+items);for(int id=0;id<88;id++)check(ids.contains(id),"Native slot absent: "+id);
        for(int[] pool:pools)for(int slot=0;slot<pool[1];slot++)for(int flags:new int[]{0,1,11}) {
            int at=pool[0]+slot*pool[2];ram[at]=(byte)flags;scene=MegaManBn1Sprites.readScene(replay);
            check(scene!=null && scene.drawings.size()==88,"Hidden native slot did not clear");
            for(MegaManBn1Sprites.Drawing d:scene.drawings)check(d.id!=pool[6]+slot,"Removed/hidden sprite or pulse remains");ram[at]=3;
        }
        System.out.println("PASS: every NPC/effect/attack/car slot, 80 concurrent item classifications and 264 native hidden/removal transitions.");
    }
    static Object get(Object o,String name)throws Exception{Field f=o.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(o);}
    static void set(Object o,String name,Object value)throws Exception{Field f=o.getClass().getDeclaredField(name);f.setAccessible(true);f.set(o,value);}
    static Object update(MegaManBn1Sprites.Scene scene,Bitmap map)throws Exception {
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1TrackingView$Update");
        Constructor<?> ctor=type.getDeclaredConstructor(MegaManBn1Sprites.Scene.class,Bitmap.class,String.class);ctor.setAccessible(true);return ctor.newInstance(scene,map,"Internet 1");
    }
    static void apply(View view,Object update)throws Exception{Method method=view.getClass().getDeclaredMethod("apply",update.getClass());method.setAccessible(true);method.invoke(view,update);}
    static MegaManBn1Sprites.Scene move(MegaManBn1Sprites.Scene original,int map,int x,int y)throws Exception{
        Constructor<?> ctor=MegaManBn1Sprites.Scene.class.getDeclaredConstructor(int.class,int.class,int.class,List.class);ctor.setAccessible(true);
        return (MegaManBn1Sprites.Scene)ctor.newInstance(map,x,y,original.drawings);
    }
    static float scale(View view)throws Exception{Method method=view.getClass().getDeclaredMethod("scale");method.setAccessible(true);return (Float)method.invoke(view);}
    static void centered(View view,MegaManBn1Sprites.Scene scene,Bitmap map)throws Exception {
        float s=scale(view),x=(Float)get(view,"panX")+(map.getWidth()/2f+scene.x)*s,y=(Float)get(view,"panY")+(map.getHeight()/2f+scene.y)*s;
        check(Math.abs(x-view.getWidth()/2f)<.01 && Math.abs(y-view.getHeight()/2f)<.01,"Player is not centered while following");
    }
    static Context context()throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
        Context context=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
        Field opPackage=context.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(context,"com.android.shell");return context;
    }
    static Bitmap expected(Replay replay,int x,int y,int width,int height) {
        return expected(replay,x,y,width,height,0);
    }
    static Bitmap expected(Replay replay,int x,int y,int width,int height,int bank) {
        Bitmap image=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);
        byte[] oam=replay.regions.get(0x07000000L),pal=replay.regions.get(0x05000000L),vram=replay.regions.get(0x06000000L);
        int[][] widths={{8,16,32,64},{16,32,32,64},{8,8,16,32}},heights={{8,16,32,64},{8,8,16,32},{16,32,32,64}};
        for(int i=127;i>=0;i--){int a=half(oam,i*8),b=half(oam,i*8+2),c=half(oam,i*8+4),shape=a>>14,size=b>>14;
            if(shape>=3 || (a&0x300)!=0 || (c&1023)==0 || c>>12!=bank)continue;
            int px=b&511,py=a&255;if(px>=256)px-=512;if(py>=160)py-=256;
            int w=widths[shape][size],h=heights[shape][size];
            for(int dy=0;dy<h;dy++)for(int dx=0;dx<w;dx++){
                int sx=(b&0x1000)!=0?w-1-dx:dx,sy=(b&0x2000)!=0?h-1-dy:dy;
                int at=0x10000+((c&1023)+(sy/8)*(w/8)+sx/8)*32+sy%8*4+sx%8/2;
                int index=((vram[at]&255)>>(sx%2*4))&15;if(index==0)continue;
                int color=half(pal,512+bank*32+index*2),tx=px-x+dx,ty=py-y+dy;
                if(tx>=0 && tx<width && ty>=0 && ty<height)image.setPixel(tx,ty,0xff000000|((color&31)*255/31<<16)|(((color>>5)&31)*255/31<<8)|((color>>10)&31)*255/31);
            }}return image;
    }
    public static void main(String[] args)throws Exception {
        Context context=context();
        if(args.length>0 && args[0].equals("--reported")) {
            for(String root:new String[]{"megaman-lan","megaman-pet-collected"})for(int n=0;n<3;n++) {
                Replay replay=new LimitedReplay("/data/local/tmp/"+root,n);
                MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);
                check(scene!=null,"Collected PET/HUD scene rejected with native read limit: "+root+" "+n);
                for(MegaManBn1Sprites.Drawing d:scene.drawings)check(!d.item,"Collected PET retains sprite/pulse");
                Object frame=MegaManBn1Sprites.readPlayer(replay);check(frame!=null,"Lan body missing after PET pickup");
                Bitmap image=(Bitmap)get(frame,"bitmap");int ax=(Integer)get(frame,"anchorX"),ay=(Integer)get(frame,"anchorY");
                byte[] ram=replay.regions.get(0x02000000L);
                Bitmap nativeImage=expected(replay,(short)half(ram,0x6470+12)-ax,(ram[0x6470+15]&255)-ay,image.getWidth(),image.getHeight());
                check(image.sameAs(nativeImage),"Post-PET player pixels differ from native GPU");
                if(root.equals("megaman-pet-collected") && n==0) {
                    Bitmap map;try(java.io.InputStream in=context.getAssets().open("games/mega_man_battle_network/maps/map_0301.png")){map=BitmapFactory.decodeStream(in);}
                    for(int width:new int[]{1240,1920}) {
                        View view=new MegaManBn1TrackingView(context);view.layout(0,0,width,1080);apply(view,update(scene,map));
                        Bitmap render=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(render));
                        try(java.io.OutputStream out=Files.newOutputStream(Paths.get("/data/local/tmp/megaman-lan-render-"+width+".png"))){render.compress(Bitmap.CompressFormat.PNG,100,out);}
                    }
                }
            }
            System.out.println("PASS: six post-PET snapshots preserve complete native player pixels and clear the collected indicator with the client's 16 KB read limit.");
            System.exit(0);
        }
        if(args.length>0 && args[0].equals("--full")){fullSpriteAudit();storyStateAudit();allSlotAudit();System.exit(0);}
        if(args.length>0 && args[0].equals("--live")) {
            Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
            long[] elapsed=new long[30];int valid=0;
            for(int i=0;i<30;i++){long start=System.nanoTime();MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(client);
                if(scene!=null && !scene.drawings.isEmpty())valid++;
                elapsed[i]=(System.nanoTime()-start)/1000000;}
            client.getClass().getMethod("close").invoke(client);Arrays.sort(elapsed);
            check(valid==30,"Live native player/state failed: "+valid+"/30");
            System.out.println("PASS: 30 live complete world scenes; median "+elapsed[15]+" ms, max "+elapsed[29]+" ms");System.exit(0);
        }
        if(args.length>0 && args[0].equals("--movement")) {
            Set<Integer> poses=new HashSet<>();int valid=0;
            for(int n=0;n<80;n++) {
                Replay replay=new Replay("/data/local/tmp/megaman-movement",n);Object frame=MegaManBn1Sprites.readPlayer(replay);
                if(frame==null)continue;
                byte[] ram=replay.regions.get(0x02000000L);poses.add(ram[0x6470]&255);
                Bitmap image=(Bitmap)get(frame,"bitmap");int ax=(Integer)get(frame,"anchorX"),ay=(Integer)get(frame,"anchorY");
                Bitmap nativeImage=expected(replay,(short)half(ram,0x6470+12)-ax,(ram[0x6470+15]&255)-ay,image.getWidth(),image.getHeight());
                check(image.sameAs(nativeImage),"Movement frame pixels differ: "+n);check(image.getHeight()>30,"Partial body accepted: "+n);valid++;
            }
            check(valid>10,"Insufficient coherent sprite captures");System.out.println("PASS: "+valid+" complete captured sprites; native poses "+poses);System.exit(0);
        }
        for(String root:new String[]{"/data/local/tmp/megaman-start","/data/local/tmp/megaman-native"})for(int n=0;n<3;n++) {
            Replay replay=new Replay(root,n);Object frame=MegaManBn1Sprites.readPlayer(replay);check(frame!=null,"Player rejected in "+root+" frame "+n);
            Bitmap image=(Bitmap)get(frame,"bitmap");int ax=(Integer)get(frame,"anchorX"),ay=(Integer)get(frame,"anchorY");
            byte[] ram=replay.regions.get(0x02000000L);int screenX=(short)half(ram,0x6470+12),screenY=ram[0x6470+15]&255;
            Bitmap original=expected(replay,screenX-ax,screenY-ay,image.getWidth(),image.getHeight());
            int colored=0;for(int y=0;y<image.getHeight();y++)for(int x=0;x<image.getWidth();x++) {
                check(image.getPixel(x,y)==original.getPixel(x,y),"Native MegaMan pixel differs at "+x+","+y);
                if(image.getPixel(x,y)>>>24!=0)colored++;
            }
            check(colored>150 && image.getHeight()>30,"Only shadow or partial player composed");
            List<Object> objects=MegaManBn1Sprites.readObjects(replay);
            if(root.endsWith("start"))check(objects.size()==4,"Interleaved NPC pieces missing or player duplicated: "+objects.size());
            else check(objects.isEmpty(),"Unused hardware objects or player pieces leaked");
            System.out.println(root+" frame "+n+": "+colored+" native pixels, "+objects.size()+" NPC pieces, anchor "+ax+","+ay);
            if(root.endsWith("start") && n==0) {
                View view=new MegaManBn1TrackingView(context);
                Bitmap map=BitmapFactory.decodeFile("/data/local/tmp/megaman-map0090.png");
                MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);check(scene!=null,"Native world scene rejected");
                int items=0,npcs=0;for(MegaManBn1Sprites.Drawing d:scene.drawings)if(d.id>=0 && d.id<16){npcs++;if(d.item)items++;}
                check(npcs==6 && items==3,"Offscreen NPC/items missing: "+npcs+" NPCs, "+items+" items");
                MegaManBn1Sprites.Drawing gate=null;for(MegaManBn1Sprites.Drawing d:scene.drawings)if(d.id==16)gate=d;
                check(gate!=null,"Original gate sprite missing");Bitmap savedGate=gate.image.copy(Bitmap.Config.ARGB_8888,false);
                int sprite=0x4cd0+128,start=word(ram,sprite+24)-0x02000000,frameAt=word(ram,sprite+28)-0x02000000;
                int paletteAt=start+word(ram,frameAt+4)+4+((ram[sprite+5]&255)+(ram[sprite+6]&255))*32;
                for(int i=2;i<32;i+=2)ram[paletteAt+i]^=1;
                MegaManBn1Sprites.Scene changedPalette=MegaManBn1Sprites.readScene(replay);
                for(MegaManBn1Sprites.Drawing d:changedPalette.drawings)if(d.id==16)check(!d.image.sameAs(savedGate),"Mutable RAM palette retained stale pixels");
                check(gate.image.sameAs(savedGate),"Published sprite bitmap changed during refresh");
                for(int i=2;i<32;i+=2)ram[paletteAt+i]^=1;
                ram[0x4cd0]=0;MegaManBn1Sprites.Scene withoutGate=MegaManBn1Sprites.readScene(replay);
                for(MegaManBn1Sprites.Drawing d:withoutGate.drawings)check(d.id!=16,"Removed gate retained its sprite");
                ram[0x4cd0]=3;
                for(MegaManBn1Sprites.Drawing d:scene.drawings)if(d.id==4) {
                    int at=0x13a0+4*192+144;
                    Bitmap nativeNpc=expected(replay,(short)half(ram,at+12)+d.left,(ram[at+15]&255)+d.top,d.image.getWidth(),d.image.getHeight(),1);
                    try(java.io.OutputStream out=Files.newOutputStream(Paths.get("/data/local/tmp/megaman-npc.png"))){d.image.compress(Bitmap.CompressFormat.PNG,100,out);}
                    try(java.io.OutputStream out=Files.newOutputStream(Paths.get("/data/local/tmp/megaman-npc-native.png"))){nativeNpc.compress(Bitmap.CompressFormat.PNG,100,out);}
                    check(d.image.sameAs(nativeNpc),"Complete NPC sprite differs from native GPU pixels");
                }
                byte[] entities=replay.regions.get(0x02000000L);entities[0x13a0]=0;
                MegaManBn1Sprites.Scene collected=MegaManBn1Sprites.readScene(replay);int after=0;
                for(MegaManBn1Sprites.Drawing d:collected.drawings)if(d.item)after++;
                check(after==2,"Collected Mystery Data retained its sprite or pulse");
                entities[0x13a0]=3;
                for(int width:new int[]{1240,1920}) {
                    view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));view.layout(0,0,width,1080);
                    set(view,"referenceWidth",0f);set(view,"overview",true);apply(view,update(scene,map));
                    Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(rendered));
                    try(java.io.OutputStream out=Files.newOutputStream(Paths.get("/data/local/tmp/megaman-render-"+width+".png"))){rendered.compress(Bitmap.CompressFormat.PNG,100,out);}
                    set(view,"zoom",3f);set(view,"overview",false);set(view,"following",true);apply(view,update(scene,map));centered(view,scene,map);
                    float before=scale(view);MegaManBn1Sprites.Scene moved=move(scene,144,scene.x+37,scene.y-11);apply(view,update(moved,map));centered(view,moved,map);
                    check(scale(view)==before,"Movement changed zoom ratio");
                    Bitmap smaller=Bitmap.createBitmap(496,352,Bitmap.Config.ARGB_8888);MegaManBn1Sprites.Scene changed=move(scene,0,20,16);apply(view,update(changed,smaller));
                    check(scale(view)==before,"Changing map dimensions changed sprite scale");centered(view,changed,smaller);
                    set(view,"following",false);set(view,"panX",75f);apply(view,update(changed,smaller));check((Float)get(view,"panX")==75f,"Stationary animation cancelled manual drag");
                    changed=move(scene,0,21,16);apply(view,update(changed,smaller));centered(view,changed,smaller);
                    apply(view,update(scene,map));rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(rendered));
                    try(java.io.OutputStream out=Files.newOutputStream(Paths.get("/data/local/tmp/megaman-follow-"+width+".png"))){rendered.compress(Bitmap.CompressFormat.PNG,100,out);}
                }
                System.out.println("PASS: six complete world NPC sprites, three item pulses/removal, movement following and fixed scale across map dimensions on both displays.");
            }
        }
        pickupChecks();
        npcArchiveChecks();
        org.json.JSONArray catalog;
        try(java.io.InputStream in=context.getAssets().open("games/mega_man_battle_network/maps/catalog.json");java.io.ByteArrayOutputStream out=new java.io.ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];for(int count;(count=in.read(buffer))!=-1;)out.write(buffer,0,count);
            catalog=new org.json.JSONObject(out.toString("UTF-8")).getJSONArray("maps");
        }
        check(catalog.length()==119,"Installed map catalog is incomplete: "+catalog.length());
        Bitmap missingMap=null;
        for(int n=0;n<catalog.length();n++) {
            org.json.JSONObject entry=catalog.getJSONObject(n);
            try(java.io.InputStream in=context.getAssets().open("games/mega_man_battle_network/maps/"+entry.getString("file"))) {
                BitmapFactory.Options bounds=new BitmapFactory.Options();bounds.inJustDecodeBounds=true;BitmapFactory.decodeStream(in,null,bounds);
                check(bounds.outWidth==entry.getInt("width") && bounds.outHeight==entry.getInt("height"),"Installed map missing or invalid: "+entry.getInt("id"));
            }
            if(entry.getInt("id")==0x288)try(java.io.InputStream in=context.getAssets().open("games/mega_man_battle_network/maps/"+entry.getString("file"))){missingMap=BitmapFactory.decodeStream(in);}
        }
        check(missingMap!=null,"Yai PC absent from installed package");
        Replay replay=new Replay("/data/local/tmp/megaman-missing",0);MegaManBn1Sprites.Scene scene=MegaManBn1Sprites.readScene(replay);
        check(scene!=null && scene.mapId==0x288,"Reported room failed native sprite tracking");
        for(int width:new int[]{1240,1920}) {
            View view=new MegaManBn1TrackingView(context);view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));view.layout(0,0,width,1080);
            apply(view,update(scene,missingMap));
            set(view,"zoom",3f);set(view,"overview",false);set(view,"following",true);apply(view,update(scene,missingMap));centered(view,scene,missingMap);
            Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(rendered));
            try(java.io.OutputStream out=Files.newOutputStream(Paths.get("/data/local/tmp/megaman-yai-"+width+".png"))){rendered.compress(Bitmap.CompressFormat.PNG,100,out);}
        }
        System.out.println("PASS: all 119 installed maps decode, including Yai PC with original world sprites and following at both Thor sizes.");
        System.out.println("PASS: all native player pixels, interleaved NPC ownership and both Thor render sizes.");System.exit(0);
    }
}
