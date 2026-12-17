package com.chimeragaming.pixelnavigator.games.goldensun;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Original AGSE battle flag, allocation identities, and current unit stats. */
public final class GoldenSunBattleState {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private byte[] arena;
    private long arenaIdentity,arenaAt;
    public GoldenSunBattleState(Object client)throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> requests,long address,int length)throws Exception {requests.add(pair.newInstance(address,length));}
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> requests)throws Exception {return (Map<Long,byte[]>)read.invoke(client,requests,250L);}
    private static byte[] bytes(Map<Long,byte[]> memory,long address,int length) {
        for(Map.Entry<Long,byte[]> e:memory.entrySet()) {
            byte[] data=e.getValue();long offset=address-e.getKey();
            if(data!=null && offset>=0 && offset<=data.length-length)return Arrays.copyOfRange(data,(int)offset,(int)offset+length);
        }
        return null;
    }
    private static long pointer(byte[] data,int offset){return GoldenSunState.integer(data,offset)&0xffffffffL;}
    private static boolean allocation(long address,int length){return (address&3)==0 && address>=0x02005000L && address+length<=0x02040000L;}
    private static boolean active(byte[] flags){return flags!=null && (flags[0x103>>3]&(1<<(0x103&7)))!=0;}
    public Snapshot read() {
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x02000060L,1);
            byte[] combat=bytes(batch(requests),0x02000060L,1);
            if(combat==null || (combat[0]&8)==0){arena=null;arenaIdentity=0;return null;}
            requests.clear();
            request(requests,0x080000a0L,30);request(requests,0x02000040L,0x40);request(requests,0x03001e74L,4);request(requests,0x03001f28L,4);
            Map<Long,byte[]> memory=batch(requests);
            byte[] header=bytes(memory,0x080000a0L,30),flags=bytes(memory,0x02000040L,0x40);
            if(header==null || !new String(header,0,16,StandardCharsets.US_ASCII).equals("Golden_Sun_AAGSE") || (header[18]&255)!=150 || header[28]!=0 || !active(flags))return null;
            byte[] battlePointer=bytes(memory,0x03001e74L,4),unitPointer=bytes(memory,0x03001f28L,4);
            if(battlePointer==null || unitPointer==null)return null;
            long battle=pointer(battlePointer,0),units=pointer(unitPointer,0);
            if(!allocation(battle,0x300) || !allocation(units,6*332))return null;
            if(arenaIdentity!=battle){arena=null;arenaIdentity=battle;}
            boolean refreshArena=arena==null || System.nanoTime()-arenaAt>250000000L;
            requests.clear();request(requests,battle,0x300);request(requests,units,6*332);request(requests,0x02000500L,8*332);request(requests,0x05000200L,0x200);
            request(requests,0x05000000L,0x200);
            if(refreshArena){request(requests,0x06008000L,0x4000);request(requests,0x0600c000L,0x4000);}
            memory.putAll(batch(requests));
            byte[] owner=bytes(memory,battle,0x300),enemyBytes=bytes(memory,units,6*332),partyBytes=bytes(memory,0x02000500L,8*332),palette=bytes(memory,0x05000200L,0x200),backgroundPalette=bytes(memory,0x05000000L,0x200);
            if(owner==null || enemyBytes==null || partyBytes==null || palette==null || backgroundPalette==null)return null;
            if(refreshArena){byte[] low=bytes(memory,0x06008000L,0x4000),high=bytes(memory,0x0600c000L,0x4000);if(low!=null && high!=null){arena=new byte[0x8000];System.arraycopy(low,0,arena,0,0x4000);System.arraycopy(high,0,arena,0x4000,0x4000);arenaAt=System.nanoTime();}}
            int group=GoldenSunState.integer(owner,0);
            if(group<0 || group>=380)return null;
            List<Unit> enemies=new ArrayList<>(),party=new ArrayList<>();
            for(int slot=0;slot<6;slot++) {
                byte[] data=Arrays.copyOfRange(enemyBytes,slot*332,(slot+1)*332);
                int id=data[0x128]&255;
                if(id<8 || id>=172 || GoldenSunState.half(data,0x34)==0)continue;
                Unit unit=unit(data,slot,id);if(unit!=null)enemies.add(unit);
            }
            for(int slot=0;slot<8;slot++)if((owner[0x2dc+slot]&255)!=255) {
                byte[] data=Arrays.copyOfRange(partyBytes,slot*332,(slot+1)*332);
                Unit unit=unit(data,slot,slot);if(unit!=null)party.add(unit);
            }
            // Battle memory is freed and reused on return to the field. Recheck
            // the flag and both allocations before accepting their contents.
            requests.clear();request(requests,0x02000040L,0x40);request(requests,0x03001e74L,4);request(requests,0x03001f28L,4);request(requests,battle,4);
            Map<Long,byte[]> checked=batch(requests);
            if(!active(bytes(checked,0x02000040L,0x40)) || !Arrays.equals(battlePointer,bytes(checked,0x03001e74L,4)) || !Arrays.equals(unitPointer,bytes(checked,0x03001f28L,4)) || !Arrays.equals(Arrays.copyOfRange(owner,0,4),bytes(checked,battle,4)))return null;
            return new Snapshot(battle,group,enemies,party,palette,arena,backgroundPalette);
        }catch(Exception disconnected){return null;}
    }
    private static Unit unit(byte[] data,int slot,int id) {
        int end=0;while(end<15 && data[end]!=0){if((data[end]&255)<32 || (data[end]&255)>126)return null;end++;}
        if(end==0 || (data[15]&255)==0 || (data[15]&255)>99)return null;
        int maxHP=GoldenSunState.half(data,0x34),hp=GoldenSunState.half(data,0x38),maxPP=GoldenSunState.half(data,0x36),pp=GoldenSunState.half(data,0x3a);
        if(maxHP==0 || hp>maxHP || pp>maxPP)return null;
        int[] resistance=new int[4],power=new int[4];
        for(int element=0;element<4;element++){power[element]=GoldenSunState.half(data,0x48+element*2);resistance[element]=GoldenSunState.half(data,0x50+element*2);}
        List<String> status=new ArrayList<>();
        if(hp==0)status.add("Down");if(data[0x131]!=0)status.add("Poison");if(data[0x138]!=0)status.add("Delusion");if(data[0x13b]!=0)status.add("Stun");if(data[0x13c]!=0)status.add("Sleep");if(data[0x13d]!=0)status.add("Psynergy seal");if(data[0x140]!=0)status.add("Haunt");if(data[0x141]!=0)status.add("Death curse");
        return new Unit(slot,id,new String(data,0,end,StandardCharsets.US_ASCII),data[15]&255,hp,maxHP,pp,maxPP,GoldenSunState.half(data,0x3c),GoldenSunState.half(data,0x3e),GoldenSunState.half(data,0x40),data[0x42]&255,power,resistance,status);
    }
    public static final class Unit {
        public final int slot,id,level,hp,maxHP,pp,maxPP,attack,defense,agility,luck;public final String name;public final int[] power,resistance;public final List<String> status;
        Unit(int slot,int id,String name,int level,int hp,int maxHP,int pp,int maxPP,int attack,int defense,int agility,int luck,int[] power,int[] resistance,List<String> status){this.slot=slot;this.id=id;this.name=name;this.level=level;this.hp=hp;this.maxHP=maxHP;this.pp=pp;this.maxPP=maxPP;this.attack=attack;this.defense=defense;this.agility=agility;this.luck=luck;this.power=power;this.resistance=resistance;this.status=Collections.unmodifiableList(status);}
    }
    public static final class Snapshot {
        public final long identity;public final int group;public final List<Unit> enemies,party;public final byte[] palette,arena,backgroundPalette;
        Snapshot(long identity,int group,List<Unit> enemies,List<Unit> party,byte[] palette,byte[] arena,byte[] backgroundPalette){this.identity=identity;this.group=group;this.enemies=Collections.unmodifiableList(enemies);this.party=Collections.unmodifiableList(party);this.palette=palette;this.arena=arena;this.backgroundPalette=backgroundPalette;}
    }
}
