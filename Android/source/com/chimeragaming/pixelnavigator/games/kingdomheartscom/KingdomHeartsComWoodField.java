package com.chimeragaming.pixelnavigator.games.kingdomheartscom;

import android.graphics.Bitmap;
import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import java.util.*;
import kotlin.Pair;

/** Original 100 Acre Wood background pages and its separate native Sora controller. */
public final class KingdomHeartsComWoodField {
    private static final long DESCRIPTOR=0x096fc6e0L;
    private static final int WIDTH=4096,HEIGHT=2304,BAND_BYTES=576;
    private static final long[] ROOTS={0x09ef4208L,0x09ef4688L,0x09ef4448L};
    private static final int[] BANDS={0x2080,0x3880};
    private static final long[] FRAMES={0x097b4578L,0x097b5418L};
    private static final Map<RetroArchMemoryClient,Data> DATA=new WeakHashMap<>();
    private static final Map<KingdomHeartsComLiveState,Integer> PHASES=new WeakHashMap<>();
    private KingdomHeartsComWoodField() {}
    private static int half(byte[] b,int i){return (b[i]&255)|((b[i+1]&255)<<8);}
    private static long word(byte[] b,int i){return (half(b,i)&65535L)|((long)half(b,i+2)<<16);}
    private static float fixed(byte[] b,int i){return (int)word(b,i)/256f;}
    public static boolean isKey(KingdomHeartsComRoomKey key){return key!=null&&key.getWorldId()==13&&key.getRoomDefinitionAddress()==DESCRIPTOR;}
    public static boolean selected(byte[] generated){return generated!=null&&generated.length>=8&&(generated[4]&255)==13&&((generated[6]&255)<252||(generated[6]&255)>254);}
    private static Data data(RetroArchMemoryClient client){synchronized(DATA){Data d=DATA.get(client);if(d==null){d=new Data();DATA.put(client,d);}return d;}}
    public static KingdomHeartsComLiveState readState(RetroArchMemoryClient client,byte[] generated){
        if(!selected(generated))return null;
        List<Pair<Long,Integer>> requests=Arrays.asList(new Pair<>(0x02034de8L,4),new Pair<>(0x0203c3f8L,88),new Pair<>(0x06002080L,BAND_BYTES),new Pair<>(0x06003880L,BAND_BYTES));
        Map<Long,byte[]> batch=client.readBatch(requests,180);if(batch==null)return null;
        byte[] pointer=batch.get(0x02034de8L),globals=batch.get(0x0203c3f8L),a=batch.get(0x06002080L),b=batch.get(0x06003880L);
        if(pointer==null||pointer.length<4||globals==null||globals.length<88||a==null||a.length!=BAND_BYTES||b==null||b.length!=BAND_BYTES)return null;
        long body=word(pointer,0);if(word(globals,24)!=body+176||word(globals,28)!=body+56)return null;
        byte[] actor=KingdomHeartsComFieldMemory.read(client,body,208,208);if(actor==null||word(actor,168)!=0x096fd2c4L||word(actor,188)!=body+176||word(actor,204)!=body+188||(half(actor,200)&1)==0)return null;
        float x=fixed(globals,40),y=fixed(globals,44),z=fixed(globals,48);int cx=(short)half(globals,20),cy=(short)half(globals,0);
        if(x<0||x>=WIDTH||y<0||y>=HEIGHT||Math.abs(z)>2048||cx< -256||cy< -256||cx>WIDTH||cy>HEIGHT)return null;
        Data d=data(client);int phase;
        synchronized(d){if(!d.loadFrames(client))return null;int first=d.match(a,0),second=d.match(b,1);if(first<0||second<0)return null;phase=first*4+second;d.phase=phase;}
        KingdomHeartsComRoomKey key=new KingdomHeartsComRoomKey(13,generated[5]&255,generated[6]&255,half(generated,2),0,DESCRIPTOR,WIDTH/32,HEIGHT/16);
        KingdomHeartsComLiveState state=new KingdomHeartsComLiveState(key,x,y,z,cx,cy,globals[60]&255,false);
        synchronized(PHASES){PHASES.put(state,phase);}return state;
    }
    public static void release(RetroArchMemoryClient client){synchronized(DATA){DATA.remove(client);}}
    public static KingdomHeartsComRenderedRoom render(RetroArchMemoryClient client,KingdomHeartsComRoomKey key){
        if(!isKey(key))return null;Data d=data(client);synchronized(d){return d.render(client,key,d.phase);}
    }
    public static KingdomHeartsComRenderedRoom refresh(RetroArchMemoryClient client,KingdomHeartsComLiveState state,KingdomHeartsComRenderedRoom room){
        if(state==null||room==null||!isKey(state.getRoomKey())||!state.getRoomKey().equals(room.getKey()))return room;
        Integer phase;synchronized(PHASES){phase=PHASES.get(state);}if(phase==null)return room;
        Data d=data(client);synchronized(d){if(d.renderedPhase==phase&&d.bitmap==room.getBitmap())return room;KingdomHeartsComRenderedRoom next=d.render(client,state.getRoomKey(),phase);return next==null?room:next;}
    }
    private static Map<Long,byte[]> read(RetroArchMemoryClient client,Map<Long,Integer> ranges){
        List<Pair<Long,Integer>> parts=new ArrayList<>();for(Map.Entry<Long,Integer> range:ranges.entrySet())for(int i=0;i<range.getValue();i+=1024)parts.add(new Pair<>(range.getKey()+i,Math.min(1024,range.getValue()-i)));
        Map<Long,byte[]> source=client.readBatch(parts,1500);if(source==null)return null;Map<Long,byte[]> result=new HashMap<>();
        for(Map.Entry<Long,Integer> range:ranges.entrySet()){byte[] value=new byte[range.getValue()];for(int i=0;i<value.length;i+=1024){int count=Math.min(1024,value.length-i);byte[] part=source.get(range.getKey()+i);if(part==null||part.length<count)return null;System.arraycopy(part,0,value,i,count);}result.put(range.getKey(),value);}return result;
    }
    private static final class Data {
        byte[][][] frames;byte[] tiles,upperTiles;int[] palette;int[][] entries;int[] animatedCells;Bitmap bitmap;int phase,renderedPhase=-1;
        boolean loadFrames(RetroArchMemoryClient client){
            if(frames!=null)return true;Map<Long,Integer> requests=new LinkedHashMap<>();for(long base:FRAMES)for(int f=0;f<4;f++)requests.put(base+f*1024,BAND_BYTES);Map<Long,byte[]> source=read(client,requests);if(source==null)return false;
            byte[][][] loaded=new byte[2][4][];for(int b=0;b<2;b++)for(int f=0;f<4;f++)loaded[b][f]=source.get(FRAMES[b]+f*1024);frames=loaded;return true;
        }
        int match(byte[] source,int band){for(int f=0;f<4;f++)if(Arrays.equals(source,frames[band][f]))return f;return -1;}
        boolean load(RetroArchMemoryClient client){
            if(entries!=null)return true;if(!loadFrames(client))return false;
            Map<Long,Integer> ranges=new LinkedHashMap<>();ranges.put(DESCRIPTOR,24);ranges.put(0x097a2ed8L,32768);ranges.put(0x097aaed8L,16032);ranges.put(0x09849898L,512);for(long root:ROOTS)ranges.put(root,16*9*4);
            Map<Long,byte[]> source=read(client,ranges);if(source==null)return false;byte[] descriptor=source.get(DESCRIPTOR);if(word(descriptor,0)!=0x097a2ed8L||half(descriptor,4)!=32768||word(descriptor,8)!=0x09849898L||word(descriptor,16)!=0x097aaed8L||(descriptor[22]&255)!=16||(descriptor[23]&255)!=9)return false;
            Map<Long,Integer> pages=new LinkedHashMap<>();for(long root:ROOTS){byte[] pointers=source.get(root);for(int i=0;i<144;i++){long page=word(pointers,i*4);if(page<0x08000000L||page+2048>0x0a000000L)return false;pages.put(page,2048);}}
            Map<Long,byte[]> values=read(client,pages);if(values==null)return false;int count=(WIDTH/8)*(HEIGHT/8);int[][] e=new int[3][count];Set<Integer> animated=new LinkedHashSet<>();
            for(int layer=0;layer<3;layer++){byte[] pointers=source.get(ROOTS[layer]);int limit=(layer==1?16032:32768)/32;for(int py=0;py<9;py++)for(int px=0;px<16;px++){byte[] page=values.get(word(pointers,(py*16+px)*4));for(int ty=0;ty<32;ty++)for(int tx=0;tx<32;tx++){int entry=half(page,(ty*32+tx)*2),tile=entry&1023,index=(py*32+ty)*512+px*32+tx;if(tile>=limit)return false;e[layer][index]=entry;if(layer!=1&&((tile>=260&&tile<278)||(tile>=452&&tile<470)))animated.add(index);}}}
            tiles=source.get(0x097a2ed8L);upperTiles=source.get(0x097aaed8L);byte[] raw=source.get(0x09849898L);palette=new int[256];for(int i=0;i<256;i++){int c=half(raw,i*2);palette[i]=0xff000000|((c&31)<<19)|(((c>>5)&31)<<11)|(((c>>10)&31)<<3);}
            animatedCells=new int[animated.size()];int at=0;for(int index:animated)animatedCells[at++]=index;entries=e;return true;
        }
        void phase(int value){System.arraycopy(frames[0][value/4],0,tiles,BANDS[0],BAND_BYTES);System.arraycopy(frames[1][value%4],0,tiles,BANDS[1],BAND_BYTES);}
        void cell(int index,int[] output,int offset,int stride){
            for(int y=0;y<8;y++)Arrays.fill(output,offset+y*stride,offset+y*stride+8,0);
            for(int layer=0;layer<3;layer++){int entry=entries[layer][index],tile=entry&1023,bank=(entry>>>12)*16;byte[] texture=layer==1?upperTiles:tiles;
                for(int y=0;y<8;y++)for(int x=0;x<8;x++){int sx=(entry&1024)!=0?7-x:x,sy=(entry&2048)!=0?7-y:y,pixel=((texture[tile*32+sy*4+sx/2]&255)>>>((sx&1)*4))&15;if(pixel!=0)output[offset+y*stride+x]=palette[bank+pixel];}
            }
        }
        KingdomHeartsComRenderedRoom render(RetroArchMemoryClient client,KingdomHeartsComRoomKey key,int wanted){
            if(wanted<0||wanted>=16||!load(client))return null;
            if(bitmap==null||bitmap.isRecycled()){
                phase(wanted);int[] pixels=new int[WIDTH*HEIGHT];for(int i=0;i<entries[0].length;i++)cell(i,pixels,(i/512)*8*WIDTH+(i%512)*8,WIDTH);bitmap=Bitmap.createBitmap(pixels,WIDTH,HEIGHT,Bitmap.Config.ARGB_8888);renderedPhase=wanted;
            }else if(renderedPhase!=wanted){
                phase(wanted);Bitmap next=bitmap.copy(Bitmap.Config.ARGB_8888,true);int[] pixels=new int[64];for(int index:animatedCells){cell(index,pixels,0,8);next.setPixels(pixels,0,8,(index%512)*8,(index/512)*8,8,8);}bitmap=next;renderedPhase=wanted;
            }
            return new KingdomHeartsComRenderedRoom(key,bitmap,0,0);
        }
    }
}
