import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/** Read-only native GBA capture including display registers. */
public class NativeGbaCapture {
    public static void main(String[] args) throws Exception {
        Object client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read = client.getClass().getMethod("readBatch", List.class, long.class);
        Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
        long[] bases = {0x080000a0L, 0x02000000L, 0x03000000L, 0x05000000L, 0x06000000L, 0x07000000L, 0x04000000L};
        int[] sizes = {30, 0x40000, 0x8000, 0x400, 0x18000, 0x400, 0x60};
        String[] names = {"header", "ram", "iram", "pal", "vram", "oam", "io"};
        String destination=args.length>0?args[0]:"/data/local/tmp/classic-metroid";
        int count=args.length>1?Integer.parseInt(args[1]):20;
        Files.createDirectories(Paths.get(destination));
        try {
            for (int frame = 0; frame < count; frame++) {
                List<Object> requests = new ArrayList<>();
                for (int i = 0; i < bases.length; i++)
                    for (int at = 0; at < sizes[i]; at += 0x4000)
                        requests.add(pair.newInstance(bases[i] + at, Math.min(0x4000, sizes[i] - at)));
                Map<Long, byte[]> values = (Map<Long, byte[]>) read.invoke(client, requests, 1000L);
                for (int i = 0; i < bases.length; i++) {
                    byte[] bytes = new byte[sizes[i]];
                    for (int at = 0; at < sizes[i]; at += 0x4000) {
                        byte[] page = values.get(bases[i] + at);
                        if (page == null || page.length != Math.min(0x4000, sizes[i] - at))
                            throw new IllegalStateException("Missing " + names[i] + " page " + Integer.toHexString(at));
                        System.arraycopy(page, 0, bytes, at, page.length);
                    }
                    Files.write(Paths.get(destination+"/" + frame + "-" + names[i] + ".bin"), bytes);
                }
                System.out.println("Captured native frame " + frame);
                Thread.sleep(350);
            }
        } finally { client.getClass().getMethod("close").invoke(client); }
    }
}
