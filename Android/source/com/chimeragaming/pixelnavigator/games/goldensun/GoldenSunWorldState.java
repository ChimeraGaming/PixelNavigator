package com.chimeragaming.pixelnavigator.games.goldensun;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/** Read the player position on Golden Sun's separate world map. */
public final class GoldenSunWorldState {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private long lastField,lastActor;

    public GoldenSunWorldState(Object client) throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> requests,long address,int length) throws Exception {
        requests.add(pair.newInstance(address,length));
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> requests) throws Exception {
        return (Map<Long,byte[]>)read.invoke(client,requests,250L);
    }
    private static byte[] bytes(Map<Long,byte[]> memory,long address,int length) {
        for(Map.Entry<Long,byte[]> entry:memory.entrySet()) {
            int at=(int)(address-entry.getKey());byte[] page=entry.getValue();
            if(page!=null && at>=0 && at<=page.length-length)return Arrays.copyOfRange(page,at,at+length);
        }
        return null;
    }
    public Snapshot read() {
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x080000a0L,30);
            request(requests,0x02000400L,4);
            request(requests,0x02000060L,1);
            request(requests,0x03001e50L,0x80);
            if(lastActor!=0)request(requests,lastActor+8,12);
            Map<Long,byte[]> memory=batch(requests);
            byte[] header=bytes(memory,0x080000a0L,30),map=bytes(memory,0x02000400L,4);
            byte[] combat=bytes(memory,0x02000060L,1),globals=bytes(memory,0x03001e50L,0x80);
            if(header==null || map==null || combat==null || globals==null ||
                    !new String(header,0,16,StandardCharsets.US_ASCII).equals("Golden_Sun_AAGSE") ||
                    (header[18]&255)!=150 || header[28]!=0 ||
                    GoldenSunState.half(map,0)!=2 || (combat[0]&8)!=0) {
                lastField=0;lastActor=0;return null;
            }
            long field=GoldenSunState.integer(globals,0x6c)&0xffffffffL;
            if(field<0x02000000L || field>0x0203fe00L)return null;
            byte[] position=null;
            if(field==lastField && lastActor!=0)position=bytes(memory,lastActor+8,12);
            if(position==null) {
                requests.clear();request(requests,field+0x14,4);
                byte[] owner=bytes(batch(requests),field+0x14,4);
                if(owner==null)return null;
                long actor=GoldenSunState.integer(owner,0)&0xffffffffL;
                if(actor<0x02000000L || actor>0x0203ff80L)return null;
                requests.clear();request(requests,actor+8,12);
                position=bytes(batch(requests),actor+8,12);
                if(position==null)return null;
                lastField=field;lastActor=actor;
            }
            float x=GoldenSunState.integer(position,0)/131072f;
            float y=(GoldenSunState.integer(position,8)-GoldenSunState.integer(position,4))/131072f;
            if(x<0 || x>=4096 || y<0 || y>=4096)return null;
            return new Snapshot(x,y);
        } catch(Exception missing) {return null;}
    }
    public static final class Snapshot {
        public final float x,y;
        Snapshot(float x,float y){this.x=x;this.y=y;}
    }
}
