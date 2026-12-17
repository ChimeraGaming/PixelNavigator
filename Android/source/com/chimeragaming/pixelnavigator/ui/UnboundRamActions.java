package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.lang.reflect.Method;
import java.util.*;

/** Field inventory and party operations for the audited 2.1.1.1 cartridges. */
public final class UnboundRamActions implements AutoCloseable {
    public interface Memory {byte[] read(long at,int size)throws Exception;void write(long at,byte[] value)throws Exception;void close();}
    private final Memory memory;
    private static final long PARTY=0x02024284L,COUNT=0x02024029L,POCKETS=0x0203988cL;
    private static final int[] CAPACITY={450,75,50,128,75};
    public UnboundRamActions(Context context)throws Exception {
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class),close=client.getClass().getMethod("close");
        memory=new Memory(){public byte[] read(long at,int size)throws Exception{return (byte[])read.invoke(client,at,size);}public void write(long at,byte[] value)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,at,value)))throw new IllegalStateException("RAM update failed.");}public void close(){try{close.invoke(client);}catch(Exception ignored){}}};
    }
    public UnboundRamActions(Memory memory){this.memory=memory;}
    private byte[] read(long at,int size)throws Exception {byte[] value=memory.read(at,size);if(value==null||value.length!=size)throw new IllegalStateException("Waiting for game RAM.");return value;}
    private static int u(byte[] a,int n){return a[n]&255;}
    private static int half(byte[] a,int n){return u(a,n)|u(a,n+1)<<8;}
    private static long word(byte[] a,int n){return (half(a,n)&65535L)|((long)half(a,n+2)<<16);}
    private static void half(byte[] a,int n,int value){a[n]=(byte)value;a[n+1]=(byte)(value>>8);}
    private void guard()throws Exception {
        // Original English or French item table and native field/script routines.
        byte[] name=read(0x08876200L+86*44L,14);
        boolean english=Arrays.equals(name,new byte[]{(byte)204,(byte)217,(byte)228,(byte)217,(byte)224,(byte)255,0,0,0,0,0,0,0,0});
        boolean french=Arrays.equals(name,new byte[]{(byte)204,(byte)217,(byte)228,(byte)227,(byte)233,(byte)231,(byte)231,(byte)217,(byte)255,0,0,0,0,0});
        if((!english&&!french)||word(read(0x08069960L,4),0)!=0x03000f9cL||word(read(0x08a003d0L,4),0)!=0x0203c748L)throw new IllegalStateException("This cartridge layout is unavailable.");
        byte[] callbacks=read(0x030030f4L,12);
        if(word(callbacks,0)!=0x080565b5L||word(callbacks,8)!=0x08056a15L||u(read(0x03000f9cL,1),0)!=0||word(read(0x02023bccL,4),0)!=0)throw new IllegalStateException("Wait for the field and close the game menu.");
    }
    private final class Change {
        final long at;final byte[] before,after;
        Change(long at,int size)throws Exception{this.at=at;before=read(at,size);after=before.clone();}
        boolean changed(){return !Arrays.equals(before,after);}
    }
    private static final class Write {
        final long at;final byte[] before,after;
        Write(Change change,int start,int end){at=change.at+start;before=Arrays.copyOfRange(change.before,start,end);after=Arrays.copyOfRange(change.after,start,end);}
    }
    private static int mon(byte[] records,PokemonRamReader.Mon expected,int count){
        if(expected==null||expected.slot<0||expected.slot>=count)throw new IllegalStateException("Party changed.");int at=expected.slot*100;
        if(word(records,at)!=expected.personality||word(records,at+4)!=expected.otId||(half(records,at+32)&2047)!=expected.species||u(records,at+84)!=expected.level)throw new IllegalStateException("Party changed.");return at;
    }
    private static void swap(byte[] a,int first,int second,int size){for(int n=0;n<size;n++){byte v=a[first+n];a[first+n]=a[second+n];a[second+n]=v;}}
    private static int stack(byte[] slots,int id){for(int n=0;n<slots.length;n+=4)if(half(slots,n)==id)return n;return -1;}
    private static void remove(byte[] slots,int id,int amount,int key){int at=stack(slots,id);if(at<0)throw new IllegalStateException("Item is no longer here.");int quantity=half(slots,at+2)^key;if(amount<1||amount>quantity)throw new IllegalStateException("Bag changed.");if(amount<quantity){half(slots,at+2,(quantity-amount)^key);return;}System.arraycopy(slots,at+4,slots,at,slots.length-at-4);half(slots,slots.length-4,0);half(slots,slots.length-2,key);}
    private static void add(byte[] slots,int id,int key){int at=stack(slots,id);if(at>=0){int quantity=half(slots,at+2)^key;if(quantity>=999)throw new IllegalStateException("That stack is full.");half(slots,at+2,(quantity+1)^key);return;}at=stack(slots,0);if(at<0)throw new IllegalStateException("The Bag is full.");half(slots,at,id);half(slots,at+2,1^key);}
    private int pocket(int id)throws Exception {if(id<1||id>728)throw new IllegalStateException("Unknown item.");byte[] row=read(0x08876200L+id*44L,44);if(half(row,14)<1||half(row,14)>728||u(row,26)<1||u(row,26)>5)throw new IllegalStateException("Unknown item.");return u(row,26)-1;}
    private byte[] itemName(int id)throws Exception{
        long at=0x08876200L+id*44L;byte[] row=read(at,44);long pointer=word(row,0);return pointer>=0x08000000L&&pointer<0x0a000000L?read(pointer,64):row;
    }
    private static int compareName(byte[] a,byte[] b){for(int n=0;n<Math.min(a.length,b.length);n++){int x=u(a,n),y=u(b,n);if(x==255||y==255)return x==y?0:x==255?-1:1;if(x!=y)return Integer.compare(x,y);}return 0;}
    public synchronized String apply(String action,PokemonRamReader.Mon expected,int item,int first,int second)throws Exception {
        guard();int count=u(read(COUNT,1),0);if(count>6)throw new IllegalStateException("Party changed.");
        Change party=new Change(PARTY,count*100),layout=new Change(POCKETS,40);List<Change> changes=new ArrayList<>();changes.add(party);changes.add(layout);
        Change[] bags=new Change[5];Integer key=null;
        for(int p=0;p<5;p++){long pointer=word(layout.before,p*8);int capacity=half(layout.before,p*8+4);if(capacity!=CAPACITY[p]||pointer<0x02000000L||pointer+capacity*4>0x02040000L)throw new IllegalStateException("Bag changed.");bags[p]=new Change(pointer,capacity*4);changes.add(bags[p]);for(int n=0;n<bags[p].before.length;n+=4)if(half(bags[p].before,n)==0){int zero=half(bags[p].before,n+2);if(key!=null&&key!=zero)throw new IllegalStateException("Bag changed.");key=zero;}}
        if(key==null)throw new IllegalStateException("Waiting for a complete Bag.");int at=expected==null?-1:mon(party.before,expected,count);
        if(at<0&&(action.equals("move")||action.equals("switch")||action.equals("give")||action.equals("take")||action.equals("teach")))throw new IllegalStateException("Choose a Pokémon.");
        if(at>=0&&expected.egg&&!action.equals("switch"))throw new IllegalStateException("It has no effect on an Egg.");
        if(action.equals("register")){
            if(pocket(item)!=1||stack(bags[1].before,item)<0)throw new IllegalStateException("Cannot register that item.");
            long save=word(read(0x03005008L,4),0);if(save<0x02000000L||save+0x3d30>0x02040000L||word(read(0x089f4038L,4),0)!=0x3d24L)throw new IllegalStateException("Registered items unavailable.");
            Change registered=new Change(save+0x3d24,12);changes.add(registered);int found=-1,empty=-1;
            for(int n=0;n<6;n++){int id=half(registered.before,n*2);if(id==item)found=n;if(id==0&&empty<0)empty=n;}
            if(found>=0){System.arraycopy(registered.after,(found+1)*2,registered.after,found*2,(5-found)*2);half(registered.after,10,0);}
            else{if(empty<0){System.arraycopy(registered.after,2,registered.after,0,10);empty=5;}half(registered.after,empty*2,item);}
        }else if(action.equals("sort")){
            if(first<0||first>=5||second<0||second>2)throw new IllegalStateException("Choose a pocket and sort order.");
            Change bag=bags[first];List<Integer> slots=new ArrayList<>();Map<Integer,byte[]> names=new HashMap<>();Map<Integer,Integer> types=new HashMap<>();
            if(word(read(0x089f335cL,4),0)!=0x08a7b77cL)throw new IllegalStateException("Item sorting unavailable.");
            for(int n=0;n<bag.before.length;n+=4){int id=half(bag.before,n);if(id==0)continue;if(pocket(id)!=first)throw new IllegalStateException("Bag changed.");slots.add(n);names.put(id,itemName(id));types.put(id,u(read(0x08a7b77cL+id*2L,1),0));}
            final int sortKey=key,order=second;slots.sort((a,b)->{int ia=half(bag.before,a),ib=half(bag.before,b),comparison=order==1?Integer.compare(types.get(ia),types.get(ib)):order==2?Integer.compare(half(bag.before,a+2)^sortKey,half(bag.before,b+2)^sortKey):0;return comparison!=0?comparison:compareName(names.get(ia),names.get(ib));});
            for(int n=0;n<bag.after.length;n+=4){half(bag.after,n,0);half(bag.after,n+2,key);}for(int n=0;n<slots.size();n++)System.arraycopy(bag.before,slots.get(n),bag.after,n*4,4);
        }else if(action.equals("shiny")){
            int species=half(party.before,at+32)&2047;
            if((species!=246&&species!=398&&species!=496)||u(party.before,at+69)!=133||(half(party.before,at+70)&127)!=10||(word(party.before,at+72)&0x40000000L)!=0)throw new IllegalStateException("This is not the original starter.");
            long trainerSave=word(read(0x0300500cL,4),0);
            if(trainerSave<0x02000000L||trainerSave+14>0x02040000L||word(read(trainerSave+10,4),0)!=expected.otId)throw new IllegalStateException("Starter trainer changed.");
            long original=word(party.before,at),trainer=word(party.before,at+4),replacement=((original>>>16)^(original&65535)^(trainer>>>16)^(trainer&65535))<8?original:-1;
            for(int upper=0;upper<256&&replacement<0;upper++)for(int shiny=0;shiny<8;shiny++){
                int low=(upper<<8)|((int)original&255),high=low^(int)(trainer&65535)^(int)(trainer>>>16)^shiny;
                long candidate=((long)high<<16)|low;
                if(candidate%25==original%25&&candidate%10==original%10){replacement=candidate;break;}
            }
            if(replacement<0)throw new IllegalStateException("Starter personality unavailable.");
            for(int n=0;n<4;n++)party.after[at+n]=(byte)(replacement>>>(n*8));
            half(party.after,at+30,half(party.before,at+30)&~0x4000);
            long ivs=word(party.before,at+72)|0x3fffffffL;
            for(int n=0;n<4;n++)party.after[at+72+n]=(byte)(ivs>>>(n*8));
        }else if(action.equals("move")){
            if(first<0||first>3||second<0||second>3||half(party.before,at+44+first*2)==0||half(party.before,at+44+second*2)==0)throw new IllegalStateException("Choose two moves.");
            for(int n=0;n<4;n++)if(half(party.before,at+44+n*2)!=expected.moves[n]||u(party.before,at+52+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");
            swap(party.after,at+44+first*2,at+44+second*2,2);swap(party.after,at+52+first,at+52+second,1);
            int bonuses=u(party.before,at+40),a=(bonuses>>(first*2))&3,b=(bonuses>>(second*2))&3;party.after[at+40]=(byte)((bonuses&~((3<<(first*2))|(3<<(second*2))))|(a<<(second*2))|(b<<(first*2)));
        }else if(action.equals("switch")){if(second<0||second>=count||word(party.before,second*100)!=Integer.toUnsignedLong(first)||half(party.before,second*100+32)%2048!=item)throw new IllegalStateException("Party changed.");swap(party.after,at,second*100,100);
        }else if(action.equals("give")||action.equals("take")){
            int held=half(party.before,at+34);if(held!=expected.heldItem)throw new IllegalStateException("Held item changed.");
            if(held>=121&&held<=132||item>=121&&item<=132)throw new IllegalStateException("Use the game for Mail.");
            if(action.equals("give")){int p=pocket(item);if(p==1||p==3)throw new IllegalStateException("Cannot give that item.");remove(bags[p].after,item,1,key);if(held!=0)add(bags[pocket(held)].after,held,key);half(party.after,at+34,item);}else{if(held==0)throw new IllegalStateException("No held item.");add(bags[pocket(held)].after,held,key);half(party.after,at+34,0);}
        }else if(action.equals("toss")){int p=pocket(item);byte[] row=read(0x08876200L+item*44L,44);if(p==1||u(row,24)!=0)throw new IllegalStateException("Cannot toss that item.");int pos=stack(bags[p].before,item);if(pos<0||second!=(half(bags[p].before,pos+2)^key))throw new IllegalStateException("Bag changed.");remove(bags[p].after,item,first,key);
        }else if(action.equals("teach")){
            if(pocket(item)!=3||stack(bags[3].before,item)<0||first<0||first>3)throw new IllegalStateException("Choose a TM and move slot.");
            byte[] row=read(0x08876200L+item*44L,44);int tm=u(row,25)-1;if(tm<0||tm>=128)throw new IllegalStateException("TM changed.");
            long table=word(read(0x08043c68L,4),0);if(table!=0x09650484L)throw new IllegalStateException("TM compatibility unavailable.");
            byte[] compatible=read(table+expected.species*16L,16);if((u(compatible,tm/8)&(1<<(tm%8)))==0)throw new IllegalStateException("It is not compatible.");
            int move=half(read(0x09a42b2aL+tm*2L,2),0);if(move<1||move>825)throw new IllegalStateException("TM changed.");
            for(int n=0;n<4;n++){if(half(party.before,at+44+n*2)!=expected.moves[n]||u(party.before,at+52+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");if(expected.moves[n]==move)throw new IllegalStateException("It already knows this move.");}
            if(second!=expected.moves[first])throw new IllegalStateException("Move slot changed.");
            half(party.after,at+44+first*2,move);party.after[at+52+first]=(byte)u(read(0x08a769afL+move*12L,12),4);party.after[at+40]=(byte)(u(party.before,at+40)&~(3<<(first*2)));
        }else if(action.equals("use")&&((item>=13&&item<=29)||item==38||item==39||(item>=133&&item<=142&&item!=138))){
            if(at<0)throw new IllegalStateException("Choose a Pokémon.");
            long pointer=word(read(0x08800ff0L+(item-13)*4L,4),0);if(pointer<0x08000000L||pointer+7>0x0a000000L)throw new IllegalStateException("Item effect unavailable.");byte[] effect=read(pointer,7);
            if(u(effect,0)!=0||u(effect,1)!=0||u(effect,2)!=0||u(effect,5)!=0||(u(effect,4)&~0x44)!=0||(u(effect,3)&~0x3f)!=0)throw new IllegalStateException("Item effect unavailable.");
            int hp=half(party.before,at+86),maximum=half(party.before,at+88),status=(int)word(party.before,at+80),healed=hp,cured=status;
            if(hp!=expected.hp||maximum!=expected.maxHp||status!=expected.status||maximum<1||hp>maximum)throw new IllegalStateException("Party changed.");
            boolean revive=(u(effect,4)&0x40)!=0;if(revive&&hp!=0||!revive&&hp==0)throw new IllegalStateException("It has no effect.");
            if((u(effect,4)&4)!=0){int amount=u(effect,6);healed=revive?(amount==255?maximum:Math.max(1,maximum/2)):amount==255?maximum:Math.min(maximum,hp+(amount==254?Math.max(1,maximum/4):amount));}
            int cure=u(effect,3);if((cure&0x20)!=0)cured&=~7;if((cure&0x10)!=0)cured&=~0x88;if((cure&8)!=0)cured&=~16;if((cure&4)!=0)cured&=~32;if((cure&2)!=0)cured&=~64;
            if(healed==hp&&cured==status)throw new IllegalStateException("It has no effect.");half(party.after,at+86,healed);for(int n=0;n<4;n++)party.after[at+80+n]=(byte)(cured>>>(n*8));remove(bags[pocket(item)].after,item,1,key);
        }else if(action.equals("use")&&((item>=34&&item<=37)||item==138||item==69||item==71)){
            if(at<0||first<0||first>3||expected.hp<=0)throw new IllegalStateException("Choose a Pokémon and move.");
            for(int n=0;n<4;n++)if(half(party.before,at+44+n*2)!=expected.moves[n]||u(party.before,at+52+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");
            boolean changed=false;
            for(int n=0;n<4;n++){
                if((item==34||item==35||item==138||item==69||item==71)&&n!=first)continue;
                int move=expected.moves[n];if(move==0)continue;int base=u(read(0x08a769afL+move*12L,12),4),bonuses=(u(party.before,at+40)>>(n*2))&3,maximum=base+base*bonuses/5,pp=u(party.before,at+52+n);
                if(base<1||base>64||pp>maximum)throw new IllegalStateException("Moves changed.");
                if(item==69||item==71){int next=item==71?3:bonuses+1;if(bonuses==3||base<=1)continue;int increase=base*next/5-base*bonuses/5;party.after[at+40]=(byte)((u(party.after,at+40)&~(3<<(n*2)))|(next<<(n*2)));party.after[at+52+n]=(byte)(pp+increase);changed=true;}
                else{int healed=Math.min(maximum,pp+((item==35||item==37)?maximum:10));if(healed!=pp){party.after[at+52+n]=(byte)healed;changed=true;}}
            }
            if(!changed)throw new IllegalStateException("It has no effect.");remove(bags[pocket(item)].after,item,1,key);
        }else if(action.equals("use")&&(item==83||item==84||item==86)){
            long save=word(read(0x03005008L,4),0);if(save<0x02000000L||save+0x1042>0x02040000L)throw new IllegalStateException("Save pointer changed.");
            Change effect=new Change(save+0x1040,2),last=new Change(0x0203c748L,2);if(half(effect.before,0)!=0)throw new IllegalStateException("Repel is still active.");int steps=u(read(0x08876200L+item*44L,44),19);if(steps!=100&&steps!=200&&steps!=250)throw new IllegalStateException("Repel effect unavailable.");half(effect.after,0,steps);half(last.after,0,item);changes.add(effect);changes.add(last);remove(bags[pocket(item)].after,item,1,key);
        }else throw new IllegalStateException("This item action is still being verified.");
        guard();if(u(read(COUNT,1),0)!=count)throw new IllegalStateException("Party changed.");
        for(Change change:changes)if(!Arrays.equals(change.before,read(change.at,change.before.length)))throw new IllegalStateException("Game state changed.");
        List<Write> writes=new ArrayList<>();
        for(Change change:changes)for(int start=0;start<change.before.length;){
            if(change.before[start]==change.after[start]){start++;continue;}
            int end=start+1;while(end<change.before.length&&end-start<32&&change.before[end]!=change.after[end])end++;
            writes.add(new Write(change,start,end));start=end;
        }
        List<Write> applied=new ArrayList<>();try{
            for(Write write:writes){guard();if(!Arrays.equals(write.before,read(write.at,write.before.length)))throw new IllegalStateException("Game state changed.");applied.add(write);memory.write(write.at,write.after);if(!Arrays.equals(write.after,read(write.at,write.after.length)))throw new IllegalStateException("RAM update changed.");}
        }catch(Exception failure){
            Collections.reverse(applied);for(Write write:applied){byte[] current=read(write.at,write.after.length);boolean owned=true;for(int n=0;n<current.length;n++)if(current[n]!=write.before[n]&&current[n]!=write.after[n]){owned=false;break;}if(owned)memory.write(write.at,write.before);}throw failure;
        }
        return action.equals("register")?"Registered items updated.":action.equals("sort")?"Items were sorted.":action.equals("move")?"Moves switched.":action.equals("teach")?"Learned the move.":action.equals("switch")?"Party switched.":action.equals("give")?"Item was given.":action.equals("take")?"Item was taken.":action.equals("toss")?"Tossed the items.":"Used the item.";
    }
    @Override public void close(){memory.close();}
}
