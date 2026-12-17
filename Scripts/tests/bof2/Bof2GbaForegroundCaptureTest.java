import com.chimeragaming.pixelnavigator.games.breathoffireiigba.Bof2GbaNativeFrame;
import java.nio.file.Files;
import java.nio.file.Path;

/** Checks the native weather layer against the captured cloud field. */
public final class Bof2GbaForegroundCaptureTest {
    public static void main(String[] args)throws Exception {
        if(args.length!=2)throw new IllegalArgumentException("Expected capture parent and world folder");
        Path capture=Path.of(args[0]).resolve("cloud-shadow-native");
        Bof2GbaNativeFrame frame=Bof2GbaNativeFrame.decode(
                Files.readAllBytes(capture.resolve("0-io.bin")),
                Files.readAllBytes(capture.resolve("0-pal.bin")),
                Files.readAllBytes(capture.resolve("0-vram.bin")),
                Files.readAllBytes(capture.resolve("0-oam.bin")));
        Bof2GbaNativeFrame atlas=Bof2GbaNativeFrame.decodeActors(
                Files.readAllBytes(capture.resolve("0-io.bin")),
                Files.readAllBytes(capture.resolve("0-pal.bin")),
                Files.readAllBytes(capture.resolve("0-vram.bin")),
                Files.readAllBytes(capture.resolve("0-oam.bin")));
        if(frame==null)throw new AssertionError("Cloud field rejected");
        if(atlas==null)throw new AssertionError("Cloud field atlas rejected");
        int cloudPixels=0,visibleObjects=0,occludedObjects=0;
        for(int i=0;i<frame.foreground.length;i++){
            if(frame.foreground[i]!=0){
                cloudPixels++;
                if(frame.bgLayers[i]<0||frame.bgLayers[i]>1
                        ||frame.foreground[i]!=frame.background[i])
                    throw new AssertionError("Opaque cloud comes from wrong layer");
                if(frame.objects[i]!=0)occludedObjects++;
            }
            if(frame.objects[i]!=0){
                visibleObjects++;
            }
            if(atlas.foreground[i]!=0
                    ||(frame.objSlots[i]>=8&&atlas.objects[i]!=frame.objects[i]))
                throw new AssertionError("Atlas weather obscured or changed a live actor");
        }
        if(cloudPixels<3000||visibleObjects<100||occludedObjects<1)
            throw new AssertionError("Captured clouds or actors disappeared");
        Path world=Path.of(args[1]);
        Bof2GbaNativeFrame weather=Bof2GbaNativeFrame.decode(
                Files.readAllBytes(world.resolve("io.bin")),
                Files.readAllBytes(world.resolve("pal.bin")),
                Files.readAllBytes(world.resolve("vram.bin")),
                Files.readAllBytes(world.resolve("oam.bin")));
        Bof2GbaNativeFrame worldAtlas=Bof2GbaNativeFrame.decodeActors(
                Files.readAllBytes(world.resolve("io.bin")),
                Files.readAllBytes(world.resolve("pal.bin")),
                Files.readAllBytes(world.resolve("vram.bin")),
                Files.readAllBytes(world.resolve("oam.bin")));
        if(weather==null)throw new AssertionError("World field rejected");
        if(worldAtlas==null)throw new AssertionError("World atlas rejected");
        int translucent=0;
        int worldActors=0;
        for(int i=0;i<weather.foreground.length;i++){
            int color=weather.foreground[i];
            if(worldAtlas.foreground[i]!=0||worldAtlas.objects[i]!=weather.objects[i])
                throw new AssertionError("World weather obscured or changed a live actor");
            if(worldAtlas.objects[i]!=0)worldActors++;
            if(color==0)continue;
            if((color>>>24)!=128)throw new AssertionError("World cloud is not half transparent");
            translucent++;
        }
        if(translucent<100||worldActors<100)
            throw new AssertionError("World weather or actors missing");
        System.out.println("BOF2 native foreground: "+cloudPixels
                +" cloud pixels, "+visibleObjects+" actor pixels, "
                +translucent+" translucent world pixels");
    }
}
