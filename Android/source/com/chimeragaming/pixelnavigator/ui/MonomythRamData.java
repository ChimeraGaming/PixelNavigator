package com.chimeragaming.pixelnavigator.ui;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;

/** Read Monomyth inventory and party metadata using its own record layout. */
public final class MonomythRamData {
    public interface Reader {byte[] read(long address,int count)throws Exception;}
    public interface BatchReader {byte[][] read(long[] addresses,int[] counts)throws Exception;}
    private static final long ITEMS=0x089f15ccL,BAG=0x0203c18cL;
    private static final int[] COUNTS={50,50,50,50,59,61,40,30};
    private static final int[] OFFSETS={0x49c,0x564,0x6f4,0x62c,0x85c,0x948,0x7bc,0xa3c};
    private final Reader reader;
    private final BatchReader batch;
    private int[] registered=new int[8];
    private final Map<Integer,Info> items=new HashMap<>();
    private final Map<Long,byte[]> rom=new LinkedHashMap<Long,byte[]>(128,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<Long,byte[]> entry){return size()>2048;}
    };
    private String[] pockets;
    private boolean verified;
    public MonomythRamData(Reader reader){this(reader,null);}
    public MonomythRamData(Reader reader,BatchReader batch){this.reader=reader;this.batch=batch;}
    private byte[][] slices(long[] addresses,int[] counts)throws Exception {
        byte[][] result;
        if(batch!=null)result=batch.read(addresses,counts);
        else{result=new byte[addresses.length][];for(int n=0;n<result.length;n++)result[n]=bytes(addresses[n],counts[n]);}
        if(result==null||result.length!=addresses.length)throw new IllegalStateException("Incomplete Monomyth frame");
        for(int n=0;n<result.length;n++)if(result[n]==null||result[n].length!=counts[n])throw new IllegalStateException("Incomplete Monomyth frame");
        return result;
    }
    private byte[] bytes(long address,int count)throws Exception {
        boolean immutable=address>=0x08000000L&&count>0&&count<=65535&&address+count<=0x0a000000L;
        long key=(address<<16)|count;
        if(immutable){synchronized(rom){byte[] known=rom.get(key);if(known!=null)return known;}}
        byte[] data=reader.read(address,count);
        if(data==null||data.length!=count)throw new IllegalStateException("Incomplete Monomyth frame");
        if(immutable){synchronized(rom){rom.put(key,data);}}
        return data;
    }
    private void identity()throws Exception {
        if(!verified){if(!Arrays.equals(bytes(0x080000acL,4),new byte[]{77,79,78,69}))throw new IllegalStateException("Waiting for Monomyth v1.0");
            byte[] nativeCode=bytes(0x08056d3aL,16);
            if(!Arrays.equals(nativeCode,new byte[]{98,104,35,104,(byte)210,32,(byte)192,0,88,64,7,33,(byte)200,65,21,24}))throw new IllegalStateException("Monomyth native record format changed");verified=true;}
    }
    public List<PokemonRamReader.Pocket> bag()throws Exception {
        identity();byte[][] head=slices(new long[]{MonomythTrackerConfig.SAVE1,BAG},new int[]{8,64});byte[] pointers=head[0],layout=head[1];long save=word(pointers,0),save2=word(pointers,4);
        if(!ram(save,0x3c10)||!ram(save2,0x44))throw new IllegalStateException("Waiting for Monomyth save data");
        byte[][] frame=slices(new long[]{save2+0x40,save+0x49a,save+0x3b58},new int[]{4,0x67e,14});
        byte[] keyBytes=frame[0],body=frame[1],extraRegistered=frame[2],freeSpace=Arrays.copyOfRange(body,0xab4-0x49a,0xb18-0x49a);int key=half(keyBytes,0);
        if(pockets==null){pockets=new String[8];byte[] labels=bytes(0x08a9de64L,32);for(int p=0;p<8;p++){long name=word(labels,p*4);if(!rom(name))throw new IllegalStateException("Invalid Monomyth pocket labels");pockets[p]=text(bytes(name,32),0,32);}}
        List<PokemonRamReader.Pocket> result=new ArrayList<>();
        for(int p=0;p<8;p++){
            long at=word(layout,p*8);int count=(int)word(layout,p*8+4);
            if(at!=save+OFFSETS[p]||count!=COUNTS[p])throw new IllegalStateException("Monomyth pocket layout changed");
            byte[] slots=Arrays.copyOfRange(body,OFFSETS[p]-0x49a,OFFSETS[p]-0x49a+count*4);PokemonRamReader.Pocket pocket=new PokemonRamReader.Pocket(pockets[p]);result.add(pocket);
            for(int s=0;s<count;s++){
                int id=half(slots,s*4),quantity=half(slots,s*4+2)^key;
                if(id==0){if(quantity!=0)throw new IllegalStateException("Incomplete Monomyth bag");continue;}
                if(id>446||quantity<1||quantity>9999)throw new IllegalStateException("Invalid Monomyth bag item");
                Info info=item(id);boolean free=false;for(int f=0;f<50;f++)if(half(freeSpace,f*2)==id){free=true;break;}
                if((free?8:info.pocket)!=p+1)throw new IllegalStateException("Monomyth item pocket changed");
                pocket.items.add(new PokemonRamReader.Item(id,quantity,info.name,info.description));
            }
        }
        byte[][] after=slices(new long[]{MonomythTrackerConfig.SAVE1,BAG,save2+0x40,save+0x49a,save+0x3b58},new int[]{8,64,4,0x67e,14});
        if(!Arrays.equals(pointers,after[0])||!Arrays.equals(layout,after[1])||!Arrays.equals(keyBytes,after[2])||!Arrays.equals(body,after[3])||!Arrays.equals(extraRegistered,after[4]))throw new IllegalStateException("Monomyth bag changed during read");
        int[] next=new int[8];next[0]=half(body,0);for(int n=1;n<8;n++)next[n]=half(extraRegistered,(n-1)*2);
        for(int id:next)if(id>446)throw new IllegalStateException("Invalid Monomyth registered item");registered=next;
        return result;
    }
    public int[] registeredItems(){return registered.clone();}
    public static final class PartyContext {
        public final boolean palettes;public final String trainer;public final int publicId,gender;
        PartyContext(boolean palettes,String trainer,int publicId,int gender){this.palettes=palettes;this.trainer=trainer;this.publicId=publicId;this.gender=gender;}
    }
    public PartyContext partyContext()throws Exception {
        byte[] pointers=bytes(MonomythTrackerConfig.SAVE1,8);long save=word(pointers,0),save2=word(pointers,4);
        if(!ram(save,0x19ea)||!ram(save2,22))throw new IllegalStateException("Waiting for native trainer data");
        byte[][] frame=slices(new long[]{save2,save+0x19e9},new int[]{22,1});
        if(!Arrays.equals(pointers,bytes(MonomythTrackerConfig.SAVE1,8)))throw new IllegalStateException("Native trainer data changed");
        String trainer=text(frame[0],0,8);return new PartyContext((u(frame[0],0x15)&0x10)!=0&&(u(frame[1],0)&0x80)==0,trainer==null?"":trainer,half(frame[0],10),u(frame[0],8));
    }
    public String itemName(int id)throws Exception {return id==0?"None":item(id).name;}
    private Info item(int id)throws Exception {
        identity();if(id<1||id>446)throw new IllegalStateException("Unknown Monomyth item");Info cached=items.get(id);if(cached!=null)return cached;
        byte[] row=bytes(ITEMS+id*32L,32);String name=text(row,6,14);int pocket=u(row,3)>>>3;long description=word(row,28);
        if(id>=133&&id<=193){byte[] berry=bytes(0x089f8f5cL+id*28L,8);name=text(berry,0,7)+" "+text(bytes(0x08aa24c8L,6),0,6);}
        if(name==null||name.isEmpty()||pocket<1||pocket>8||!rom(description))throw new IllegalStateException("Invalid Monomyth item metadata");
        String desc=description(bytes(description,192));cached=new Info(name,pocket,desc);items.put(id,cached);return cached;
    }
    public void details(PokemonRamReader.Mon mon)throws Exception {
        identity();if(mon.species<1||mon.species>404)return;byte[] row=bytes(0x084f6dbcL+mon.species*24L,24);
        int type1=u(row,6),type2=u(row,7),growth=u(row,12),gender=u(row,9);
        if(type1>18||type2>18||growth>4)return;
        mon.type1=type1;mon.type2=type2;mon.growthRate=growth;
        byte[] exp=bytes(0x084f65d8L+growth*404L,404);
        mon.experienceAtLevel=(int)word(exp,mon.level*4);mon.experienceNextLevel=(int)word(exp,Math.min(100,mon.level+1)*4);
        mon.gender=gender==255?255:gender==254?254:gender==0?0:(mon.personality&255)<gender?254:0;
        if(mon.abilitySlot>=0&&mon.abilitySlot<3){int ability=u(row,20+mon.abilitySlot);if(ability<212){mon.ability=ability;mon.abilityName=text(bytes(0x084ee603L+ability*13L,13),0,13);}}
        for(int i=0;i<4;i++)if(mon.moves[i]>0&&mon.moves[i]<680){
            mon.moveNames[i]=text(bytes(0x084e9d23L+mon.moves[i]*13L,13),0,13);
            byte[] move=bytes(0x084f17e0L+mon.moves[i]*16L,16);int pp=u(move,5),type=u(move,3);
            if(pp>0&&pp<=64)mon.maxPp[i]=pp+pp*mon.ppUps[i]/5;
            if(type<=18)mon.moveTypes[i]=text(bytes(0x084ec5f8L+type*7L,7),0,7);
        }
    }
    private static byte[] nativeRead(Object client,long address,int count)throws Exception {byte[] data=(byte[])client.getClass().getMethod("read",long.class,int.class).invoke(client,address,count);if(data==null||data.length!=count)throw new IllegalStateException("Incomplete native state");return data;}
    public static boolean inBattle(Object client) {
        try{return (u(nativeRead(client,0x02020601L,1),0)&2)!=0;}catch(Exception unavailable){return false;}
    }
    public static boolean isCaught(Object client,int species) {
        if(species<1||species>404)return false;
        try{int dex=half(nativeRead(client,0x084f484aL+(species-1)*2L,2),0);if(dex<1||dex>361)return false;
            byte[] pointer=nativeRead(client,MonomythTrackerConfig.SAVE1,4);long save=word(pointer,0);if(!ram(save,0x385a))return false;
            byte[] flags=nativeRead(client,save+0x3827+(dex-1)/8,1);return Arrays.equals(pointer,nativeRead(client,MonomythTrackerConfig.SAVE1,4))&&(u(flags,0)&(1<<((dex-1)&7)))!=0;
        }catch(Exception unavailable){return false;}
    }
    public static int behavior(Object client,int x,int y){
        try {Reader read=(a,n)->(byte[])client.getClass().getMethod("read",long.class,int.class).invoke(client,a,n);
            byte[] header=read.read(MonomythTrackerConfig.MAP_HEADER,28),grid=read.read(0x0203823cL,12);if(header==null||grid==null)return -1;
            int w=(int)word(grid,0),h=(int)word(grid,4),xx=x+7,yy=y+7;long cells=word(grid,8),layout=word(header,0);
            if(w<15||w>1024||h<15||h>1024||xx<0||yy<0||xx>=w||yy>=h||!ram(cells,2L*w*h)||!rom(layout))return -1;
            byte[] cell=read.read(cells+2L*(yy*w+xx),2),nativeLayout=read.read(layout,24);if(cell==null||nativeLayout==null)return -1;
            int tile=half(cell,0)&0x3ff;long tileset=word(nativeLayout,tile<512?16:20);if(!rom(tileset))return -1;
            byte[] set=read.read(tileset,20);if(set==null)return -1;long attrs=word(set,16);if(!rom(attrs))return -1;
            byte[] attr=read.read(attrs+2L*(tile&511),2);if(attr==null||!Arrays.equals(header,read.read(MonomythTrackerConfig.MAP_HEADER,28)))return -1;return half(attr,0)&255;
        }catch(Exception unavailable){return -1;}
    }
    private static String description(byte[] data){StringBuilder out=new StringBuilder();for(byte b:data){int c=b&255;if(c==255)break;if(c==254||c==0){out.append(' ');continue;}if(c==252||c==253)break;String s=GbaPokemonText.text(new byte[]{b,(byte)255},0,2);if(s!=null)out.append(s);}return out.toString().trim().replaceAll(" +"," ");}
    private static String text(byte[] bytes,int at,int length){
        byte[] block={0x55,0x56,(byte)0xf9,0x19,(byte)0xf9,0x1a,(byte)0xf9,0x1b};
        boolean token=length>=block.length;for(int i=0;token&&i<block.length;i++)token=bytes[at+i]==block[i];
        if(token){String tail=GbaPokemonText.text(bytes,at+block.length,length-block.length);return "Pok\u00e9block"+(tail==null?"":tail);}
        return GbaPokemonText.text(bytes,at,length);
    }
    private static boolean ram(long at,long count){return at>=0x02000000L&&count>=0&&at+count<=0x02040000L;}
    private static boolean rom(long at){return at>=0x08000000L&&at<0x0a000000L;}
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static long word(byte[] data,int at){return (half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
    private static final class Info {final String name,description;final int pocket;Info(String name,int pocket,String description){this.name=name;this.pocket=pocket;this.description=description;}}
}
