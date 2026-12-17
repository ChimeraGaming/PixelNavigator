import com.chimeragaming.pixelnavigator.ui.GbaPokemonRecord;
import com.chimeragaming.pixelnavigator.ui.GbaPokemonText;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import com.chimeragaming.pixelnavigator.ui.TreJohtoRamActions;
import java.util.Arrays;

/** Exercises the encrypted cartridge writes without attaching to an emulator. */
public final class TreJohtoRamActionsTest {
    private static final long ROM=0x08000000L,EWRAM=0x02000000L,IWRAM=0x03000000L;
    private static final int KEY=0x3b70;
    private static final class Memory implements TreJohtoRamActions.Memory {
        final byte[] rom=new byte[0x01000000],ewram=new byte[0x40000],iwram=new byte[0x10000];
        int writes;
        byte[] array(long at,int length){
            if(at>=ROM&&at+length<=ROM+rom.length)return rom;
            if(at>=EWRAM&&at+length<=EWRAM+ewram.length)return ewram;
            if(at>=IWRAM&&at+length<=IWRAM+iwram.length)return iwram;
            throw new IllegalArgumentException("Invalid test address");
        }
        int offset(long at){return (int)(at>=ROM?at-ROM:at>=IWRAM?at-IWRAM:at-EWRAM);}
        public byte[] read(long at,int length){return Arrays.copyOfRange(array(at,length),offset(at),offset(at)+length);}
        public void write(long at,byte[] value){System.arraycopy(value,0,array(at,value.length),offset(at),value.length);writes++;}
        public void close(){}
        void put(long at,byte[] value){write(at,value);}
    }
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>8);}
    private static void word(byte[] data,int at,long value){for(int n=0;n<4;n++)data[at+n]=(byte)(value>>>(8*n));}
    private static long word(byte[] data,int at){return (data[at]&255L)|((data[at+1]&255L)<<8)|((data[at+2]&255L)<<16)|((data[at+3]&255L)<<24);}
    private static int half(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    private static void equal(int actual,int expected,String label){if(actual!=expected)throw new AssertionError(label+": "+actual+" != "+expected);}
    private static void item(Memory memory,int id,int pocket,String name){
        byte[] row=new byte[44];Arrays.fill(row,0,14,(byte)255);
        byte[] title=GbaPokemonText.encode(name,14);System.arraycopy(title,0,row,0,14);
        if(TreJohtoRamActions.canUseOnParty(id)){
            int amount=id==28||id==53||id==55?20:id==29||id==36?60:id==30?200:
                    id==31||id==32?255:id==35?50:id==37?80:id==38?100:
                    id==530?10:0;
            row[19]=(byte)amount;word(row,28,0x08136165L);
            if(id>=524&&id<=532)row[18]=(byte)(id==524?2:id==525?3:
                    id==526?4:id==527?5:id==528?6:id==530?1:9);
        }
        half(row,14,id);row[26]=(byte)pocket;memory.put(0x08c834f0L+id*44L,row);
    }
    private static byte[] pokemon(int species,int hp,int maxHp){
        byte[] record=new byte[100];record[84]=5;half(record,86,hp);half(record,88,maxHp);
        // PID and OT are zero, so physical and logical secure blocks coincide.
        half(record,32,species);half(record,28,species);return record;
    }
    private static PokemonRamReader.Mon mon(int species,int hp,int maxHp,int held,int slot){
        PokemonRamReader.Mon value=new PokemonRamReader.Mon();value.slot=slot;value.species=species;
        value.level=5;value.hp=hp;value.maxHp=maxHp;value.heldItem=held;value.identityAvailable=true;
        return value;
    }
    private static Memory setup(){
        Memory memory=new Memory();byte[] pointer=new byte[4];word(pointer,0,0x08c834f0L);memory.put(0x080001c4L,pointer);
        item(memory,4,3,"Master Ball");item(memory,101,1,"Rare Candy");item(memory,28,2,"Potion");
        item(memory,29,2,"Super Potion");item(memory,30,2,"Hyper potion");
        String[] extras={"Max Potion","Full Restore","Revive","Max Revive","Fresh Water",
                "Soda Pop","Lemonade","Moomoo Milk"};
        for(int i=0;i<extras.length;i++)item(memory,31+i,2,extras[i]);
        String[] cures={"Antidote","Paralyze Heal","Burn Heal","Ice Heal","Awakening","Full Heal"};
        for(int i=0;i<cures.length;i++)item(memory,43+i,2,cures[i]);
        item(memory,53,2,"Berry Juice");item(memory,55,1,"Sweet Heart");item(memory,59,2,"Lava Cookie");
        item(memory,524,5,"Cheri Berry");item(memory,525,5,"Chesto Berry");
        item(memory,526,5,"Pecha Berry");item(memory,527,5,"Rawst Berry");
        item(memory,528,5,"Aspear Berry");item(memory,530,5,"Oran Berry");
        item(memory,532,5,"Lum Berry");
        memory.put(0x0202516dL,new byte[]{1});memory.put(0x02025170L,pokemon(41,10,21));
        word(pointer,0,0x02025748L);memory.put(0x03005250L,pointer);
        byte[] key=new byte[4];half(key,0,KEY);memory.put(0x02025748L+0xac,key);
        byte[] descriptors=new byte[64];
        for(int p=0;p<8;p++){word(descriptors,p*8,0x02026a00L+p*0x20);half(descriptors,p*8+4,4);}
        memory.put(0x0203addcL,descriptors);
        byte[] medicines=new byte[16];half(medicines,0,28);half(medicines,2,2^KEY);
        memory.put(0x02026a20L,medicines);return memory;
    }
    private static long pocketAt(int pocket){return 0x02026a00L+pocket*0x20L;}
    private static int bagQuantity(Memory memory){return bagQuantity(memory,1);}
    private static int bagQuantity(Memory memory,int pocket){byte[] first=memory.read(pocketAt(pocket),4);return half(first,0)==0?0:half(first,2)^KEY;}
    private static void stack(Memory memory,int id){stack(memory,1,id);}
    private static void stack(Memory memory,int pocket,int id){byte[] slots=new byte[16];half(slots,0,id);half(slots,2,2^KEY);memory.put(pocketAt(pocket),slots);}
    private static void status(Memory memory,int bits){byte[] record=memory.read(0x02025170L,100);word(record,80,bits);memory.put(0x02025170L,record);}
    private static PokemonRamReader.Mon monWithStatus(int hp,int maxHp,int bits){
        PokemonRamReader.Mon result=mon(41,hp,maxHp,0,0);result.status=bits;return result;
    }
    public static void main(String[] args)throws Exception {
        Memory activeBattle=setup();activeBattle.put(0x03003719L,new byte[]{2});
        TreJohtoRamActions battleActions=new TreJohtoRamActions(activeBattle);
        int battleWrites=activeBattle.writes;
        for(String operation:new String[]{"use","give","take","toss","switch"}){
            try{battleActions.apply(operation,mon(41,10,21,0,0),28,1,2);
                throw new AssertionError("Companion action accepted during battle: "+operation);
            }catch(IllegalStateException expected){
                if(!expected.getMessage().contains("during battle"))throw expected;
            }
            equal(activeBattle.writes,battleWrites,"No "+operation+" writes during battle");
        }
        Memory memory=setup();TreJohtoRamActions actions=new TreJohtoRamActions(memory);
        equal(bagQuantity(memory),2,"initial medicine count");
        actions.apply("use",mon(41,10,21,0,0),28,0,0);
        equal(half(memory.read(0x02025170L,100),86),21,"Potion heals and caps HP");
        equal(bagQuantity(memory),1,"Potion use decrements Medicines");
        actions.apply("give",mon(41,21,21,0,0),28,0,0);
        byte[] held=memory.read(0x02025170L,100);
        equal(GbaPokemonRecord.decode(held,"STANDARD_ENCRYPTED","pokemon_team_rocket_edition_dragonsden",41).heldItem,28,"held item codec");
        equal(bagQuantity(memory),0,"giving removes item");
        actions.apply("take",mon(41,21,21,28,0),0,0,0);
        equal(GbaPokemonRecord.decode(memory.read(0x02025170L,100),"STANDARD_ENCRYPTED","pokemon_team_rocket_edition_dragonsden",41).heldItem,0,"take clears held item");
        equal(bagQuantity(memory),1,"taking restores bag item");
        actions.apply("toss",null,28,1,1);
        equal(bagQuantity(memory),0,"toss removes item");
        Memory multi=setup();TreJohtoRamActions multiActions=new TreJohtoRamActions(multi);
        int before=multi.writes;
        try{multiActions.apply("toss",null,28,3,2);throw new AssertionError("Over-limit toss accepted");}
        catch(IllegalStateException expected){equal(bagQuantity(multi),2,"failed toss preserves stack");equal(multi.writes,before,"failed toss performs no write");}
        multiActions.apply("toss",null,28,2,2);
        equal(bagQuantity(multi),0,"selected toss quantity removes full stack");
        for(int[] heal:new int[][]{{29,60,70},{30,200,210}}){
            Memory potion=setup();potion.put(0x02025170L,pokemon(41,10,250));
            byte[] stack=new byte[16];half(stack,0,heal[0]);half(stack,2,2^KEY);
            potion.put(0x02026a20L,stack);
            new TreJohtoRamActions(potion).apply("use",mon(41,10,250,0,0),heal[0],0,0);
            equal(half(potion.read(0x02025170L,100),86),heal[2],"native heal amount "+heal[0]);
            equal(bagQuantity(potion),1,"native heal consumes one "+heal[0]);
        }
        for(int[] heal:new int[][]{{31,250},{35,60},{36,70},{37,90},{38,110},{53,30}}){
            Memory state=setup();state.put(0x02025170L,pokemon(41,10,250));stack(state,heal[0]);
            new TreJohtoRamActions(state).apply("use",mon(41,10,250,0,0),heal[0],0,0);
            equal(half(state.read(0x02025170L,100),86),heal[1],"native heal "+heal[0]);
            equal(bagQuantity(state),1,"heal consumes one "+heal[0]);
        }
        Memory sweetHeart=setup();stack(sweetHeart,0,55);
        new TreJohtoRamActions(sweetHeart).apply("use",mon(41,10,21,0,0),55,0,0);
        equal(half(sweetHeart.read(0x02025170L,100),86),21,"Sweet Heart heals twenty HP");
        equal(bagQuantity(sweetHeart,0),1,"Sweet Heart consumes the Items pocket");
        for(int[] cure:new int[][]{{43,0x88},{44,0x40},{45,0x10},{46,0x20},
                {47,0x03},{48,0x10},{59,0x08}}){
            Memory state=setup();status(state,cure[1]);stack(state,cure[0]);
            new TreJohtoRamActions(state).apply("use",monWithStatus(10,21,cure[1]),cure[0],0,0);
            equal((int)word(state.read(0x02025170L,100),80),0,"status cure "+cure[0]);
            equal(bagQuantity(state),1,"cure consumes one "+cure[0]);
        }
        for(int[] cure:new int[][]{{524,0x40},{525,0x03},{526,0x88},
                {527,0x10},{528,0x20},{532,0x08}}){
            Memory state=setup();status(state,cure[1]);stack(state,4,cure[0]);
            int medicines=bagQuantity(state);
            new TreJohtoRamActions(state).apply("use",monWithStatus(10,21,cure[1]),cure[0],0,0);
            equal((int)word(state.read(0x02025170L,100),80),0,"Berry status cure "+cure[0]);
            equal(bagQuantity(state,4),1,"Berry use consumes one "+cure[0]);
            equal(bagQuantity(state),medicines,"Berry use preserves Medicines "+cure[0]);
        }
        Memory oran=setup();stack(oran,4,530);
        new TreJohtoRamActions(oran).apply("use",mon(41,10,21,0,0),530,0,0);
        equal(half(oran.read(0x02025170L,100),86),20,"Oran Berry heals ten HP");
        equal(bagQuantity(oran,4),1,"Oran Berry consumes one");
        Memory berryNoEffect=setup();stack(berryNoEffect,4,524);
        int beforeBerryNoEffect=berryNoEffect.writes;
        try{new TreJohtoRamActions(berryNoEffect).apply("use",mon(41,10,21,0,0),524,0,0);
            throw new AssertionError("Cheri Berry used without paralysis");}
        catch(IllegalStateException expected){equal(berryNoEffect.writes,beforeBerryNoEffect,"no-effect Berry must not write");}
        for(int field:new int[]{18,26,28}){
            Memory tampered=setup();status(tampered,0x40);stack(tampered,4,524);
            long rowAt=0x08c834f0L+524*44L;byte[] row=tampered.read(rowAt,44);
            row[field]=field==26?(byte)2:0;tampered.put(rowAt,row);
            int beforeTampered=tampered.writes;
            try{new TreJohtoRamActions(tampered).apply("use",monWithStatus(10,21,0x40),524,0,0);
                throw new AssertionError("Tampered Berry ROM field accepted: "+field);}
            catch(IllegalStateException expected){equal(tampered.writes,beforeTampered,"tampered Berry must not write: "+field);}
        }
        for(int[] revive:new int[][]{{33,10},{34,21}}){
            Memory state=setup();state.put(0x02025170L,pokemon(41,0,21));stack(state,revive[0]);
            new TreJohtoRamActions(state).apply("use",mon(41,0,21,0,0),revive[0],0,0);
            equal(half(state.read(0x02025170L,100),86),revive[1],"revive "+revive[0]);
            equal(bagQuantity(state),1,"revive consumes one "+revive[0]);
        }
        Memory restore=setup();status(restore,0x40);stack(restore,32);
        new TreJohtoRamActions(restore).apply("use",monWithStatus(10,21,0x40),32,0,0);
        equal(half(restore.read(0x02025170L,100),86),21,"Full Restore heals");
        equal((int)word(restore.read(0x02025170L,100),80),0,"Full Restore clears status");
        equal(bagQuantity(restore),1,"Full Restore consumes one");
        Memory noEffect=setup();stack(noEffect,43);int beforeNoEffect=noEffect.writes;
        try{new TreJohtoRamActions(noEffect).apply("use",mon(41,10,21,0,0),43,0,0);
            throw new AssertionError("Antidote used without poison");}
        catch(IllegalStateException expected){equal(noEffect.writes,beforeNoEffect,"no-effect cure must not write");}
        if(TreJohtoRamActions.canUseOnParty(101))throw new AssertionError("Rare Candy must use game menu");
        if(TreJohtoRamActions.canUseOnParty(529)||TreJohtoRamActions.canUseOnParty(533))
            throw new AssertionError("Leppa and Sitrus need separate game effect handling");
        try{new TreJohtoRamActions(noEffect).apply("use",mon(41,10,21,0,0),101,0,0);
            throw new AssertionError("Unsupported item used via RAM");}
        catch(IllegalStateException expected){equal(noEffect.writes,beforeNoEffect,"unsupported item must not write");}
        Memory battle=setup();battle.put(0x03003719L,new byte[]{2});
        int beforeBattle=battle.writes;
        try{new TreJohtoRamActions(battle).apply("use",mon(41,10,21,0,0),28,0,0);
            throw new AssertionError("Bag RAM edited during battle");}
        catch(IllegalStateException expected){equal(battle.writes,beforeBattle,"battle use must not write");}
        if(memory.writes<4)throw new AssertionError("No guarded writes occurred");
        System.out.println("TRE live RAM actions tests passed");
    }
}
