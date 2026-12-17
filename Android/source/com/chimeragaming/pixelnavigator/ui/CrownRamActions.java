package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Crown Beta 1 v9 Bag actions, following the cartridge's own routines. Edits are made only
 * while the game idles on the field, and the game display is never controlled here.
 *
 * Toss and Give remove items like RemoveBagItem (0x09239A70): the stack shrinks and an emptied
 * slot is closed by moving later slots down. Give returns a held item like 0x09250D14 does with
 * AddBagItem (0x092399D8). Healing follows Use handler 0x092389A8, the party checks at 0x09238FB0
 * and 0x09239018, and maximum HP from 0x092526E4.
 */
public final class CrownRamActions implements AutoCloseable {
    public interface Memory {byte[] read(long at,int size)throws Exception;void write(long at,byte[] value)throws Exception;void close();}
    public static final class Member {
        public final int slot,species,level,hp,maxHp,held;public final String name;
        Member(int slot,int species,int level,int hp,int maxHp,int held,String name){this.slot=slot;this.species=species;this.level=level;this.hp=hp;this.maxHp=maxHp;this.held=held;this.name=name;}
    }
    private static final long PARTY=0x0203b788L,BAG=0x0203b9c8L,REGISTERED=0x0203c102L,ITEMS=0x09bc6dd0L,BASE_STATS=0x09bd18dcL,PERCENT=0x09bc3a24L;
    private static final int RECORD=36,SLOTS=9;
    private static final int[] OFFSET={0,0x142,0x2d4,0x326,0x378},CAPACITY={80,100,20,20,100};
    private static final long HEAL_CHECK=0x09238fb1L,REVIVE_CHECK=0x09239019L;
    private static final long[] ROUTINES={0x09202ae0L,0x092399d8L,0x09239a70L,0x092389a8L,0x09238fb0L,0x092526e4L};
    private static final String[] SIGNATURES={"f0b5c64600b5364b8ab00093354b1a68","f8b504000e00fff715ff051e19d02301","70b504000d00fff7ddfe00281ed02000",
        "f0b5c64600b5304d304b0f0000249846","70b5c300134c1b189b00e418a388db05","c3001b1a1a01084b9b18293310b51c78"};
    private final Memory memory;
    private boolean verified;

