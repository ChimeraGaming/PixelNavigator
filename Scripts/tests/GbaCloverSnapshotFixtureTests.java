import android.view.View;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Validates complete snapshot publication with frozen Clover bytes. */
public final class GbaCloverSnapshotFixtureTests {
    private static int checks;
    public enum Format { CLOVER_ENCRYPTED }
    public static final class Pokemon {
        public final boolean egg=false;
        public final String nickname="Ejacasm";
        public int getSpeciesId(){return 7;}
        public boolean isShiny(){return true;}
        public String getName(){return nickname;}
        public android.graphics.Bitmap getSprite(){return null;}
    }
    public static final class Party {
        public final long countAddress=0x02024029L,partyAddress=0x02024284L;
        public final int slotSize=100;
        public final Format format=Format.CLOVER_ENCRYPTED;
        public final Pokemon decoded=new Pokemon();
        private Pokemon inspect(byte[] record){return decoded;}
    }
    public static final class Memory {
        public byte[] ram;public final byte[] rom;
        Memory(byte[] ram,byte[] rom){this.ram=ram;this.rom=rom;}
        public byte[] read(long address,int count){
            byte[] source=address>=0x08000000L?rom:ram;int at=(int)(address-(address>=0x08000000L?0x08000000L:0x02000000L));
            return at<0||at+count>source.length?null:Arrays.copyOfRange(source,at,at+count);
        }
    }
    public static final class Telemetry {
        private final List<?> party;
        Telemetry(List<?> party){this.party=party;}
        public List<?> getParty(){return party==null?Collections.emptyList():party;}
    }
    public static final class Tracker extends View {
        public Party partyReader;public Memory client;public List<?> snapshot;public int publications;public boolean ready;
        private Tracker(){super(null);}
        public Telemetry hudTelemetry(){return new Telemetry(snapshot);}
        public void acceptPartySnapshot(List<?> party){snapshot=party;publications++;ready=party!=null&&!party.isEmpty();}
    }
    private static Object allocate(Class<?> type)throws Exception{
        Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field singleton=unsafe.getDeclaredField("theUnsafe");singleton.setAccessible(true);
        return unsafe.getMethod("allocateInstance",Class.class).invoke(singleton.get(null),type);
    }
    private static void check(String label,boolean value){checks++;if(!value)throw new AssertionError(label);}
    private static Tracker tracker(byte[] ram,byte[] rom)throws Exception{
        Tracker tracker=(Tracker)allocate(Tracker.class);tracker.partyReader=new Party();tracker.client=new Memory(ram,rom);return tracker;
    }
    private static void reject(PokemonRamReader reader)throws Exception{
        checks++;try{reader.party();}catch(IllegalStateException expected){return;}throw new AssertionError("Invalid snapshot must reject");
    }
    public static void main(String[] args)throws Exception{
        byte[] ram=Files.readAllBytes(Paths.get(args[0])),rom=Files.readAllBytes(Paths.get(args[1]));
        Tracker tracker=tracker(ram,rom);PokemonRamReader reader=new PokemonRamReader(null,tracker,"pokemon_clover");
        List<PokemonRamReader.Mon> party=reader.party();
        check("Golden native party row",party.size()==1&&party.get(0).species==7&&party.get(0).level==13&&party.get(0).hp==46&&party.get(0).maxHp==50);
        check("Original Clover species ratio identifies the captured female party member",party.get(0).gender==254);
        check("Successful read publishes exactly once",tracker.publications==1&&tracker.ready&&tracker.snapshot.size()==1);
        check("Original decoder object and metadata are preserved",tracker.snapshot.get(0)==tracker.partyReader.decoded&&((Pokemon)tracker.snapshot.get(0)).nickname.equals("Ejacasm")&&!((Pokemon)tracker.snapshot.get(0)).egg);
        checks++;try{tracker.snapshot.clear();throw new AssertionError("Published list must be immutable");}catch(UnsupportedOperationException expected){}
        byte[] damaged=ram.clone();damaged[0x24284+86]=(byte)51;tracker.client.ram=damaged;reject(reader);
        check("Invalid HP frame clears validity without publishing partial rows",tracker.publications==2&&!tracker.ready&&tracker.snapshot==null);
        tracker.client.ram=ram;reader.party();check("A complete frame restores validity",tracker.ready&&tracker.publications==3);
        check("Footer still holds the populated snapshot before empty native count",tracker.hudTelemetry().getParty().size()==1);
        byte[] empty=ram.clone();empty[0x24029]=0;tracker.client.ram=empty;party=reader.party();
        check("Validated empty party clears the footer snapshot",party.isEmpty()&&!tracker.ready&&tracker.snapshot!=null&&tracker.snapshot.isEmpty());
        byte[] invalidCount=ram.clone();invalidCount[0x24029]=7;tracker.client.ram=invalidCount;reject(reader);
        check("Invalid count clears validity",!tracker.ready&&tracker.snapshot==null);
        Tracker other=tracker(ram,rom);new PokemonRamReader(null,other,"pokemon_other").party();
        check("Snapshot publication is restricted to Clover",other.publications==0&&other.snapshot==null);
        System.out.println("Passed "+checks+" Clover snapshot checks");
    }
}
