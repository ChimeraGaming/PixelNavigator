import com.chimeragaming.pixelnavigator.games.breathoffireiigba.Bof2GbaState;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;

/** Verifies the ROM pose-table player anchor in every archived field capture. */
public final class Bof2PlayerPoseCaptureTest {
    public static void main(String[] args)throws Exception{
        if(args.length!=3)throw new IllegalArgumentException("Expected capture root, world capture, poses.bin");
        Path root=Path.of(args[0]),world=Path.of(args[1]);
        byte[] poses=Files.readAllBytes(Path.of(args[2]));
        Method match=Bof2GbaState.class.getDeclaredMethod("findPlayerPoseFoot",
                byte[].class,byte[].class,byte[].class,int.class);
        match.setAccessible(true);
        check(root.resolve("prologue-native/0-iram.bin"),root.resolve("prologue-native/0-oam.bin"),poses,120,84,match);
        check(root.resolve("field-right-native/0-iram.bin"),root.resolve("field-right-native/0-oam.bin"),poses,119,84,match);
        check(root.resolve("field-down-native/0-iram.bin"),root.resolve("field-down-native/0-oam.bin"),poses,120,84,match);
        check(root.resolve("field-left-native/0-iram.bin"),root.resolve("field-left-native/0-oam.bin"),poses,121,84,match);
        check(root.resolve("outside-native/0-iram.bin"),root.resolve("outside-native/0-oam.bin"),poses,120,84,match);
        check(root.resolve("outdoor-before-native/0-iram.bin"),root.resolve("outdoor-before-native/0-oam.bin"),poses,121,84,match);
        check(root.resolve("outdoor-after-native/0-iram.bin"),root.resolve("outdoor-after-native/0-oam.bin"),poses,119,84,match);
        check(root.resolve("now-native/0-iram.bin"),root.resolve("now-native/0-oam.bin"),poses,121,84,match);
        check(root.resolve("color-field-native/0-iram.bin"),root.resolve("color-field-native/0-oam.bin"),poses,120,84,match);
        check(root.resolve("cloud-shadow-native/0-iram.bin"),root.resolve("cloud-shadow-native/0-oam.bin"),poses,120,84,match);
        check(world.resolve("iram.bin"),world.resolve("oam.bin"),poses,120,84,match);
        byte[] configRam=Files.readAllBytes(root.resolve("config-native/0-iram.bin"));
        byte[] configOam=Files.readAllBytes(root.resolve("config-native/0-oam.bin"));
        int[] menu=(int[])match.invoke(null,configOam,
                Arrays.copyOfRange(configRam,0x4d50,0x4dbc),poses,configRam[0x2820]&255);
        if(menu!=null)throw new AssertionError("Config menu matched a field player");
        System.out.println("BOF2 ROM pose anchors passed");
    }
    private static void check(Path ramPath,Path oamPath,byte[] poses,int x,int y,Method match)throws Exception{
        byte[] ram=Files.readAllBytes(ramPath),oam=Files.readAllBytes(oamPath);
        int[] foot=(int[])match.invoke(null,oam,Arrays.copyOfRange(ram,0x4d50,0x4dbc),
                poses,ram[0x2820]&255);
        if(foot==null||foot[0]!=x||foot[1]!=y)
            throw new AssertionError(ramPath+" player foot mismatch: "+Arrays.toString(foot));
    }
}
