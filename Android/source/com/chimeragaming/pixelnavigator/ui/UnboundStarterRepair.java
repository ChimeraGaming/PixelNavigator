package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Method;

/** Recognize the original gift starter even after another Pokemon joins the party. */
public final class UnboundStarterRepair {
    private UnboundStarterRepair(){}
    private static int half(byte[] a,int n){return(a[n]&255)|((a[n+1]&255)<<8);}
    private static long word(byte[] a,int n){return(half(a,n)&65535L)|((long)half(a,n+2)<<16);}
    public static boolean poll(Object client,boolean enabled){
        try{
            Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class);
            byte[] identity=(byte[])read.invoke(client,0x08876200L+86*44L,6);
            if(identity==null||identity.length!=6||!java.util.Arrays.equals(identity,new byte[]{(byte)204,(byte)217,(byte)228,(byte)217,(byte)224,(byte)255}))return false;
            if(!enabled)return true;
            byte[] count=(byte[])read.invoke(client,0x02024029L,1);if(count==null||count.length!=1||(count[0]&255)<1||(count[0]&255)>6)return true;
            byte[] records=(byte[])read.invoke(client,0x02024284L,(count[0]&255)*100);if(records==null||records.length!=(count[0]&255)*100)return true;
            for(int slot=0;slot<(count[0]&255);slot++){
                int at=slot*100,species=half(records,at+32)&2047;
                if((species!=246&&species!=398&&species!=496)||(records[at+69]&255)!=133||(half(records,at+70)&127)!=10)continue;
                long pid=word(records,at),ot=word(records,at+4);int shiny=(int)((pid>>>16)^(pid&65535)^(ot>>>16)^(ot&65535));
                if(shiny<8&&(half(records,at+30)&0x4000)==0&&(word(records,at+72)&0x3fffffffL)==0x3fffffffL)continue;
                byte[] callbacks=(byte[])read.invoke(client,0x030030f4L,12);
                if(callbacks==null||callbacks.length!=12||word(callbacks,0)!=0x080565b5L||word(callbacks,8)!=0x08056a15L)return true;
                PokemonRamReader.Mon mon=new PokemonRamReader.Mon();mon.slot=slot;mon.species=species;mon.personality=pid;mon.otId=ot;mon.level=records[at+84]&255;
                UnboundRamActions.Memory memory=new UnboundRamActions.Memory(){
                    public byte[] read(long address,int length)throws Exception{return(byte[])read.invoke(client,address,length);}
                    public void write(long address,byte[] data)throws Exception{if(!Boolean.TRUE.equals(write.invoke(client,address,data)))throw new IllegalStateException("Starter update failed.");}
                    public void close(){}
                };
                new UnboundRamActions(memory).apply("shiny",mon,0,0,0);
            }
            return true;
        }catch(Exception changed){return true;}
    }
}
