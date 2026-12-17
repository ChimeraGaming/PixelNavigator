import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/** Read-only native GBA capture including display registers. */
public class Bof4Capture {
    public static void main(String[] args) throws Exception {
        Object client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class, Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace")).newInstance(55355, Enum.valueOf((Class)Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"),"ACHIEVEMENT_RAM"));
        Method read = client.getClass().getMethod("readBatch", List.class, long.class);
        Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
        long[] bases = {0L};
        int[] sizes = {0x200000};
        String[] names = {"ram"};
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
