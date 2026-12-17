import java.lang.reflect.*;
import java.nio.file.*;

/** Read-only Game Boy memory and network status capture. */
public class CrystalMemoryCapture {
    public static void main(String[] args) throws Exception {
        String destination = args[0];
        Files.createDirectories(Paths.get(destination));
        Object client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read = client.getClass().getMethod("read", long.class, int.class);
        try {
            long[] bases = {0x100, 0x8000, 0xa000, 0xc000, 0xd000, 0xfe00,0x10000,0x11000,0x12000,0x13000,0x14000,0x15000};
            int[] sizes = {0x50, 0x2000, 0x1000, 0x1000, 0x1000, 0xa0,0x1000,0x1000,0x1000,0x1000,0x1000,0x1000};
            for (int i = 0; i < bases.length; i++) {
                try {
                byte[] bytes=new byte[sizes[i]];
                for(int offset=0;offset<sizes[i];offset+=2048){int count=Math.min(2048,sizes[i]-offset);byte[] part=(byte[])read.invoke(client,bases[i]+offset,count);if(part==null||part.length!=count)throw new IllegalStateException("Missing "+Long.toHexString(bases[i]+offset));System.arraycopy(part,0,bytes,offset,count);}
                Files.write(Paths.get(destination, Long.toHexString(bases[i]) + ".bin"), bytes);
                System.out.println(Long.toHexString(bases[i]) + ": " + bytes.length + " bytes");
                } catch(Exception unavailable){System.out.println("Unavailable "+Long.toHexString(bases[i])+": "+unavailable.getMessage());}
            }
        } finally { client.getClass().getMethod("close").invoke(client); }
        Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
        Object achievement=client.getClass().getConstructor(int.class,space).newInstance(55355,space.getField("ACHIEVEMENT_RAM").get(null));
        try{for(long address:new long[]{0,0x4000,0x5000,0x6000,0x10000,0x13000}){try{byte[] value=(byte[])read.invoke(achievement,address,0x1000);if(value!=null&&value.length==0x1000){Files.write(Paths.get(destination,"ach-"+Long.toHexString(address)+".bin"),value);System.out.println("Achievement memory "+Long.toHexString(address));}}catch(Exception ignored){}}}finally{achievement.getClass().getMethod("close").invoke(achievement);}
        System.exit(0);
    }
}
