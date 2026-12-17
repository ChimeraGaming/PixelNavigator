import com.chimeragaming.pixelnavigator.games.breathoffiregba.*;
import java.util.*;
import java.util.zip.*;
import java.io.*;

/** Read-only performance and native-resource checks against the installed APK. */
public final class Bof1GbaProbe {
    static byte[] entry(ZipFile zip,String name)throws Exception {
        try(InputStream input=zip.getInputStream(zip.getEntry(name));ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    public static void main(String[] args)throws Exception {
        Bof1GbaMap[] banks=new Bof1GbaMap[9];int[] counts=new int[9];byte[] templates;
        try(ZipFile zip=new ZipFile(args[0])){
            for(int i=0;i<9;i++){banks[i]=new Bof1GbaMap(entry(zip,String.format(Locale.ROOT,"maps/bank_%02d.bin",i)));counts[i]=banks[i].layout.length;}
            templates=entry(zip,"sprites/templates.bin");
        }
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        try{
            Bof1GbaState reader=new Bof1GbaState(client);double[] times=new double[20];Bof1GbaState.Snapshot state=null;
            for(int i=0;i<times.length;i++){
                long before=System.nanoTime();state=reader.readScene(counts);times[i]=(System.nanoTime()-before)/1e6;
                if(state==null)throw new AssertionError("No active field or battle in sample "+i);
                Thread.sleep(12);
            }
            Arrays.sort(times);System.out.println("Read median="+times[10]+" ms max="+times[19]+" ms map="+state.map+" bank="+state.bank+" x="+state.x+" y="+state.y);
            Bof1GbaMap map=banks[state.bank];Bof1GbaMap.Bounds bounds=map.bounds(state);
            for(int i=0;i<3;i++){
                long before=System.nanoTime();Bof1GbaMap.Raster raster=state.battle?Bof1GbaBattle.arena(state):map.render(state,bounds);
                System.out.println("Render "+raster.width+"x"+raster.height+" "+((System.nanoTime()-before)/1e6)+" ms");
                if(!Arrays.stream(raster.back).anyMatch(color->color!=raster.back[0]))throw new AssertionError("Empty native map");
            }
            int visible=0;for(Bof1GbaState.Actor actor:state.actors)if(state.battle||bounds.contains(actor.x,actor.y)){
                Bof1GbaMap.Sprite sprite=Bof1GbaMap.sprite(state,actor,templates);
                if(sprite==null||!Arrays.stream(sprite.pixels).anyMatch(color->color!=0))throw new AssertionError("Missing native actor");visible++;
            }
            System.out.println("Native actors="+visible+" battle="+state.battle+" enemies="+state.enemies.size());for(Bof1GbaState.Enemy enemy:state.enemies)System.out.println(enemy.name+" HP="+enemy.hp+"/"+enemy.maxHp);
        }finally{client.getClass().getMethod("close").invoke(client);}
    }
}
