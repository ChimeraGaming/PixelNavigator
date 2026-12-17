package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Audited live Party and Bag edits for the April 2025 TRE Johto cartridge. */
public final class TreJohtoRamActions implements AutoCloseable {
    public interface Memory {byte[] read(long at,int size)throws Exception;void write(long at,byte[] data)throws Exception;void close();}
    private static final long COUNT=0x0202516dL,PARTY=0x02025170L;
    private static final long BAG=0x0203addcL,SAVE2=0x03005250L,ITEMS=0x08c834f0L;
    private static final int[][] ORDERS={
        {0,1,2,3},{0,1,3,2},{0,2,1,3},{0,2,3,1},{0,3,1,2},{0,3,2,1},
        {1,0,2,3},{1,0,3,2},{1,2,0,3},{1,2,3,0},{1,3,0,2},{1,3,2,0},
        {2,0,1,3},{2,0,3,1},{2,1,0,3},{2,1,3,0},{2,3,0,1},{2,3,1,0},
        {3,0,1,2},{3,0,2,1},{3,1,0,2},{3,1,2,0},{3,2,0,1},{3,2,1,0}
    };
    private final Memory memory;
    public TreJohtoRamActions(Context context)throws Exception {
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class),close=client.getClass().getMethod("close");
        memory=new Memory(){
            public byte[] read(long at,int size)throws Exception{return (byte[])read.invoke(client,at,size);}
            public void write(long at,byte[] data)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,at,data)))throw new IllegalStateException("Game RAM update failed.");}
            public void close(){try{close.invoke(client);}catch(Exception ignored){}}
        };
    }
    public TreJohtoRamActions(Memory value){memory=value;}
    private byte[] read(long at,int size)throws Exception{byte[] value=memory.read(at,size);if(value==null||value.length!=size)throw new IllegalStateException("Waiting for game RAM.");return value;}
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static long word(byte[] data,int at){return (half(data,at)&65535L)|((long)half(data,at+2)<<16);}
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>8);}
    private static void word(byte[] data,int at,long value){for(int n=0;n<4;n++)data[at+n]=(byte)(value>>>(n*8));}
    private static boolean ram(long at,long size){return at>=0x02000000L&&at+size<=0x02040000L;}
    private void guard()throws Exception {
        if(word(read(0x080001c4L,4),0)!=ITEMS)throw new IllegalStateException("This TRE cartridge layout is unavailable.");
        byte[] master=read(ITEMS+4*44L,44),candy=read(ITEMS+101*44L,44);
        if(!"Master Ball".equals(GbaPokemonText.text(master,0,14))||half(master,14)!=4||
            !"Rare Candy".equals(GbaPokemonText.text(candy,0,14))||half(candy,14)!=101)
            throw new IllegalStateException("This TRE cartridge layout is unavailable.");
    }
    private int itemPocket(int id)throws Exception {
        if(id<1||id>921)throw new IllegalStateException("Unknown item.");
        byte[] row=read(ITEMS+id*44L,44);int pocket=u(row,26)-1;
        int embeddedId=half(row,14);
        // These two real Power-Ups have stale embedded IDs in this exact ROM.
        boolean originalRow=(id==197&&embeddedId==196&&pocket==5&&word(row,20)==0x08c7abe9L)
                ||(id==234&&embeddedId==230&&pocket==5&&word(row,20)==0x08c7b114L);
        if(embeddedId!=id&&!originalRow||pocket<0||pocket>7||GbaPokemonText.text(row,0,14)==null)
            throw new IllegalStateException("Unknown native item.");
        return pocket;
    }
    private static final class Medicine {
        final String name;
        final int amount,kind,pocket,effectCode;
        Medicine(String name,int amount,int kind){this(name,amount,kind,1,-1);}
        Medicine(String name,int amount,int kind,int pocket,int effectCode){
            this.name=name;this.amount=amount;this.kind=kind;
            this.pocket=pocket;this.effectCode=effectCode;
        }
    }
    private static final int HEAL=1,FULL_RESTORE=2,REVIVE=3,MAX_REVIVE=4;
    private static final int POISON=5,PARALYSIS=6,BURN=7,FREEZE=8,SLEEP=9,ALL_STATUS=10;
    private static Medicine medicine(int id){
        switch(id){
            case 28:return new Medicine("Potion",20,HEAL);
            case 29:return new Medicine("Super Potion",60,HEAL);
            case 30:return new Medicine("Hyper potion",200,HEAL);
            case 31:return new Medicine("Max Potion",255,HEAL);
            case 32:return new Medicine("Full Restore",255,FULL_RESTORE);
            case 33:return new Medicine("Revive",0,REVIVE);
            case 34:return new Medicine("Max Revive",0,MAX_REVIVE);
            case 35:return new Medicine("Fresh Water",50,HEAL);
            case 36:return new Medicine("Soda Pop",60,HEAL);
            case 37:return new Medicine("Lemonade",80,HEAL);
            case 38:return new Medicine("Moomoo Milk",100,HEAL);
            case 43:return new Medicine("Antidote",0,POISON);
            case 44:return new Medicine("Paralyze Heal",0,PARALYSIS);
            case 45:return new Medicine("Burn Heal",0,BURN);
            case 46:return new Medicine("Ice Heal",0,FREEZE);
            case 47:return new Medicine("Awakening",0,SLEEP);
            case 48:return new Medicine("Full Heal",0,ALL_STATUS);
            case 53:return new Medicine("Berry Juice",20,HEAL);
            case 55:return new Medicine("Sweet Heart",20,HEAL,0,-1);
            case 59:return new Medicine("Lava Cookie",0,ALL_STATUS);
            case 524:return new Medicine("Cheri Berry",0,PARALYSIS,4,2);
            case 525:return new Medicine("Chesto Berry",0,SLEEP,4,3);
            case 526:return new Medicine("Pecha Berry",0,POISON,4,4);
            case 527:return new Medicine("Rawst Berry",0,BURN,4,5);
            case 528:return new Medicine("Aspear Berry",0,FREEZE,4,6);
            case 530:return new Medicine("Oran Berry",10,HEAL,4,1);
            case 532:return new Medicine("Lum Berry",0,ALL_STATUS,4,9);
            default:return null;
        }
    }
    public static boolean canUseOnParty(int id){return medicine(id)!=null;}
    private Medicine verifiedMedicine(int id)throws Exception {
        Medicine effect=medicine(id);
        if(effect==null)throw new IllegalStateException("Use this item in the game's Bag on the lower screen.");
        byte[] row=read(ITEMS+id*44L,44);
        if(itemPocket(id)!=effect.pocket||!effect.name.equals(GbaPokemonText.text(row,0,14))||
           word(row,28)!=0x08136165L||
           effect.amount>0&&u(row,19)!=effect.amount||
           effect.effectCode>=0&&(u(row,18)!=effect.effectCode||
                   u(row,19)!=effect.amount))
            throw new IllegalStateException("Use this item in the game's Bag on the lower screen.");
        return effect;
    }
    private static final class Change {
        final long at;final byte[] before,after;
        Change(long at,byte[] original){this.at=at;before=original;after=original.clone();}
        boolean changed(){return !Arrays.equals(before,after);}
    }
    private static final class Write {
        final long at;final byte[] before,after;
        Write(Change source,int first,int end){at=source.at+first;before=Arrays.copyOfRange(source.before,first,end);after=Arrays.copyOfRange(source.after,first,end);}
    }
    private static int slot(byte[] data,int id){for(int at=0;at<data.length;at+=4)if(half(data,at)==id)return at;return -1;}
    private static void remove(byte[] data,int id,int amount,int key){
        int at=slot(data,id);if(at<0)throw new IllegalStateException("Item is no longer in Bag.");
        int quantity=half(data,at+2)^key;
        if(amount<1||amount>quantity)throw new IllegalStateException("Bag quantity changed.");
        if(amount<quantity){half(data,at+2,(quantity-amount)^key);return;}
        System.arraycopy(data,at+4,data,at,data.length-at-4);
        half(data,data.length-4,0);half(data,data.length-2,key);
    }
    private static void add(byte[] data,int id,int key){
        int at=slot(data,id);
        if(at>=0){int quantity=half(data,at+2)^key;if(quantity>=999)throw new IllegalStateException("Item stack is full.");half(data,at+2,(quantity+1)^key);return;}
        at=slot(data,0);if(at<0)throw new IllegalStateException("Bag pocket is full.");
        half(data,at,id);half(data,at+2,1^key);
    }
    private static int selected(byte[] party,int count,PokemonRamReader.Mon expected)throws Exception {
        if(expected==null||!expected.identityAvailable||expected.slot<0||expected.slot>=count)
            throw new IllegalStateException("Party changed.");
        int at=expected.slot*100;byte[] record=Arrays.copyOfRange(party,at,at+100);
        if(word(record,0)!=expected.personality||word(record,4)!=expected.otId||u(record,84)!=expected.level||
           word(record,80)!=(expected.status&0xffffffffL)||
           half(record,86)!=expected.hp||half(record,88)!=expected.maxHp||
           GbaPokemonRecord.decode(record,"STANDARD_ENCRYPTED","pokemon_team_rocket_edition_dragonsden",expected.species)==null)
            throw new IllegalStateException("Party changed.");
        return at;
    }
    private static byte[] decrypt(byte[] record,int species)throws Exception {
        long pid=word(record,0),ot=word(record,4),key=pid^ot;
        byte[] physical=new byte[48],logical=new byte[48];int checksum=0;
        for(int at=0;at<48;at+=4){long value=word(record,32+at)^key;word(physical,at,value);checksum+=(int)(value&65535)+(int)((value>>>16)&65535);}
        if((checksum&65535)!=half(record,28))throw new IllegalStateException("Party checksum changed.");
        int[] order=ORDERS[(int)(pid%24)];
        for(int block=0;block<4;block++)System.arraycopy(physical,block*12,logical,order[block]*12,12);
        if(half(logical,0)!=species)throw new IllegalStateException("Party species changed.");
        return logical;
    }
    private static void encrypt(byte[] record,byte[] logical){
        long pid=word(record,0),ot=word(record,4),key=pid^ot;int checksum=0;
        for(int at=0;at<48;at+=2)checksum+=half(logical,at);
        half(record,28,checksum&65535);
        int[] order=ORDERS[(int)(pid%24)];
        for(int block=0;block<4;block++)for(int at=0;at<12;at+=4)
            word(record,32+block*12+at,word(logical,order[block]*12+at)^key);
    }
    private void commit(List<Change> changes)throws Exception {
        for(Change change:changes)if(!Arrays.equals(change.before,read(change.at,change.before.length)))
            throw new IllegalStateException("Game state changed. Try again.");
        List<Write> writes=new ArrayList<>();
        for(Change change:changes)if(change.changed())for(int start=0;start<change.before.length;){
            if(change.before[start]==change.after[start]){start++;continue;}
            int end=start+1;while(end<change.before.length&&end-start<32&&change.before[end]!=change.after[end])end++;
            writes.add(new Write(change,start,end));start=end;
        }
        List<Write> applied=new ArrayList<>();
        try{for(Write write:writes){
            if(!Arrays.equals(write.before,read(write.at,write.before.length)))throw new IllegalStateException("Game state changed. Try again.");
            memory.write(write.at,write.after);applied.add(write);
            if(!Arrays.equals(write.after,read(write.at,write.after.length)))throw new IllegalStateException("Game RAM update changed.");
        }}catch(Exception failure){Collections.reverse(applied);for(Write write:applied)try{
            if(Arrays.equals(write.after,read(write.at,write.after.length)))memory.write(write.at,write.before);
        }catch(Exception ignored){}throw failure;}
    }
    public synchronized String apply(String action,PokemonRamReader.Mon expected,int item,int first,int second)throws Exception {
        guard();
        if((u(read(0x03003719L,1),0)&2)!=0)
            throw new IllegalStateException("Companion actions are unavailable during battle.");
        int count=u(read(COUNT,1),0);if(count<1||count>6)throw new IllegalStateException("Waiting for Party.");
        Change party=new Change(PARTY,read(PARTY,count*100));
        byte[] savePointer=read(SAVE2,4),layout=read(BAG,64);long save2=word(savePointer,0);
        if(!ram(save2,0xb0))throw new IllegalStateException("Waiting for Bag.");
        byte[] keyBytes=read(save2+0xac,4);int key=half(keyBytes,0);
        Change[] bag=new Change[8];List<Change> changes=new ArrayList<>();changes.add(party);
        for(int p=0;p<8;p++){
            long pointer=word(layout,p*8);int capacity=half(layout,p*8+4);
            if(capacity<1||capacity>1024||!ram(pointer,capacity*4L)||u(layout,p*8+6)!=0||u(layout,p*8+7)!=0)
                throw new IllegalStateException("Bag pocket changed.");
            for(int previous=0;previous<p;previous++)if(pointer<bag[previous].at+bag[previous].before.length&&bag[previous].at<pointer+capacity*4L)
                throw new IllegalStateException("Bag pockets overlap.");
            bag[p]=new Change(pointer,read(pointer,capacity*4));changes.add(bag[p]);
        }
        int at=expected==null?-1:selected(party.before,count,expected);
        if(action.equals("switch")){
            if(at<0||first<0||first>=count||first==expected.slot)throw new IllegalStateException("Choose a different Pokémon.");
            byte[] other=Arrays.copyOfRange(party.before,first*100,(first+1)*100);
            if(other[0]==0&&other[1]==0)throw new IllegalStateException("Party changed.");
            System.arraycopy(party.before,at,party.after,first*100,100);
            System.arraycopy(other,0,party.after,at,100);
        }else if(action.equals("toss")){
            int pocket=itemPocket(item);if(pocket>=6)throw new IllegalStateException("This item cannot be tossed.");
            int position=slot(bag[pocket].before,item);
            if(position<0||second!=(half(bag[pocket].before,position+2)^key))throw new IllegalStateException("Bag changed.");
            remove(bag[pocket].after,item,first,key);
        }else if(action.equals("give")||action.equals("take")){
            if(at<0||expected.egg)throw new IllegalStateException("Choose a Pokémon.");
            byte[] record=Arrays.copyOfRange(party.before,at,at+100),logical=decrypt(record,expected.species);
            int held=half(logical,2);if(held!=expected.heldItem)throw new IllegalStateException("Held item changed.");
            if(action.equals("give")){
                int pocket=itemPocket(item);if(pocket==2||pocket>=6)throw new IllegalStateException("This item cannot be held.");
                if(slot(bag[pocket].before,item)<0)throw new IllegalStateException("Item is no longer in Bag.");
                remove(bag[pocket].after,item,1,key);
                if(held!=0){int oldPocket=itemPocket(held);if(oldPocket>=6)throw new IllegalStateException("Use the game for that held item.");add(bag[oldPocket].after,held,key);}
                half(logical,2,item);
            }else{
                if(held==0)throw new IllegalStateException("It holds no item.");
                int pocket=itemPocket(held);if(pocket>=6)throw new IllegalStateException("Use the game for that held item.");
                add(bag[pocket].after,held,key);half(logical,2,0);
            }
            encrypt(record,logical);System.arraycopy(record,0,party.after,at,100);
        }else if(action.equals("use")){
            if(at<0||expected.egg||expected.maxHp<1)
                throw new IllegalStateException("Choose a Pokémon that can use this item.");
            Medicine effect=verifiedMedicine(item);
            int status=expected.status;
            if(effect.kind==REVIVE||effect.kind==MAX_REVIVE){
                if(expected.hp!=0)throw new IllegalStateException("It has no effect.");
                half(party.after,at+86,effect.kind==MAX_REVIVE?expected.maxHp:
                        Math.max(1,expected.maxHp/2));
            }else if(effect.kind==HEAL||effect.kind==FULL_RESTORE){
                if(expected.hp==0||expected.hp==expected.maxHp&&
                   (effect.kind!=FULL_RESTORE||(status&255)==0))
                    throw new IllegalStateException("It has no effect.");
                half(party.after,at+86,effect.amount==255?expected.maxHp:
                        Math.min(expected.maxHp,expected.hp+effect.amount));
                if(effect.kind==FULL_RESTORE)word(party.after,at+80,0);
            }else{
                int mask=effect.kind==POISON?0x88:effect.kind==PARALYSIS?0x40:
                        effect.kind==BURN?0x10:effect.kind==FREEZE?0x20:
                        effect.kind==SLEEP?0x7:0xff;
                if((status&mask)==0)throw new IllegalStateException("It has no effect.");
                word(party.after,at+80,status&~mask);
            }
            remove(bag[effect.pocket].after,item,1,key);
        }else throw new IllegalStateException("Use this item in the game's Bag on the lower screen.");
        if((u(read(0x03003719L,1),0)&2)!=0||u(read(COUNT,1),0)!=count||!Arrays.equals(savePointer,read(SAVE2,4))||
           !Arrays.equals(layout,read(BAG,64))||!Arrays.equals(keyBytes,read(save2+0xac,4)))
            throw new IllegalStateException("Game state changed. Try again.");
        commit(changes);
        return action.equals("switch")?"Party order changed.":action.equals("toss")?"Item tossed.":
            action.equals("give")?"Item given.":action.equals("take")?"Item taken.":
            medicine(item).name+" used.";
    }
    @Override public void close(){memory.close();}
}
