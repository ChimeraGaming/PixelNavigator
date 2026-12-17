import com.chimeragaming.pixelnavigator.games.breathoffireiigba.Bof2GbaNativeFrame;
import java.nio.file.Files;
import java.nio.file.Path;

/** Checks that a captured item dialogue is absent from the atlas actor layer. */
public final class Bof2GbaDialogueCaptureTest {
    public static void main(String[] args)throws Exception {
        if(args.length!=4)throw new IllegalArgumentException(
                "Expected two dialogue captures, field capture, and menu capture");
        checkDialogue(Path.of(args[0]));
        checkDialogue(Path.of(args[1]));
        checkUnchanged(Path.of(args[2]));
        checkUnchanged(Path.of(args[3]));
    }
    private static Bof2GbaNativeFrame[] decode(Path capture)throws Exception {
        byte[] io=Files.readAllBytes(capture.resolve("0-io.bin"));
        byte[] pal=Files.readAllBytes(capture.resolve("0-pal.bin"));
        byte[] vram=Files.readAllBytes(capture.resolve("0-vram.bin"));
        byte[] oam=Files.readAllBytes(capture.resolve("0-oam.bin"));
        Bof2GbaNativeFrame game=Bof2GbaNativeFrame.decode(io,pal,vram,oam);
        Bof2GbaNativeFrame atlas=Bof2GbaNativeFrame.decodeActors(io,pal,vram,oam);
        if(game==null||atlas==null)throw new AssertionError("Capture rejected: "+capture);
        return new Bof2GbaNativeFrame[]{game,atlas};
    }
    private static void checkDialogue(Path capture)throws Exception {
        Bof2GbaNativeFrame[] frames=decode(capture);
        Bof2GbaNativeFrame game=frames[0],atlas=frames[1];
        int panel=0,retained=0,revealed=0;
        for(int i=0;i<game.objSlots.length;i++){
            if(game.objSlots[i]>=0&&game.objSlots[i]<8)panel++;
            if(atlas.objSlots[i]>=0&&atlas.objSlots[i]<8)
                throw new AssertionError("Dialogue OAM reached atlas");
            if(game.objSlots[i]>=8&&atlas.objSlots[i]==game.objSlots[i])retained++;
            if(game.objSlots[i]>=0&&game.objSlots[i]<8&&atlas.objSlots[i]>=8)revealed++;
        }
        if(panel<100||retained<50)
            throw new AssertionError("Dialogue or actors not present in fixture");
        System.out.println("BOF2 dialogue filtered: "+capture+" panel="+panel
                +" retained="+retained+" revealed="+revealed);
    }
    private static void checkUnchanged(Path capture)throws Exception {
        Bof2GbaNativeFrame[] frames=decode(capture);
        Bof2GbaNativeFrame game=frames[0],atlas=frames[1];
        for(int i=0;i<game.objSlots.length;i++)
            if(game.objSlots[i]!=atlas.objSlots[i]||game.objects[i]!=atlas.objects[i])
                throw new AssertionError("Non-dialogue object changed: "+capture);
        System.out.println("BOF2 field/menu objects unchanged: "+capture);
    }
}
