import com.chimeragaming.pixelnavigator.ui.GbaPokemonRecord;
import com.chimeragaming.pixelnavigator.ui.GbaPokemonText;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import android.graphics.Bitmap;
import android.view.View;

/** Uses read-only captured party RAM and the same local ROM as the live audit. */
public final class GbaPokemonRecordFixtureTests {
    private static int checks;
    private static void equal(String label,long expected,long actual){checks++;if(expected!=actual)throw new AssertionError(label+": "+actual+" != "+expected);}
    private static void equal(String label,String expected,String actual){checks++;if(!expected.equals(actual))throw new AssertionError(label+": "+actual+" != "+expected);}
    private static void absent(String label,Object value){checks++;if(value!=null)throw new AssertionError(label+" should remain unavailable");}
    private static void same(String label,Object expected,Object actual){checks++;if(expected!=actual)throw new AssertionError(label+" should use the expected sprite object");}
    private static GbaPokemonRecord.Details details(byte[] record,String format,String game,int species){GbaPokemonRecord.Details result=GbaPokemonRecord.decode(record,format,game,species);if(result==null)throw new AssertionError("Missing verified details");return result;}
    private static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
    private static long word(byte[] data,int at){return(half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
    private static void word(byte[] data,int at,long value){half(data,at,(int)value);half(data,at+2,(int)(value>>>16));}
    private static void field(Object target,String name,Object value)throws Exception{Field f=target.getClass().getDeclaredField(name);f.setAccessible(true);f.set(target,value);}
    public static final class Memory {
        private final byte[] rom,ram,iram;
        Memory(byte[] rom){this(rom,null);}
        Memory(byte[] rom,byte[] ram){this(rom,ram,null);}
        Memory(byte[] rom,byte[] ram,byte[] iram){this.rom=rom;this.ram=ram;this.iram=iram;}
        public byte[] read(long address,int count){byte[] source=address>=0x08000000L?rom:address>=0x03000000L?iram:ram;int at=(int)(address-(address>=0x08000000L?0x08000000L:address>=0x03000000L?0x03000000L:0x02000000L));if(source==null||at<0||at+count>source.length)return null;return Arrays.copyOfRange(source,at,at+count);}
    }
    public enum Format { EXPANSION_COMPRESSED,ROGUE_ENCRYPTED,EXPANSION_ENCRYPTED }
    public static final class CapturedParty {
        public final long countAddress,partyAddress;
        public final int slotSize;
        public final Format format;
        CapturedParty(){this(0x02024029L,0x02024284L,100,Format.EXPANSION_COMPRESSED);}
        CapturedParty(long count,long address,int size,Format mode){countAddress=count;partyAddress=address;slotSize=size;format=mode;}
        private CapturedMon inspect(byte[] record){return format==Format.ROGUE_ENCRYPTED?new CapturedMon(328,true):format==Format.EXPANSION_ENCRYPTED?new CapturedMon(656,false):new CapturedMon(half(record,32)&2047,(half(record,30)&0x4000)!=0);}
    }
    public static final class CapturedMon {
        private final int species;private final boolean shiny;
        CapturedMon(int species,boolean shiny){this.species=species;this.shiny=shiny;}
        public int getSpeciesId(){return species;}
        public boolean isShiny(){return shiny;}
    }
    public static final class Portrait {
        public int species;public boolean shiny;public Bitmap sprite;
        public int getSpeciesId(){return species;}
        public boolean isShiny(){return shiny;}
        public Bitmap getSprite(){return sprite;}
        public String getName(){return "Beldum";}
    }
    public static final class Telemetry {public List<Portrait> party=Collections.emptyList();public List<Portrait> getParty(){return party;}}
    public static final class Catalog {
        public Bitmap sprite;public int species;public boolean shiny;public int requests;
        public Bitmap sprite(int species,boolean shiny){this.species=species;this.shiny=shiny;requests++;return sprite;}
    }
    public static final class Tracker extends View {
        public Memory client;public CapturedParty partyReader;public Catalog battleDexCatalog;public Telemetry telemetry;public boolean telemetryMissing;public Object config;
        private Tracker(){super(null);}
        public Telemetry hudTelemetry(){if(telemetryMissing)throw new IllegalStateException("Telemetry is not ready");return telemetry;}
    }
    public static final class LazarusConfig {
        public Long getPartySaveCountOffset(){return null;}
        public Long getPartySaveOffset(){return null;}
        public long getSaveBlockPointer(){return 0x03003664L;}
    }
    private static Object allocate(Class<?> type)throws Exception{Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field f=unsafe.getDeclaredField("theUnsafe");f.setAccessible(true);return unsafe.getMethod("allocateInstance",Class.class).invoke(f.get(null),type);}
    private static PokemonRamReader reader(byte[] rom)throws Exception{
        PokemonRamReader reader=new PokemonRamReader(null,null,"pokemon_unbound");
        field(reader,"client",new Memory(rom));field(reader,"read",Memory.class.getMethod("read",long.class,int.class));return reader;
    }
    private static PokemonRamReader.Mon nativeDetails(PokemonRamReader reader,byte[] record,int species)throws Exception{
        GbaPokemonRecord.Details d=details(record,"EXPANSION_COMPRESSED","pokemon_unbound",species);
        PokemonRamReader.Mon mon=new PokemonRamReader.Mon();mon.species=species;mon.level=record[84]&255;mon.personality=d.personality;mon.abilitySlot=d.abilitySlot;mon.experience=d.experience;
        System.arraycopy(d.moves,0,mon.moves,0,4);System.arraycopy(d.ppUps,0,mon.ppUps,0,4);
        Method decode=PokemonRamReader.class.getDeclaredMethod("unboundDetails",PokemonRamReader.Mon.class);decode.setAccessible(true);decode.invoke(reader,mon);return mon;
    }
    private static byte[] encrypted(byte[] plain,long personality,long otId,int[] order){
        byte[] record=new byte[100];word(record,0,personality);word(record,4,otId);
        int checksum=0;for(int at=0;at<48;at+=2)checksum+=half(plain,at);half(record,28,checksum);
        for(int physical=0;physical<4;physical++)for(int at=0;at<12;at+=4)word(record,32+physical*12+at,word(plain,order[physical]*12+at)^personality^otId);
        return record;
    }
    public static void main(String[] args)throws Exception{
        if(args.length<3)throw new IllegalArgumentException("Unbound RAM, Glazed RAM and Unbound ROM are required; optional Rogue RAM, Odyssey RAM and French Unbound ROM");
        byte[] unbound=Files.readAllBytes(Paths.get(args[0])),glazed=Files.readAllBytes(Paths.get(args[1])),rom=Files.readAllBytes(Paths.get(args[2]));
        equal("Unbound party count",2,unbound[0x24029]&255);equal("Glazed party count",1,glazed[0x244e9]&255);
        byte[] beldum=Arrays.copyOfRange(unbound,0x24284,0x24284+100),bergmite=Arrays.copyOfRange(unbound,0x242e8,0x242e8+100),piplup=Arrays.copyOfRange(glazed,0x244ec,0x244ec+100);
        GbaPokemonRecord.Details b=details(beldum,"EXPANSION_COMPRESSED","pokemon_unbound",398);
        equal("Beldum personality",1974415671L,b.personality);equal("Beldum trainer ID",9391,b.otId&65535);equal("Beldum OT","Francis",GbaPokemonText.text(beldum,20,7));
        equal("Beldum nature Gentle",21,b.nature);equal("Beldum EXP",1626,b.experience);equal("Beldum held item",0,b.heldItem);equal("Beldum friendship",81,b.friendship);
        equal("Beldum native caught ball",3,b.ball);equal("Other layouts leave ball unknown",-1,details(piplup,"STANDARD_ENCRYPTED","pokemon_glazed",342).ball);
        equal("Beldum move 1",33,b.moves[0]);equal("Beldum move 2",148,b.moves[1]);equal("Beldum move 3",499,b.moves[2]);equal("Beldum move 4",0,b.moves[3]);
        equal("Beldum Tackle PP",35,b.pp[0]);equal("Beldum Flash PP",20,b.pp[1]);equal("Beldum Metal Bash PP",17,b.pp[2]);equal("Beldum absent move PP",0,b.pp[3]);
        equal("Beldum HP",14,half(beldum,86));equal("Beldum max HP",39,half(beldum,88));equal("Beldum attack",21,half(beldum,90));equal("Beldum defense",24,half(beldum,92));equal("Beldum speed",16,half(beldum,94));equal("Beldum special attack",19,half(beldum,96));equal("Beldum special defense",25,half(beldum,98));
        GbaPokemonRecord.Details g=details(bergmite,"EXPANSION_COMPRESSED","pokemon_unbound",820);
        equal("Bergmite unsigned personality",2531956768L,g.personality);equal("Bergmite nature",18,g.nature);equal("Bergmite EXP",729,g.experience);equal("Bergmite fourth move",159,g.moves[3]);equal("Bergmite second PP",34,g.pp[1]);
        GbaPokemonRecord.Details p=details(piplup,"STANDARD_ENCRYPTED","pokemon_glazed",342);
        equal("Glazed native nickname","PIPLUP",GbaPokemonText.nickname(piplup));equal("Glazed held item",139,p.heldItem);equal("Glazed EXP",135,p.experience);equal("Glazed nature",8,p.nature);equal("Glazed move 1",1,p.moves[0]);equal("Glazed move 2",45,p.moves[1]);equal("Glazed move 1 PP",35,p.pp[0]);equal("Glazed move 2 PP",40,p.pp[1]);
        for(int iv:p.ivs)equal("Glazed perfect IV",31,iv);
        byte[] damaged=piplup.clone();damaged[37]^=1;absent("Bad checksum",GbaPokemonRecord.decode(damaged,"STANDARD_ENCRYPTED","pokemon_glazed",342));
        absent("Wrong native species",GbaPokemonRecord.decode(piplup,"STANDARD_ENCRYPTED","pokemon_glazed",393));
        absent("84-byte custom format",GbaPokemonRecord.decode(Arrays.copyOf(piplup,84),"STANDARD_ENCRYPTED","pokemon_odyssey",342));
        absent("96-byte custom format",GbaPokemonRecord.decode(Arrays.copyOf(piplup,96),"STANDARD_ENCRYPTED","pokemon_odyssey",342));
        absent("Unverified compressed game",GbaPokemonRecord.decode(beldum,"EXPANSION_COMPRESSED","pokemon_other",398));
        absent("Unverified Rogue secure fields",GbaPokemonRecord.decode(piplup,"ROGUE_ENCRYPTED","pokemon_emerald_rogue",342));
        // The captured encrypted fixture exercises one order; cover the remaining PID orders with a fixed logical record.
        byte[] plain=new byte[48];half(plain,0,342);half(plain,2,139);word(plain,4,135);plain[9]=70;half(plain,12,1);half(plain,14,45);plain[20]=35;plain[21]=40;word(plain,40,0x3fffffffL);
        int permutation=0;for(int a=0;a<4;a++)for(int c=0;c<4;c++)if(c!=a)for(int d=0;d<4;d++)if(d!=a&&d!=c){int e=6-a-c-d;long pid=0xfffff000L;pid-=pid%24;pid+=permutation;
            GbaPokemonRecord.Details decoded=details(encrypted(plain,pid,177472157,new int[]{a,c,d,e}),"STANDARD_ENCRYPTED","pokemon_glazed",342);
            equal("Permutation "+permutation+" held item",139,decoded.heldItem);equal("Permutation "+permutation+" move",45,decoded.moves[1]);equal("Permutation "+permutation+" unsigned nature",pid%25,decoded.nature);permutation++;
        }
        equal("Permutation count",24,permutation);
        PokemonRamReader.Mon nativeBeldum=nativeDetails(reader(rom),beldum,398);
        equal("Audited English native menus supported",1,reader(rom).nativeUnboundSupported()?1:0);
        byte[] loadingRom=rom.clone();loadingRom[0x1bc]=0;
        PokemonRamReader loadingReader=reader(loadingRom);
        equal("Incomplete Unbound table is unavailable",0,loadingReader.nativeUnboundSupported()?1:0);
        loadingRom[0x1bc]=rom[0x1bc];
        equal("Unbound table recovers without reopening the page",1,loadingReader.nativeUnboundSupported()?1:0);
        byte[] loadingMenuRom=rom.clone();loadingMenuRom[0xa36398+29*17]=0;
        PokemonRamReader loadingMenuReader=reader(loadingMenuRom);
        equal("Incomplete Unbound menu is unavailable",0,loadingMenuReader.nativeUnboundSupported()?1:0);
        loadingMenuRom[0xa36398+29*17]=rom[0xa36398+29*17];
        equal("Unbound menu recovers without reopening the page",1,loadingMenuReader.nativeUnboundSupported()?1:0);
        equal("Native internal species remains 398",398,nativeBeldum.species);equal("Native Steel type",8,nativeBeldum.type1);equal("Native Psychic type",14,nativeBeldum.type2);equal("Native genderless",255,nativeBeldum.gender);equal("Native Clear Body",29,nativeBeldum.ability);
        equal("Native level EXP",1612,nativeBeldum.experienceAtLevel);equal("Native next level EXP",2034,nativeBeldum.experienceNextLevel);equal("Native EXP remaining",408,nativeBeldum.experienceNextLevel-nativeBeldum.experience);
        equal("Native Tackle max PP",35,nativeBeldum.maxPp[0]);equal("Native Flash max PP",20,nativeBeldum.maxPp[1]);equal("Native Metal Bash max PP",35,nativeBeldum.maxPp[2]);
        PokemonRamReader.Mon nativeBergmite=nativeDetails(reader(rom),bergmite,820);equal("Native internal species remains 820",820,nativeBergmite.species);equal("Native Bergmite growth EXP",729,nativeBergmite.experienceAtLevel);equal("Native Bergmite next EXP",1000,nativeBergmite.experienceNextLevel);equal("Native Bergmite ability",20,nativeBergmite.ability);
        byte[] changedRom=rom.clone();changedRom[0xa7a19c]^=1;PokemonRamReader.Mon rejected=nativeDetails(reader(changedRom),beldum,398);equal("Mismatched ROM details unavailable",-1,rejected.ability);equal("Mismatched ROM EXP unavailable",-1,rejected.experienceNextLevel);
        byte[] translatedRom=rom.clone();translatedRom[0xa36398+29*17]^=1;equal("Translated native menus rejected",0,reader(translatedRom).nativeUnboundSupported()?1:0);
        // Platform objects are allocated without executing Android stubs; all memory access stays in the captured arrays.
        Tracker tracker=(Tracker)allocate(Tracker.class);tracker.client=new Memory(rom,unbound);tracker.partyReader=new CapturedParty();tracker.battleDexCatalog=new Catalog();tracker.telemetry=new Telemetry();tracker.telemetryMissing=true;
        PokemonRamReader fullReader=new PokemonRamReader(null,tracker,"pokemon_unbound");List<PokemonRamReader.Mon> party=fullReader.party();
        equal("RAM party remains available without HUD telemetry",2,party.size());equal("Full reader native species",398,party.get(0).species);equal("Full reader live HP",14,party.get(0).hp);equal("Full reader live max HP",39,party.get(0).maxHp);
        equal("Full reader move data",499,party.get(0).moves[2]);equal("Full reader move PP",17,party.get(0).pp[2]);equal("Full reader trainer ID",9391,party.get(0).trainerId);equal("Full reader OT","Francis",party.get(0).ot);equal("Full reader next EXP",2034,party.get(0).experienceNextLevel);
        absent("Missing sprite is not cached as available",party.get(0).sprite);
        Bitmap nativeSprite=(Bitmap)allocate(Bitmap.class),staleShinySprite=(Bitmap)allocate(Bitmap.class);tracker.battleDexCatalog.sprite=nativeSprite;tracker.telemetryMissing=false;
        Portrait stale=new Portrait();stale.species=398;stale.shiny=true;stale.sprite=staleShinySprite;tracker.telemetry.party=Collections.singletonList(stale);
        party=fullReader.party();same("Delayed catalog sprite appears",nativeSprite,party.get(0).sprite);equal("RAM shiny remains independent of stale HUD",0,party.get(0).shiny?1:0);equal("Catalog receives native internal species",820,tracker.battleDexCatalog.species);
        stale.shiny=false;stale.sprite=staleShinySprite;party=fullReader.party();same("New matching telemetry portrait refreshes",staleShinySprite,party.get(0).sprite);
        if(args.length>3){
            tracker.client=new Memory(null,Files.readAllBytes(Paths.get(args[3])));tracker.partyReader=new CapturedParty(0x02036c79L,0x02036c7cL,104,Format.ROGUE_ENCRYPTED);tracker.telemetryMissing=true;
            List<PokemonRamReader.Mon> rogue=new PokemonRamReader(null,tracker,"pokemon_emerald_rogue").party();
            equal("Rogue 104-byte party count",1,rogue.size());equal("Rogue level offset80",10,rogue.get(0).level);equal("Rogue HP offset80",31,rogue.get(0).hp);equal("Rogue max HP offset80",31,rogue.get(0).maxHp);equal("Rogue special defense offset80",17,rogue.get(0).spDefense);equal("Rogue secure fields remain unknown",0,rogue.get(0).detailsAvailable?1:0);
        }
        if(args.length>4){
            tracker.client=new Memory(args.length>13?Files.readAllBytes(Paths.get(args[13])):null,Files.readAllBytes(Paths.get(args[4])));tracker.partyReader=new CapturedParty();tracker.telemetryMissing=true;
            List<PokemonRamReader.Mon> odyssey=new PokemonRamReader(null,tracker,"pokemon_odyssey").party();
            equal("Odyssey party count",2,odyssey.size());equal("Odyssey Plusle level",5,odyssey.get(0).level);equal("Odyssey Plusle HP",24,odyssey.get(0).hp);equal("Odyssey Minun level",6,odyssey.get(1).level);equal("Odyssey Minun HP",25,odyssey.get(1).hp);
            equal("Odyssey native OT","Nyx",odyssey.get(0).ot);equal("Odyssey native trainer ID",35783,odyssey.get(0).trainerId);equal("Odyssey native Naive",14,odyssey.get(0).nature);equal("Odyssey native no held item","None",odyssey.get(0).held);equal("Odyssey secure details",1,odyssey.get(0).detailsAvailable?1:0);
            equal("Odyssey Plusle experience",168,odyssey.get(0).experience);equal("Odyssey Plusle friendship",75,odyssey.get(0).friendship);equal("Odyssey Plusle third move",270,odyssey.get(0).moves[2]);equal("Odyssey Plusle third PP",20,odyssey.get(0).pp[2]);equal("Odyssey Plusle HP IV",31,odyssey.get(0).ivs[0]);equal("Odyssey Plusle Speed IV",31,odyssey.get(0).ivs[3]);equal("Odyssey Plusle met level",5,odyssey.get(0).metLevel);
            if(args.length>13){equal("Odyssey Plusle third max PP",20,odyssey.get(0).maxPp[2]);equal("Odyssey native female",254,odyssey.get(0).gender);equal("Odyssey native Electric type",13,odyssey.get(0).type1);equal("Odyssey native next EXP",216,odyssey.get(0).experienceNextLevel);}
            equal("Odyssey Minun fourth move",268,odyssey.get(1).moves[3]);equal("Odyssey Minun experience",223,odyssey.get(1).experience);
            if(args.length>13)equal("Odyssey original species ability",57,odyssey.get(0).ability);
        }
        if(args.length>5){
            byte[] frenchRom=Files.readAllBytes(Paths.get(args[5]));
            equal("Actual French Unbound native menus supported",1,reader(frenchRom).nativeUnboundSupported()?1:0);
            equal("French native Beldum species",398,nativeDetails(reader(frenchRom),beldum,398).species);
            byte[] changedFrench=frenchRom.clone();changedFrench[0xa36398+29*17]^=1;
            equal("Modified French native menu rejected",0,reader(changedFrench).nativeUnboundSupported()?1:0);
        }
        if(args.length>6){
            byte[] glazedRom=Files.readAllBytes(Paths.get(args[6]));
            PokemonRamReader.Mon mon=new PokemonRamReader.Mon();mon.species=342;mon.level=piplup[84]&255;mon.maxHp=half(piplup,88);
            mon.attack=half(piplup,90);mon.defense=half(piplup,92);mon.speed=half(piplup,94);mon.spAttack=half(piplup,96);mon.spDefense=half(piplup,98);
            mon.personality=p.personality;mon.nature=p.nature;mon.abilitySlot=p.abilitySlot;
            System.arraycopy(p.ivs,0,mon.ivs,0,6);System.arraycopy(p.evs,0,mon.evs,0,6);System.arraycopy(p.moves,0,mon.moves,0,4);System.arraycopy(p.pp,0,mon.pp,0,4);System.arraycopy(p.ppUps,0,mon.ppUps,0,4);
            Method decode=PokemonRamReader.class.getDeclaredMethod("standardDetails",PokemonRamReader.Mon.class);decode.setAccessible(true);
            PokemonRamReader standard=new PokemonRamReader(null,null,"pokemon_glazed");field(standard,"client",new Memory(glazedRom));field(standard,"read",Memory.class.getMethod("read",long.class,int.class));decode.invoke(standard,mon);
            equal("Glazed inconsistent stats leave species attributes unavailable",-1,mon.gender);equal("Glazed inconsistent stats leave types unavailable",-1,mon.type1);equal("Glazed inconsistent stats leave abilities unavailable",-1,mon.ability);
        }
        if(args.length>8){
            byte[] elysium=Files.readAllBytes(Paths.get(args[7])),elysiumRom=Files.readAllBytes(Paths.get(args[8]));
            PokemonRamReader standard=new PokemonRamReader(null,null,"pokemon_elysium_part_b");field(standard,"client",new Memory(elysiumRom));field(standard,"read",Memory.class.getMethod("read",long.class,int.class));
            Method decode=PokemonRamReader.class.getDeclaredMethod("standardDetails",PokemonRamReader.Mon.class);decode.setAccessible(true);
            int[] speciesIds={233,285,282,397,162,83},genders={254,0,0,0,254,255};
            for(int slot=0;slot<6;slot++){
                byte[] record=Arrays.copyOfRange(elysium,0x24284+slot*100,0x24284+(slot+1)*100);GbaPokemonRecord.Details d=details(record,"STANDARD_ENCRYPTED","pokemon_elysium_part_b",speciesIds[slot]);
                PokemonRamReader.Mon mon=new PokemonRamReader.Mon();mon.species=speciesIds[slot];mon.level=record[84]&255;mon.maxHp=half(record,88);mon.attack=half(record,90);mon.defense=half(record,92);mon.speed=half(record,94);mon.spAttack=half(record,96);mon.spDefense=half(record,98);
                mon.personality=d.personality;mon.nature=d.nature;mon.abilitySlot=d.abilitySlot;
                System.arraycopy(d.ivs,0,mon.ivs,0,6);System.arraycopy(d.evs,0,mon.evs,0,6);System.arraycopy(d.moves,0,mon.moves,0,4);System.arraycopy(d.pp,0,mon.pp,0,4);System.arraycopy(d.ppUps,0,mon.ppUps,0,4);decode.invoke(standard,mon);
                equal("Elysium own native species remains unchanged",speciesIds[slot],mon.species);equal("Elysium native gender",genders[slot],mon.gender);
                if(slot==0){equal("Elysium original custom Fairy type slot",9,mon.type1);equal("Elysium native Cute Charm",56,mon.ability);mon.maxHp++;mon.gender=mon.type1=mon.ability=-1;decode.invoke(standard,mon);
                    equal("Mismatched native stats reject species attributes",-1,mon.gender);equal("Mismatched native stats reject types",-1,mon.type1);equal("Mismatched native stats reject abilities",-1,mon.ability);}
            }
        }
        if(args.length>11){
            byte[] ram=Files.readAllBytes(Paths.get(args[9])),iram=Files.readAllBytes(Paths.get(args[10])),lazarusRom=Files.readAllBytes(Paths.get(args[11]));
            long save=word(iram,0x3664);int at=(int)(save-0x02000000L)+0x238;
            byte[] record=Arrays.copyOfRange(ram,at,at+100);GbaPokemonRecord.Details d=details(record,"EXPANSION_ENCRYPTED","pokemon_lazarus",656);
            equal("Lazarus packed experience remains unknown",-1,d.experience);equal("Lazarus verified held Oran Berry",520,d.heldItem);
            tracker.client=new Memory(lazarusRom,ram,iram);tracker.config=new LazarusConfig();tracker.partyReader=new CapturedParty(0x020244e9L,0x020244ecL,100,Format.EXPANSION_ENCRYPTED);tracker.telemetryMissing=true;
            List<PokemonRamReader.Mon> result=new PokemonRamReader(null,tracker,"pokemon_lazarus").party();
            equal("Lazarus native save party count",1,result.size());equal("Lazarus native save Froakie level",5,result.get(0).level);equal("Lazarus native save Froakie HP",20,result.get(0).hp);equal("Lazarus native save Froakie max HP",20,result.get(0).maxHp);equal("Lazarus unsupported EXP stays unknown",-1,result.get(0).experience);
            byte[] badPointer=iram.clone();word(badPointer,0x3664,0x03000000L);tracker.client=new Memory(lazarusRom,ram,badPointer);
            checks++;try{new PokemonRamReader(null,tracker,"pokemon_lazarus").party();throw new AssertionError("Invalid save pointer must reject");}catch(IllegalStateException expected){}
        }
        if(args.length>12){
            byte[] ram=Files.readAllBytes(Paths.get(args[12]));byte[] chuckya=Arrays.copyOfRange(ram,0x25158,0x25158+100),egg=Arrays.copyOfRange(ram,0x25158+100,0x25158+200);
            equal("Mariomon native Chuckya HP",46,half(chuckya,86));equal("Mariomon lead is not Egg",0,details(chuckya,"STANDARD_ENCRYPTED","mariomon",913).egg?1:0);
            equal("Mariomon native second slot is Egg",1,details(egg,"STANDARD_ENCRYPTED","mariomon",942).egg?1:0);
        }
        System.out.println("GbaPokemonRecordFixtureTests: "+checks+" checks passed");
    }
}
