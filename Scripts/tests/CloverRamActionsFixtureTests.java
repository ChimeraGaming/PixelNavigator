import com.chimeragaming.pixelnavigator.ui.CloverRamActions;
import com.chimeragaming.pixelnavigator.ui.GbaPokemonRecord;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;

/** Runs Clover edits against copied capture bytes, never the live game. */
public final class CloverRamActionsFixtureTests {
    private static int checks;
    private static void check(String label,boolean value){checks++;if(!value)throw new AssertionError(label);}
    private static final class Memory implements CloverRamActions.Memory {
        final byte[] ram,iram,rom;int writes;
        Memory(byte[] ram,byte[] iram,byte[] rom){this.ram=ram.clone();this.iram=iram.clone();this.rom=rom.clone();}
        private byte[] bank(long at){return at>=0x08000000L?rom:at>=0x03000000L?iram:ram;}
        private int offset(long at){return (int)(at-(at>=0x08000000L?0x08000000L:at>=0x03000000L?0x03000000L:0x02000000L));}
        public byte[] read(long at,int size){byte[] source=bank(at);int offset=offset(at);return offset<0||offset+size>source.length?null:Arrays.copyOfRange(source,offset,offset+size);}
        public void write(long at,byte[] value){byte[] target=bank(at);System.arraycopy(value,0,target,offset(at),value.length);writes++;}
        public void close(){}
    }
    private static int half(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    private static long word(byte[] data,int at){return (half(data,at)&65535L)|((long)half(data,at+2)<<16);}
    private static PokemonRamReader.Mon expected(byte[] ram){
        byte[] record=Arrays.copyOfRange(ram,0x24284,0x24284+100);
        GbaPokemonRecord.Details detail=GbaPokemonRecord.decode(record,"CLOVER_ENCRYPTED","pokemon_clover",7);
        if(detail==null)throw new AssertionError("Original Clover capture did not decode");
        PokemonRamReader.Mon mon=new PokemonRamReader.Mon();mon.slot=0;mon.species=7;mon.level=record[84]&255;
        mon.personality=detail.personality;mon.otId=detail.otId;mon.heldItem=detail.heldItem;
        mon.hp=half(record,86);mon.maxHp=half(record,88);mon.status=(int)word(record,80);
        System.arraycopy(detail.moves,0,mon.moves,0,4);System.arraycopy(detail.pp,0,mon.pp,0,4);
        return mon;
    }
    private static int bagAmount(Memory memory,int item){
        byte[] layout=memory.read(0x0203988cL,40);int key=-1,quantity=0;
        for(int p=0;p<5;p++){
            long pointer=word(layout,p*8);int count=half(layout,p*8+4);byte[] pocket=memory.read(pointer,count*4);
            for(int n=0;n<pocket.length;n+=4)if(half(pocket,n)==0){key=half(pocket,n+2);break;}
            if(key>=0)break;
        }
        for(int p=0;p<5;p++){
            long pointer=word(layout,p*8);int count=half(layout,p*8+4);byte[] pocket=memory.read(pointer,count*4);
            for(int n=0;n<pocket.length;n+=4)if(half(pocket,n)==item)quantity+=half(pocket,n+2)^key;
        }return quantity;
    }
    public static void main(String[] args)throws Exception{
        byte[] ram=Files.readAllBytes(Paths.get(args[0])),iram=Files.readAllBytes(Paths.get(args[1])),rom=Files.readAllBytes(Paths.get(args[2]));
        PokemonRamReader.Mon mon=expected(ram);check("Captured member holds Quick Claw",mon.heldItem>0&&mon.moves[0]>0&&mon.moves[1]>0);
        Memory moveMemory=new Memory(ram,iram,rom);CloverRamActions actions=new CloverRamActions(moveMemory);
        actions.apply("move",mon,0,0,1);byte[] moved=moveMemory.read(0x02024284L,100);
        GbaPokemonRecord.Details after=GbaPokemonRecord.decode(moved,"CLOVER_ENCRYPTED","pokemon_clover",7);
        check("Move edit keeps the encrypted checksum valid",after!=null);
        check("Moves and PP swap together",after.moves[0]==mon.moves[1]&&after.moves[1]==mon.moves[0]&&after.pp[0]==mon.pp[1]&&after.pp[1]==mon.pp[0]);
        check("Move edit leaves unrelated bytes untouched",Arrays.equals(Arrays.copyOfRange(moved,80,100),Arrays.copyOfRange(ram,0x24284+80,0x24284+100)));
        Memory takeMemory=new Memory(ram,iram,rom);int heldBefore=bagAmount(takeMemory,mon.heldItem);
        new CloverRamActions(takeMemory).apply("take",mon,0,0,0);
        GbaPokemonRecord.Details taken=GbaPokemonRecord.decode(takeMemory.read(0x02024284L,100),"CLOVER_ENCRYPTED","pokemon_clover",7);
        check("Take clears the held item",taken!=null&&taken.heldItem==0);
        check("Take returns one item to Bag",bagAmount(takeMemory,mon.heldItem)==heldBefore+1);
        Memory giveMemory=new Memory(ram,iram,rom);int berryBefore=bagAmount(giveMemory,163),oldBefore=bagAmount(giveMemory,mon.heldItem);
        check("Captured Bag has a berry to give",berryBefore>0);
        new CloverRamActions(giveMemory).apply("give",mon,163,0,0);
        GbaPokemonRecord.Details given=GbaPokemonRecord.decode(giveMemory.read(0x02024284L,100),"CLOVER_ENCRYPTED","pokemon_clover",7);
        check("Give updates the held item",given!=null&&given.heldItem==163);
        check("Give updates both Bag stacks",bagAmount(giveMemory,163)==berryBefore-1&&bagAmount(giveMemory,mon.heldItem)==oldBefore+1);
        Memory switchMemory=new Memory(ram,iram,rom);switchMemory.ram[0x24029]=2;
        byte[] second=Arrays.copyOfRange(switchMemory.ram,0x24284,0x24284+100);second[20]=(byte)(second[20]+1);
        System.arraycopy(second,0,switchMemory.ram,0x24284+100,100);
        new CloverRamActions(switchMemory).apply("switch",mon,0,0,1);
        check("Switch places both complete party records",Arrays.equals(second,switchMemory.read(0x02024284L,100))&&Arrays.equals(Arrays.copyOfRange(ram,0x24284,0x24284+100),switchMemory.read(0x02024284L+100,100)));
        Memory mismatch=new Memory(ram,iram,rom);PokemonRamReader.Mon stale=expected(ram);stale.personality++;
        checks++;try{new CloverRamActions(mismatch).apply("take",stale,0,0,0);throw new AssertionError("Stale party identity accepted");}catch(IllegalStateException expected){}
        check("Stale action writes nothing",mismatch.writes==0);
        if(args.length>=5){
            byte[] itemsRam=Files.readAllBytes(Paths.get(args[3])),itemsIram=Files.readAllBytes(Paths.get(args[4]));
            Memory tossMemory=new Memory(itemsRam,itemsIram,rom);int balls=bagAmount(tossMemory,4);
            check("New capture contains Poké Balls",balls>=3);
            new CloverRamActions(tossMemory).apply("toss",null,4,3,balls);
            check("Toss removes the chosen quantity",bagAmount(tossMemory,4)==balls-3);
            Memory staleBag=new Memory(itemsRam,itemsIram,rom);
            checks++;try{new CloverRamActions(staleBag).apply("toss",null,4,1,balls+1);throw new AssertionError("Stale quantity accepted");}catch(IllegalStateException expected){}
            check("Stale Toss writes nothing",staleBag.writes==0);
            Memory keyBag=new Memory(itemsRam,itemsIram,rom);
            checks++;try{new CloverRamActions(keyBag).apply("toss",null,365,1,1);throw new AssertionError("Key Item Toss accepted");}catch(IllegalStateException expected){}
            check("Key Item Toss writes nothing",keyBag.writes==0);
            Memory otherScreen=new Memory(itemsRam,itemsIram,rom);Arrays.fill(otherScreen.iram,0x30f4,0x30f8,(byte)0);
            checks++;try{new CloverRamActions(otherScreen).apply("register",null,365,0,0);throw new AssertionError("Non-field callback accepted");}catch(IllegalStateException expected){}
            check("Non-field callback writes nothing",otherScreen.writes==0);
            Memory registerMemory=new Memory(itemsRam,itemsIram,rom);long save=word(registerMemory.iram,0x5008);
            check("New capture contains Berry Pouch",bagAmount(registerMemory,365)==1);
            new CloverRamActions(registerMemory).apply("register",null,365,0,0);
            check("Register sets the saved item",half(registerMemory.ram,(int)(save-0x02000000L)+0x296)==365);
            new CloverRamActions(registerMemory).apply("register",null,365,0,0);
            check("Deselect clears the saved item",half(registerMemory.ram,(int)(save-0x02000000L)+0x296)==0);
            Memory potionMemory=new Memory(itemsRam,itemsIram,rom);PokemonRamReader.Mon patient=expected(itemsRam);
            check("New capture contains a Potion",bagAmount(potionMemory,13)>0);
            int record=0x24284;potionMemory.ram[record+86]=(byte)(patient.maxHp-10);potionMemory.ram[record+87]=(byte)((patient.maxHp-10)>>8);patient.hp=patient.maxHp-10;
            int before=bagAmount(potionMemory,13);
            new CloverRamActions(potionMemory).apply("use",patient,13,0,0);
            check("Potion heals the copied party",half(potionMemory.ram,record+86)==patient.maxHp);
            check("Potion consumes one copied item",bagAmount(potionMemory,13)==before-1);
            Memory etherMemory=new Memory(itemsRam,itemsIram,rom);PokemonRamReader.Mon etherTarget=expected(itemsRam);
            byte[] layout=etherMemory.read(0x0203988cL,40);int bagAt=(int)(word(layout,0)-0x02000000L);
            boolean replaced=false;for(int n=0;n<190;n++)if(half(etherMemory.ram,bagAt+n*4)==13){etherMemory.ram[bagAt+n*4]=34;etherMemory.ram[bagAt+n*4+1]=0;replaced=true;break;}
            check("Copied Bag has a Potion slot for Ether",replaced);
            check("Captured first move needs PP",etherTarget.pp[0]<35);
            int otherPp=etherTarget.pp[2];new CloverRamActions(etherMemory).apply("use",etherTarget,34,0,0);
            GbaPokemonRecord.Details restored=GbaPokemonRecord.decode(etherMemory.read(0x02024284L,100),"CLOVER_ENCRYPTED","pokemon_clover",7);
            check("Ether restores only the selected move",restored!=null&&restored.pp[0]>etherTarget.pp[0]&&restored.pp[2]==otherPp);
            check("Ether consumes one copied item",bagAmount(etherMemory,34)==0);
            Memory elixirMemory=new Memory(itemsRam,itemsIram,rom);PokemonRamReader.Mon elixirTarget=expected(itemsRam);
            for(int n=0;n<190;n++)if(half(elixirMemory.ram,bagAt+n*4)==13){elixirMemory.ram[bagAt+n*4]=36;elixirMemory.ram[bagAt+n*4+1]=0;break;}
            new CloverRamActions(elixirMemory).apply("use",elixirTarget,36,2,0);
            GbaPokemonRecord.Details elixir=GbaPokemonRecord.decode(elixirMemory.read(0x02024284L,100),"CLOVER_ENCRYPTED","pokemon_clover",7);
            check("Elixir restores depleted PP without a move target",elixir!=null&&elixir.pp[0]>elixirTarget.pp[0]&&elixir.pp[2]==elixirTarget.pp[2]);
        }
        System.out.println("Passed "+checks+" Clover party action checks");
    }
}
