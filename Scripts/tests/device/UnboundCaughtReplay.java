import com.chimeragaming.pixelnavigator.ui.UnboundCaughtFlags;
import java.nio.file.*;
import java.util.*;

/** Replay a real catch, including a catch while remaining on the same map. */
public final class UnboundCaughtReplay {
    public static final class Memory {
        byte[] rom,ram,iram;
        public Memory()throws Exception{
            rom=Files.readAllBytes(Paths.get("build/issues/unbound-en.gba"));
            ram=Files.readAllBytes(Paths.get("build/unbound-completion/unbound-qol-before/0-ram.bin"));
            iram=Files.readAllBytes(Paths.get("build/unbound-completion/unbound-qol-before/0-iram.bin"));
        }
        public byte[] read(long address,int length){
            byte[] source=address>=0x08000000L?rom:address>=0x03000000L?iram:ram;
            long origin=address>=0x08000000L?0x08000000L:address>=0x03000000L?0x03000000L:0x02000000L;
            return Arrays.copyOfRange(source,(int)(address-origin),(int)(address-origin)+length);
        }
    }
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception{
        Memory memory=new Memory();
        check(UnboundCaughtFlags.isCaught(memory,820),"Captured Bergmite is missing");
        int pointer=(memory.iram[0x5008]&255)|((memory.iram[0x5009]&255)<<8)|((memory.iram[0x500a]&255)<<16)|((memory.iram[0x500b]&255)<<24);
        int at=pointer-0x02000000+0xb20+(712-1)/8,mask=1<<((712-1)%8);
        memory.ram[at]&=~mask;check(!UnboundCaughtFlags.isCaught(memory,820),"Uncaught flag remained cached");
        memory.ram[at]|=mask;check(UnboundCaughtFlags.isCaught(memory,820),"New catch did not refresh");
        check(!UnboundCaughtFlags.isCaught(memory,0)&&!UnboundCaughtFlags.isCaught(memory,1046),"Species range guard");
        memory.iram[0x500b]=0;check(!UnboundCaughtFlags.isCaught(memory,820),"Invalid save pointer accepted");
        System.out.println("PASS: Bergmite national flag, same-map catch changes, species and save-pointer guards.");
    }
}
