package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/** Cartridge caught flags, including Totodile, without a Gen 3 save-layout assumption. */
public final class CrystalNativeDex {
    public static Object read(Object client){try{
        Method read=client.getClass().getMethod("read",long.class,int.class);
        byte[] header=(byte[])read.invoke(client,0x134L,16);
        byte[] expected=new byte[]{80,77,95,67,82,89,83,84,65,76,0,66,89,84,69,(byte)192};
        if(!Arrays.equals(header,expected))return snapshot(new HashSet<Integer>(),false);
        byte[] data=(byte[])read.invoke(client,0xde9bL,32);
        if(data==null||data.length!=32)return snapshot(new HashSet<Integer>(),false);
        Set<Integer> caught=new HashSet<>();for(int id=1;id<=251;id++)if((data[(id-1)/8]&(1<<((id-1)%8)))!=0)caught.add(id);
        return snapshot(caught,true);
    }catch(Exception unavailable){return null;}}
    private static Object snapshot(Set<Integer> caught,boolean ready)throws Exception{
        return Class.forName("com.chimeragaming.pixelnavigator.dex.NationalDexCaughtSnapshot").getConstructor(Set.class,boolean.class).newInstance(caught,ready);
    }
}
