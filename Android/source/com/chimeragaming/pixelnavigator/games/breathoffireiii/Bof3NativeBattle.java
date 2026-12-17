package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.Arrays;

/** USA v1.1 scene dispatcher and enabled party actors. */
public final class Bof3NativeBattle {
    public static final long SCENE_MODE = 0x143b90L;
    public static final long PARTY_ACTORS = 0x145e90L;
    public static final long PARTY_COUNT = 0x146254L;
    public static final long ENEMY_STATS = 0x1eb6a4L;
    public static final long ENEMY_ACTORS = 0x1eb630L;
    private static final String[] NAMES = {"Ryu", "Nina", "Garr", "Teepo", "Rei", "Momo", "Peco"};
    private static final int ACTOR_STRIDE = 320;
    private static final int ACTOR_STATS = 116;
    private static final int ENEMY_STRIDE = 280;
    public static volatile Snapshot snapshot;

    private Bof3NativeBattle() {}

    public static Object read(Object client) {
        try {
            Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
            Method batchRead=client.getClass().getMethod("readBatch",List.class,long.class);
            List<Object> gate=new ArrayList<>();
            gate.add(pair.newInstance(SCENE_MODE,2));gate.add(pair.newInstance(0x3b800L,12));
            gate.add(pair.newInstance(Bof3FieldState.AREA,4));
            gate.add(pair.newInstance(Bof3FieldState.OBJECTS,5168));
            gate.add(pair.newInstance(Bof3FieldState.FLAGS,288));
            gate.add(pair.newInstance(0x146870L,1));
            gate.add(pair.newInstance(0x15933bL,2));
            gate.add(pair.newInstance(Bof3FieldState.CAMERA,18));
            gate.add(pair.newInstance(Bof3FieldState.CLOCK,4));
            gate.add(pair.newInstance(Bof3FieldState.RANDOM_HANDLER,4));
            gate.add(pair.newInstance(Bof3FieldState.randomAddress,4));
            gate.add(pair.newInstance(PARTY_ACTORS,ACTOR_STRIDE*3));
            for(int address:Bof3FieldState.bankAddresses())gate.add(pair.newInstance((long)address,64));
            Map<?,?> first=(Map<?,?>)batchRead.invoke(client,gate,250L);
            Bof3FieldState.update(first);
            if (!inBattle((byte[]) first.get(SCENE_MODE))) { snapshot=null; return null; }
            byte[] bankHeader=(byte[])first.get(0x3b800L);
            List<Object> requests = new ArrayList<>();
            requests.add(pair.newInstance(SCENE_MODE, 2));
            requests.add(pair.newInstance(0x1462f0L, 4));
            requests.add(pair.newInstance(PARTY_ACTORS, ACTOR_STRIDE * 3));
            requests.add(pair.newInstance(ENEMY_ACTORS, ENEMY_STRIDE * 6));
            requests.add(pair.newInstance(0x14632cL,4));
            requests.add(pair.newInstance(0x143f00L, 4));
            long[] banks=new long[3];
            if(bankHeader!=null&&bankHeader.length==12) {
                for(int i=0;i<3;i++) {
                    long offset=s32(bankHeader,i*4)&0xffffffffL;
                    if(offset>=12&&offset<0x80000) { banks[i]=0x3b800L+offset;requests.add(pair.newInstance(banks[i],64)); }
                }
                requests.add(pair.newInstance(0x3b800L,12));
            }
            Map<?, ?> batch = (Map<?, ?>) client.getClass().getMethod("readBatch", List.class, long.class)
                    .invoke(client, requests, 250L);
            if (!inBattle((byte[]) batch.get(SCENE_MODE))) { snapshot=null; return null; }
            byte[] actors = (byte[]) batch.get(PARTY_ACTORS);
            byte[] enemyActors = (byte[]) batch.get(ENEMY_ACTORS);
            byte[] count = (byte[]) batch.get(0x1462f0L);
            if (actors == null || actors.length != ACTOR_STRIDE * 3 || enemyActors == null
                    || enemyActors.length != ENEMY_STRIDE * 6 || count == null || count.length != 4) {snapshot=null;return null;}
            byte[] enemies=new byte[ENEMY_STRIDE*6];
            for(int slot=0;slot<6;slot++)System.arraycopy(enemyActors,slot*ENEMY_STRIDE+116,enemies,slot*ENEMY_STRIDE,ENEMY_STRIDE-116);

            String prefix = "com.chimeragaming.pixelnavigator.games.breathoffireiii.";
            Constructor<?> memberConstructor = Class.forName(prefix + "BreathOfFireIIILivePartyMember")
                    .getConstructor(int.class, String.class, int.class);
            List<Object> members = new ArrayList<>();
            for (Member member : party(actors, count[0]&255))
                members.add(memberConstructor.newInstance(member.slot, member.name, member.level));
            Constructor<?> enemyConstructor = Class.forName(prefix + "BreathOfFireIIILiveEnemy")
                    .getConstructor(int.class, String.class, int.class, int.class, int.class, int.class,
                            int.class, int.class, int.class, int.class, int.class, int.class);
            List<Object> visible = new ArrayList<>();
            for (int slot = 0; slot < 6; slot++) {
                int at = slot * ENEMY_STRIDE;
                if((enemyActors[at]&1)==0)continue;
                String name = ascii(enemies, at, 8);
                int hp = u16(enemies, at + 32), max = u16(enemies, at + 44);
                if (name == null || hp == 0 || max == 0 || hp > max) continue;
                visible.add(enemyConstructor.newInstance(slot, name, hp, max, u16(enemies, at + 34),
                        u16(enemies, at + 46), u16(enemies, at + 48), u16(enemies, at + 50),
                        u16(enemies, at + 52), u16(enemies, at + 54), u16(enemies, at + 36),
                        u16(enemies, at + 40)));
            }
            if (visible.isEmpty()) { snapshot=null; return null; }
            byte[] scene=(byte[])batch.get(0x143f00L);
            if(scene==null||scene.length!=4){snapshot=null;return null;}
            List<byte[]> sprites=new ArrayList<>();
            if(Arrays.equals(bankHeader,(byte[])batch.get(0x3b800L)))
                for(long address:banks){byte[] data=(byte[])batch.get(address);if(data!=null&&data.length==64)sprites.add(data);}
            Snapshot next=new Snapshot(actors,enemies,party(actors,count[0]&255),u16(scene,0),sprites);
            byte[] awarded=(byte[])batch.get(0x14632cL);
            int total=awarded!=null&&awarded.length==4?Math.max(0,s32(awarded,0)):0;
            for(int slot=0;slot<6;slot++)if((enemyActors[slot*ENEMY_STRIDE]&1)!=0&&u16(enemies,slot*ENEMY_STRIDE+32)>0)
                total+=u16(enemies,slot*ENEMY_STRIDE+18);
            next.totalExperience=total;
            snapshot=next;
            return Class.forName(prefix + "BreathOfFireIIILiveBattle")
                    .getConstructor(List.class, List.class).newInstance(visible, members);
        } catch (ReflectiveOperationException | RuntimeException failure) {
            snapshot=null;
            return null;
        }
    }

