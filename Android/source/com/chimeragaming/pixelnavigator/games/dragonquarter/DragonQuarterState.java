package com.chimeragaming.pixelnavigator.games.dragonquarter;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Read-only original USA field actors and native battle participants. */
public final class DragonQuarterState {
    public static final long FIELD=0x7f6ba0L,BATTLE=0x54f3a0L,PARTY=0x7fc2a0L,MODE=0x7fd760L;
    public static final int FIELD_COUNT=48,FIELD_SIZE=0x1d0,BATTLE_COUNT=10,BATTLE_SIZE=0x220;
    private static final long CODE=0x1682b0L;
    private static final String CODE_SHA="6b8633ac0c1c902d73a9ee9aeacc190d682a5c0b93bb549e06b5a6fa35f5a071";
    final Object client; final Constructor<?> pair; final Method read;
    long verifiedAt; boolean verified;
    public String status="Waiting for Breath of Fire: Dragon Quarter";
    public DragonQuarterState(Object client)throws Exception {
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    void request(List<Object> ranges,long address,int count)throws Exception {
        for(int at=0;at<count;at+=1024)ranges.add(pair.newInstance(address+at,Math.min(1024,count-at)));
    }
    static byte[] collect(Map<Long,byte[]> rows,long address,int count) {
        byte[] result=new byte[count];
        for(int at=0;at<count;at+=1024){int n=Math.min(1024,count-at);byte[] part=rows.get(address+at);
            if(part==null||part.length!=n)return null;System.arraycopy(part,0,result,at,n);}
        return result;
    }
    @SuppressWarnings("unchecked") Map<Long,byte[]> batch(List<Object> ranges)throws Exception {
        return (Map<Long,byte[]>)read.invoke(client,ranges,200L);
    }
    static int half(byte[] b,int p){return(b[p]&255)|((b[p+1]&255)<<8);}
    static int integer(byte[] b,int p){return half(b,p)|(half(b,p+2)<<16);}
    static long word(byte[] b,int p){return integer(b,p)&0xffffffffL;}
    static float number(byte[] b,int p){return Float.intBitsToFloat(integer(b,p));}
    static boolean pointer(long address,int bytes){return (address&3)==0&&address>=0x100000L&&address+bytes<=0x2000000L;}
    static String digest(byte[] data)throws Exception {
        byte[] hash=MessageDigest.getInstance("SHA-256").digest(data);StringBuilder out=new StringBuilder(64);
        for(byte v:hash){out.append("0123456789abcdef".charAt((v&255)>>>4));out.append("0123456789abcdef".charAt(v&15));}return out.toString();
    }
    public Snapshot readNative() {
        try {
            long now=System.nanoTime();boolean verify=!verified||now-verifiedAt>=1_000_000_000L;
            List<Object> ranges=new ArrayList<>();request(ranges,MODE,16);request(ranges,FIELD,FIELD_COUNT*FIELD_SIZE);
            request(ranges,BATTLE,BATTLE_COUNT*BATTLE_SIZE);request(ranges,PARTY,12+16);request(ranges,0x73b190L,12);
            request(ranges,0x1ec4000L,1024);request(ranges,0x1eca000L,1024);
            if(verify){request(ranges,CODE,64);request(ranges,0x116a000L,24);}
            Map<Long,byte[]> initial=batch(ranges);
            if(verify){byte[] code=collect(initial,CODE,64),name=collect(initial,0x116a000L,24);
                if(code==null||name==null){status="Connection interrupted";return null;}
                if(!CODE_SHA.equals(digest(code))||!new String(name,0,11,StandardCharsets.US_ASCII).equals("Goo Element")){
                    verified=false;status="Different game";return null;}
                verified=true;verifiedAt=now;
            }
            byte[] mode=collect(initial,MODE,16),field=collect(initial,FIELD,FIELD_COUNT*FIELD_SIZE);
            byte[] battle=collect(initial,BATTLE,BATTLE_COUNT*BATTLE_SIZE),party=collect(initial,PARTY,28),camera=collect(initial,0x73b190L,12);
            if(mode==null||field==null||battle==null||party==null||camera==null){status="Connection interrupted";return null;}
            int nativeMode=mode[0]&255;if(nativeMode>5){status="Entering area";return null;}
            List<Enemy> enemies=new ArrayList<>();ranges=new ArrayList<>();request(ranges,MODE,4);
            if(nativeMode==2)for(int slot=0;slot<BATTLE_COUNT;slot++) {
                int at=slot*BATTLE_SIZE;if((battle[at]&1)==0)continue;
                int id=battle[at+0x176]&255;long stats=word(battle,at+0x16c);
                if(id>=97||!pointer(stats,0x70)){status="Entering battle";return null;}
                enemies.add(new Enemy(slot,id,stats));request(ranges,stats,0x70);
                request(ranges,BATTLE+at,4);request(ranges,BATTLE+at+0x16c,12);
            }
            Map<Long,byte[]> dependent=batch(ranges);byte[] modeAfter=collect(dependent,MODE,4);
            if(modeAfter==null||(modeAfter[0]&255)!=nativeMode){status="Entering area";return null;}
            for(Enemy enemy:enemies) {
                long at=BATTLE+(long)enemy.slot*BATTLE_SIZE;byte[] header=collect(dependent,at,4),binding=collect(dependent,at+0x16c,12);
                byte[] stats=collect(dependent,enemy.stats,0x70);
                if(header==null||binding==null||stats==null||(header[0]&1)==0||word(binding,0)!=enemy.stats||(binding[10]&255)!=enemy.id){status="Entering battle";return null;}
                int end=0;while(end<24&&stats[end]!=0)end++;
                enemy.name=new String(stats,0,end,StandardCharsets.US_ASCII);enemy.hp=integer(stats,0x18);
                enemy.maxHp=integer(stats,0x64);enemy.level=half(stats,0x1e);
                if(end==0||enemy.hp<0||enemy.maxHp<=0||enemy.hp>enemy.maxHp||enemy.maxHp>1000000||enemy.level>255){status="Entering battle";return null;}
                for(int i=0;i<end;i++)if(stats[i]<32||stats[i]>126){status="Entering battle";return null;}
            }
            Snapshot snapshot=new Snapshot(nativeMode,field,enemies,number(party,16),number(party,20),number(party,24),
                    number(camera,0),number(camera,4),number(camera,8),collect(initial,0x1ec4000L,1024),collect(initial,0x1eca000L,1024),now);
            status=nativeMode==2?"Battle":"Connected";return snapshot;
        } catch(Exception unavailable){status="RetroArch memory unavailable";return null;}
    }
    public static final class Enemy {
        public final int slot,id; public final long stats; public String name=""; public int hp,maxHp,level;
        Enemy(int slot,int id,long stats){this.slot=slot;this.id=id;this.stats=stats;}
    }
    public static final class Snapshot {
        public final int mode; public final byte[] actors;public final List<Enemy> enemies;
        public final float x,elevation,z,forwardX,pitch,forwardZ;public final byte[][] geometry;public final long sampledAt;
        Snapshot(int mode,byte[] actors,List<Enemy> enemies,float x,float elevation,float z,float forwardX,float pitch,float forwardZ,byte[] first,byte[] second,long sampledAt){
            this.mode=mode;this.actors=actors;this.enemies=Collections.unmodifiableList(enemies);this.x=x;this.elevation=elevation;this.z=z;
            this.forwardX=forwardX;this.pitch=pitch;this.forwardZ=forwardZ;this.geometry=new byte[][]{first,second};this.sampledAt=sampledAt;
        }
    }
}
