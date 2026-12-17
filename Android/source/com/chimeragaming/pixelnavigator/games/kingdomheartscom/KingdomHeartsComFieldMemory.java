package com.chimeragaming.pixelnavigator.games.kingdomheartscom;

import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import java.util.Arrays;

/** Validates the original native field allocations before reading their payloads. */
public final class KingdomHeartsComFieldMemory {
    private KingdomHeartsComFieldMemory() {}
    private static long word(byte[] data,int at) {
        return (data[at]&255L)|((data[at+1]&255L)<<8)|((data[at+2]&255L)<<16)|((data[at+3]&255L)<<24);
    }
    public static boolean valid(long address,byte[] data,int requested) {
        if(data==null||data.length<32||requested<=0||requested>256||address<0x02000020L||address>=0x02040000L||(address&31)!=0)return false;
        long total=-(long)(int)word(data,0),minimum=(requested+63)&~31;
        if(total!=minimum&&total!=minimum+32)return false;
        long header=address-32,end=header+total;
        return end<=0x02040000L&&word(data,4)==0&&word(data,8)==0
                &&word(data,16)==end&&word(data,24)==0x081213dcL&&word(data,28)==header;
    }
    public static byte[] read(RetroArchMemoryClient client,long address,int requested,int count) {
        if(count<1||count>requested||address<0x02000020L||address+count>0x02040000L)return null;
        byte[] data=client.read(address-32,count+32);
        return data!=null&&data.length>=count+32&&valid(address,data,requested)?Arrays.copyOfRange(data,32,count+32):null;
    }
}
