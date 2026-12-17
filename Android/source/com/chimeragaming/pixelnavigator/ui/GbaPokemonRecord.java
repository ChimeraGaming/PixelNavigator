package com.chimeragaming.pixelnavigator.ui;

/** Decode Generation III secure fields; custom record sizes are unsupported. */
public final class GbaPokemonRecord {
    private static final int[][] ORDERS={
        {0,1,2,3},{0,1,3,2},{0,2,1,3},{0,2,3,1},{0,3,1,2},{0,3,2,1},
        {1,0,2,3},{1,0,3,2},{1,2,0,3},{1,2,3,0},{1,3,0,2},{1,3,2,0},
        {2,0,1,3},{2,0,3,1},{2,1,0,3},{2,1,3,0},{2,3,0,1},{2,3,1,0},
        {3,0,1,2},{3,0,2,1},{3,1,0,2},{3,1,2,0},{3,2,0,1},{3,2,1,0}
    };
    public static final class Details {
        public long personality,otId;
        public int heldItem,experience,nature,friendship,metLocation,metLevel,otGender,abilitySlot,ball=-1;
        public int nativeCoat=-1,nativeExtra=-1;
        public boolean egg;
        public final int[] moves=new int[4],pp=new int[4],ppUps=new int[4],ivs=new int[6],evs=new int[6];
    }
    private GbaPokemonRecord() {}
    public static Details decode(byte[] record,String format,String game,int species) {
        if("pokemon_monomyth".equals(game))return MonomythPokemonCodec.details(record,species);
        if(record==null||record.length!=100||species<1)return null;
        boolean plainExpansion="EXPANSION_COMPRESSED".equals(format)
            &&("pokemon_unbound".equals(game)||"pokemon_odyssey".equals(game));
        boolean encrypted="STANDARD_ENCRYPTED".equals(format)||"CLOVER_ENCRYPTED".equals(format)||"EXPANSION_ENCRYPTED".equals(format);
        if(!plainExpansion&&!encrypted)return null;
        byte[] secure=new byte[48];
        long personality=word(record,0),otId=word(record,4);
        if(plainExpansion)System.arraycopy(record,32,secure,0,48);
        else {
            long key=personality^otId;int checksum=0;
            byte[] physical=new byte[48];
            for(int at=0;at<48;at+=4){
                long value=word(record,32+at)^key;
                for(int b=0;b<4;b++)physical[at+b]=(byte)(value>>>(8*b));
                checksum+=(int)(value&65535)+(int)((value>>>16)&65535);
            }
            if((checksum&65535)!=half(record,28))return null;
            int[] order=ORDERS[(int)(personality%24)];
            for(int block=0;block<4;block++)System.arraycopy(physical,block*12,secure,order[block]*12,12);
        }
        int storedSpecies=half(secure,0);
        if(plainExpansion||"EXPANSION_ENCRYPTED".equals(format))storedSpecies&=2047;
        if(storedSpecies!=species)return null;
        Details result=new Details();result.personality=personality;result.otId=otId;
        result.heldItem=half(secure,2);long exp=word(secure,4);
        if(exp>Integer.MAX_VALUE&&!"pokemon_lazarus".equals(game))return null;
        result.experience="pokemon_lazarus".equals(game)?-1:(int)exp;result.nature=(int)(personality%25);result.friendship=u(secure,9);
        if(plainExpansion)result.ball=u(secure,10);
        int bonuses=u(secure,8);
        for(int move=0;move<4;move++){
            result.moves[move]=half(secure,12+move*2);
            if(result.moves[move]!=0){result.pp[move]=u(secure,20+move);result.ppUps[move]=(bonuses>>>(move*2))&3;}
        }
        long ivs=word(secure,40);
        for(int stat=0;stat<6;stat++){result.ivs[stat]=(int)((ivs>>>(stat*5))&31);result.evs[stat]=u(secure,24+stat);}
        result.egg=(ivs&0x40000000L)!=0||("pokemon_team_rocket_edition_dragonsden".equals(game)
            ?(u(record,18)&0x20)!=0:(u(record,19)&4)!=0);
        // TRE's ROM GetMonData(0x2f) reads the low two bits of substruct3[11].
        result.abilitySlot="pokemon_team_rocket_edition_dragonsden".equals(game)
            ?u(secure,47)&3
            :plainExpansion?((ivs&0x80000000L)!=0?2:(int)(personality&1)):(int)(ivs>>>31);
        result.metLocation=u(secure,37);result.metLevel=half(secure,38)&127;result.otGender=(half(secure,38)>>>15)&1;
        return result;
    }
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static long word(byte[] data,int at){return (half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
}
