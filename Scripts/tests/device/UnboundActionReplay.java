import com.chimeragaming.pixelnavigator.ui.*;
import java.nio.file.*;
import java.util.*;

/** Replay native field records without writing to the emulator. */
public final class UnboundActionReplay {
    static final class Memory implements UnboundRamActions.Memory {
        byte[] rom,ram,iram;int writes,failAt=-1;
        Memory(Path root)throws Exception{rom=Files.readAllBytes(Paths.get("build/issues/unbound-en.gba"));ram=Files.readAllBytes(root.resolve("0-ram.bin"));iram=Files.readAllBytes(root.resolve("0-iram.bin"));}
        byte[] region(long at){return at>=0x08000000L?rom:at>=0x03000000L?iram:ram;}
        int offset(long at){return (int)(at-(at>=0x08000000L?0x08000000L:at>=0x03000000L?0x03000000L:0x02000000L));}
        public byte[] read(long at,int size){return Arrays.copyOfRange(region(at),offset(at),offset(at)+size);}
        public void write(long at,byte[] data){if(data.length>32)throw new AssertionError("Oversized memory packet");System.arraycopy(data,0,region(at),offset(at),data.length);writes++;if(writes==failAt)throw new IllegalStateException("Lost acknowledgement after write");}
        public void close(){}
    }
    static int half(byte[] data,int at){return (data[at]&255)|(data[at+1]&255)<<8;}
    static long word(byte[] data,int at){return half(data,at)|((long)half(data,at+2)<<16);}
    static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>8);}
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static PokemonRamReader.Mon mon(Memory m,int slot){int at=0x24284+slot*100;PokemonRamReader.Mon value=new PokemonRamReader.Mon();value.slot=slot;value.personality=word(m.ram,at);value.otId=word(m.ram,at+4);value.species=half(m.ram,at+32)&2047;value.level=m.ram[at+84]&255;value.hp=half(m.ram,at+86);value.maxHp=half(m.ram,at+88);value.status=(int)word(m.ram,at+80);value.heldItem=half(m.ram,at+34);for(int i=0;i<4;i++){value.moves[i]=half(m.ram,at+44+i*2);value.pp[i]=m.ram[at+52+i]&255;}return value;}
    static Memory fresh()throws Exception{return new Memory(Paths.get("build/unbound-completion/unbound-field-before"));}
    static void rejected(Memory m,String action,PokemonRamReader.Mon mon,int item,int first,int second)throws Exception{int writes=m.writes;try{new UnboundRamActions(m).apply(action,mon,item,first,second);throw new AssertionError("Action should be blocked");}catch(IllegalStateException expected){check(m.writes==writes,"Blocked action wrote RAM");}}
    public static void main(String[] args)throws Exception {
        Memory starter=fresh();PokemonRamReader.Mon originalStarter=mon(starter,0);byte[] originalParty=starter.ram.clone();
        new UnboundRamActions(starter).apply("shiny",originalStarter,0,0,0);
        long starterPid=mon(starter,0).personality,starterOt=originalStarter.otId;
        check(((starterPid>>>16)^(starterPid&65535)^(starterOt>>>16)^(starterOt&65535))<8,"Original starter remains non-shiny with two party members");
        check(starterPid%25==originalStarter.personality%25&&starterPid%10==originalStarter.personality%10&&(starterPid&255)==(originalStarter.personality&255),"Starter traits changed");
        check((word(starter.ram,0x24284+72)&0x3fffffffL)==0x3fffffffL,"Starter max-IV option did not apply");
        for(int n=0;n<starter.ram.length;n++)if((n<0x24284||n>=0x24288)&&(n<0x24284+72||n>=0x24284+76))check(starter.ram[n]==originalParty[n],"Starter repair changed unrelated byte "+n);
        rejected(fresh(),"shiny",mon(fresh(),1),0,0,0);
        Memory m=fresh();new UnboundRamActions(m).apply("use",null,86,0,0);check(half(m.ram,0x2656c)==100&&half(m.ram,0x3c748)==86,"Native Repel variables");check(half(m.ram,0x3bb20)==16,"Repel removed, Ice Heal compacted");rejected(m,"use",null,86,0,0);
        m=fresh();PokemonRamReader.Mon first=mon(m,0);byte[] before=m.ram.clone();new UnboundRamActions(m).apply("move",first,0,0,1);check(half(m.ram,0x24284+44)==first.moves[1]&&m.ram[0x24284+52]==first.pp[1],"Move and PP stay together");check(half(m.ram,0x24284+46)==first.moves[0],"Other move swapped");
        m=fresh();first=mon(m,0);PokemonRamReader.Mon second=mon(m,1);new UnboundRamActions(m).apply("switch",first,second.species,(int)second.personality,1);check(mon(m,0).personality==second.personality&&mon(m,1).personality==first.personality,"Whole native records switched");
        m=fresh();first=mon(m,0);new UnboundRamActions(m).apply("give",first,16,0,0);first=mon(m,0);check(first.heldItem==16,"Held item set");new UnboundRamActions(m).apply("take",first,0,0,0);check(mon(m,0).heldItem==0,"Held item cleared");
        m=fresh();int key=half(m.ram,0x3bb20+10);half(m.ram,0x3bb20,13);half(m.ram,0x3bb22,1^key);first=mon(m,0);int hp=first.hp;new UnboundRamActions(m).apply("use",first,13,0,0);check(mon(m,0).hp==Math.min(hp+20,first.maxHp),"Potion uses ROM effect amount");
        m=fresh();m.ram[0x23bcc]=1;rejected(m,"move",mon(m,0),0,0,1);
        m=fresh();before=m.ram.clone();m.failAt=3;try{new UnboundRamActions(m).apply("use",null,86,0,0);throw new AssertionError("Write failure expected");}catch(IllegalStateException expected){check(Arrays.equals(before,m.ram),"Failed inventory write fully restored");}
        m=fresh();int nativeKey=half(m.ram,0x3bb2a);half(m.ram,0x3bb28,34);half(m.ram,0x3bb2a,3^nativeKey);first=mon(m,0);new UnboundRamActions(m).apply("use",first,34,2,0);byte[] nativeEther=Files.readAllBytes(Paths.get("build/unbound-completion/unbound-ether-result-native/0-ram.bin"));check(Arrays.equals(Arrays.copyOfRange(m.ram,0x24284,0x24284+100),Arrays.copyOfRange(nativeEther,0x24284,0x24284+100)),"Ether matches actual native party record");
        m=fresh();half(m.ram,0x3c238,289);half(m.ram,0x3c23a,1^half(m.ram,0x3c23e));rejected(m,"teach",mon(m,0),289,3,0);
        m=fresh();m.iram[0xf9c]=1;rejected(m,"give",mon(m,0),16,0,0);
        m=fresh();m.iram[0x30f4]=0;rejected(m,"switch",mon(m,0),mon(m,1).species,(int)mon(m,1).personality,1);
        m=fresh();first=mon(m,0);first.hp++;rejected(m,"use",first,16,0,0);
        m=fresh();m.rom=Files.readAllBytes(Paths.get("build/issues/unbound-fr.gba"));first=mon(m,0);
        new UnboundRamActions(m).apply("move",first,0,0,1);
        check(half(m.ram,0x24284+44)==first.moves[1],"French cartridge move action uses the same party layout");
        m=fresh();m.rom=Files.readAllBytes(Paths.get("build/issues/unbound-fr.gba"));first=mon(m,0);
        new UnboundRamActions(m).apply("give",first,16,0,0);
        first=mon(m,0);check(first.heldItem==16,"French cartridge held item set");
        new UnboundRamActions(m).apply("take",first,0,0,0);
        check(mon(m,0).heldItem==0,"French cartridge held item cleared");
        m=fresh();m.rom=Files.readAllBytes(Paths.get("build/issues/unbound-fr.gba"));m.rom[0x8770c8]^=1;
        rejected(m,"move",mon(m,0),0,0,1);
        System.out.println("Unbound native field replay: English and French layouts, Repel, move/PP, party switch, give/take, Potion, battle/script/menu/stale guards passed.");
    }
}
