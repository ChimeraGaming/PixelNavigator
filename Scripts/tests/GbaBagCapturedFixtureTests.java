import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.List;

/** Replays native pocket descriptors and item tables without emulator access. */
public final class GbaBagCapturedFixtureTests {
    private static int checks;
    public static final class Memory {
        private final byte[] rom,ram,iram;
        Memory(byte[] rom,byte[] ram){this(rom,ram,null);}
        Memory(byte[] rom,byte[] ram,byte[] iram){this.rom=rom;this.ram=ram;this.iram=iram;}
        public byte[] read(long address,int count){
            byte[] source=address>=0x08000000L?rom:address>=0x03000000L?iram:ram;
            int at=(int)(address-(address>=0x08000000L?0x08000000L:address>=0x03000000L?0x03000000L:0x02000000L));
            if(source==null||at<0||at+count>source.length)return null;
            return Arrays.copyOfRange(source,at,at+count);
        }
    }
    private static PokemonRamReader reader(String game,byte[] rom,byte[] ram)throws Exception{
        return reader(game,rom,ram,null);
    }
    private static PokemonRamReader reader(String game,byte[] rom,byte[] ram,byte[] iram)throws Exception{
        PokemonRamReader reader=new PokemonRamReader(null,null,game);
        Field client=PokemonRamReader.class.getDeclaredField("client"),read=PokemonRamReader.class.getDeclaredField("read");
        client.setAccessible(true);read.setAccessible(true);client.set(reader,new Memory(rom,ram,iram));read.set(reader,Memory.class.getMethod("read",long.class,int.class));
        return reader;
    }
    private static void equal(String label,int expected,int actual){checks++;if(expected!=actual)throw new AssertionError(label+": "+actual+" != "+expected);}
    private static void item(List<PokemonRamReader.Pocket> bag,int pocket,int id,String name,int quantity){
        for(PokemonRamReader.Item item:bag.get(pocket).items)if(item.id==id){
            checks++;if(!item.name.equals(name))throw new AssertionError("Native item name "+item.name+" != "+name);
            equal("Native quantity for "+name,quantity,item.quantity);return;
        }throw new AssertionError("Missing native item "+id);
    }
    private static void reject(String label,String game,byte[] rom,byte[] ram)throws Exception{
        reject(label,game,rom,ram,null);
    }
    private static void reject(String label,String game,byte[] rom,byte[] ram,byte[] iram)throws Exception{
        checks++;try{reader(game,rom,ram,iram).bag();}catch(IllegalStateException expected){return;}throw new AssertionError(label+" should reject the frame");
    }
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
    private static void word(byte[] data,int at,int value){half(data,at,value);half(data,at+2,value>>>16);}
    public static final class EmptyConfiguredParty {
        public final long countAddress=0x020244e9L,partyAddress=0x020244ecL;
        public final int slotSize=100;
        private Object inspect(byte[] record){throw new AssertionError("Empty party must not decode a record");}
    }
    private static List<PokemonRamReader.Mon> emptyDreamstoneParty(byte[] rom,byte[] ram)throws Exception{
        PokemonRamReader reader=reader("pokemon_dreamstone_mysteries",rom,ram);
        Field decoder=PokemonRamReader.class.getDeclaredField("partyReader");decoder.setAccessible(true);decoder.set(reader,new EmptyConfiguredParty());
        return reader.party();
    }
    public static void main(String[] args)throws Exception{
        if(args.length<4)throw new IllegalArgumentException("Odyssey RAM/ROM and Elysium B RAM/ROM are required; optional H&S RAM/ROM and SoulGold RAM/ROM");
        byte[] odyssey=Files.readAllBytes(Paths.get(args[0])),odysseyRom=Files.readAllBytes(Paths.get(args[1]));
        byte[] elysium=Files.readAllBytes(Paths.get(args[2])),elysiumRom=Files.readAllBytes(Paths.get(args[3]));
        List<PokemonRamReader.Pocket> bag=reader("pokemon_odyssey",odysseyRom,odyssey).bag();
        equal("Noncontiguous native pocket count",5,bag.size());
        item(bag,0,13,"Medica",1);item(bag,0,86,"Repel",1);item(bag,0,205,"Miracle Seed",1);
        checks++;if(!bag.get(0).items.get(0).description.contains("restores 50 HP"))throw new AssertionError("Odyssey native item description unavailable");
        item(bag,1,361,"Town Map",1);item(bag,2,3,"Great Ball",1);item(bag,2,4,"Poké Ball",1);
        byte[] overlap=odyssey.clone();word(overlap,0x3988c+8,0x0203c930);
        reject("Overlapping native pocket pointers","pokemon_odyssey",odysseyRom,overlap);
        byte[] corruptEmpty=odyssey.clone();half(corruptEmpty,0x3c930+3*4+2,1);
        reject("Inconsistent encrypted empty slots","pokemon_odyssey",odysseyRom,corruptEmpty);
        bag=reader("pokemon_elysium_part_b",elysiumRom,elysium).bag();
        equal("Elysium native pocket count",5,bag.size());
        item(bag,0,84,"MAX REPEL",24);item(bag,0,24,"REVIVE",21);item(bag,0,21,"HYPER POTION",22);item(bag,0,20,"MAX POTION",23);
        item(bag,1,226,"FLY UNIT",1);item(bag,1,347,"STRENTH GEM",1);item(bag,1,348,"OMNI TRAINER",1);
        byte[] wrongId=elysiumRom.clone();half(wrongId,0x3db028+348*44+14,1);
        reject("Unexpected custom row ID","pokemon_elysium_part_b",wrongId,elysium);
        byte[] wrongDescription=elysiumRom.clone();word(wrongDescription,0x3db028+348*44+20,0);
        reject("Invalid custom item description pointer","pokemon_elysium_part_b",wrongDescription,elysium);
        reject("Custom item exception remains game specific","pokemon_elysium_part_a",elysiumRom,elysium);
        if(args.length>=8){
            byte[] hns=Files.readAllBytes(Paths.get(args[4])),hnsRom=Files.readAllBytes(Paths.get(args[5]));
            byte[] soul=Files.readAllBytes(Paths.get(args[6])),soulRom=Files.readAllBytes(Paths.get(args[7]));
            bag=reader("pokemon_heart_and_soul",hnsRom,hns).bag();
            equal("H&S six original pockets",6,bag.size());
            if(!bag.get(0).name.equals("MEDICINE")||!bag.get(2).name.equals("BERRIES")||!bag.get(3).name.equals("ITEMS"))throw new AssertionError("H&S native pocket ordering");checks++;
            item(bag,0,28,"POTION",1);item(bag,5,461,"EXP. SHARE",1);item(bag,5,874,"GB PLAYER",1);
            byte[] changedPocket=hns.clone();half(changedPocket,0x6c10+8+4,39);
            reject("Packed pocket identity mismatch","pokemon_heart_and_soul",hnsRom,changedPocket);
            byte[] changedName=hnsRom.clone();word(changedName,0x78af84+44+20,0);
            reject("Invalid pointer-based item name","pokemon_heart_and_soul",changedName,hns);
            reject("Pointer-based schema remains game specific","pokemon_elysium_part_a",hnsRom,hns);
            bag=reader("pokemon_soulgold",soulRom,soul).bag();
            equal("SoulGold eight original pockets",8,bag.size());equal("SoulGold native Items is empty",0,bag.get(0).items.size());
            if(!bag.get(1).name.equals("Medicine")||!bag.get(2).name.equals("Battle Items")||!bag.get(5).name.equals("Mega Stones"))throw new AssertionError("SoulGold native pocket ordering");checks++;
            item(bag,1,28,"Potion",1);
        }
        if(args.length>=10){
            byte[] hlw=Files.readAllBytes(Paths.get(args[8])),hlwRom=Files.readAllBytes(Paths.get(args[9]));
            bag=reader("pokemon_hlw",hlwRom,hlw).bag();
            equal("HLW five original pockets",5,bag.size());
            if(!bag.get(0).name.equals("ITEMS")||!bag.get(1).name.equals("POKé BALLS")||!bag.get(4).name.equals("KEY ITEMS"))throw new AssertionError("HLW native pocket ordering");checks++;
            item(bag,0,28,"Potion",1);
            byte[] badIdentity=hlw.clone();half(badIdentity,0x6bf8+4,30|(1<<10));
            reject("HLW packed descriptor identity","pokemon_hlw",hlwRom,badIdentity);
        }
        if(args.length>=16){
            byte[] lazarus=Files.readAllBytes(Paths.get(args[10])),lazarusRom=Files.readAllBytes(Paths.get(args[11]));
            byte[] wishes=Files.readAllBytes(Paths.get(args[12])),wishesRom=Files.readAllBytes(Paths.get(args[13]));
            byte[] mario=Files.readAllBytes(Paths.get(args[14])),marioRom=Files.readAllBytes(Paths.get(args[15]));
            bag=reader("pokemon_lazarus",lazarusRom,lazarus).bag();
            equal("Lazarus native pocket count",5,bag.size());
            for(PokemonRamReader.Pocket pocket:bag)equal("Lazarus native empty pocket",0,pocket.items.size());
            byte[] badInline=lazarusRom.clone();word(badInline,0x868548+80+12,0);
            reject("Lazarus invalid native description","pokemon_lazarus",badInline,lazarus);
            reject("Lazarus schema remains game specific","pokemon_glazed",lazarusRom,lazarus);
            bag=reader("pokemon_wishes_of_tomorrow",wishesRom,wishes).bag();
            equal("Wishes original pocket count",5,bag.size());item(bag,0,28,"Potion",2);item(bag,1,1,"Poké Ball",5);
            byte[] badPacked=wishes.clone();half(badPacked,0x6b60+8+4,16);
            reject("Wishes packed pocket identity","pokemon_wishes_of_tomorrow",wishesRom,badPacked);
            bag=reader("mariomon",marioRom,mario).bag();
            equal("Mariomon original pocket count",6,bag.size());
            if(!bag.get(1).name.equals("MEDICINE")||!bag.get(2).name.equals("CAPS")||!bag.get(5).name.equals("KEY ITEMS"))throw new AssertionError("Mariomon native pocket ordering");checks++;
            item(bag,0,143,"Stardust",1);item(bag,1,28,"Mushroom",2);item(bag,2,1,"Plumber Cap",11);
            byte[] badNativePocket=marioRom.clone();badNativePocket[0x80c8dc+143*40+25]=2;
            reject("Mariomon item pocket mismatch","mariomon",badNativePocket,mario);
            reject("Mariomon schema remains game specific","pokemon_emerald_rogue",marioRom,mario);
        }
        if(args.length>=19){
            byte[] rogue=Files.readAllBytes(Paths.get(args[16])),rogueIram=Files.readAllBytes(Paths.get(args[17])),rogueRom=Files.readAllBytes(Paths.get(args[18]));
            bag=reader("pokemon_emerald_rogue",rogueRom,rogue,rogueIram).bag();
            equal("Rogue original nine pockets",9,bag.size());equal("Rogue native Items is empty",0,bag.get(0).items.size());
            if(!bag.get(2).name.equals("Medicine")||!bag.get(3).name.equals("Special Items")||!bag.get(5).name.equals("TMs & TRs")||!bag.get(7).name.equals("Poké Block"))throw new AssertionError("Rogue native pocket labels");checks++;
            item(bag,2,39,"Potion",5);item(bag,4,1,"Poké Ball",10);item(bag,4,16,"Lure Ball",1);item(bag,8,834,"Build Parts",3);item(bag,8,724,"Town Map",1);item(bag,8,828,"Quest Book",1);
            byte[] badNativeSpan=rogue.clone();word(badNativeSpan,0x26524+4*8,0x02029eb4);
            reject("Rogue occupied descriptors must follow native save array","pokemon_emerald_rogue",rogueRom,badNativeSpan,rogueIram);
            byte[] badAlias=rogue.clone();word(badAlias,0x26524,0x02029eb8);
            reject("Rogue empty descriptors must alias native array","pokemon_emerald_rogue",rogueRom,badAlias,rogueIram);
            byte[] badKey=rogue.clone();badKey[0x289c8+0x4c]^=1;
            reject("Rogue quantity zero rejected with wrong key","pokemon_emerald_rogue",rogueRom,badKey,rogueIram);
            byte[] badCustomId=rogueRom.clone();half(badCustomId,0xb9dd54+(834-827)*48+20,0);
            reject("Rogue custom item native ID checked","pokemon_emerald_rogue",badCustomId,rogue,rogueIram);
            byte[] badGetter=rogueRom.clone();badGetter[0x12b9b6]^=1;
            reject("Rogue getter fingerprint checked","pokemon_emerald_rogue",badGetter,rogue,rogueIram);
            reject("Rogue bag requires native IWRAM save pointers","pokemon_emerald_rogue",rogueRom,rogue);
        }
        if(args.length>=21){
            byte[] hearth=Files.readAllBytes(Paths.get(args[19])),hearthRom=Files.readAllBytes(Paths.get(args[20]));
            bag=reader("pokemon_hearth",hearthRom,hearth).bag();
            equal("Hearth original pocket count",5,bag.size());
            String[] labels={"Items","Poké Balls","Techniques","Berries","Key Items"};
            for(int p=0;p<5;p++){checks++;if(!bag.get(p).name.equals(labels[p]))throw new AssertionError("Hearth native pocket ordering");equal("Hearth native empty pocket",0,bag.get(p).items.size());}
            byte[] wrongDescriptor=hearth.clone();half(wrongDescriptor,0x6c0c+2*8+4,64|(3<<10));
            reject("Hearth packed pocket identity","pokemon_hearth",hearthRom,wrongDescriptor);
            byte[] wrongName=hearthRom.clone();word(wrongName,0x6ff700+44+20,0);
            reject("Hearth native item name pointer","pokemon_hearth",wrongName,hearth);
            reject("Hearth schema remains game specific","pokemon_hlw",hearthRom,hearth);
        }
        if(args.length>=23){
            byte[] dream=Files.readAllBytes(Paths.get(args[21])),dreamRom=Files.readAllBytes(Paths.get(args[22]));
            bag=reader("pokemon_dreamstone_mysteries",dreamRom,dream).bag();
            equal("Dreamstone original seven pockets",7,bag.size());
            String[] labels={"Items","Medicine","Battle","Pokéballs","Berries","TMs & HMs","Key Items"};
            for(int p=0;p<7;p++){checks++;if(!bag.get(p).name.equals(labels[p]))throw new AssertionError("Dreamstone native pocket ordering");equal("Dreamstone native empty pocket",0,bag.get(p).items.size());}
            equal("Dreamstone configured count was invalid",255,dream[0x244e9]&255);
            equal("Dreamstone own native empty count",0,emptyDreamstoneParty(dreamRom,dream).size());
            byte[] wrongGetter=dreamRom.clone();wrongGetter[0x1538c6]^=1;
            reject("Dreamstone original getter fingerprint","pokemon_dreamstone_mysteries",wrongGetter,dream);
            checks++;try{emptyDreamstoneParty(wrongGetter,dream);throw new AssertionError("Unknown Dreamstone layout must reject Party");}catch(IllegalStateException expected){}
            byte[] wrongPocket=dream.clone();word(wrongPocket,0x6dc8+8,0x02010960);
            reject("Dreamstone overlapping pockets","pokemon_dreamstone_mysteries",dreamRom,wrongPocket);
            byte[] dreamDescription=dreamRom.clone();word(dreamDescription,0x72f6b8+80+12,0);
            reject("Dreamstone original item description","pokemon_dreamstone_mysteries",dreamDescription,dream);
            byte[] wrongCount=dream.clone();wrongCount[0x320b5]=7;
            checks++;try{emptyDreamstoneParty(dreamRom,wrongCount);throw new AssertionError("Invalid Dreamstone count must reject");}catch(IllegalStateException expected){}
            reject("Dreamstone schema remains game specific","pokemon_hearth",dreamRom,dream);
        }
        if(args.length>=26){
            byte[] elite=Files.readAllBytes(Paths.get(args[23])),eliteIram=Files.readAllBytes(Paths.get(args[24])),eliteRom=Files.readAllBytes(Paths.get(args[25]));
            bag=reader("pokemon_elite_redux",eliteRom,elite,eliteIram).bag();
            equal("Elite Redux original eight pockets",8,bag.size());
            String[] labels={"Items","Medicine","BattleItems","TMs & HMs","Berries","Poké Balls","Key Items","Mega Stones"};
            for(int p=0;p<8;p++){checks++;if(!bag.get(p).name.equals(labels[p]))throw new AssertionError("Elite Redux native pocket ordering");equal("Elite Redux native empty pocket",0,bag.get(p).items.size());}
            equal("Elite Redux native empty 76-byte party",0,reader("pokemon_elite_redux",eliteRom,elite,eliteIram).party().size());
            int eliteSave=(eliteIram[0x340c]&255)|((eliteIram[0x340d]&255)<<8)|((eliteIram[0x340e]&255)<<16)|((eliteIram[0x340f]&255)<<24);
            byte[] owned=elite.clone();owned[eliteSave-0x02000000+0x40a]|=2;
            reject("Elite Redux populated owned-bit schema remains unsupported","pokemon_elite_redux",eliteRom,owned,eliteIram);
            byte[] populated=elite.clone();populated[0x39905]=1;
            checks++;try{reader("pokemon_elite_redux",eliteRom,populated,eliteIram).party();throw new AssertionError("Elite Redux custom populated party must reject");}catch(IllegalStateException expected){}
            byte[] badPointer=eliteIram.clone();word(badPointer,0x340c,0);
            reject("Elite Redux invalid save pointer","pokemon_elite_redux",eliteRom,elite,badPointer);
            byte[] badCategory=eliteRom.clone();half(badCategory,0xac3db8,150);
            reject("Elite Redux original category counts","pokemon_elite_redux",badCategory,elite,eliteIram);
            byte[] badGetter=eliteRom.clone();badGetter[0x15681a]^=1;
            reject("Elite Redux original ownership getter fingerprint","pokemon_elite_redux",badGetter,elite,eliteIram);
            reject("Elite Redux Bag requires captured IWRAM","pokemon_elite_redux",eliteRom,elite);
            reject("Elite Redux schema remains game specific","pokemon_hearth",eliteRom,elite,eliteIram);
        }
        if(args.length>=28){
            byte[] sea=Files.readAllBytes(Paths.get(args[26])),seaRom=Files.readAllBytes(Paths.get(args[27]));
            bag=reader("pokemon_emerald_seaglass",seaRom,sea).bag();
            equal("Seaglass original five pockets",5,bag.size());
            String[] labels={"ITEMS","POKé BALLS","TMs & HMs","BERRIES","KEY ITEMS"};
            for(int p=0;p<5;p++){checks++;if(!bag.get(p).name.equals(labels[p]))throw new AssertionError("Seaglass native pocket ordering");equal("Seaglass native empty pocket",0,bag.get(p).items.size());}
            byte[] wrongGetter=seaRom.clone();wrongGetter[0x14dec6]^=1;
            reject("Seaglass original 84-byte getter fingerprint","pokemon_emerald_seaglass",wrongGetter,sea);
            byte[] wrongArtwork=seaRom.clone();word(wrongArtwork,0x67e768+84+72,0);
            reject("Seaglass original item artwork pointers","pokemon_emerald_seaglass",wrongArtwork,sea);
            byte[] seaDescription=seaRom.clone();word(seaDescription,0x67e768+84+12,0);
            reject("Seaglass original description pointer","pokemon_emerald_seaglass",seaDescription,sea);
            byte[] seaOverlap=sea.clone();word(seaOverlap,0xb0b8+8,0x0200cef4);
            reject("Seaglass overlapping native pockets","pokemon_emerald_seaglass",seaRom,seaOverlap);
            reject("Seaglass schema remains game specific","pokemon_hearth",seaRom,sea);
        }
        if(args.length>=30){
            byte[] crown=Files.readAllBytes(Paths.get(args[28])),crownRom=Files.readAllBytes(Paths.get(args[29]));
            bag=reader("pokemon_crown",crownRom,crown).bag();
            equal("Crown original five pockets",5,bag.size());
            String[] labels={"Items","Medicine","Poké Balls","Key Items","Berries"};
            for(int p=0;p<5;p++){checks++;if(!bag.get(p).name.equals(labels[p]))throw new AssertionError("Crown native pocket ordering: "+bag.get(p).name);equal("Crown captured empty pocket",0,bag.get(p).items.size());}
            byte[] populated=crown.clone();half(populated,0x3bc9c,1);half(populated,0x3bc9e,317);half(populated,0x3b9c8,2);half(populated,0x3b9ca,7);
            bag=reader("pokemon_crown",crownRom,populated).bag();
            item(bag,2,1,"Poké Ball",317);item(bag,0,2,"Nugget",7);
            byte[] wrongPocket=crown.clone();half(wrongPocket,0x3b9c8,1);half(wrongPocket,0x3b9ca,1);
            reject("Crown original row pocket identity","pokemon_crown",crownRom,wrongPocket);
            byte[] zeroQuantity=populated.clone();half(zeroQuantity,0x3bc9e,0);
            reject("Crown raw occupied quantity","pokemon_crown",crownRom,zeroQuantity);
            byte[] incompleteEmpty=crown.clone();half(incompleteEmpty,0x3b9ca,1);
            reject("Crown inconsistent raw empty slot","pokemon_crown",crownRom,incompleteEmpty);
            byte[] wrongGetter=crownRom.clone();wrongGetter[0x1239e9e]^=1;
            reject("Crown original name getter fingerprint","pokemon_crown",wrongGetter,crown);
            byte[] wrongCounts=crownRom.clone();wrongCounts[0x1239c9c]^=1;
            reject("Crown original fixed array pointers","pokemon_crown",wrongCounts,crown);
            byte[] wrongName=crownRom.clone();word(wrongName,0x1bc6dd0+68+8,0);
            reject("Crown original item name pointer","pokemon_crown",wrongName,populated);
            byte[] crownDescription=crownRom.clone();word(crownDescription,0x1bc6dd0+68+12,0);
            reject("Crown original item description pointer","pokemon_crown",crownDescription,populated);
            byte[] wrongArtwork=crownRom.clone();word(wrongArtwork,0x1bc6dd0+68+60,0);
            reject("Crown original item artwork pointer","pokemon_crown",wrongArtwork,populated);
            reject("Crown custom inventory remains game specific","pokemon_unbound",crownRom,crown);
        }
        System.out.println("Passed "+checks+" captured native bag checks");
    }
}
