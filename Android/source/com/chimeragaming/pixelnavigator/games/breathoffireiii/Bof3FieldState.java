package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import java.util.Map;
import java.util.Set;
import java.util.HashSet;
import java.util.HashMap;

/** Field objects are separate from the stale enemy records retained after battle. */
public final class Bof3FieldState {
    public static final long AREA=0x143f00L, OBJECTS=0x146888L, FLAGS=0x144e88L;
    public static final long CAMERA=0x1492e8L, CLOCK=0x143e6cL;
    public static final long RANDOM_HANDLER=0x2bcL;
    public static volatile long randomAddress=0x85ecL;
    public static volatile Frame frame;
    private Bof3FieldState() {}
    static Set<Integer> bankAddresses() {
        Set<Integer> addresses=new HashSet<>();Frame current=frame;if(current==null)return addresses;
        for(int at=0;at+96<=current.objects.length;at+=152) {
            if((current.objects[at]&1)==0)continue;
            long base=word(current.objects,at+76)&0xffffffffL,source=word(current.objects,at+84)&0xffffffffL;
            if(base>=0x8003b800L&&base<0x800d3800L&&source>=base&&source<0x800d3800L)addresses.add((int)(base&0x1fffff));
        }
        return addresses;
    }
    public static void update(Map<?,?> batch) {
        byte[] mode=(byte[])batch.get(Bof3NativeBattle.SCENE_MODE);
        byte[] area=(byte[])batch.get(AREA),objects=(byte[])batch.get(OBJECTS),flags=(byte[])batch.get(FLAGS);
        // Mode 6 is the field camera control entered while R1 is held.
        if(mode==null||mode.length!=2||(half(mode,0)!=2&&half(mode,0)!=4&&half(mode,0)!=6)||area==null||area.length!=4
                ||objects==null||objects.length!=5168||flags==null||flags.length!=288) {frame=null;return;}
        byte[] phase=(byte[])batch.get(0x146870L);
        byte[] actors=(byte[])batch.get(Bof3NativeBattle.PARTY_ACTORS);
        Frame next=new Frame(half(area,0),area[3]&255,objects,flags,phase==null?0:phase[0]&255,actors);
        byte[] camera=(byte[])batch.get(CAMERA),clock=(byte[])batch.get(CLOCK);
        if(camera!=null&&camera.length==18)next.camera=camera.clone();
        if(clock!=null&&clock.length==4)next.clock=word(clock,0);
        byte[] geometry=(byte[])batch.get(0x15933bL);
        if(geometry!=null&&geometry.length==2){next.geometryValue=geometry[0]&255;next.geometryToggle=geometry[1]&255;}
        byte[] handler=(byte[])batch.get(RANDOM_HANDLER);long random=0;
        if(handler!=null&&handler.length==4){long entry=word(handler,0)&0xffffffffL;if(entry==0xbfc06228L)random=0x85ecL;else if(entry==0xbfc02200L)random=0x9010L;else if(entry==0xbfc07430L)random=0x9290L;else if(entry==0xbfc4db10L)random=0x8890L;}
        if(random!=0){byte[] seed=(byte[])batch.get(random);if(seed!=null&&seed.length==4){next.randomSeed=word(seed,0);next.randomValid=true;}randomAddress=random;}
        for(Map.Entry<?,?> entry:batch.entrySet())if(entry.getKey() instanceof Number&&entry.getValue() instanceof byte[]){long address=((Number)entry.getKey()).longValue();byte[] value=(byte[])entry.getValue();if(address>=0x3b800L&&address<0xd3800L&&value.length==64)next.bankHeaders.put((int)address,value.clone());}
        frame=next;
    }
    static int half(byte[] b,int p){return(b[p]&255)|((b[p+1]&255)<<8);}
    static int word(byte[] b,int p){return half(b,p)|(half(b,p+2)<<16);}
    public static boolean visible(int condition,Frame f) {
        int value=condition&255,kind=(condition>>8)&255;
        if(kind==0x40)return(value&1)!=0;
        if(kind<0x40) {
            if(f==null)return(kind&32)!=0;
            int at=(kind&31)*8+(value>>3);
            return (((f.flags[at]>>(value&7))&1)!=0)^((kind&32)!=0);
        }
        if(kind==0xfb)return(value&1)==0;
        if(kind==0xfc)return(value&1)!=0;
        if(kind==0xfd)return f==null||value!=f.entry;
        if(kind==0xfa)return f!=null&&value==f.phase;
        if(kind==0xfe)return f!=null&&value==f.geometryValue;
        if(kind==0xff)return f!=null&&(f.geometryToggle^(value&1))!=0;
        return false;
    }
    public static final class Frame {
        public final int area,entry,phase;
        public final byte[] objects,flags,actors;
        public int geometryValue,geometryToggle;
        public byte[] camera;
        public int clock,randomSeed;
        public boolean randomValid;
        final Map<Integer,byte[]> bankHeaders=new HashMap<>();
        Frame(int area,int entry,byte[] objects,byte[] flags,int phase,byte[] actors){this.area=area;this.entry=entry;this.objects=objects;this.flags=flags;this.phase=phase;this.actors=actors;}
    }
}
