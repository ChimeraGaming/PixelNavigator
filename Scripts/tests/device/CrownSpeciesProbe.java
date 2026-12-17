import java.lang.reflect.Method;

/** Read-only comparison of Crown's loaded species rows. */
public final class CrownSpeciesProbe {
    public static void main(String[] args) throws Exception {
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient")
                .getConstructor().newInstance();
        Method read=client.getClass().getMethod("read",long.class,int.class);
        try {
            for(int species:new int[]{4,97,99}){
                byte[] row=(byte[])read.invoke(client,0x09bd18dcL+species*112L,112);
                if(row==null||row.length!=112)throw new IllegalStateException("Species row unavailable");
                System.out.print(species+" ");
                for(int offset=0;offset<row.length;offset++)System.out.printf("%02x",row[offset]&255);
                System.out.println();
            }
        } finally {client.getClass().getMethod("close").invoke(client);}
    }
}
