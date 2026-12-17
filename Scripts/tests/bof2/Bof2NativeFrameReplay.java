import com.chimeragaming.pixelnavigator.games.breathoffireiigba.Bof2GbaNativeFrame;
import java.awt.image.BufferedImage;
import java.nio.file.Files;
import java.nio.file.Path;
import javax.imageio.ImageIO;

/** Renders a recorded native GBA frame without a running emulator. */
public final class Bof2NativeFrameReplay {
    public static void main(String[] args)throws Exception{
        Path capture=Path.of(args[0]),output=Path.of(args[1]);
        Bof2GbaNativeFrame frame=Bof2GbaNativeFrame.decode(
                Files.readAllBytes(capture.resolve("0-io.bin")),
                Files.readAllBytes(capture.resolve("0-pal.bin")),
                Files.readAllBytes(capture.resolve("0-vram.bin")),
                Files.readAllBytes(capture.resolve("0-oam.bin")));
        if(frame==null)throw new IllegalStateException("Captured screen is not tiled Mode 0");
        BufferedImage image=new BufferedImage(Bof2GbaNativeFrame.WIDTH,Bof2GbaNativeFrame.HEIGHT,BufferedImage.TYPE_INT_ARGB);
        image.setRGB(0,0,Bof2GbaNativeFrame.WIDTH,Bof2GbaNativeFrame.HEIGHT,frame.composite,0,Bof2GbaNativeFrame.WIDTH);
        ImageIO.write(image,"png",output.toFile());
        int nativeObjects=0;for(int slot:frame.objSlots)if(slot>=0)nativeObjects++;
        System.out.println("Rendered "+output+" object pixels="+nativeObjects);
    }
}
