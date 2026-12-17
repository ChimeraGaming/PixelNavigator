import android.view.View;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Replays the native pre-starter frame and rejects incomplete or incompatible reads. */
public final class GbaSeaglassPartyFixtureTests {
    private static int checks;
    public enum Format { EXPANSION_ENCRYPTED }
    public static final class Party {
        public final long countAddress=0x020244e9L,partyAddress=0x020244ecL;
        public final int slotSize=100;
        public final Format format=Format.EXPANSION_ENCRYPTED;
        public int inspected;
        private Object inspect(byte[] record){inspected++;return null;}
    }
    public static final class Memory {
        public final byte[] ram,rom;
        public boolean changingCount,incompleteCount;
        public int nativeCountReads,stockCountReads;
        Memory(byte[] ram,byte[] rom){this.ram=ram;this.rom=rom;}
        public byte[] read(long address,int count){
            if(address==0x02019c1dL){
                nativeCountReads++;
                if(incompleteCount)return null;
                if(changingCount&&nativeCountReads==2)return new byte[]{1};
            }
            if(address==0x020244e9L)stockCountReads++;
            byte[] source=address>=0x08000000L?rom:ram;
            int at=(int)(address-(address>=0x08000000L?0x08000000L:0x02000000L));
            return at<0||at+count>source.length?null:Arrays.copyOfRange(source,at,at+count);
        }
    }
    public static final class Telemetry {public List<Object> getParty(){return Collections.emptyList();}}
    public static final class Tracker extends View {
        public Party partyReader;public Memory client;
        private Tracker(){super(null);}
        public Telemetry hudTelemetry(){return new Telemetry();}
    }
    private static Object allocate(Class<?> type)throws Exception{
        Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field singleton=unsafe.getDeclaredField("theUnsafe");singleton.setAccessible(true);
        return unsafe.getMethod("allocateInstance",Class.class).invoke(singleton.get(null),type);
    }
    private static Tracker tracker(byte[] ram,byte[] rom)throws Exception{
        Tracker tracker=(Tracker)allocate(Tracker.class);tracker.partyReader=new Party();tracker.client=new Memory(ram,rom);return tracker;
    }
    private static void check(String label,boolean value){checks++;if(!value)throw new AssertionError(label);}
    private static void reject(String label,PokemonRamReader reader)throws Exception{
        checks++;try{reader.party();}catch(Exception expected){return;}throw new AssertionError(label);
    }
    public static void main(String[] args)throws Exception{
        byte[] ram=Files.readAllBytes(Paths.get(args[0])),rom=Files.readAllBytes(Paths.get(args[1]));
        check("Captured native count is empty",ram[0x19c1d]==0);
        Tracker captured=tracker(ram,rom);
        check("Captured native empty Party reads",new PokemonRamReader(null,captured,"pokemon_emerald_seaglass").party().isEmpty());
        check("Native count is reread coherently",captured.client.nativeCountReads==2);
        check("Unrelated stock count is not queried",captured.client.stockCountReads==0);
        check("Empty native Party inspects no record",captured.partyReader.inspected==0);
        byte[] unrelated=ram.clone();unrelated[0x244e9]=(byte)255;
        Tracker independent=tracker(unrelated,rom);
        check("Unrelated stock byte cannot hide a native empty Party",new PokemonRamReader(null,independent,"pokemon_emerald_seaglass").party().isEmpty());
        check("Stock count remains unused",independent.client.stockCountReads==0);
        byte[] invalid=ram.clone();invalid[0x19c1d]=7;
        reject("Invalid native count must reject",new PokemonRamReader(null,tracker(invalid,rom),"pokemon_emerald_seaglass"));
        Tracker changing=tracker(ram,rom);changing.client.changingCount=true;
        reject("Changing native count must reject",new PokemonRamReader(null,changing,"pokemon_emerald_seaglass"));
        Tracker incomplete=tracker(ram,rom);incomplete.client.incompleteCount=true;
        reject("Incomplete native count must reject",new PokemonRamReader(null,incomplete,"pokemon_emerald_seaglass"));
        for(int offset:new int[]{0x15ef84,0x15efc0,0x15efc4,0x15f040}){
            byte[] incompatible=rom.clone();incompatible[offset]^=1;Tracker unknown=tracker(ram,incompatible);
            reject("Native save/load routine fingerprint must reject",new PokemonRamReader(null,unknown,"pokemon_emerald_seaglass"));
            check("Unverified cartridge reads no native Party",unknown.client.nativeCountReads==0);
        }
        Tracker other=tracker(unrelated,rom);
        reject("Other games retain their configured count",new PokemonRamReader(null,other,"pokemon_other"));
        check("Other game does not query Seaglass count",other.client.nativeCountReads==0&&other.client.stockCountReads==1);
        byte[] unavailableRecord=ram.clone();unavailableRecord[0x19c1d]=1;
        Tracker absent=tracker(unavailableRecord,rom);
        reject("No populated native record fixture is available",new PokemonRamReader(null,absent,"pokemon_emerald_seaglass"));
        check("An undecodable occupied slot is not replaced with an empty Party",absent.partyReader.inspected==1);
        System.out.println("Passed "+checks+" Seaglass native Party checks; populated records remain unverified");
    }
}