    public static boolean inBattle(byte[] mode) {
        // Native dispatcher at 0x80196fb8 selects battle handler 0x80197378 for mode 5.
        return mode != null && mode.length == 2 && u16(mode, 0) == 5;
    }

    public static List<Member> party(byte[] actors, int count) {
        List<Member> result = new ArrayList<>();
        if (actors == null || actors.length != ACTOR_STRIDE * 3 || count < 1 || count > 3) return result;
        Set<Integer> seen = new HashSet<>();
        for (int slot = 0; slot < count; slot++) {
            int actor = slot * ACTOR_STRIDE;
            if ((actors[actor] & 1) == 0) continue;
            int stats = actor + ACTOR_STATS;
            int id = actors[stats + 5] & 255, level = actors[stats + 6] & 255;
            if (id >= NAMES.length || level < 1 || level > 99 || !seen.add(id)) continue;
            String name = ascii(actors, stats, 5);
            if (!NAMES[id].equals(name)) continue;
            result.add(new Member(slot, NAMES[id], level));
        }
        return result;
    }

    public static int experienceEach(int total, int recipients) {
        // BATL_END 0x801eed08: (total + eligible - 1) / eligible.
        return recipients > 0 ? (int)((Math.max(0L,total)+recipients-1)/recipients) : 0;
    }

    public static final class Snapshot {
        public final byte[] enemies;
        public final List<Member> members;
        public final Map<String,Integer> figures=new HashMap<>();
        public final List<byte[]> spriteBanks;
        public final int recipients;
        public final int area;
        public final float x,y;
        public int totalExperience;
        Snapshot(byte[] actors,byte[] enemies,List<Member> members,int area,List<byte[]> sprites) {
            this.enemies=enemies;this.members=members;this.area=area;
            this.spriteBanks=sprites;
            x=s32(actors,0x34)/65536f;y=s32(actors,0x38)/65536f;
            int eligible=0;
            for(Member member:members) {
                int at=member.slot*ACTOR_STRIDE;
                if((u16(actors,at+0x80)&0x4000)==0&&(s32(actors,at+0x128)&0x400)==0)eligible++;
            }
            recipients=eligible;
            for(Member member:members)figures.put(member.name,actors[member.slot*ACTOR_STRIDE+0x79]&255);
        }
        public int experience(int slot) {return u16(enemies,slot*ENEMY_STRIDE+18);}
        public int zenny(int slot) {return u16(enemies,slot*ENEMY_STRIDE+16);}
    }

    private static int s32(byte[] data,int at){return u16(data,at)|(u16(data,at+2)<<16);}

    private static int u16(byte[] data, int at) {
        return (data[at] & 255) | ((data[at + 1] & 255) << 8);
    }

    private static String ascii(byte[] data, int at, int length) {
        StringBuilder result = new StringBuilder();
        for (int i = at; i < at + length && data[i] != 0; i++) {
            int value = data[i] & 255;
            if (value == 255) result.append(' ');
            else if (value >= 32 && value < 127) result.append((char) value);
            else return null;
        }
        String name = result.toString().trim();
        return name.isEmpty() ? null : name;
    }

    public static final class Member {
        public final int slot;
        public final String name;
        public final int level;
        Member(int slot, String name, int level) { this.slot = slot; this.name = name; this.level = level; }
    }
}