    public CrownRamActions()throws Exception {
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class),close=client.getClass().getMethod("close");
        memory=new Memory(){
            public byte[] read(long at,int size)throws Exception{return (byte[])read.invoke(client,at,size);}
            public void write(long at,byte[] value)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,at,value)))throw new IllegalStateException("RAM update failed.");}
            public void close(){try{close.invoke(client);}catch(Exception ignored){}}
        };
    }
    public CrownRamActions(Memory value){memory=value;}
    @Override public void close(){memory.close();}

    private byte[] read(long at,int size)throws Exception{byte[] value=memory.read(at,size);if(value==null||value.length!=size)throw new IllegalStateException("Waiting for game RAM.");return value;}
    private static int u(byte[] value,int at){return value[at]&255;}
    private static int half(byte[] value,int at){return u(value,at)|u(value,at+1)<<8;}
    private static long word(byte[] value,int at){return (half(value,at)&65535L)|((long)half(value,at+2)<<16);}
    private static void half(byte[] value,int at,int number){value[at]=(byte)number;value[at+1]=(byte)(number>>8);}
    private static String hex(byte[] value){StringBuilder text=new StringBuilder();for(byte b:value)text.append(String.format("%02x",b&255));return text.toString();}

    private void cartridge()throws Exception{
        if(verified)return;
        for(int n=0;n<ROUTINES.length;n++)if(!hex(read(ROUTINES[n],16)).equals(SIGNATURES[n]))throw new IllegalStateException("This Crown cartridge layout is unavailable.");
        verified=true;
    }
    /** The overworld callbacks run and no script holds the field, as in idle play. */
    private void guard()throws Exception{
        cartridge();
        byte[] callbacks=read(0x030030f0L,8);
        if(word(callbacks,0)!=0x08056535L||word(callbacks,4)!=0x080565b5L||u(read(0x03000f9cL,1),0)!=0)throw new IllegalStateException("Close the game's menus first.");
    }

    private int maxHp(int species,int level)throws Exception{
        int base=u(read(BASE_STATS+species*112L+0x29,1),0);
        return (base+base*level*40/100)&65535;
    }
    public List<Member> party()throws Exception{
        cartridge();
        byte[] block=read(PARTY,RECORD*SLOTS);List<Member> result=new ArrayList<>();
        for(int slot=0;slot<SLOTS;slot++){
            int at=slot*RECORD,species=half(block,at+4)&0x1ff;if(species==0)continue;
            String name=GbaPokemonText.text(block,at+0x12,10);int level=u(block,at+14);
            result.add(new Member(slot,species,level,half(block,at+6),maxHp(species,level),half(block,at+12),name==null?"":name));
        }
        return result;
    }
    public int registered()throws Exception{cartridge();return half(read(REGISTERED,2),0);}

    private byte[] row(int item)throws Exception{if(item<1||item>132)throw new IllegalStateException("Unknown item.");return read(ITEMS+item*68L,68);}
    private static final class Change {
        final long at;final byte[] before,after;
        Change(long address,byte[] bytes){at=address;before=bytes;after=bytes.clone();}
    }
    private final Map<Long,Change> changes=new LinkedHashMap<>();
    private Change change(long at,int size)throws Exception{Change known=changes.get(at);if(known==null){known=new Change(at,read(at,size));changes.put(at,known);}return known;}
    private byte[] pocket(int item)throws Exception{int index=u(row(item),0);if(index>4)throw new IllegalStateException("Unknown item.");return change(BAG+OFFSET[index],CAPACITY[index]*4).after;}
    private static int slot(byte[] data,int item){for(int at=0;at<data.length;at+=4)if(half(data,at)==item)return at;return -1;}
    private int quantity(int item)throws Exception{byte[] data=pocket(item);int at=slot(data,item);return at<0?0:half(data,at+2);}
    private void remove(int item,int amount)throws Exception{
        byte[] data=pocket(item);int at=slot(data,item);
        if(at<0||amount<1||amount>half(data,at+2))throw new IllegalStateException("The Bag changed.");
        int left=half(data,at+2)-amount;half(data,at+2,left);
        if(left==0){System.arraycopy(data,at+4,data,at,data.length-at-4);half(data,data.length-4,0);half(data,data.length-2,0);}
    }
    private void add(int item)throws Exception{
        // AddBagItem allows 99 Poke Balls and 999 of any other item, and places new items in the first empty slot.
        int total=quantity(item)+1;if(total>(item==1?99:999))throw new IllegalStateException("There is no room in the Bag.");
        byte[] data=pocket(item);int at=slot(data,item);
        if(at<0){at=slot(data,0);if(at<0)throw new IllegalStateException("There is no room in the Bag.");half(data,at,item);half(data,at+2,0);}
        half(data,at+2,half(data,at+2)+1);
    }
    private Change member(int slot)throws Exception{if(slot<0||slot>=SLOTS)throw new IllegalStateException("Choose a Pokemon.");Change record=change(PARTY+slot*RECORD,RECORD);if((half(record.after,4)&0x1ff)==0)throw new IllegalStateException("The party changed.");return record;}
    private String name(Change record){String name=GbaPokemonText.text(record.before,0x12,10);return name==null?"":name;}
    private String itemName(int item)throws Exception{long at=word(row(item),8);String name=GbaPokemonText.text(read(at,20),0,20);return name==null?"":name;}

    public synchronized String rename(int slot,String value)throws Exception{
        byte[] encoded=GbaPokemonText.encode(value,10);
        changes.clear();guard();
        Change record=member(slot);
        System.arraycopy(encoded,0,record.after,0x12,encoded.length);
        commit();return value+" was nicknamed.";
    }

    public synchronized String apply(String action,int item,int slot,int amount)throws Exception{
        changes.clear();guard();String result;
        if(action.equals("toss")){remove(item,amount);result="";}
        else if(action.equals("register")){
            if((u(row(item),2)&2)==0||quantity(item)<1)throw new IllegalStateException("This item can't be registered.");
            half(change(REGISTERED,2).after,0,item);result=itemName(item)+" was registered to ";
        }
        else if(action.equals("give")){
            if(u(row(item),0)==3||quantity(item)<1)throw new IllegalStateException("This item can't be given.");
            Change record=member(slot);int held=half(record.after,12);
            if(held!=0)add(held);
            half(record.after,12,item);remove(item,1);
            result=name(record)+" was given the\n"+itemName(item)+" to hold"+(held!=0?" instead.":".");
        }
        else if(action.equals("use")){
            byte[] info=row(item);long check=word(info,0x34);
            if(check!=HEAL_CHECK&&check!=REVIVE_CHECK)throw new IllegalStateException("Use this item in the game.");
            if(quantity(item)<1)throw new IllegalStateException("The Bag changed.");
            Change record=member(slot);int species=half(record.after,4)&0x1ff,hp=half(record.after,6),max=maxHp(species,u(record.after,14));
            boolean helps=check==HEAL_CHECK?hp!=0&&hp!=max:hp==0;
            if(!helps)return name(record)+" would not benefit.";
            int heal=u(info,1);
            for(long at=PERCENT;;at+=2){int listed=half(read(at,2),0);if(listed==0)break;if(listed==item){heal=max*heal/100;break;}}
            half(record.after,6,Math.min(max,hp+heal));remove(item,1);
            result=name(record)+" restored some of its HP.";
        }
        else throw new IllegalStateException("This action is unavailable.");
        commit();return result;
    }
    /** Writes changed bytes after confirming nothing moved underneath, and restores them if any write fails. */
    private void commit()throws Exception{
        guard();
        for(Change change:changes.values())if(!Arrays.equals(change.before,read(change.at,change.before.length)))throw new IllegalStateException("Game state changed.");
        List<Change> applied=new ArrayList<>();
        try{
            for(Change change:changes.values()){
                if(Arrays.equals(change.before,change.after))continue;
                int start=0,end=change.before.length;
                while(change.before[start]==change.after[start])start++;
                while(change.before[end-1]==change.after[end-1])end--;
                guard();applied.add(change);
                memory.write(change.at+start,Arrays.copyOfRange(change.after,start,end));
                if(!Arrays.equals(change.after,read(change.at,change.after.length)))throw new IllegalStateException("RAM update changed.");
            }
        }catch(Exception failure){
            Collections.reverse(applied);
            for(Change change:applied)if(Arrays.equals(change.after,read(change.at,change.after.length)))memory.write(change.at,change.before);
            throw failure;
        }
    }
}
