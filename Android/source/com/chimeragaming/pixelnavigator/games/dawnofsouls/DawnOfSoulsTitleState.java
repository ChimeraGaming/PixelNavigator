package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/** Reads the original three-choice title selector without sending game input. */
final class DawnOfSoulsTitleState {
    static final long STATE=0x02001f1cL,CONTROL=0x02002370L;
    static final byte[] PATCH={(byte)0x6c,(byte)0x82,(byte)0x89,(byte)0x82,(byte)0x8e,(byte)0x82,(byte)0x84,(byte)0x81,
            (byte)0x40,(byte)0x82,(byte)0x61,(byte)0x82,(byte)0x81,(byte)0x82,(byte)0x8c,(byte)0x82};
    final Object client;final Constructor<?> pair;final Method read;
    long verifiedAt;String status="Title Select";
    DawnOfSoulsTitleState(Object client)throws Exception{
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    int lastChoice;
    static int screen(byte[] state){
        if(state==null||state.length<12)return -2;
        long type=DawnOfSoulsState.word(state,8);
        if(type==0&&DawnOfSoulsState.word(state,0)==0&&DawnOfSoulsState.word(state,4)==0)return 0;
        if(state[4]!=0&&state[4]!=1)return -2;
        if(type==0x08edebb8L)return -1;
        if(type==0x08ede9e0L||type==0x08edeb00L||type==0x08edc678L||type==0x08edc7b8L)return 0;
        if(type==0x08edec48L)return 2;
        if(type==0x08edde68L||type==0x08eddf98L)return 1;
        return -2;
    }
    static boolean shell(byte[] state){return screen(state)!=-2;}
    @SuppressWarnings("unchecked") Map<Long,byte[]> batch(List<Object> requests)throws Exception{
        return (Map<Long,byte[]>)read.invoke(client,requests,250L);
    }
    Selection readNative(){
        try{
            long now=System.nanoTime();boolean verify=verifiedAt==0||now-verifiedAt>=1_000_000_000L;
            List<Object> requests=new ArrayList<>();requests.add(pair.newInstance(STATE,12));requests.add(pair.newInstance(CONTROL,32));
            if(verify){requests.add(pair.newInstance(0x080000a0L,30));requests.add(pair.newInstance(0x0819a324L,PATCH.length));}
            Map<Long,byte[]> before=batch(requests);byte[] state=before.get(STATE),control=before.get(CONTROL);
            if(state==null||state.length!=12||control==null||control.length!=32){status="Connection interrupted";return null;}
            if(verify){
                byte[] header=before.get(0x080000a0L),patch=before.get(0x0819a324L);
                if(header==null||patch==null){status="Connection interrupted";return null;}
                if(header.length!=30||!"FF1&2DAWNOFS".equals(new String(header,0,12,StandardCharsets.US_ASCII))
                        ||!"BFFE".equals(new String(header,12,4,StandardCharsets.US_ASCII))||header[18]!=(byte)0x96||header[28]!=0||!Arrays.equals(patch,PATCH)){
                    verifiedAt=0;status="Different game";return null;
                }
                verifiedAt=now;
            }
            int kind=screen(state);
            if(kind==-2){status="Not title selection";return null;}
            boolean carousel=kind==-1&&DawnOfSoulsState.word(control,4)==0x08edbf70L
                    &&DawnOfSoulsState.word(control,8)==0x082974f0L&&DawnOfSoulsState.integer(control,12)==16;
            int selected=kind>=0?kind:lastChoice;
            if(carousel){selected=DawnOfSoulsState.integer(control,24);if(selected<0||selected>2){status="Title Select";return null;}}
            requests=new ArrayList<>();requests.add(pair.newInstance(STATE,12));requests.add(pair.newInstance(CONTROL,28));
            Map<Long,byte[]> after=batch(requests);byte[] latest=after.get(STATE),guard=after.get(CONTROL);
            if(latest==null||latest.length!=12||guard==null||guard.length!=28){status="Connection interrupted";return null;}
            if(screen(latest)!=kind||DawnOfSoulsState.word(state,8)!=DawnOfSoulsState.word(latest,8)
                    ||(carousel&&(DawnOfSoulsState.word(control,4)!=DawnOfSoulsState.word(guard,4)
                    ||DawnOfSoulsState.word(control,8)!=DawnOfSoulsState.word(guard,8)
                    ||DawnOfSoulsState.integer(control,12)!=DawnOfSoulsState.integer(guard,12)
                    ||selected!=DawnOfSoulsState.integer(guard,24)))){status="Title Select";return null;}
            lastChoice=selected;status="Title Select";return new Selection(selected);
        }catch(Exception unavailable){status="Connection interrupted";return null;}
    }
    static final class Selection {
        final int id;final String name;
        Selection(int id){this.id=id;name=new String[]{"Final Fantasy I","Final Fantasy II","Bestiary"}[id];}
    }
}
