package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;

/** Monomyth 1.0: native 100-byte Pokemon record, custom cipher, native PID shuffle. */
public final class MonomythPokemonCodec {
    // Logical Growth/Attacks/EV/Misc -> native physical block, verified by executing 08056DB8.
    private static final int[][] BLOCKS={
        {0,1,2,3},{0,1,3,2},{0,2,1,3},{0,3,1,2},{0,2,3,1},{0,3,2,1},
        {1,0,2,3},{1,0,3,2},{2,0,1,3},{3,0,1,2},{2,0,3,1},{3,0,2,1},
        {1,2,0,3},{1,3,0,2},{2,1,0,3},{3,1,0,2},{2,3,0,1},{3,2,0,1},
        {1,2,3,0},{1,3,2,0},{2,1,3,0},{3,1,2,0},{2,3,1,0},{3,2,1,0}};
    public static final class Record {
        public final byte[] secure;
        public final int species,level,hp,maxHp,coat,extra;
        public final long personality,otId;
        public final boolean egg,shiny;
        Record(byte[] raw,byte[] clear){secure=clear;species=half(clear,0);personality=word(raw,0);otId=word(raw,4);
            level=u(raw,84);hp=half(raw,86);maxHp=half(raw,88);coat=(u(clear,39)>>>3)&15;extra=(u(clear,10)>>>6)&1;shiny=isShiny(otId,personality,species,coat);
            egg=(u(raw,19)&4)!=0||(word(clear,40)&0x40000000L)!=0;}
    }
    private static final int[] SHINY_LOCKED={311,300,86,393,387,389,390,391,388,392,297,298,296,299,380,394,386,397,398};
    private MonomythPokemonCodec() {}
    public static boolean isShiny(long otId,long personality,int species,int coat) {
        if(coat==15)return false;
        for(int locked:SHINY_LOCKED)if(species==locked)return false;
        int seed=(int)(personality^(personality>>>8)^(personality>>>16)^(personality>>>24))&15;
        if(seed==0)seed=1;else if(seed==15)seed=14;
        int value=(int)(otId^(otId>>>16)^personality^(personality>>>16))&65535;
        return value<8||coat==seed;
    }
    private static int ror(int value,int count){return Integer.rotateRight(value,count);}
    public static int nativeKey(long personality,long otId){
        int pid=(int)personality,ot=(int)otId;
        int a=ot+ror(pid^0x690,7)+ror(pid,11);
        return (pid+ror((ot^0x5a000000)^ror(a,13),17))^ror(ot,5);
    }
    public static Record decode(byte[] raw){
        if(raw==null||raw.length!=100||(u(raw,19)&1)!=0)return null;
        byte[] physical=new byte[48],clear=new byte[48];int sum=0;
        int key=nativeKey(word(raw,0),word(raw,4));
        for(int at=0;at<48;at+=4){int value=(int)word(raw,32+at)^key;
            for(int b=0;b<4;b++)physical[at+b]=(byte)(value>>>(b*8));sum+=(value&65535)+(value>>>16);}
        if((sum&65535)!=half(raw,28))return null;
        int[] order=BLOCKS[(int)(word(raw,0)%24)];
        for(int block=0;block<4;block++)System.arraycopy(physical,order[block]*12,clear,block*12,12);
        int species=half(clear,0),level=u(raw,84),hp=half(raw,86),maxHp=half(raw,88);
        if(species<1||species>404||level<1||level>100||maxHp<1||hp>maxHp)return null;
        return new Record(raw,clear);
    }
    public static byte[] encode(byte[] raw,byte[] clear){
        Record source=decode(raw);if(source==null||clear==null||clear.length!=48)throw new IllegalArgumentException("Invalid native Pokemon record.");
        byte[] result=raw.clone(),physical=new byte[48];int checksum=0,key=nativeKey(source.personality,source.otId);
        int[] order=BLOCKS[(int)(source.personality%24)];
        for(int block=0;block<4;block++)System.arraycopy(clear,block*12,physical,order[block]*12,12);
        for(int at=0;at<48;at+=4){int value=(int)word(physical,at);checksum+=(value&65535)+(value>>>16);int encrypted=value^key;for(int n=0;n<4;n++)result[32+at+n]=(byte)(encrypted>>>(n*8));}
        result[28]=(byte)checksum;result[29]=(byte)(checksum>>>8);
        if(decode(result)==null)throw new IllegalArgumentException("Invalid native Pokemon update.");return result;
    }
    public static int shinyCoat(long personality){int coat=(int)(personality^(personality>>>8)^(personality>>>16)^(personality>>>24))&15;return coat==0?1:coat==15?14:coat;}
    public static GbaPokemonRecord.Details details(byte[] raw,int species){
        Record mon=decode(raw);if(mon==null||mon.species!=species)return null;byte[] data=mon.secure;
        GbaPokemonRecord.Details d=new GbaPokemonRecord.Details();d.personality=mon.personality;d.otId=mon.otId;
        d.heldItem=half(data,2);d.experience=(int)word(data,4);d.nature=(int)(mon.personality%25);d.friendship=u(data,9);
        int bonuses=u(data,8);for(int i=0;i<4;i++){d.moves[i]=half(data,12+i*2);d.pp[i]=u(data,20+i);d.ppUps[i]=(bonuses>>>(i*2))&3;}
        long ivs=word(data,40);for(int i=0;i<6;i++){d.ivs[i]=(int)((ivs>>>(i*5))&31);d.evs[i]=u(data,24+i);}
        d.nativeCoat=mon.coat;d.nativeExtra=mon.extra;d.egg=mon.egg;d.abilitySlot=(u(data,47)>>>4)&3;d.metLocation=u(data,37);d.metLevel=half(data,38)&127;d.otGender=(half(data,38)>>>15)&1;
        // Native field38: Growth[10] low five bits; coat is separate Misc bits.
        d.ball=u(data,10)&31;return d;
    }
    public static Object inspect(byte[] raw){
        Record mon=decode(raw);if(mon==null)return null;
        try {Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader$PartyPokemon");
            Constructor<?> ctor=type.getConstructor(int.class,boolean.class);
            Object value=ctor.newInstance(mon.species,mon.shiny);
            Field name=type.getField("nickname"),egg=type.getField("egg");name.set(value,GbaPokemonText.nickname(raw));egg.setBoolean(value,mon.egg);type.getField("nativeRecord").set(value,raw.clone());return value;
        }catch(Exception unavailable){return null;}
    }
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static long word(byte[] data,int at){return (half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
}
