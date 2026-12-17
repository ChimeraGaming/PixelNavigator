import com.chimeragaming.pixelnavigator.games.zeldaalttp.AlttpBackground;
import java.nio.file.*;
import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
public class AlttpBackgroundAudit {
    public static void main(String[] args) throws Exception {
        Path root=Paths.get(args[0]);
        for(String line:Files.readAllLines(root.resolve("fixtures.csv"))){
            String[] row=line.split(",");Path p=root.resolve(row[0]);boolean indoors=Boolean.parseBoolean(row[1]);
            byte[] vram=Files.readAllBytes(p.resolve("vram.bin")),palette=Files.readAllBytes(p.resolve("palette.bin")),io=Files.readAllBytes(p.resolve("io.bin"));
            int size=indoors?512:1024;
            int[] pixels=indoors?AlttpBackground.dungeon(vram,palette,io):AlttpBackground.world(vram,palette,io,Files.readAllBytes(p.resolve("maps.bin")),size);
            BufferedImage image=new BufferedImage(size,size,BufferedImage.TYPE_INT_RGB);image.setRGB(0,0,size,size,pixels,0,size);
            ImageIO.write(image,"png",p.resolve("java-full-map.png").toFile());
            System.out.println("Rendered "+row[0]);
        }
    }
}
