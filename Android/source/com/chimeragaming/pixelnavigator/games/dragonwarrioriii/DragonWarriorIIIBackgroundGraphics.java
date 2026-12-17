package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;

import org.json.JSONArray;
import org.json.JSONObject;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/** Native terrain animation programs, including their deferred DMA phase. */
public final class DragonWarriorIIIBackgroundGraphics {
    final int[][] groups,worlds;
    final Map<Integer,Program> programs=new HashMap<>();
    String identity;
    int lastPhase=-1,lastClock=-1;
    boolean cycleKnown;
    DragonWarriorIIIState.Snapshot cachedState;
    Frame cachedFrame;

    public DragonWarriorIIIBackgroundGraphics(JSONObject catalog,Map<Integer,byte[][]> frames)throws Exception{
        groups=tables(catalog.getJSONArray("groups"));worlds=tables(catalog.getJSONArray("worlds"));
        if(groups.length!=128||worlds.length!=2)throw new IllegalArgumentException("Native animation tables");
        JSONObject rows=catalog.getJSONObject("programs");
        for(Iterator<String> keys=rows.keys();keys.hasNext();){
            String key=keys.next();int id=Integer.parseInt(key);JSONObject row=rows.getJSONObject(key);
            programs.put(id,new Program(row,frames.get(id)));
        }
    }
    static int[][] tables(JSONArray source)throws Exception{
        int[][] result=new int[source.length()][];
        for(int n=0;n<result.length;n++){
            JSONArray row=source.getJSONArray(n);result[n]=new int[row.length()];
            for(int i=0;i<row.length();i++)result[n][i]=row.getInt(i);
        }
        return result;
    }
    static int u(byte[] data,int at){return data[at]&255;}
    static int word(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    public synchronized void reset(){identity=null;lastPhase=-1;lastClock=-1;cycleKnown=false;cachedState=null;cachedFrame=null;}
    public synchronized Frame frame(DragonWarriorIIIState.Snapshot state){
        if(state==cachedState&&cachedFrame!=null)return cachedFrame;
        if(state==null||!state.field||state.transitioning){reset();return new Frame(Collections.<Overlay>emptyList());}
        String key=state.mapKey()+":"+state.mapGroup+":"+state.mapVariant+(state.world?"":":"+u(state.ram,0xd7b));
        int phase=u(state.ram,0xd7c),clock=word(state.ram,0x2ad),tick=u(state.ram,0xd7d);
        if(!key.equals(identity)||(lastClock>=0&&((clock-lastClock)&65535)>128)){
            identity=key;cycleKnown=false;lastPhase=-1;
        }
        int[] active;
        if(state.world)active=worlds[state.mapVariant==0?0:1];
        else{
            int profile=u(state.ram,0xd7b);
            if(profile==255){lastPhase=phase;lastClock=clock;cachedState=state;cachedFrame=new Frame(Collections.<Overlay>emptyList());return cachedFrame;}
            int[] table=groups[state.mapGroup&127];
            if(profile>=table.length)return remember(state,phase,clock,unknownBackground());
            active=new int[]{table[profile]};
        }
        Program first=active.length==0?null:programs.get(active[0]);
        int cycle=first==null?0:first.frames.length;
        if(lastPhase>=0&&phase==0&&lastPhase!=0&&cycle>0&&lastPhase!=cycle-1)cycleKnown=false;
        boolean observedCycle=cycleKnown;
        if(!state.world&&phase>0)cycleKnown=true;
        if(state.world&&phase>0&&(cycleKnown||phase>1||tick>=7))cycleKnown=true;
        // Exposed bank0 water programs are an independent oracle at a cold world wrap.
        if(state.world&&!cycleKnown&&phase==0)for(int n=0;n<active.length;n++){
            Program program=programs.get(active[n]);if(program==null||program.bank!=0)continue;
            int expected=n==0||tick<n?program.frames.length-1:0;
            if(expected==0)continue;
            byte[] actual=Arrays.copyOfRange(state.vram0,program.destination-0x8000,program.destination-0x8000+program.length);
            if(Arrays.equals(actual,program.frames[expected])&&!Arrays.equals(actual,program.frames[0])){cycleKnown=true;break;}
        }
        List<Overlay> result=new ArrayList<>();
        for(int n=0;n<active.length;n++){
            Program program=programs.get(active[n]);if(program==null)continue;
            if(program.bank==0){
                result.add(new Overlay(0,program.destination,program.length,Arrays.copyOfRange(state.vram0,program.destination-0x8000,program.destination-0x8000+program.length)));continue;
            }
            if(state.vram1.length==8192){
                result.add(new Overlay(1,program.destination,program.length,Arrays.copyOfRange(state.vram1,program.destination-0x8000,program.destination-0x8000+program.length)));continue;
            }
            int queued=pending(state.ram,program),count=program.frames.length,display;
            boolean known=cycleKnown&&phase<count;
            if(queued>=0){
                display=(queued+count-1)%count;
                if(queued==0&&!observedCycle)known=false;
            }else display=state.world?(n==0||tick<n?(phase+count-1)%count:phase%count):(phase+count-1)%count;
            result.add(new Overlay(1,program.destination,program.length,known?program.frames[display]:null));
        }
        return remember(state,phase,clock,new Frame(result));
    }
    Frame remember(DragonWarriorIIIState.Snapshot state,int phase,int clock,Frame frame){
        lastPhase=phase;lastClock=clock;cachedState=state;cachedFrame=frame;return frame;
    }
    static Frame unknownBackground(){return new Frame(Collections.singletonList(new Overlay(1,0x8800,4096,null)));}
    static int pending(byte[] ram,Program program){
        int count=u(ram,0x180);if(count>16)return -1;
        for(int n=0;n<count;n++){
            int at=0x181+n*8;
            if((u(ram,at+2)<<8|u(ram,at+3))!=program.destination||u(ram,at+4)!=program.sourceBank||
                u(ram,at+5)!=program.bank||(u(ram,at+6)+1)*16!=program.length)continue;
            int pointer=u(ram,at)*256+u(ram,at+1);
            for(int phase=0;phase<program.pointers.length;phase++)if(program.pointers[phase]==pointer)return phase;
        }
        return -1;
    }
    static final class Program {
        final int destination,bank,sourceBank,length;
        final int[] pointers;
        final byte[][] frames;
        Program(JSONObject row,byte[][] data)throws Exception{
            destination=row.getInt("destination");bank=row.getInt("bank");sourceBank=row.getInt("sourceBank");
            int count=row.getInt("frameCount");JSONArray source=row.getJSONArray("sourcePointers");
            if((count!=4&&count!=8)||data==null||data.length!=count||source.length()!=count||bank<0||bank>1||
                destination<0x8800||destination>=0x9800)throw new IllegalArgumentException("Native animation program");
            frames=new byte[count][];pointers=new int[count];length=data[0].length;
            if(length==0||(length&15)!=0||destination+length>0x9800)throw new IllegalArgumentException("Native animation extent");
            for(int n=0;n<count;n++){
                if(data[n]==null||data[n].length!=length)throw new IllegalArgumentException("Native animation frame");
                frames[n]=data[n].clone();pointers[n]=source.getInt(n);
            }
        }
    }
    public static final class Overlay {
        public final int bank,destination,length;
        public final byte[] data;
        public final boolean known;
        Overlay(int bank,int destination,int length,byte[] data){this.bank=bank;this.destination=destination;this.length=length;this.data=data;known=data!=null;}
        public boolean contains(int vramBank,int address){return bank==vramBank&&address>=destination&&address<destination+length;}
    }
    public static final class Frame {
        public final boolean known;
        public final List<Overlay> overlays;
        Frame(List<Overlay> overlays){
            this.overlays=Collections.unmodifiableList(overlays);boolean all=true;for(Overlay overlay:overlays)all&=overlay.known;known=all;
        }
        public boolean knownAt(int vramBank,int address){
            for(Overlay overlay:overlays)if(!overlay.known&&overlay.contains(vramBank,address))return false;
            return true;
        }
    }
}
