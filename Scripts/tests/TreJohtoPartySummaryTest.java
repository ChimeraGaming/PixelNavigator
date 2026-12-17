package com.chimeragaming.pixelnavigator.ui;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.Arrays;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Checks the original Johto ROM's 36-byte species fields and summary navigation. */
public final class TreJohtoPartySummaryTest {
    private static final byte[] ZUBAT={50,55,45,65,40,50,3,2,-1,0,54,0,64,0,0,0,0,0,127,15,70,0,4,4,39,0,-105,0,-105,0,0,6,0,0,0,0};
    private static final byte[] BULBASAUR={45,49,49,45,65,65,12,3,45,0,64,0,0,1,0,0,0,0,31,20,70,3,1,7,65,0,34,0,34,0,0,3,0,0,0,0};
    private static void equal(int actual,int expected,String label){if(actual!=expected)throw new AssertionError(label+": "+actual+" != "+expected);}
    private static byte[] hex(String value){
        byte[] result=new byte[value.length()/2];
        for(int i=0;i<result.length;i++)result[i]=(byte)Integer.parseInt(value.substring(i*2,i*2+2),16);
        return result;
    }
    private static void word(byte[] bytes,int at,int value){for(int i=0;i<4;i++)bytes[at+i]=(byte)(value>>(i*8));}
    private static void name(byte[] rom,int at,int length,String expected){
        String actual=GbaPokemonText.text(rom,at,length);
        if(!expected.equals(actual))throw new AssertionError("ROM text at "+Integer.toHexString(at)+": "+actual+" != "+expected);
    }
    private static int pointer(byte[] rom,int at){
        return (rom[at]&255)|((rom[at+1]&255)<<8)|((rom[at+2]&255)<<16)|((rom[at+3]&255)<<24);
    }
    private static int thumbBlTarget(byte[] rom,int at){
        int first=(rom[at]&255)|((rom[at+1]&255)<<8);
        int second=(rom[at+2]&255)|((rom[at+3]&255)<<8);
        if((first&0xf800)!=0xf000||(second&0xf800)!=0xf800)
            throw new AssertionError("Not a Thumb BL at "+Integer.toHexString(at));
        int offset=((first&0x7ff)<<12)|((second&0x7ff)<<1);
        if((offset&0x400000)!=0)offset-=0x800000;
        return 0x08000000+at+4+offset;
    }
    private static void rom(String zipPath)throws Exception{
        try(ZipFile zip=new ZipFile(zipPath)){
            ZipEntry game=null;
            java.util.Enumeration<? extends ZipEntry> entries=zip.entries();
            while(entries.hasMoreElements()){
                ZipEntry entry=entries.nextElement();
                if(entry.getName().toLowerCase(java.util.Locale.ROOT).endsWith(".gba")){game=entry;break;}
            }
            if(game==null)throw new AssertionError("TRE archive has no GBA ROM");
            ByteArrayOutputStream output=new ByteArrayOutputStream(33554432);
            try(InputStream input=zip.getInputStream(game)){
                byte[] buffer=new byte[65536];for(int count;(count=input.read(buffer))!=-1;)output.write(buffer,0,count);
            }
            byte[] bytes=output.toByteArray();equal(bytes.length,33554432,"TRE Johto ROM size");
            if(!Arrays.equals(Arrays.copyOfRange(bytes,0x5ad350+36,0x5ad350+72),BULBASAUR)
                    ||!Arrays.equals(Arrays.copyOfRange(bytes,0x5ad350+41*36,0x5ad350+42*36),ZUBAT))
                throw new AssertionError("TRE Johto species rows changed");
            name(bytes,0x59c279+13,"Pound".length()+1,"Pound");
            name(bytes,0x59c279+44*13,13,"Bite");
            name(bytes,0x59c279+71*13,13,"Absorb");
            name(bytes,0x59c279+48*13,13,"Supersonic");
            name(bytes,0x5a0d4a+39*17,17,"Inner Focus");
            name(bytes,0x5a0d4a+151*17,17,"Infiltrator");
            name(bytes,0x5a030d,26,"Passes through barriers.");
            equal(bytes[0x5a1f28+151*4]&255,13,"Infiltrator description pointer");
            equal(bytes[0x5ac070+5*4]&255,125,"ROM Zubat level-five EXP");
            equal(bytes[0x5ac070+6*4]&255,216,"ROM Zubat level-six EXP");
            int mapSections=0xcb0da8;
            equal(pointer(bytes,mapSections+4),0x08cb026c,"first met-place pointer");
            equal(pointer(bytes,mapSections+178*8+4),0x08cb0a2d,"Rocket Warehouse met-place pointer");
            name(bytes,0xcb026c,20,"LITTLEROOT TOWN");
            name(bytes,0xcb0a2d,24,"ROCKET WAREHOUSE");
            int moves=0x5a5948;
            int[][] expected={{1,0,35},{44,17,25},{48,0,20},{71,12,25}};
            for(int[] move:expected){
                int at=moves+move[0]*20;
                equal(bytes[at+4]&255,move[1],"TRE battle type for move "+move[0]);
                equal(bytes[at+6]&255,move[2],"TRE PP for move "+move[0]);
            }
            // The native Summary asks for field 0x15 and passes it as PP bonuses.
            // In this ROM that getter returns Growth byte 7, not byte 8.
            equal(pointer(bytes,0x97844+21*4),0x08097ae8,"TRE Summary bonus getter target");
            equal(bytes[0x97aea]&255,0xd4,"TRE Summary bonus byte load low");
            equal(bytes[0x97aeb]&255,0x79,"TRE Summary bonus byte load high");
            equal(bytes[0x1f3b5e]&255,0x15,"native Summary bonus field constant");
            equal(bytes[0x1f3b5f]&255,0x21,"native Summary bonus field MOV");
            equal(thumbBlTarget(bytes,0x1f3b60),0x080976b0,"native Summary calls getter");
            equal(thumbBlTarget(bytes,0x1f3b7c),0x08098b5c,"native Summary calculates maximum PP");
            equal(pointer(bytes,0x98b9c),0x085a5948,"native PP calculator's move table");
            equal(pointer(bytes,0x98ba0),0x086159c8,"native PP calculator's slot masks");
            if(!Arrays.equals(Arrays.copyOfRange(bytes,0x6159c8,0x6159cc),new byte[]{3,12,48,(byte)192}))
                throw new AssertionError("TRE PP bonus slot masks changed");
            int contests=0xc92bf0;
            int[][] contestExpected={{1,4},{44,4},{48,3},{71,3}};
            for(int[] move:contestExpected)equal(bytes[contests+move[0]*8+1]&255,move[1],"TRE contest type for move "+move[0]);
        }
    }
    public static void main(String[] args)throws Exception{
        // Captured from the live TRE Johto starter Summary: native ability is Infiltrator.
        byte[] partyRecord=hex("4D04BFA4E7911531D4E9D6D5E8FFB8BED0D912BBBBBBBBBBBBBB000087A60000"
            +"AA95AA95AB95AA95AA95AA958395AA951C95AA95ECD4A995AA272F94B6CD5AACAA95AA90ED9586959A95AA95BC8CBE95"
            +"0000000005FF150015000B0009000B000A000B00");
        GbaPokemonRecord.Details live=GbaPokemonRecord.decode(partyRecord,"STANDARD_ENCRYPTED","pokemon_team_rocket_edition_dragonsden",41);
        if(live==null)throw new AssertionError("Captured TRE starter did not decode");
        equal(live.abilitySlot,1,"TRE ROM ability field selects second slot");
        GbaPokemonRecord.Details standard=GbaPokemonRecord.decode(partyRecord,"STANDARD_ENCRYPTED","pokemon_glazed",41);
        if(standard==null)throw new AssertionError("Standard encrypted control did not decode");
        equal(standard.abilitySlot,0,"Other games retain IV ability field");
        byte[] exp=new byte[8*604];
        word(exp,5*4,125);word(exp,6*4,216);
        word(exp,3*604+5*4,135);word(exp,3*604+6*4,179);
        PokemonRamReader.Mon zubat=new PokemonRamReader.Mon();
        zubat.species=41;zubat.level=5;zubat.experience=182;zubat.abilitySlot=2;zubat.personality=0;
        PokemonRamReader.applyTreBaseStats(zubat,ZUBAT);
        equal(zubat.type1,3,"Zubat Poison");equal(zubat.type2,2,"Zubat Flying");
        equal(zubat.ability,151,"Zubat hidden ability");equal(zubat.growthRate,0,"Zubat growth");
        zubat.abilitySlot=live.abilitySlot;PokemonRamReader.applyTreBaseStats(zubat,ZUBAT);
        equal(zubat.ability,151,"Live starter native Infiltrator");
        equal(live.ppUps[0],2,"captured Growth byte 8 has first PP bonus bits");
        equal(live.ppUps[1],1,"captured Growth byte 8 has second PP bonus bits");
        equal(PokemonRamReader.treSummaryMaximumPp(25,zubat.experience,0),25,"native Absorb maximum PP");
        equal(PokemonRamReader.treSummaryMaximumPp(25,zubat.experience,1),25,"native Bite maximum PP");
        equal(PokemonRamReader.treSummaryMaximumPp(20,zubat.experience,2),20,"native Supersonic maximum PP");
        equal(PokemonRamReader.treSummaryMaximumPp(25,0x02000000,0),35,"native bonus uses EXP high byte");
        equal(PokemonRamReader.treExperienceAt(exp,zubat.growthRate,5),125,"Zubat current level EXP");
        equal(PokemonRamReader.treExperienceAt(exp,zubat.growthRate,6),216,"Zubat next level EXP");
        equal(PokemonRamReader.treExperienceAt(exp,zubat.growthRate,6)-zubat.experience,34,"screen's NEXT LV value");
        equal(zubat.gender,254,"Zubat female");
        zubat.abilitySlot=0;PokemonRamReader.applyTreBaseStats(zubat,ZUBAT);equal(zubat.ability,39,"Zubat first ability");
        zubat.abilitySlot=1;PokemonRamReader.applyTreBaseStats(zubat,ZUBAT);equal(zubat.ability,151,"Zubat second ability");
        PokemonRamReader.Mon bulbasaur=new PokemonRamReader.Mon();
        bulbasaur.species=1;bulbasaur.level=5;bulbasaur.experience=135;bulbasaur.abilitySlot=0;
        PokemonRamReader.applyTreBaseStats(bulbasaur,BULBASAUR);
        equal(bulbasaur.type1,12,"Bulbasaur Grass");equal(bulbasaur.type2,3,"Bulbasaur Poison");
        equal(bulbasaur.ability,65,"Bulbasaur Overgrow");equal(bulbasaur.growthRate,3,"Bulbasaur growth");
        equal(PokemonRamReader.treExperienceAt(exp,bulbasaur.growthRate,5),135,"Bulbasaur current level EXP");
        equal(PokemonRamReader.treExperienceAt(exp,bulbasaur.growthRate,6),179,"Bulbasaur next level EXP");
        PokemonRamReader.Mon invalid=new PokemonRamReader.Mon();invalid.level=5;invalid.experience=182;
        PokemonRamReader.applyTreBaseStats(invalid,new byte[36]);
        equal(invalid.type1,-1,"Invalid ROM row is rejected");
        equal(TreJohtoPartySummary.previous(0),3,"previous summary page wraps");
        equal(TreJohtoPartySummary.next(3),0,"next summary page wraps");
        equal(TreJohtoPartySummary.pageFromTap(126,7,0),2,"third summary tab");
        equal(TreJohtoPartySummary.pageFromTap(154,7,0),0,"outside summary tabs");
        equal(TreJohtoPartySummary.pageFromTap(162,7,0),3,"previous summary control wraps");
        equal(TreJohtoPartySummary.pageFromTap(178,7,3),0,"next summary control wraps");
        equal(TreJohtoPartySummary.pageFromTap(90,60,2),2,"content tap keeps current tab");
        if(args.length>0)rom(args[0]);
        System.out.println("TRE Johto Party summary data passed");
    }
}
