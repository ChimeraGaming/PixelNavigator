package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.lang.reflect.Method;
import java.util.*;

/** Native Monomyth 1.0 inventory and party transactions. */
public final class MonomythRamActions implements AutoCloseable {
    public interface Memory {byte[] read(long at,int size)throws Exception;void write(long at,byte[] value)throws Exception;void close();}
    public interface BatchMemory extends Memory {byte[][] read(long[] addresses,int[] lengths)throws Exception;}
    private static final Object ACTION_LOCK=new Object();
    private static final long COUNT=0x02025905L,PARTY=0x02025908L,SAVES=0x03001240L,BAG=0x0203c18cL,ITEMS=0x089f15ccL;
    private static final int[] CAPACITY={50,50,50,50,59,61,40,30},OFFSETS={0x49c,0x564,0x6f4,0x62c,0x85c,0x948,0x7bc,0xa3c};
    // Preserve native Key/TM Toss availability and packed important-item restrictions in every pouch.
    private static final long[] IMPORTANT={0x0000000000000000L,0x0500000000000000L,0x0000000000000000L,0x0000000000000000L,0x0100000000000000L,0xffffffffffffffffL,0x5ff3ff01026100ffL};
    private final Memory memory;
    private boolean starterRomVerified;
    private long starterSave2;
    public MonomythRamActions(Context context)throws Exception{this(clientMemory(Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance(),true));}
    public MonomythRamActions(Memory memory){this.memory=memory;}
    public static MonomythRamActions withClient(Object client)throws Exception{return new MonomythRamActions(clientMemory(client,false));}
    public static Object starterPoller(Object client)throws Exception{
        final MonomythRamActions actions=withClient(client);Class<?> function=Class.forName("kotlin.jvm.functions.Function1");Object unit=Class.forName("kotlin.Unit").getField("INSTANCE").get(null);
        return java.lang.reflect.Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(proxy,method,args)->{
            if(method.getName().equals("invoke")){if(args!=null&&args.length==1&&Boolean.TRUE.equals(args[0]))try{actions.enforceStarter();}catch(Exception unavailable){}return unit;}
            if(method.getName().equals("hashCode"))return System.identityHashCode(proxy);if(method.getName().equals("equals"))return proxy==args[0];return "Monomyth native shiny starter";
        });
    }
    private static Memory clientMemory(Object client,boolean owned)throws Exception{
        Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class),close=client.getClass().getMethod("close");
        Method batch=null;try{batch=client.getClass().getMethod("readBatch",List.class,long.class);}catch(NoSuchMethodException absent){}final Method batchMethod=batch;
        return new BatchMemory(){public byte[] read(long at,int size)throws Exception{return (byte[])read.invoke(client,at,size);}
            public byte[][] read(long[] addresses,int[] lengths)throws Exception{byte[][] result=new byte[addresses.length][];if(batchMethod==null){for(int n=0;n<result.length;n++)result[n]=read(addresses[n],lengths[n]);return result;}Class<?> pair=Class.forName("kotlin.Pair");java.lang.reflect.Constructor<?> constructor=pair.getConstructor(Object.class,Object.class);List<Object> ranges=new ArrayList<>();for(int n=0;n<addresses.length;n++)ranges.add(constructor.newInstance(Long.valueOf(addresses[n]),Integer.valueOf(lengths[n])));Map<?,?> values=(Map<?,?>)batchMethod.invoke(client,ranges,Long.valueOf(250));for(int n=0;n<addresses.length;n++)result[n]=values==null?null:(byte[])values.get(Long.valueOf(addresses[n]));return result;}
            public void write(long at,byte[] value)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,at,value)))throw new IllegalStateException("Game RAM update failed.");}public void close(){if(owned)try{close.invoke(client);}catch(Exception ignored){}}};
    }
    private byte[] read(long at,int length)throws Exception{byte[] result=memory.read(at,length);if(result==null||result.length!=length)throw new IllegalStateException("Waiting for Monomyth game data.");return result;}
    private byte[][] readBatch(long[] addresses,int[] lengths)throws Exception{byte[][] data;if(memory instanceof BatchMemory)data=((BatchMemory)memory).read(addresses,lengths);else{data=new byte[addresses.length][];for(int n=0;n<data.length;n++)data[n]=read(addresses[n],lengths[n]);}if(data==null||data.length!=addresses.length)throw new IllegalStateException("Waiting for Monomyth game data.");for(int n=0;n<data.length;n++)if(data[n]==null||data[n].length!=lengths[n])throw new IllegalStateException("Waiting for Monomyth game data.");return data;}
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static long word(byte[] data,int at){return (half(data,at)&65535L)|((long)half(data,at+2)<<16);}
    private static void half(byte[] data,int at,int number){data[at]=(byte)number;data[at+1]=(byte)(number>>>8);}
    private static void word(byte[] data,int at,long number){for(int n=0;n<4;n++)data[at+n]=(byte)(number>>>(n*8));}
    private static boolean ram(long at,int size){return at>=0x02000000L&&at+size<=0x02040000L;}
    private static boolean rom(long at,int size){return at>=0x08000000L&&at+size<=0x0a000000L;}
    private void guard()throws Exception{
        if(!Arrays.equals(read(0x080000acL,4),new byte[]{77,79,78,69})||!Arrays.equals(read(0x08056d3aL,16),new byte[]{98,104,35,104,(byte)210,32,(byte)192,0,88,64,7,33,(byte)200,65,21,24}))throw new IllegalStateException("This Monomyth cartridge version is unavailable.");
        byte[] main=read(0x02020600L,40),script=read(0x0203bf64L,4);
        if((u(main,1)&0x22)!=0||word(main,24)!=0x08076971L||word(main,28)!=0x08076c7dL||u(script,0)!=2||u(script,3)!=0)throw new IllegalStateException("Wait for the field and close the game's menu or dialogue.");
    }
    private static final class Change{
        final long at;final byte[] before,after;
        Change(long at,byte[] data){this.at=at;before=data;after=data.clone();}
        boolean changed(){return !Arrays.equals(before,after);}
    }
    private static final class Write{
        final long at;final byte[] before,after;
        Write(Change change,int first,int end){at=change.at+first;before=Arrays.copyOfRange(change.before,first,end);after=Arrays.copyOfRange(change.after,first,end);}
    }
    private final class Session{
        final byte[] pointers,keyBytes,layout;final long save,save2;final int key,count;final List<Change> changes=new ArrayList<>();final Change party,free,registered,registeredExtra;final Change[] pockets=new Change[8];
        Session()throws Exception{
            guard();pointers=read(SAVES,8);save=word(pointers,0);save2=word(pointers,4);if(!ram(save,0x3c10)||!ram(save2,0x44))throw new IllegalStateException("Waiting for Monomyth save data.");
            count=u(read(COUNT,1),0);if(count>6)throw new IllegalStateException("Party changed.");party=count==0?null:new Change(PARTY,read(PARTY,count*100));if(party!=null){changes.add(party);for(int n=0;n<count;n++)if(MonomythPokemonCodec.decode(Arrays.copyOfRange(party.before,n*100,n*100+100))==null)throw new IllegalStateException("Party changed.");}
            keyBytes=read(save2+0x40,4);key=half(keyBytes,0);layout=read(BAG,64);
            for(int p=0;p<8;p++){if(word(layout,p*8)!=save+OFFSETS[p]||word(layout,p*8+4)!=CAPACITY[p])throw new IllegalStateException("Monomyth Bag layout changed.");pockets[p]=new Change(save+OFFSETS[p],read(save+OFFSETS[p],CAPACITY[p]*4));changes.add(pockets[p]);}
            free=new Change(save+0xab4,read(save+0xab4,100));registered=new Change(save+0x49a,read(save+0x49a,2));registeredExtra=new Change(save+0x3b58,read(save+0x3b58,14));changes.add(free);changes.add(registered);changes.add(registeredExtra);validateBag();stable();
        }
        void stable()throws Exception{guard();if(!Arrays.equals(pointers,read(SAVES,8))||!Arrays.equals(keyBytes,read(save2+0x40,4))||!Arrays.equals(layout,read(BAG,64))||u(read(COUNT,1),0)!=count)throw new IllegalStateException("Game state changed. Try again.");}
        void validateBag()throws Exception{
            Set<Integer> members=new HashSet<>();for(int i=0;i<100;i+=2){int id=half(free.before,i);if(id!=0&&(id>446||!members.add(id)))throw new IllegalStateException("Free Space changed.");}
            for(int p=0;p<8;p++)for(int at=0;at<pockets[p].before.length;at+=4){byte[] data=pockets[p].before;int id=half(data,at),quantity=half(data,at+2)^key;if(id==0){if(quantity!=0)throw new IllegalStateException("Bag changed.");continue;}if(id>446||quantity<1||quantity>(p==5?999:99)||(members.contains(id)?7:pocket(id))!=p)throw new IllegalStateException("Bag changed.");}
        }
        int pocketOf(int item)throws Exception{return index(free.after,item,2)>=0?7:pocket(item);}
        int expectedMon(PokemonRamReader.Mon expected)throws Exception{
            if(expected==null||expected.slot<0||expected.slot>=count||party==null)throw new IllegalStateException("Choose a current party member.");int at=expected.slot*100;byte[] raw=Arrays.copyOfRange(party.before,at,at+100);MonomythPokemonCodec.Record mon=MonomythPokemonCodec.decode(raw);
            byte[] selected=null;try{selected=(byte[])expected.getClass().getField("nativeRecord").get(expected);}catch(NoSuchFieldException absent){}if(selected!=null&&!Arrays.equals(raw,selected))throw new IllegalStateException("Party changed. Choose the Pokémon again.");
            if(mon==null||mon.personality!=expected.personality||mon.otId!=expected.otId||mon.species!=expected.species||mon.level!=expected.level||half(mon.secure,2)!=expected.heldItem)throw new IllegalStateException("Party changed. Choose the Pokémon again.");return at;
        }
        byte[] secure(int at){return MonomythPokemonCodec.decode(Arrays.copyOfRange(party.before,at,at+100)).secure.clone();}
        void seal(int at,byte[] clear){byte[] raw=MonomythPokemonCodec.encode(Arrays.copyOfRange(party.before,at,at+100),clear);System.arraycopy(raw,0,party.after,at,100);}
        void remove(int item,int amount)throws Exception{int p=pocketOf(item);removeSlots(pockets[p].after,item,amount,key);}
        void add(int item,int amount)throws Exception{int p=pocketOf(item);addSlots(pockets[p].after,item,amount,key,p==5?999:99);}
        void commit(boolean wholeParty)throws Exception{
            stable();for(Change change:changes)if(!Arrays.equals(change.before,read(change.at,change.before.length)))throw new IllegalStateException("Game state changed. Try again.");
            List<Write> writes=new ArrayList<>();for(Change change:changes){if(!change.changed())continue;if(change==party&&wholeParty){writes.add(new Write(change,0,change.after.length));continue;}
                int start=0;while(start<change.after.length&&change.before[start]==change.after[start])start++;int end=change.after.length;while(end>start&&change.before[end-1]==change.after[end-1])end--;
                if(change==party){start=(start/100)*100+28;end=Math.max(end,start+52);}else if(change!=registered&&change!=registeredExtra){start=(start/4)*4;end=Math.min(change.after.length,(end+3)/4*4);}writes.add(new Write(change,start,end));}
            List<Write> applied=new ArrayList<>();try{for(Write write:writes){stable();if(!Arrays.equals(write.before,read(write.at,write.before.length)))throw new IllegalStateException("Game changed while updating. Try again.");applied.add(write);memory.write(write.at,write.after);if(!Arrays.equals(write.after,read(write.at,write.after.length)))throw new IllegalStateException("Game did not accept the update.");}stable();for(Change change:changes)if(!Arrays.equals(change.after,read(change.at,change.after.length)))throw new IllegalStateException("Game changed while updating.");}
            catch(Exception failure){boolean restored=true;Collections.reverse(applied);for(Write write:applied)try{byte[] current=read(write.at,write.after.length);if(Arrays.equals(current,write.after)){memory.write(write.at,write.before);if(!Arrays.equals(write.before,read(write.at,write.before.length)))restored=false;}else if(!Arrays.equals(current,write.before))restored=false;}catch(Exception rollback){restored=false;}if(!restored)throw new IllegalStateException("Game state changed during the action. Check the game before trying again.",failure);throw failure;}
        }
    }
    private byte[] item(int id)throws Exception{if(id<1||id>446)throw new IllegalStateException("Unknown native item.");return read(ITEMS+id*32L,32);}
    private int pocket(int id)throws Exception{int pocket=u(item(id),3)>>>3;if(pocket<1||pocket>8)throw new IllegalStateException("Unknown native item pouch.");return pocket-1;}
    private static int index(byte[] slots,int id,int stride){for(int at=0;at<slots.length;at+=stride)if(half(slots,at)==id)return at;return -1;}
    private static int quantity(byte[] slots,int item,int key){int total=0;for(int at=0;at<slots.length;at+=4)if(half(slots,at)==item)total+=half(slots,at+2)^key;return total;}
    private static void compact(byte[] slots,int key){int to=0;for(int at=0;at<slots.length;at+=4)if(half(slots,at)!=0){if(to!=at)System.arraycopy(slots,at,slots,to,4);to+=4;}while(to<slots.length){half(slots,to,0);half(slots,to+2,key);to+=4;}}
    private static void removeSlots(byte[] slots,int id,int amount,int key){if(amount<1||amount>quantity(slots,id,key))throw new IllegalStateException("That item quantity changed.");for(int at=0;at<slots.length&&amount>0;at+=4)if(half(slots,at)==id){int present=half(slots,at+2)^key,take=Math.min(present,amount);half(slots,at+2,(present-take)^key);if(take==present)half(slots,at,0);amount-=take;}compact(slots,key);}
    private static void removeStack(byte[] slots,int id,int amount,int expected,int key){int exact=(expected>>>16)-1;expected&=65535;if(amount<1||amount>expected)throw new IllegalStateException("That item quantity changed.");for(int at=0;at<slots.length;at+=4)if((exact<0||at/4==exact)&&half(slots,at)==id&&(half(slots,at+2)^key)==expected){half(slots,at+2,(expected-amount)^key);if(amount==expected)half(slots,at,0);compact(slots,key);return;}throw new IllegalStateException("That item quantity changed.");}
    public static boolean canToss(int item){return item>0&&item<=446&&item!=1&&(item<411||item>413)&&item!=445&&((IMPORTANT[item>>>6]>>>(item&63))&1L)==0;}
    private static void addSlots(byte[] slots,int id,int amount,int key,int limit){if(amount<1)throw new IllegalStateException("Invalid item quantity.");for(int at=0;at<slots.length&&amount>0;at+=4)if(half(slots,at)==id){int present=half(slots,at+2)^key,take=Math.min(Math.max(0,limit-present),amount);half(slots,at+2,(present+take)^key);amount-=take;}for(int at=0;at<slots.length&&amount>0;at+=4)if(half(slots,at)==0){int take=Math.min(limit,amount);half(slots,at,id);half(slots,at+2,take^key);amount-=take;}if(amount>0)throw new IllegalStateException("That pouch is full.");}
    private static int[] registered(Session s){int[] ids=new int[8];ids[0]=half(s.registered.after,0);for(int n=1;n<8;n++)ids[n]=half(s.registeredExtra.after,(n-1)*2);return ids;}
    private static void registered(Session s,int[] values){half(s.registered.after,0,values[0]);for(int n=1;n<8;n++)half(s.registeredExtra.after,(n-1)*2,values[n]);}
    private static void compactRegistered(int[] ids){int out=0;for(int id:ids)if(id!=0)ids[out++]=id;while(out<ids.length)ids[out++]=0;}
    private static void swap(byte[] data,int first,int second,int size){for(int n=0;n<size;n++){byte b=data[first+n];data[first+n]=data[second+n];data[second+n]=b;}}
    public static boolean canUseOnParty(int item){return item>=32&&item<=48||item>=53&&item<=58||item==63||item==64||item==65||item==66||item>=133&&item<=139||item==141||item==142;}
    private byte[] effect(int id)throws Exception{if(!canUseOnParty(id))throw new IllegalStateException("This item needs its native game action.");long at=word(read(0x084f50d0L+(id-32)*4L,4),0);if(!rom(at,7))throw new IllegalStateException("Native item effect unavailable.");byte[] effect=read(at,7);if(u(effect,0)!=0||u(effect,1)!=0||u(effect,2)!=0||u(effect,5)!=0||(u(effect,3)&~0x3f)!=0||(u(effect,4)&~0x5c)!=0)throw new IllegalStateException("This item needs its native game action.");return effect;}
    private void use(Session s,int at,PokemonRamReader.Mon expected,int item,int chosen)throws Exception{
        byte[] clear=s.secure(at),effect=effect(item);if(expected.egg)throw new IllegalStateException("It cannot be used on an Egg.");int hp=half(s.party.before,at+86),maximum=half(s.party.before,at+88),status=(int)word(s.party.before,at+80);if(hp!=expected.hp||maximum!=expected.maxHp||status!=expected.status)throw new IllegalStateException("Party health changed.");boolean changed=false;
        int flags=u(effect,4),cures=u(effect,3);if((flags&0x18)!=0){if(chosen<0||chosen>=4)throw new IllegalStateException("Choose a learned move.");for(int n=0;n<4;n++){if((flags&0x10)!=0&&n!=chosen)continue;int move=half(clear,12+n*2);if(move!=expected.moves[n]||u(clear,20+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");int base=move==0?0:u(read(0x084f17e0L+move*16L,16),5),ups=(u(clear,8)>>(n*2))&3,max=base+base*ups/5,pp=u(clear,20+n);int recovered=Math.min(max,u(effect,6)==127?max:pp+u(effect,6));if(recovered!=pp){clear[20+n]=(byte)recovered;changed=true;}}}
        else{boolean revive=(flags&0x40)!=0;if(revive&&hp!=0)throw new IllegalStateException("It has no effect.");int healed=hp,cured=status;if((flags&4)!=0&&(revive||hp>0)){int amount=u(effect,6);int gain=amount==255?maximum:amount==254?Math.max(1,maximum/2):amount==252?Math.max(1,maximum/4):amount;healed=revive?Math.min(maximum,gain):Math.min(maximum,hp+gain);}if((cures&0x20)!=0)cured&=~7;if((cures&0x10)!=0)cured&=~0x88;if((cures&8)!=0)cured&=~16;if((cures&4)!=0)cured&=~32;if((cures&2)!=0)cured&=~64;if(healed!=hp||cured!=status){half(s.party.after,at+86,healed);word(s.party.after,at+80,cured&0xffffffffL);changed=true;}}
        if(!changed)throw new IllegalStateException("It has no effect.");if(!Arrays.equals(clear,s.secure(at)))s.seal(at,clear);if(item<58||item>60)s.remove(item,1);
    }
    public String apply(String action,PokemonRamReader.Mon expected,int item,int first,int second)throws Exception{synchronized(ACTION_LOCK){Session s=new Session();boolean wholeParty=false;
        if(action.equals("toss")){int p=s.pocketOf(item);if(!canToss(item)||(u(item(item),3)&2)!=0)throw new IllegalStateException("That important item cannot be tossed.");removeStack(s.pockets[p].after,item,first,second,s.key);}
        else if(action.equals("bag_move")){int expectedQuantity=first>>>16;first&=65535;int p=s.pocketOf(item);byte[] slots=s.pockets[p].after;compact(slots,s.key);int occupied=0;while(occupied<slots.length/4&&half(slots,occupied*4)!=0)occupied++;if(first<0||first>=occupied||second<0||second>occupied||half(slots,first*4)!=item||expectedQuantity!=0&&(half(slots,first*4+2)^s.key)!=expectedQuantity)throw new IllegalStateException("Choose an item position in the same pouch.");second=second>first?second-1:second;byte[] moved=Arrays.copyOfRange(slots,first*4,first*4+4);if(first<second)System.arraycopy(slots,(first+1)*4,slots,first*4,(second-first)*4);else System.arraycopy(slots,second*4,slots,(second+1)*4,(first-second)*4);System.arraycopy(moved,0,slots,second*4,4);}
        else if(action.equals("move_free")||action.equals("move_back")){int from=s.pocketOf(item),to=action.equals("move_free")?7:pocket(item);if(from==to)throw new IllegalStateException("That item is already in this pouch.");int amount=quantity(s.pockets[from].after,item,s.key);if(amount<1)throw new IllegalStateException("That item is no longer in the Bag.");addSlots(s.pockets[to].after,item,amount,s.key,to==5?999:99);removeSlots(s.pockets[from].after,item,amount,s.key);int pos=index(s.free.after,item,2);if(to==7){if(pos<0)pos=index(s.free.after,0,2);if(pos<0)throw new IllegalStateException("Free Space is full.");half(s.free.after,pos,item);}else{if(pos<0)throw new IllegalStateException("Free Space changed.");half(s.free.after,pos,0);}}
        else if(action.equals("register")){item(item);if(quantity(s.pockets[s.pocketOf(item)].before,item,s.key)<1)throw new IllegalStateException("That item is no longer in the Bag.");int[] ids=registered(s);int found=-1;for(int n=0;n<8;n++)if(ids[n]==item){found=n;break;}if(found>=0){ids[found]=0;compactRegistered(ids);}else{Set<Integer> seen=new HashSet<>();for(int n=0;n<8;n++)if(ids[n]<1||ids[n]>446||!seen.add(ids[n]))ids[n]=0;compactRegistered(ids);int slot=-1;for(int n=0;n<8;n++)if(ids[n]==0){slot=n;break;}if(slot<0)for(int n=0;n<8;n++)if(quantity(s.pockets[s.pocketOf(ids[n])].after,ids[n],s.key)==0){slot=n;break;}if(slot<0)throw new IllegalStateException("All eight registered-item slots are in use.");ids[slot]=item;}registered(s,ids);}

        else{int at=s.expectedMon(expected);byte[] clear=s.secure(at);if(expected.egg&&!action.equals("switch"))throw new IllegalStateException("This action is not available for an Egg.");
            if(action.equals("switch")){if(second<0||second>=s.count||second==expected.slot)throw new IllegalStateException("Choose another party member.");MonomythPokemonCodec.Record target=MonomythPokemonCodec.decode(Arrays.copyOfRange(s.party.before,second*100,second*100+100));if(item>0&&target.species!=item||first!=0&&target.personality!=Integer.toUnsignedLong(first))throw new IllegalStateException("The other party member changed.");swap(s.party.after,at,second*100,100);wholeParty=true;}
            else if(action.equals("move")){if(first<0||first>=4||second<0||second>=4||first==second||half(clear,12+first*2)==0||half(clear,12+second*2)==0)throw new IllegalStateException("Choose two learned moves.");for(int n=0;n<4;n++)if(half(clear,12+n*2)!=expected.moves[n]||u(clear,20+n)!=expected.pp[n])throw new IllegalStateException("Moves changed.");swap(clear,12+first*2,12+second*2,2);swap(clear,20+first,20+second,1);int bonuses=u(clear,8),a=(bonuses>>>(first*2))&3,b=(bonuses>>>(second*2))&3;clear[8]=(byte)((bonuses&~((3<<(first*2))|(3<<(second*2))))|(a<<(second*2))|(b<<(first*2)));s.seal(at,clear);}
            else if(action.equals("give")||action.equals("take")){int held=half(clear,2);if(action.equals("give")){if(pocket(item)==6||(u(item(item),3)&2)!=0)throw new IllegalStateException("That item cannot be held from the companion.");s.remove(item,1);if(held!=0)s.add(held,1);half(clear,2,item);}else{if(held==0)throw new IllegalStateException("That Pokémon has no held item.");s.add(held,1);half(clear,2,0);}s.seal(at,clear);}
            else if(action.equals("use"))use(s,at,expected,item,first);
            else throw new IllegalStateException("This native Monomyth action is unavailable.");}
        s.commit(wholeParty);return action.equals("switch")?"Party order changed.":action.equals("move")?"Moves switched.":action.equals("give")?"Item was given.":action.equals("take")?"Item was taken.":action.equals("use")?"Used the item.":action.equals("toss")?"Tossed the items.":action.equals("register")?"Registered item updated.":"Bag updated.";
    }}
    public int[] registeredItems()throws Exception{synchronized(ACTION_LOCK){byte[] pointer=read(SAVES,4);long save=word(pointer,0);if(!ram(save,0x3b66))throw new IllegalStateException("Waiting for game save data.");int[] result=new int[8];result[0]=half(read(save+0x49a,2),0);byte[] extra=read(save+0x3b58,14);for(int n=1;n<8;n++)result[n]=half(extra,(n-1)*2);if(!Arrays.equals(pointer,read(SAVES,4)))throw new IllegalStateException("Game save changed.");return result;}}
    private boolean starterContext(byte[] main,byte[] script,byte[] pointers)throws Exception{
        if((u(main,1)&0x22)!=0||word(main,24)!=0x08076971L||word(main,28)!=0x08076c7dL)return false;
        if(u(script,0)==2&&u(script,3)==0)return true;
        long save=word(pointers,0);if(!ram(save,16)||u(read(COUNT,1),0)!=1)return false;byte[] place=read(save+8,2);if(u(place,0)!=32||u(place,1)!=0||u(script,3)!=1)return false;
        long pc=word(read(0x0203bf70L,4),0);return pc==0x08299c57L||pc==0x08299c58L||pc==0x082e46d0L||pc==0x082e46d1L||pc==0x082e474eL||pc==0x082e47b0L||pc==0x082e47e9L||pc==0x082e48bcL;
    }
    public boolean enforceStarter()throws Exception{synchronized(ACTION_LOCK){
        if(!starterRomVerified){byte[][] identity=readBatch(new long[]{0x080000acL,0x08056d3aL},new int[]{4,16});if(!Arrays.equals(identity[0],new byte[]{77,79,78,69})||!Arrays.equals(identity[1],new byte[]{98,104,35,104,(byte)210,32,(byte)192,0,88,64,7,33,(byte)200,65,21,24}))return false;starterRomVerified=true;}
        boolean knownTrainer=ram(starterSave2,14);byte[][] snapshot=readBatch(knownTrainer?new long[]{SAVES,0x02020600L,0x0203bf64L,COUNT,starterSave2+10}:new long[]{SAVES,0x02020600L,0x0203bf64L,COUNT},knownTrainer?new int[]{8,40,4,603,4}:new int[]{8,40,4,603});
        byte[] pointers=snapshot[0],main=snapshot[1],script=snapshot[2],party=snapshot[3];int count=u(party,0);if(count<1||count>6||!starterContext(main,script,pointers))return false;long save2=word(pointers,4);if(!ram(save2,14))return false;byte[] trainer=knownTrainer&&starterSave2==save2?snapshot[4]:read(save2+10,4);starterSave2=save2;
        for(int slot=0;slot<count;slot++){long at=PARTY+slot*100L;byte[] raw=Arrays.copyOfRange(party,3+slot*100,3+(slot+1)*100);MonomythPokemonCodec.Record mon=MonomythPokemonCodec.decode(raw);if(mon==null||mon.shiny||mon.egg||mon.otId!=word(trainer,0))continue;byte[] clear=mon.secure.clone();int species=mon.species;boolean original=species==173||species==176||species==194||species==335||species==338||species==341;
            if(!original||mon.extra!=1||(u(clear,10)&128)==0||u(clear,37)!=60||(half(clear,38)&127)!=5||((half(clear,38)>>>7)&15)!=6||(u(clear,10)&31)!=4)continue;
            clear[39]=(byte)((clear[39]&~0x78)|(MonomythPokemonCodec.shinyCoat(mon.personality)<<3));byte[] updated=MonomythPokemonCodec.encode(raw,clear);if(!MonomythPokemonCodec.decode(updated).shiny)continue;
            if(!Arrays.equals(pointers,read(SAVES,8))||!Arrays.equals(trainer,read(save2+10,4))||u(read(COUNT,1),0)!=count||!starterContext(read(0x02020600L,40),read(0x0203bf64L,4),pointers)||!Arrays.equals(raw,read(at,100)))return false;
            byte[] before=Arrays.copyOfRange(raw,28,80),after=Arrays.copyOfRange(updated,28,80);try{memory.write(at+28,after);if(!Arrays.equals(read(at,100),updated))throw new IllegalStateException("Starter changed during its native update.");return true;}catch(Exception failure){byte[] current=read(at,100);if(Arrays.equals(current,updated))return true;if(Arrays.equals(Arrays.copyOfRange(current,28,80),after)){memory.write(at+28,before);if(!Arrays.equals(read(at+28,52),before))throw new IllegalStateException("Check the original starter before trying again.",failure);}throw failure;}
        }return false;
    }}
    @Override public void close(){memory.close();}
}
