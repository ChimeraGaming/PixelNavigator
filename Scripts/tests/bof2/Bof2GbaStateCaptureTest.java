import com.chimeragaming.pixelnavigator.games.breathoffireiigba.Bof2GbaState;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;

public final class Bof2GbaStateCaptureTest {
    public static void main(String[] args) throws Exception {
        if(args.length!=1)throw new IllegalArgumentException("Expected capture parent folder");
        Path root=Path.of(args[0]);
        Method foot=Bof2GbaState.class.getDeclaredMethod("findPlayerFoot",byte[].class);
        foot.setAccessible(true);
        Method word=Bof2GbaState.class.getDeclaredMethod("word",byte[].class,int.class);
        word.setAccessible(true);
        check(root,"prologue-native",440,444,118,120,84,foot,word);
        check(root,"field-right-native",456,444,118,119,84,foot,word);
        check(root,"field-down-native",456,460,118,120,84,foot,word);
        check(root,"field-left-native",440,428,118,121,84,foot,word);
        check(root,"outside-native",696,332,1,120,84,foot,word);
        check(root,"outdoor-before-native",680,332,1,121,84,foot,word);
        check(root,"outdoor-after-native",696,332,1,119,84,foot,word);
        check(root,"now-native",680,332,1,121,84,foot,word);
        check(root,"cloud-shadow-native",360,396,142,120,84,foot,word);
        check(root,"color-field-native",952,844,2,120,84,foot,word);
        Path frozen=root.resolve("final-qa/freeze-native");
        byte[] frozenOam=Files.readAllBytes(frozen.resolve("oam.bin"));
        int[] walkingFoot=(int[])foot.invoke(null,(Object)frozenOam);
        if(walkingFoot==null||walkingFoot[0]!=120||walkingFoot[1]!=84)
            throw new AssertionError("Walking pose was rejected");
        Method fallback=Bof2GbaState.class.getDeclaredMethod("fallbackFoot",int.class,int.class,
                float.class,float.class,byte[].class,int.class,int.class,int.class,int.class);
        fallback.setAccessible(true);
        byte[] frozenIo=Files.readAllBytes(frozen.resolve("io.bin"));
        int[] recovered=(int[])fallback.invoke(null,2,2,952f,924f,frozenIo,
                480,736,120,84);
        if(recovered==null||recovered[0]!=120||recovered[1]!=84)
            throw new AssertionError("Same-area scroll fallback failed");
        int[] clamped=(int[])fallback.invoke(null,2,2,968f,924f,frozenIo,
                480,736,120,84);
        if(clamped==null||clamped[0]!=136||clamped[1]!=84)
            throw new AssertionError("Clamped-camera fallback failed");
        if(fallback.invoke(null,3,2,952f,924f,frozenIo,480,736,120,84)!=null)
            throw new AssertionError("Fallback crossed areas");
        byte[] menu=Files.readAllBytes(root.resolve("config-native/0-oam.bin"));
        if(foot.invoke(null,(Object)menu)!=null)throw new AssertionError("Menu mistaken for field player");
        byte[] menuIo=Files.readAllBytes(root.resolve("config-native/0-io.bin"));
        if(fallback.invoke(null,2,2,952f,924f,menuIo,480,736,120,84)!=null)
            throw new AssertionError("Fallback ran on menu display");
        System.out.println("BOF2 field player captures passed");
    }
    private static void check(Path root,String name,int x,int y,int area,int footX,int footY,
                              Method foot,Method word) throws Exception {
        Path folder=root.resolve(name);
        byte[] iram=Files.readAllBytes(folder.resolve("0-iram.bin"));
        byte[] oam=Files.readAllBytes(folder.resolve("0-oam.bin"));
        long fixedX=(long)word.invoke(null,iram,0x4d54),fixedY=(long)word.invoke(null,iram,0x4d58);
        int actualArea=(iram[0x1414]&255)|((iram[0x1415]&255)<<8);
        int[] actualFoot=(int[])foot.invoke(null,(Object)oam);
        if(fixedX/256!=x||fixedY/256!=y||actualArea!=area||actualFoot==null
                ||actualFoot[0]!=footX||actualFoot[1]!=footY)
            throw new AssertionError(name+" does not match recorded player movement");
    }
}
