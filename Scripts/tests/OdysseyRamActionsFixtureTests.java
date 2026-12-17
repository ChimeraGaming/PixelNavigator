import com.chimeragaming.pixelnavigator.ui.OdysseyRamActions;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;

/** Replays guarded Odyssey edits against copied cartridge RAM and ROM. */
public final class OdysseyRamActionsFixtureTests {
    private static int checks;
    private static final class Memory implements OdysseyRamActions.Memory {
        final byte[] rom,ram,iram;
        Memory(byte[] rom,byte[] ram,byte[] iram){this.rom=rom.clone();this.ram=ram.clone();this.iram=iram.clone();}
        public byte[] read(long address,int size){
            byte[] source=address>=0x08000000L?rom:address>=0x03000000L?iram:ram;
            int at=(int)(address-(address>=0x08000000L?0x08000000L:address>=0x03000000L?0x03000000L:0x02000000L));
            return at<0||at+size>source.length?null:Arrays.copyOfRange(source,at,at+size);
        }
        public void write(long address,byte[] value){
            if(address>=0x08000000L)throw new AssertionError("ROM write");
            byte[] source=address>=0x03000000L?iram:ram;
            int at=(int)(address-(address>=0x03000000L?0x03000000L:0x02000000L));
            System.arraycopy(value,0,source,at,value.length);
        }
        public void close(){}
    }
    private static long word(byte[] data,int at){return (data[at]&255L)|((data[at+1]&255L)<<8)|((data[at+2]&255L)<<16)|((data[at+3]&255L)<<24);}
    private static int half(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    private static void equal(String label,long expected,long actual){checks++;if(expected!=actual)throw new AssertionError(label+": "+actual+" != "+expected);}
    private static void reject(String label,OdysseyRamActions actions,String action,PokemonRamReader.Mon mon,int item,int first,int second)throws Exception{
        checks++;try{actions.apply(action,mon,item,first,second);}catch(IllegalStateException expected){return;}throw new AssertionError(label);
    }
    private static PokemonRamReader.Mon mon(byte[] ram,int slot){
        int at=0x24284+slot*100;PokemonRamReader.Mon mon=new PokemonRamReader.Mon();
        mon.slot=slot;mon.personality=word(ram,at);mon.otId=word(ram,at+4);mon.level=ram[at+84]&255;
        mon.species=half(ram,at+32);mon.heldItem=half(ram,at+34);
        mon.hp=half(ram,at+86);mon.maxHp=half(ram,at+88);mon.status=(int)word(ram,at+80);
        for(int n=0;n<4;n++){mon.moves[n]=half(ram,at+44+n*2);mon.pp[n]=ram[at+52+n]&255;}
        return mon;
    }
    public static void main(String[] args)throws Exception {
        if(args.length!=3)throw new IllegalArgumentException("Odyssey ROM, party RAM and IWRAM are required");
        byte[] rom=Files.readAllBytes(Paths.get(args[0])),ram=Files.readAllBytes(Paths.get(args[1])),iram=Files.readAllBytes(Paths.get(args[2]));
        Memory memory=new Memory(rom,ram,iram);OdysseyRamActions actions=new OdysseyRamActions(memory);PokemonRamReader.Mon plusle=mon(memory.ram,0);
        byte[] before=memory.ram.clone();
        actions.apply("switch",plusle,0,0,1);
        equal("Switch first species",354,half(memory.ram,0x24284+32));equal("Switch second species",353,half(memory.ram,0x242e8+32));
        actions.apply("switch",mon(memory.ram,0),0,0,1);
        checks++;if(!Arrays.equals(before,memory.ram))throw new AssertionError("Switch twice must restore RAM");
        Memory movesMenu=new Memory(rom,ram,iram);
        byte[] callback={ (byte)0x9d,(byte)0x8b,0x07,0x08,0,0,0,0,(byte)0xb5,(byte)0x8b,0x07,0x08 };
        System.arraycopy(callback,0,movesMenu.iram,0x30f4,callback.length);
        new OdysseyRamActions(movesMenu).apply("switch",mon(movesMenu.ram,0),0,0,1);
        equal("Moves menu callback accepts party switch",354,half(movesMenu.ram,0x24284+32));
        actions.apply("move",plusle,0,0,1);
        equal("Move order changed",33,half(memory.ram,0x24284+44));equal("Move PP followed",35,memory.ram[0x24284+52]&255);
        actions.apply("move",mon(memory.ram,0),0,0,1);
        checks++;if(!Arrays.equals(before,memory.ram))throw new AssertionError("Move twice must restore RAM");
        actions.apply("give",plusle,205,0,0);
        equal("Give held item",205,half(memory.ram,0x24284+34));
        actions.apply("take",mon(memory.ram,0),0,0,0);
        checks++;if(!Arrays.equals(before,memory.ram))throw new AssertionError("Give and take must restore RAM");
        reject("Full HP must reject item use",actions,"use",plusle,13,0,0);
        checks++;if(!Arrays.equals(before,memory.ram))throw new AssertionError("Rejected use changed RAM");
        memory.ram[0x24284+86]=10;memory.ram[0x24284+87]=0;
        actions.apply("use",mon(memory.ram,0),13,0,0);
        equal("Medica heals live HP",24,half(memory.ram,0x24284+86));
        Memory tossMemory=new Memory(rom,ram,iram);
        new OdysseyRamActions(tossMemory).apply("toss",null,86,1,1);
        boolean repelPresent=false;for(int at=0x3c930;at<0x3c930+400*4;at+=4)if(half(tossMemory.ram,at)==86)repelPresent=true;
        checks++;if(repelPresent)throw new AssertionError("Repel remained after toss");
        Memory repelMemory=new Memory(rom,ram,iram);
        byte[] fieldCallback={(byte)0xb5,0x65,0x05,0x08,0,0,0,0,0x15,0x6a,0x05,0x08};
        System.arraycopy(fieldCallback,0,repelMemory.iram,0x30f4,fieldCallback.length);
        long save=word(repelMemory.iram,0x5008);
        equal("Repel initially inactive",0,half(repelMemory.ram,(int)(save-0x02000000L+0x1040)));
        new OdysseyRamActions(repelMemory).apply("use",null,86,0,0);
        equal("Repel steps in Odyssey save vars",100,half(repelMemory.ram,(int)(save-0x02000000L+0x1040)));
        boolean usedRepelPresent=false;for(int at=0x3c930;at<0x3c930+400*4;at+=4)if(half(repelMemory.ram,at)==86)usedRepelPresent=true;
        checks++;if(usedRepelPresent)throw new AssertionError("Used Repel remained in Bag");
        Memory menuUse=new Memory(rom,ram,iram);
        reject("Repel cannot be used while the game menu is open",new OdysseyRamActions(menuUse),"use",null,86,0,0);
        checks++;if(!Arrays.equals(ram,menuUse.ram))throw new AssertionError("Rejected menu use changed RAM");
        Memory invalid=new Memory(rom,ram,iram);invalid.rom[0x1cc]^=1;
        reject("Changed Odyssey ROM must reject",new OdysseyRamActions(invalid),"switch",plusle,0,0,1);
        invalid=new Memory(rom,ram,iram);invalid.iram[0x30f4]=0;
        reject("Unknown game callback must reject",new OdysseyRamActions(invalid),"switch",plusle,0,0,1);
        System.out.println("OdysseyRamActionsFixtureTests: "+checks+" checks passed");
    }
}
