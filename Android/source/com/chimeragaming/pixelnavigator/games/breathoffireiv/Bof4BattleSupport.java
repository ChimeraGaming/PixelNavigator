package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import java.lang.reflect.*;
import java.util.*;

/** Decode current scene records independently of retained encounter data. */
public final class Bof4BattleSupport {
    private static final String PACKAGE="com.chimeragaming.pixelnavigator.games.breathoffireiv.";
    private static final Set<String> PARTY=new HashSet<>(Arrays.asList("Ryu","Nina","Cray","Ershin","Scias","Ursula","Fou-Lu"));
    public static Map<Long,byte[]> batch(Object client,long[] addresses,int[] sizes)throws Exception {
        Constructor<?> pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        List<Object> requests=new ArrayList<>();
        for(int i=0;i<addresses.length;i++)requests.add(pair.newInstance(addresses[i],sizes[i]));
        return (Map<Long,byte[]>)client.getClass().getMethod("readBatch",List.class,long.class).invoke(client,requests,250L);
    }
    public static Boolean world(Object client) {
        try {byte[] field=batch(client,new long[]{0x11c944},new int[]{4}).get(0x11c944L);
            return field==null?null:half(field,0)==0x0805;
        }catch(Exception e){return null;}
    }
    private static volatile boolean confirmedExit;
    private static boolean arenaActive;
    private static final long BATTLE_MODE=0x116fad;
    public static boolean exitedBattle(){return confirmedExit;}
    public static Object read(Object client) {
        confirmedExit=false;
        try {
            boolean includedArena=arenaActive;
            Map<Long,byte[]> reads=includedArena?
                batch(client,new long[]{0x11c944,BATTLE_MODE,0x11dff8,0x1c6f5c,0x1c7a54,0x69800,0x36400},new int[]{4,1,60,2360,2232,4096,1024}):
                batch(client,new long[]{0x11c944,BATTLE_MODE,0x11dff8,0x1c6f5c,0x1c7a54},new int[]{4,1,60,2360,2232});
            byte[] mode=reads.get(BATTLE_MODE);
            Object battle=null;
            // The game sets this byte in battle setup and clears it in cleanup.
            // Enemy labels and living HP records can remain intact after fleeing.
            if(valid(mode,1)) {
                if(mode[0]==0)confirmedExit=true;
                else if(mode[0]==1)battle=decode(reads.get(0x11c944L),reads.get(0x11dff8L),reads.get(0x1c6f5cL),reads.get(0x1c7a54L));
            }
            if(battle!=null){
                Map<Long,byte[]> terrain=includedArena?reads:batch(client,new long[]{0x69800,0x36400},new int[]{4096,1024});
                Bof4MapAssets.updateArena(terrain.get(0x69800L),terrain.get(0x36400L));arenaActive=true;
            }else if(confirmedExit){Bof4MapAssets.clearArena();arenaActive=false;}
            byte[] scene=reads.get(0x11c944L);
            if(confirmedExit&&valid(scene,4)&&half(scene,0)!=0x0805)Bof4FieldActors.update(client);
            return battle;
        }catch(Exception e){return null;}
    }
    public static Object decode(byte[] field,byte[] labels,byte[] records,byte[] roster)throws Exception {
        confirmedExit=false;
        if(!valid(field,4)||!valid(labels,60)||!valid(records,2360)||!valid(roster,2232))return null;
        Constructor<?> enemy=Class.forName(PACKAGE+"BreathOfFireIVLiveEnemy").getConstructor(String.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class);
        Constructor<?> member=Class.forName(PACKAGE+"BreathOfFireIVLivePartyMember").getConstructor(String.class,int.class,int.class,int.class);
        List<Object> enemies=new ArrayList<>(),party=new ArrayList<>();
        Set<String> seen=new HashSet<>();
        for(int group=0;group<6;group++) {
            int label=group*10;String name=ascii(labels,label+2,8);
            if((labels[label]&255)==255||name==null||labels[label+1]<=0||labels[label+1]>6||!seen.add(name))continue;
            int quantity=0,hp=0,max=0,ap=0,maxAp=0,first=-1;
            for(int slot=0;slot<6;slot++) {
                int at=slot*456;
                if(!name.equals(ascii(records,at,8)))continue;
                int h=word(records,at+20),m=word(records,at+56),a=word(records,at+24),ma=word(records,at+60);
                if(m<=0||m>=1000000||h<=0||h>m||a<0||ma<0||ma>=1000000||a>ma)continue;
                if(quantity>=(labels[label+1]&255))continue;
                if(first<0)first=at;quantity++;hp+=h;max+=m;ap+=a;maxAp+=ma;
            }
            if(first<0||quantity==0)continue;
            quantity=Math.min(quantity,labels[label+1]&255);
            enemies.add(enemy.newInstance(name,quantity,Math.min(99,half(records,first+10)),hp,max,ap,maxAp,half(records,first+66),half(records,first+68),half(records,first+70),half(records,first+72)));
        }
        if(enemies.isEmpty())return null;
        for(int slot=0;slot<6;slot++) {
            int at=slot*420;String name=ascii(roster,at,8);
            if(!PARTY.contains(name))continue;
            int level=half(roster,at+10),hp=word(roster,at+20),max=word(roster,at+56);
            if(level>=1&&level<=99&&max>0&&max<1000000&&hp>=0&&hp<=max)party.add(member.newInstance(name,level,hp,max));
        }
        return Class.forName(PACKAGE+"BreathOfFireIVLiveBattle").getConstructor(List.class,List.class).newInstance(enemies,party);
    }
    private static boolean valid(byte[] bytes,int length){return bytes!=null&&bytes.length==length;}
    private static String ascii(byte[] bytes,int at,int length) {
        StringBuilder name=new StringBuilder();
        for(int i=at;i<at+length;i++){int b=bytes[i]&255;if(b==0)break;if(b<32||b>126)return null;name.append((char)b);}
        String value=name.toString().trim();return value.isEmpty()?null:value;
    }
    private static int half(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
    private static int word(byte[] b,int at){return half(b,at)|(half(b,at+2)<<16);}
}
