package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Method;

/** Unbound's expanded owned flags use national numbers, not its internal species IDs. */
public final class UnboundCaughtFlags {
    private UnboundCaughtFlags() {}
    public static boolean isCaught(Object client, int species) {
        if (species < 1 || species > 1045) return false;
        try {
            Method read=client.getClass().getMethod("read",long.class,int.class);
            byte[] guards=(byte[])read.invoke(client,0x09a41feaL+398*2L,2);
            if(half(guards)!=374)return false;
            byte[] number=(byte[])read.invoke(client,0x09a41feaL+species*2L,2);
            int national=half(number);
            if(national<1||national>1024)return false;
            byte[] pointer=(byte[])read.invoke(client,0x03005008L,4);
            if(pointer==null||pointer.length!=4)return false;
            long save=(pointer[0]&255L)|((pointer[1]&255L)<<8)|((pointer[2]&255L)<<16)|((pointer[3]&255L)<<24);
            if(save<0x02000000L||save+0xba0>0x02040000L)return false;
            int bit=national-1;
            byte[] flag=(byte[])read.invoke(client,save+0xb20+bit/8,1);
            return flag!=null&&flag.length==1&&(flag[0]&(1<<(bit%8)))!=0;
        } catch(Exception unavailable) { return false; }
    }
    private static int half(byte[] value) {return value!=null&&value.length==2?(value[0]&255)|((value[1]&255)<<8):0;}
}
