import android.view.View;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Replays captured bytes through the production decoder and reader. No emulator client is created. */
public final class GbaPartyCapturedProbe {
    public static final class Memory {
        private final byte[] ram,iram,rom;
        Memory(byte[] ram,byte[] iram,byte[] rom){this.ram=ram;this.iram=iram;this.rom=rom;}
        public byte[] read(long address,int count){byte[] source=address>=0x08000000L?rom:address>=0x03000000L?iram:ram;long base=source==rom?0x08000000L:source==iram?0x03000000L:0x02000000L;int offset=(int)(address-base);if(source==null||offset<0||offset+count>source.length)return null;return Arrays.copyOfRange(source,offset,offset+count);}
    }
    public static final class Telemetry {public List<Object> getParty(){return Collections.emptyList();}}
    public static final class Tracker extends View {
        public Memory client;public Object partyReader,config;
        private Tracker(){super(null);}
        public Telemetry hudTelemetry(){return new Telemetry();}
    }
    private static Object allocate(Class<?> type)throws Exception{Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field singleton=unsafe.getDeclaredField("theUnsafe");singleton.setAccessible(true);return unsafe.getMethod("allocateInstance",Class.class).invoke(singleton.get(null),type);}
    private static void set(Object target,String name,Object value)throws Exception{Field field=target.getClass().getDeclaredField(name);field.setAccessible(true);field.set(target,value);}
    private static JSONArray ints(int[] values){JSONArray array=new JSONArray();for(int value:values)array.put(value);return array;}
    public static void main(String[] args)throws Exception{
        if(args.length<3)throw new IllegalArgumentException("RAM path, game ID and auto, or count address, party address, stride and format are required; optional ROM path");
        boolean auto=args[2].equals("auto");if(!auto&&args.length<6)throw new IllegalArgumentException("Incomplete explicit layout");
        byte[] ram=Files.readAllBytes(Paths.get(args[0]));int romArgument=auto?3:6;byte[] rom=args.length>romArgument?Files.readAllBytes(Paths.get(args[romArgument])):null;
        java.nio.file.Path iramPath=Paths.get(args[0]).getParent().resolve("0-iram.bin");byte[] iram=Files.isRegularFile(iramPath)?Files.readAllBytes(iramPath):null;
        Tracker tracker=(Tracker)allocate(Tracker.class);tracker.client=new Memory(ram,iram,rom);
        long countAddress,partyAddress;int stride;String formatName,configurationSource="maintained dedicated tracker constructor";boolean checksum=false;
        if(auto){
            Class<?> configs=Class.forName("com.chimeragaming.pixelnavigator.games.generic.FireRedGameConfigs");Object singleton=configs.getField("INSTANCE").get(null);tracker.config=configs.getMethod("find",String.class).invoke(singleton,args[1]);
            if(tracker.config!=null){
                Class<?> c=tracker.config.getClass();configurationSource=c.getName();countAddress=(Long)c.getMethod("getPartyCountAddress").invoke(tracker.config);partyAddress=(Long)c.getMethod("getPartyAddress").invoke(tracker.config);stride=(Integer)c.getMethod("getPartySlotSize").invoke(tracker.config);formatName=((Enum<?>)c.getMethod("getPartyFormat").invoke(tracker.config)).name();checksum=(Boolean)c.getMethod("getPartyChecksumRequired").invoke(tracker.config);
            }else{
                Class<?> contracts=Class.forName("com.chimeragaming.pixelnavigator.games.pokemon.PokemonLiveContracts");Object live=contracts.getMethod("find",String.class).invoke(contracts.getField("INSTANCE").get(null),args[1]);if(live==null)throw new IllegalArgumentException("No maintained configuration for "+args[1]);
                Object party=live.getClass().getMethod("getParty").invoke(live);Class<?> c=party.getClass();configurationSource=c.getName();countAddress=(Long)c.getMethod("getCountAddress").invoke(party);partyAddress=(Long)c.getMethod("getPartyAddress").invoke(party);stride=(Integer)c.getMethod("getSlotSize").invoke(party);formatName=((Enum<?>)c.getMethod("getFormat").invoke(party)).name();
            }
        }else{countAddress=Long.decode(args[2]);partyAddress=Long.decode(args[3]);stride=Integer.parseInt(args[4]);formatName=args[5];}
        Class<?> decoderType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader"),formatType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader$Format");
        tracker.partyReader=allocate(decoderType);
        set(tracker.partyReader,"countAddress",countAddress);set(tracker.partyReader,"partyAddress",partyAddress);set(tracker.partyReader,"slotSize",stride);
        @SuppressWarnings({"rawtypes","unchecked"}) Object format=Enum.valueOf((Class)formatType,formatName);set(tracker.partyReader,"format",format);set(tracker.partyReader,"requireValidChecksum",checksum);
        PokemonRamReader reader=new PokemonRamReader(null,tracker,args[1]);
        JSONObject result=new JSONObject();result.put("game",args[1]);result.put("decoder",decoderType.getName());result.put("format",formatName);result.put("stride",stride);result.put("countAddress",String.format("0x%08x",countAddress));result.put("partyAddress",String.format("0x%08x",partyAddress));result.put("configurationSource",configurationSource);result.put("graphicsTested",false);result.put("ramSha256",hex(MessageDigest.getInstance("SHA-256").digest(ram)));
        if(args[1].equals("pokemon_dreamstone_mysteries")){result.put("effectiveCountAddress","0x020320b5");result.put("effectivePartyAddress","0x02032314");result.put("readerLayoutSource","Own-ROM item getter and native player-party copy pointer fingerprints");}
        if(args[1].equals("pokemon_elite_redux")){result.put("effectiveCountAddress","0x02039905");result.put("effectivePartyAddress","0x02039908");result.put("effectiveStride",76);result.put("readerLayoutSource","Own-ROM native76-byte party copy and Bag ownership-bit getter fingerprints");result.put("readerLimit","Only native empty Party and empty owned-item Bag are verified; populated custom records and item quantity behavior remain unsupported");}
        if(args[1].equals("pokemon_emerald_seaglass")){result.put("effectiveCountAddress","0x02019c1d");result.put("effectivePartyAddress","0x02019c20");result.put("effectiveStride",100);result.put("readerLayoutSource","Exact native save/load routine fingerprints");result.put("readerLimit","Captured native empty Party is verified; no populated native record or action has been captured");}
        JSONArray party=new JSONArray();
        try{for(PokemonRamReader.Mon mon:reader.party()){
            JSONObject entry=new JSONObject();entry.put("slot",mon.slot);entry.put("nativeSpecies",mon.species);entry.put("name",mon.name);entry.put("level",mon.level);entry.put("hp",mon.hp);entry.put("maxHp",mon.maxHp);entry.put("status",mon.status);entry.put("shiny",mon.shiny);
            entry.put("egg",mon.egg);entry.put("ball",mon.ball);
            entry.put("stats",ints(new int[]{mon.attack,mon.defense,mon.speed,mon.spAttack,mon.spDefense}));entry.put("detailsAvailable",mon.detailsAvailable);entry.put("identityAvailable",mon.identityAvailable);entry.put("heldItem",mon.heldItem);entry.put("held",mon.held);entry.put("experience",mon.experience);entry.put("ot",mon.ot);entry.put("trainerId",mon.trainerId);entry.put("nature",mon.nature);entry.put("gender",mon.gender);entry.put("ability",mon.ability);entry.put("types",ints(new int[]{mon.type1,mon.type2}));
            entry.put("moves",ints(mon.moves));entry.put("pp",ints(mon.pp));entry.put("maxPp",ints(mon.maxPp));entry.put("ivs",ints(mon.ivs));entry.put("evs",ints(mon.evs));entry.put("experienceAtLevel",mon.experienceAtLevel);entry.put("experienceNextLevel",mon.experienceNextLevel);party.put(entry);
        }result.put("partyStatus","read");result.put("party",party);}catch(Exception error){result.put("partyStatus","failed");result.put("partyError",error.toString());}
        if(rom!=null)try{
            JSONArray bag=new JSONArray();for(PokemonRamReader.Pocket pocket:reader.bag()){JSONObject entry=new JSONObject();entry.put("name",pocket.name);JSONArray items=new JSONArray();for(PokemonRamReader.Item item:pocket.items){JSONObject value=new JSONObject();value.put("id",item.id);value.put("name",item.name);value.put("quantity",item.quantity);items.put(value);}entry.put("items",items);bag.put(entry);}result.put("bagStatus","read");result.put("bag",bag);
        }catch(Exception error){result.put("bagStatus","failed");result.put("bagError",error.toString());}
        System.out.println(result.toString());
    }
    private static String hex(byte[] bytes){StringBuilder out=new StringBuilder();for(byte value:bytes)out.append(String.format(java.util.Locale.US,"%02x",value&255));return out.toString();}
}
