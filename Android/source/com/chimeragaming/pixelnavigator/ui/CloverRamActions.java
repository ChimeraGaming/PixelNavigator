package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Guarded Clover Bag and party edits. The game display is not controlled here. */
public final class CloverRamActions implements AutoCloseable {
    public interface Memory {byte[] read(long at,int size)throws Exception;void write(long at,byte[] value)throws Exception;void close();}
    private static final long COUNT=0x02024029L,PARTY=0x02024284L,LAYOUT=0x0203988cL,ITEMS=0x083db028L;
    private static final int[] CAPACITY={190,30,26,58,52};
    private static final int[][] ORDERS={
        {0,1,2,3},{0,1,3,2},{0,2,1,3},{0,2,3,1},{0,3,1,2},{0,3,2,1},
        {1,0,2,3},{1,0,3,2},{1,2,0,3},{1,2,3,0},{1,3,0,2},{1,3,2,0},
        {2,0,1,3},{2,0,3,1},{2,1,0,3},{2,1,3,0},{2,3,0,1},{2,3,1,0},
        {3,0,1,2},{3,0,2,1},{3,1,0,2},{3,1,2,0},{3,2,0,1},{3,2,1,0}
    };
    private final Memory memory;
    public CloverRamActions(Context context)throws Exception {
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class),close=client.getClass().getMethod("close");
        memory=new Memory(){public byte[] read(long at,int size)throws Exception{return (byte[])read.invoke(client,at,size);}public void write(long at,byte[] value)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,at,value)))throw new IllegalStateException("RAM update failed.");}public void close(){try{close.invoke(client);}catch(Exception ignored){}}};
    }
    public CloverRamActions(Memory value){memory=value;}
    private byte[] read(long at,int size)throws Exception{byte[] value=memory.read(at,size);if(value==null||value.length!=size)throw new IllegalStateException("Waiting for game RAM.");return value;}
    private static int u(byte[] value,int at){return value[at]&255;}
    private static int half(byte[] value,int at){return u(value,at)|u(value,at+1)<<8;}
    private static long word(byte[] value,int at){return (half(value,at)&65535L)|((long)half(value,at+2)<<16);}
    private static void half(byte[] value,int at,int number){value[at]=(byte)number;value[at+1]=(byte)(number>>8);}
    private static void word(byte[] value,int at,long number){for(int n=0;n<4;n++)value[at+n]=(byte)(number>>>(8*n));}
    private void guard()throws Exception{
        byte[] header=read(0x080001bcL,20);
        if(word(header,0)!=0x08254784L||word(header,12)!=ITEMS||word(header,16)!=0x08f44698L)throw new IllegalStateException("This Clover cartridge layout is unavailable.");
        byte[] callbacks=read(0x030030f4L,12);long first=word(callbacks,0),third=word(callbacks,8);
        boolean field=first==0x080565b5L&&third==0x08056a15L;
        boolean summary=first==0x08137ee9L&&third==0x0813817dL;
        boolean bag=first==0x08bff975L&&third==0x08107efdL;
        boolean berries=first==0x0813ce01L&&third==0x0813ce1dL;
        if(!field&&!summary&&!bag&&!berries)throw new IllegalStateException("Wait for a stable field or menu page.");
    }
    private static final class Change {
        final long at;final byte[] before,after;
        Change(long address,byte[] bytes){at=address;before=bytes;after=bytes.clone();}
        boolean changed(){return !Arrays.equals(before,after);}
    }
    private static final class Write {
        final long at;final byte[] before,after;
        Write(Change change,int start,int end){at=change.at+start;before=Arrays.copyOfRange(change.before,start,end);after=Arrays.copyOfRange(change.after,start,end);}
    }
    private static byte[] secure(byte[] record){
        long personality=word(record,0),key=personality^word(record,4);int[] order=ORDERS[(int)(personality%24)];
        byte[] logical=new byte[48];int checksum=0;
        for(int block=0;block<4;block++)for(int word=0;word<3;word++){
            long value=word(record,32+block*12+word*4)^key;
            checksum+=(int)(value&65535)+(int)((value>>>16)&65535);
            word(logical,order[block]*12+word*4,value);
        }
        if((checksum&65535)!=half(record,28))throw new IllegalStateException("Party record changed.");
        return logical;
    }
    private static void seal(byte[] record,byte[] logical){
        long personality=word(record,0),key=personality^word(record,4);int[] order=ORDERS[(int)(personality%24)];int checksum=0;
        for(int block=0;block<4;block++)for(int part=0;part<3;part++){
            long value=word(logical,order[block]*12+part*4);
            checksum+=(int)(value&65535)+(int)((value>>>16)&65535);
            word(record,32+block*12+part*4,value^key);
        }
        half(record,28,checksum&65535);
    }
    private static void swap(byte[] data,int first,int second,int length){for(int n=0;n<length;n++){byte value=data[first+n];data[first+n]=data[second+n];data[second+n]=value;}}
    private static int slot(byte[] data,int id){for(int n=0;n<data.length;n+=4)if(half(data,n)==id)return n;return -1;}
    private static void remove(byte[] data,int id,int amount,int key){int at=slot(data,id);if(at<0)throw new IllegalStateException("Item is no longer in the Bag.");int present=half(data,at+2)^key;if(amount<1||amount>present)throw new IllegalStateException("Bag changed.");if(amount<present){half(data,at+2,(present-amount)^key);return;}System.arraycopy(data,at+4,data,at,data.length-at-4);half(data,data.length-4,0);half(data,data.length-2,key);}
    private static void remove(byte[] data,int id,int key){remove(data,id,1,key);}
    private static void add(byte[] data,int id,int key){int at=slot(data,id);if(at>=0){int amount=half(data,at+2)^key;if(amount>=999)throw new IllegalStateException("That item stack is full.");half(data,at+2,(amount+1)^key);return;}at=slot(data,0);if(at<0)throw new IllegalStateException("The Bag is full.");half(data,at,id);half(data,at+2,1^key);}
    private int pocket(int item)throws Exception{
        if(item<1||item>1000)throw new IllegalStateException("Unknown item.");byte[] row=read(ITEMS+item*44L,44);
        int index=u(row,26)-1;if(half(row,14)!=item||index<0||index>=5)throw new IllegalStateException("Unknown item.");return index;
    }
    private static boolean healingItem(int item){return item>=13&&item<=33||item==38||item>=133&&item<=142;}
    private static boolean ppItem(int item){return item>=34&&item<=37||item==138;}
    private byte[] effect(int item)throws Exception{
        if(item<13||item>142)throw new IllegalStateException("This item has no party effect.");
        long pointer=word(read(0x082528bcL+(item-13)*4L,4),0);
        if(pointer<0x08000000L||pointer+7>0x09000000L)throw new IllegalStateException("Item effect unavailable.");
        return read(pointer,7);
    }
    private void use(int item,int first,PokemonRamReader.Mon expected,Change party,byte[] logical,Change[] bags,int key)throws Exception{
        int hp=half(party.before,86),maximum=half(party.before,88),status=(int)word(party.before,80);
        if(hp!=expected.hp||maximum!=expected.maxHp||status!=expected.status||maximum<1||hp>maximum)throw new IllegalStateException("Party changed.");
        if(healingItem(item)&&!ppItem(item)){
            byte[] value=effect(item);
            if(u(value,0)!=0||u(value,1)!=0||u(value,2)!=0||u(value,5)!=0||(u(value,4)&~0x44)!=0||(u(value,3)&~0x3f)!=0)throw new IllegalStateException("Item effect unavailable.");
            boolean revive=(u(value,4)&0x40)!=0;
            if(revive&&hp!=0||!revive&&hp==0)throw new IllegalStateException("It has no effect.");
            int healed=hp,cured=status;
            if((u(value,4)&4)!=0){int amount=u(value,6);healed=revive?(amount==255?maximum:Math.max(1,maximum/2)):amount==255?maximum:Math.min(maximum,hp+(amount==254?Math.max(1,maximum/4):amount));}
            int cure=u(value,3);
            if((cure&0x20)!=0)cured&=~7;if((cure&0x10)!=0)cured&=~0x88;if((cure&8)!=0)cured&=~16;if((cure&4)!=0)cured&=~32;if((cure&2)!=0)cured&=~64;
            if(healed==hp&&cured==status)throw new IllegalStateException("It has no effect.");
            half(party.after,86,healed);word(party.after,80,cured&0xffffffffL);
        }else if(ppItem(item)){
            byte[] value=effect(item);if(u(value,0)!=0||u(value,1)!=0||u(value,2)!=0||u(value,3)!=0||u(value,5)!=0||(u(value,4)&~0x18)!=0)throw new IllegalStateException("Item effect unavailable.");
            if(hp==0||first<0||first>3)throw new IllegalStateException("Choose a move.");
            boolean all=(u(value,4)&0x10)==0,changed=false;
            for(int n=0;n<4;n++){
                if(!all&&n!=first)continue;
                int move=half(logical,12+n*2);if(move==0)continue;
                if(move!=expected.moves[n]||u(logical,20+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");
                int base=u(read(0x08f44698L+move*12L,12),4),bonus=(u(logical,8)>>(n*2))&3,limit=base+base*bonus/5,prior=u(logical,20+n);
                if(base<1||base>64||prior>limit)throw new IllegalStateException("Moves changed.");
                int recovered=Math.min(limit,prior+(u(value,6)==255?limit:u(value,6)));
                if(recovered!=prior){logical[20+n]=(byte)recovered;changed=true;}
            }
            if(!changed)throw new IllegalStateException("It has no effect.");
        }else throw new IllegalStateException("Use this item in the game.");
        remove(bags[pocket(item)].after,item,key);
    }
    private void commit(List<Change> changes,int count,Change party,boolean switchParty)throws Exception{
        guard();if(u(read(COUNT,1),0)!=count)throw new IllegalStateException("Party changed.");
        for(Change change:changes)if(!Arrays.equals(change.before,read(change.at,change.before.length)))throw new IllegalStateException("Game state changed.");
        List<Write> writes=new ArrayList<>();
        for(Change change:changes){if(!change.changed())continue;
            if(switchParty){writes.add(new Write(change,0,100));continue;}
            int start=0;
            if(change==party){if(!Arrays.equals(Arrays.copyOfRange(change.before,28,80),Arrays.copyOfRange(change.after,28,80)))writes.add(new Write(change,28,80));start=80;}
            for(int at=start;at<change.before.length;){if(change.before[at]==change.after[at]){at++;continue;}int end=at+1;while(end<change.before.length&&end-at<32&&change.before[end]!=change.after[end])end++;writes.add(new Write(change,at,end));at=end;}}
        List<Write> applied=new ArrayList<>();try{
            for(Write write:writes){guard();if(!Arrays.equals(write.before,read(write.at,write.before.length)))throw new IllegalStateException("Game state changed.");applied.add(write);memory.write(write.at,write.after);if(!Arrays.equals(write.after,read(write.at,write.after.length)))throw new IllegalStateException("RAM update changed.");}
        }catch(Exception failure){Collections.reverse(applied);for(Write write:applied){byte[] current=read(write.at,write.after.length);if(Arrays.equals(current,write.after))memory.write(write.at,write.before);}throw failure;}
    }
    private String bagAction(String action,int item,int first,int second)throws Exception{
        int count=u(read(COUNT,1),0),index=pocket(item);if(count>6)throw new IllegalStateException("Party changed.");
        byte[] row=read(ITEMS+item*44L,44),layout=read(LAYOUT,40);List<Change> changes=new ArrayList<>();Change[] bags=new Change[5];Integer key=null;
        for(int p=0;p<5;p++){
            long pointer=word(layout,p*8);int capacity=half(layout,p*8+4);
            if(capacity!=CAPACITY[p]||pointer<0x02000000L||pointer+capacity*4>0x02040000L||u(layout,p*8+6)!=0||u(layout,p*8+7)!=0)throw new IllegalStateException("Bag layout changed.");
            bags[p]=new Change(pointer,read(pointer,capacity*4));changes.add(bags[p]);
            for(int n=0;n<bags[p].before.length;n+=4)if(half(bags[p].before,n)==0){int zero=half(bags[p].before,n+2);if(key!=null&&key!=zero)throw new IllegalStateException("Bag changed.");key=zero;}
        }
        if(key==null||!Arrays.equals(layout,read(LAYOUT,40)))throw new IllegalStateException("Bag changed.");
        int at=slot(bags[index].before,item);if(at<0)throw new IllegalStateException("Item is no longer in the Bag.");
        if(action.equals("toss")){
            if(index==1||u(row,24)!=0)throw new IllegalStateException("That item cannot be tossed.");
            if(second!=(half(bags[index].before,at+2)^key))throw new IllegalStateException("Bag changed.");
            remove(bags[index].after,item,first,key);
        }else if(action.equals("register")){
            if(index!=1)throw new IllegalStateException("Only Key Items can be registered.");
            long save=word(read(0x03005008L,4),0);
            if(save<0x02000000L||save+0x1e00>0x02040000L||word(layout,0)!=save+0x1850)throw new IllegalStateException("Save layout changed.");
            Change registered=new Change(save+0x296,read(save+0x296,2));changes.add(registered);
            int previous=half(registered.before,0);
            if(previous!=0&&slot(bags[1].before,previous)<0)throw new IllegalStateException("Registered item changed.");
            half(registered.after,0,previous==item?0:item);
        }else throw new IllegalStateException("This Bag action is unavailable.");
        commit(changes,count,null,false);
        return action.equals("register")?"Registered item updated.":"Tossed the items.";
    }
    public synchronized String apply(String action,PokemonRamReader.Mon expected,int item,int first,int second)throws Exception{
        guard();if(action.equals("register")||action.equals("toss"))return bagAction(action,item,first,second);
        int count=u(read(COUNT,1),0);if(count<1||count>6||expected==null||expected.slot<0||expected.slot>=count)throw new IllegalStateException("Party changed.");
        long address=PARTY+expected.slot*100L;Change party=new Change(address,read(address,100));
        if(word(party.before,0)!=expected.personality||word(party.before,4)!=expected.otId||u(party.before,84)!=expected.level)throw new IllegalStateException("Party changed.");
        byte[] logical=secure(party.before);
        if(half(logical,0)!=expected.species||half(logical,2)!=expected.heldItem)throw new IllegalStateException("Party changed.");
        if(expected.egg&&!action.equals("switch"))throw new IllegalStateException("This action is not available for an Egg.");
        List<Change> changes=new ArrayList<>();changes.add(party);
        if(action.equals("switch")){
            if(second<0||second>=count||second==expected.slot)throw new IllegalStateException("Choose another party member.");
            Change other=new Change(PARTY+second*100L,read(PARTY+second*100L,100));
            if(half(secure(other.before),0)==0)throw new IllegalStateException("Party changed.");
            System.arraycopy(other.before,0,party.after,0,100);
            System.arraycopy(party.before,0,other.after,0,100);
            changes.add(other);
        }else if(action.equals("move")){
            if(first<0||first>3||second<0||second>3||first==second||half(logical,12+first*2)==0||half(logical,12+second*2)==0)throw new IllegalStateException("Choose two learned moves.");
            for(int n=0;n<4;n++)if(half(logical,12+n*2)!=expected.moves[n]||u(logical,20+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");
            swap(logical,12+first*2,12+second*2,2);swap(logical,20+first,20+second,1);
            int bonuses=u(logical,8),a=(bonuses>>(first*2))&3,b=(bonuses>>(second*2))&3;
            logical[8]=(byte)((bonuses&~((3<<(first*2))|(3<<(second*2))))|(a<<(second*2))|(b<<(first*2)));
        }else if(action.equals("give")||action.equals("take")){
            int held=half(logical,2);
            if((held>=121&&held<=132)||(item>=121&&item<=132))throw new IllegalStateException("Use the game for Mail.");
            byte[] layout=read(LAYOUT,40);Change[] bags=new Change[5];Integer key=null;
            for(int p=0;p<5;p++){
                long pointer=word(layout,p*8);int capacity=half(layout,p*8+4);
                if(capacity!=CAPACITY[p]||pointer<0x02000000L||pointer+capacity*4>0x02040000L||u(layout,p*8+6)!=0||u(layout,p*8+7)!=0)throw new IllegalStateException("Bag layout changed.");
                bags[p]=new Change(pointer,read(pointer,capacity*4));changes.add(bags[p]);
                for(int n=0;n<bags[p].before.length;n+=4)if(half(bags[p].before,n)==0){int zero=half(bags[p].before,n+2);if(key!=null&&key!=zero)throw new IllegalStateException("Bag changed.");key=zero;}
            }
            if(key==null||!Arrays.equals(layout,read(LAYOUT,40)))throw new IllegalStateException("Bag changed.");
            if(action.equals("give")){
                int index=pocket(item);if(index==1||index==3)throw new IllegalStateException("That item cannot be held.");
                remove(bags[index].after,item,key);if(held!=0)add(bags[pocket(held)].after,held,key);half(logical,2,item);
            }else{
                if(held==0)throw new IllegalStateException("This Pokémon holds no item.");
                add(bags[pocket(held)].after,held,key);half(logical,2,0);
            }
        }else if(action.equals("use")){
            byte[] layout=read(LAYOUT,40);Change[] bags=new Change[5];Integer key=null;
            for(int p=0;p<5;p++){
                long pointer=word(layout,p*8);int capacity=half(layout,p*8+4);
                if(capacity!=CAPACITY[p]||pointer<0x02000000L||pointer+capacity*4>0x02040000L||u(layout,p*8+6)!=0||u(layout,p*8+7)!=0)throw new IllegalStateException("Bag layout changed.");
                bags[p]=new Change(pointer,read(pointer,capacity*4));changes.add(bags[p]);
                for(int n=0;n<bags[p].before.length;n+=4)if(half(bags[p].before,n)==0){int zero=half(bags[p].before,n+2);if(key!=null&&key!=zero)throw new IllegalStateException("Bag changed.");key=zero;}
            }
            if(key==null||!Arrays.equals(layout,read(LAYOUT,40)))throw new IllegalStateException("Bag changed.");
            use(item,first,expected,party,logical,bags,key);
        }else throw new IllegalStateException("This Clover action is unavailable.");
        if(!action.equals("switch"))seal(party.after,logical);
        commit(changes,count,party,action.equals("switch"));
        return action.equals("switch")?"Party order changed.":action.equals("move")?"Moves switched.":action.equals("give")?"Item was given.":action.equals("take")?"Item was taken.":"Used the item.";
    }
    @Override public void close(){memory.close();}
}
