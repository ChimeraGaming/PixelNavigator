package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import org.json.JSONObject;
import org.json.JSONArray;

/** Applies field-only changes to the verified cartridge's party and inventory. */
public final class CrystalRamActions implements AutoCloseable {
    public interface Memory {byte[] read(long address,int count)throws Exception;void write(long address,byte[] data)throws Exception;void close();}
    private final Memory memory;
    private final byte[] header;
    private final JSONObject layout;
    private final JSONArray itemAttributes;
    public CrystalRamActions(Context context)throws Exception {
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=type.getConstructor().newInstance();
        Method read=type.getMethod("read",long.class,int.class),write=type.getMethod("write",long.class,byte[].class),close=type.getMethod("close");
        memory=new Memory(){public byte[] read(long address,int count)throws Exception{return (byte[])read.invoke(client,address,count);}public void write(long address,byte[] data)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,address,data)))throw new IllegalStateException("RAM update failed");}public void close(){try{close.invoke(client);}catch(Exception ignored){}}};
        header=asset(context,"maps/header.bin");JSONObject metadata=new JSONObject(new String(asset(context,"menus/native.json"),"UTF-8"));layout=metadata.getJSONObject("nativeActions");itemAttributes=metadata.getJSONArray("itemAttributes");
    }
    public CrystalRamActions(Memory memory,byte[] header,JSONObject layout){this(memory,header,layout,null);}
    public CrystalRamActions(Memory memory,byte[] header,JSONObject layout,JSONArray attributes){this.memory=memory;this.header=header.clone();this.layout=layout;this.itemAttributes=attributes;}
    private static byte[] asset(Context context,String path)throws Exception {try(InputStream in=context.getAssets().open("games/pokemon_crystal_awakening/"+path)){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] bytes=new byte[4096];for(int n;(n=in.read(bytes))!=-1;)out.write(bytes,0,n);return out.toByteArray();}}
    private byte[] read(long address,int count)throws Exception {byte[] data=memory.read(address,count);if(data==null||data.length!=count)throw new IllegalStateException("Waiting for game RAM");return data;}
    private void guard(byte[] ram)throws Exception {
        if(!Arrays.equals(header,read(0x100,header.length)))throw new IllegalStateException("Cartridge changed");
        if(u(ram,0x22d)!=0)throw new IllegalStateException("Not during a battle.");
        if(u(ram,layout.getInt("mapStatus")-0xd000)!=2||u(ram,layout.getInt("scriptMode")-0xd000)!=0||u(ram,layout.getInt("scriptRunning")-0xd000)!=0||(u(ram,0xed)&1)==0)throw new IllegalStateException("Wait for the field.");
        if(read(0xc2dc,1)[0]!=0)throw new IllegalStateException("Not during a link.");
        if((read(0xcfbe,1)[0]&0x19)!=0||read(0xc2cd,1)[0]!=0||read(0xc2c7,1)[0]!=0||CrystalNativeInput.kind(read(0xc4a0,360))!=CrystalNativeInput.UNKNOWN)throw new IllegalStateException("Close the game menu.");
    }
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int big(byte[] data,int at){return u(data,at)*256+u(data,at+1);}
    private static void big(byte[] data,int at,int value){data[at]=(byte)(value>>8);data[at+1]=(byte)value;}
    private static int mon(byte[] ram,PokemonRamReader.Mon expected){int slot=expected.slot,count=u(ram,0xcd9);if(count>6||slot<0||slot>=count)throw new IllegalStateException("Party changed.");int at=0xce1+48*slot;if(u(ram,at)!=expected.species||big(ram,at+6)!=expected.trainerId||big(ram,at+21)!=expected.dvs||u(ram,at+31)!=expected.level)throw new IllegalStateException("Party changed.");return at;}
    private static int item(byte[] ram,int id){int count=u(ram,0x892);if(count>20||u(ram,0x893+count*2)!=255)throw new IllegalStateException("Bag changed.");for(int i=0;i<count;i++)if(u(ram,0x893+i*2)==id)return 0x893+i*2;throw new IllegalStateException("Item is no longer here.");}
    private static void remove(byte[] ram,int id){int at=item(ram,id),quantity=u(ram,at+1);if(quantity<1)throw new IllegalStateException("Bag changed.");if(quantity>1){ram[at+1]--;return;}int count=u(ram,0x892),end=0x893+count*2;System.arraycopy(ram,at+2,ram,at,end-at-1);ram[end-1]=0;ram[end]=0;ram[0x892]--;}
    private static void add(byte[] ram,int id){int count=u(ram,0x892);if(count>20||u(ram,0x893+count*2)!=255)throw new IllegalStateException("Bag changed.");for(int i=0;i<count;i++){int at=0x893+i*2;if(u(ram,at)==id){if(u(ram,at+1)>=99)throw new IllegalStateException("That item stack is full.");ram[at+1]++;return;}}if(count==20)throw new IllegalStateException("The bag is full.");ram[0x893+count*2]=(byte)id;ram[0x894+count*2]=1;ram[0x895+count*2]=(byte)255;ram[0x892]++;}
    public synchronized String apply(String action,PokemonRamReader.Mon expected,int itemId,int first,int second)throws Exception {
        byte[] before=read(0xd000,4096);guard(before);byte[] after=before.clone();int at=expected==null?-1:mon(before,expected);
        if(at>=0&&u(before,0xcda+expected.slot)==253&&!action.equals("switch"))throw new IllegalStateException("It has no effect on an EGG.");
        if(action.equals("move")){
            if(first<0||first>3||second<0||second>3||u(before,at+2+first)==0||u(before,at+2+second)==0)throw new IllegalStateException("Choose two moves.");
            if(!Arrays.equals(expected.moves,new int[]{u(before,at+2),u(before,at+3),u(before,at+4),u(before,at+5)}))throw new IllegalStateException("Moves changed.");
            swap(after,at+2+first,at+2+second);swap(after,at+23+first,at+23+second);
        }else if(action.equals("switch")){
            int count=u(before,0xcd9);if(second<0||second>=count)throw new IllegalStateException("Party changed.");int target=0xce1+48*second;
            if(u(before,target)!=itemId||big(before,target+6)!=first)throw new IllegalStateException("Party changed.");
            swapRange(after,at,target,48);swap(after,0xcda+expected.slot,0xcda+second);swapRange(after,0xe01+expected.slot*11,0xe01+second*11,11);swapRange(after,0xe43+expected.slot*11,0xe43+second*11,11);
        }else if(action.equals("give")){if(at<0||itemId<1||itemId>=0xbf||mail(itemId))throw new IllegalStateException("Cannot give that item.");remove(after,itemId);int held=u(before,at+1);if(mail(held))throw new IllegalStateException("Use the game for MAIL.");if(held!=0)add(after,held);after[at+1]=(byte)itemId;
        }else if(action.equals("take")){int held=u(before,at+1);if(held==0)throw new IllegalStateException("No held item.");if(mail(held))throw new IllegalStateException("Use the game for MAIL.");add(after,held);after[at+1]=0;
        }else if(action.equals("toss")){
            JSONArray attribute=itemAttributes==null?null:itemAttributes.optJSONArray(itemId-1);
            if(attribute==null||(attribute.optInt(0)&128)!=0)throw new IllegalStateException("Cannot toss that item.");
            int pocket=attribute.optInt(1),base=pocket==1?0x892:pocket==3?0x8d7:-1,capacity=pocket==1?20:12;
            if(base<0)throw new IllegalStateException("Cannot toss that item.");
            int stacks=u(before,base),offset=-1;
            if(stacks>capacity||u(before,base+1+stacks*2)!=255)throw new IllegalStateException("Bag changed.");
            for(int i=0;i<stacks;i++)if(u(before,base+1+i*2)==itemId)offset=base+1+i*2;
            if(offset<0)throw new IllegalStateException("Item is no longer here.");
            int count=first==0?1:first,available=u(before,offset+1);
            if(available<1||available>99||count<1||count>available||second!=0&&second!=available)throw new IllegalStateException("Bag changed.");
            if(count<available)after[offset+1]=(byte)(available-count);
            else{int end=base+1+stacks*2;System.arraycopy(after,offset+2,after,offset,end-offset-1);after[end-1]=0;after[end]=0;after[base]--;}
        }else if(action.equals("use")){
            item(before,itemId);
            if(itemId==0x14||itemId==0x2a||itemId==0x2b){int counter=layout.getInt("repelEffect")-0xd000;if(u(before,counter)!=0)throw new IllegalStateException("Repel is still active.");after[counter]=(byte)(itemId==0x14?100:itemId==0x2a?200:250);after[layout.getInt("repelType")-0xd000]=(byte)itemId;
            }else{if(at<0)throw new IllegalStateException("Choose a POKéMON.");int hp=big(before,at+34),maximum=big(before,at+36),status=u(before,at+32);if(maximum<1||hp>maximum)throw new IllegalStateException("Party changed.");int healed=hp,cured=status;
                if(itemId==0x27||itemId==0x28){if(hp!=0)throw new IllegalStateException("It has no effect.");healed=itemId==0x28?maximum:Math.max(1,maximum/2);cured=0;}
                else if(hp==0)throw new IllegalStateException("It has no effect.");
                else if(itemId>=0x0e&&itemId<=0x12){int amount=itemId==0x12?20:itemId==0x11?50:itemId==0x10?200:maximum;healed=Math.min(maximum,hp+amount);if(itemId==0x0e)cured=0;}
                else if(itemId>=9&&itemId<=13||itemId==0x26){int mask=itemId==9?0x88:itemId==10?16:itemId==11?32:itemId==12?7:itemId==13?64:255;cured=status&~mask;}
                else throw new IllegalStateException("This item is not supported yet.");
                if(healed==hp&&cured==status)throw new IllegalStateException("It has no effect.");big(after,at+34,healed);after[at+32]=(byte)cured;
            }remove(after,itemId);
        }else throw new IllegalArgumentException("Unknown party action");
        List<int[]> ranges=new ArrayList<>();for(int i=0;i<after.length;i++)if(before[i]!=after[i]){int start=i;while(i+1<after.length&&before[i+1]!=after[i+1])i++;ranges.add(new int[]{start,i+1});}
        byte[] current=read(0xd000,4096);guard(current);
        // Recheck only owned records and the field identity; frame counters can advance normally.
        for(int[] range:ranges)if(!Arrays.equals(Arrays.copyOfRange(before,range[0],range[1]),Arrays.copyOfRange(current,range[0],range[1])))throw new IllegalStateException("Game state changed.");
        if(!Arrays.equals(Arrays.copyOfRange(before,0x859,0x8f1),Arrays.copyOfRange(current,0x859,0x8f1))||!Arrays.equals(Arrays.copyOfRange(before,0xcd9,0xe85),Arrays.copyOfRange(current,0xcd9,0xe85))||!Arrays.equals(Arrays.copyOfRange(before,0xcb7,0xcbd),Arrays.copyOfRange(current,0xcb7,0xcbd)))throw new IllegalStateException("Game state changed.");
        int applied=0;try{for(int[] range:ranges){memory.write(0xd000+range[0],Arrays.copyOfRange(after,range[0],range[1]));applied++;}for(int[] range:ranges)if(!Arrays.equals(Arrays.copyOfRange(after,range[0],range[1]),read(0xd000+range[0],range[1]-range[0])))throw new IllegalStateException("RAM update changed.");}
        catch(Exception failed){for(int n=applied-1;n>=0;n--){int[] range=ranges.get(n);if(Arrays.equals(Arrays.copyOfRange(after,range[0],range[1]),read(0xd000+range[0],range[1]-range[0])))memory.write(0xd000+range[0],Arrays.copyOfRange(before,range[0],range[1]));}throw failed;}
        return action.equals("use")?"Used the item.":action.equals("move")?"Moves switched.":action.equals("switch")?"Party switched.":action.equals("give")?"Item was given.":action.equals("toss")?"Tossed the items.":"Item was taken.";
    }
    private static void swap(byte[] data,int first,int second){byte value=data[first];data[first]=data[second];data[second]=value;}
    private static void swapRange(byte[] data,int first,int second,int count){for(int i=0;i<count;i++)swap(data,first+i,second+i);}
    private static boolean mail(int id){return id==0x9e||id>=0xb5&&id<=0xbd;}
    @Override public void close(){memory.close();}
}
