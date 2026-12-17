package com.chimeragaming.pixelnavigator.games.dawnofsouls;

/** Read-only live title timing and selected-choice check. */
public final class DawnOfSoulsTitleLiveProbe {
    public static void main(String[] args)throws Exception{
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        try{
            DawnOfSoulsReader reader=new DawnOfSoulsReader(client);int valid=0;long[] times=new long[100];String name="";
            for(int i=0;i<times.length;i++){
                long start=System.nanoTime();reader.readNative();times[i]=System.nanoTime()-start;
                if(reader.title!=null){valid++;name=reader.title.name;if(args.length>0&&reader.title.id!=Integer.parseInt(args[0]))throw new AssertionError("Selected "+name);}
            }
            java.util.Arrays.sort(times);if(valid<98)throw new AssertionError("Only "+valid+" title reads: "+reader.status);
            System.out.printf(java.util.Locale.ROOT,"PASS: live %s, %d/100 title reads, median %.3fms p95 %.3fms max %.3fms%n",name,valid,times[50]/1e6,times[94]/1e6,times[99]/1e6);
        }finally{client.getClass().getMethod("close").invoke(client);}
    }
}
