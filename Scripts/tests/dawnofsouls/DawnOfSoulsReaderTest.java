package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Pair;

/** Replays both real engines through the same runtime reader. */
public final class DawnOfSoulsReaderTest {
    static int checks;
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    public static final class Client {
        byte[] rom,ram,palette,nextRam;int calls,largest,changeOnCall=-1;
        Client(byte[] rom,byte[] ram,byte[] palette){this.rom=rom;this.ram=ram;this.palette=palette;}
        public Map<Long,byte[]> readBatch(List<Pair<Long,Integer>> requests,long timeout){
            calls++;Map<Long,byte[]> result=new LinkedHashMap<>();
            for(Pair<Long,Integer> request:requests){
                long address=request.getFirst();int size=request.getSecond();largest=Math.max(largest,size);byte[] source;int at;
                if(address>=0x08000000L){source=rom;at=(int)(address-0x08000000L);}
                else if(address>=0x05000200L&&address<0x05000400L){source=palette;at=(int)(address-0x05000200L);}
                else{source=ram;at=(int)(address-0x02000000L);}
                if(at>=0&&at+size<=source.length)result.put(address,Arrays.copyOfRange(source,at,at+size));
            }
            if(calls==changeOnCall)ram=nextRam;
            return result;
        }
    }
    public static void main(String[] args)throws Exception{
        Path root=Path.of(args[0]);
        byte[] rom=Files.readAllBytes(root.resolve("build/romhacking/ff1-2-dos-mob22/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] first=Files.readAllBytes(root.resolve("build/ff1-base-atlas/ff1-cornelia-ewram64.bin"));
        byte[] second=Files.readAllBytes(root.resolve("build/ff2-probe/field/03-none-ewram.bin"));
        byte[] palette=Arrays.copyOfRange(Files.readAllBytes(root.resolve("build/ff2-probe/field/03-none-palette.bin")),512,1024);
        Client client=new Client(rom,first.clone(),new byte[512]);DawnOfSoulsReader reader=new DawnOfSoulsReader(client);
        DawnOfSoulsState.Snapshot state=reader.readNative();
        check(state!=null&&state.gamePart==1&&state.mapId==58,"Initial FF1 route rejected");
        int before=client.calls;check(reader.readNative()!=null&&client.calls-before==2,"FF1 steady state polled an extra engine");
        client.ram=second.clone();client.palette=palette;state=null;
        for(int i=0;i<8&&state==null;i++)state=reader.readNative();
        check(state!=null&&state.gamePart==2&&state.mapId==12,"FF2 part switch rejected");
        check(state.player!=null&&state.player.spriteId==0&&state.objectPalette.length==512,"FF1 actor or palette leaked into FF2");
        check(!state.chestCollected(0),"FF2 fresh available flag interpreted as collected");
        before=client.calls;check(reader.readNative()!=null&&client.calls-before==2,"FF2 steady state polled an extra engine");
        client.ram[0x29a4+0x20]=13;
        check(reader.readNative()==null&&"Entering area".equals(reader.status),"Partially switched FF2 map published old scene");
        client.ram=first.clone();client.palette=new byte[512];state=reader.readNative();
        check(state!=null&&state.gamePart==1&&state.mapId==58,"Return to FF1 kept FF2 state");
        check(state.player!=null&&state.player.spriteId==149&&state.objectPalette.length==0,"FF2 visual state leaked into FF1");
        check(client.largest<=1024,"Reader exceeded the native UDP response cap");
        String[] menus={"settled2","settled1","settled0"};
        for(int choice=0;choice<3;choice++){
            client.ram=Files.readAllBytes(root.resolve("build/dawn-title-select/offline/"+menus[choice]+"-ewram.bin"));
            check(reader.readNative()==null&&reader.title!=null&&reader.title.id==choice,"Native selected title did not follow choice "+choice);
            check(reader.isTitleSelectionActive(),"Actual title selection did not retain menu artwork");
            before=client.calls;
            check(reader.readNative()==null&&reader.title.id==choice&&client.calls-before==2,"Title steady poll read a field engine");
        }
        byte[] titleRam=Files.readAllBytes(root.resolve("build/dawn-title-select/offline/settled2-ewram.bin"));
        client.ram=titleRam.clone();client.nextRam=titleRam.clone();client.nextRam[0x2380]=42;client.nextRam[0x2384]=27;client.changeOnCall=client.calls+1;
        check(reader.readNative()==null&&reader.title!=null&&reader.title.id==0,"Title animation counters delayed selection");
        client.nextRam=Files.readAllBytes(root.resolve("build/dawn-title-select/offline/settled0-ewram.bin"));client.changeOnCall=client.calls+1;
        check(reader.readNative()==null&&reader.title==null,"Mid-read choice change published stale title");
        check(reader.readNative()==null&&reader.title!=null&&reader.title.id==2,"Changed choice did not recover immediately");
        client.ram=second.clone();client.palette=palette;state=null;
        for(int i=0;i<8&&state==null;i++)state=reader.readNative();
        check(state!=null&&state.gamePart==2&&reader.title==null,"Leaving title selection retained the title screen");
        check(!reader.isTitleSelectionActive(),"Field route retained native title mode");
        check(client.largest<=1024,"Title reader exceeded UDP response cap");
        String[] starts={"offline/ff1", "offline/boot400", "entry-0/settled", "entry-1/settled", "entry-2/settled", "attract/08edc678", "attract/08edc7b8", "attract/08edde68", "start-0/menu-a", "start-1/menu-a"};
        int[] startChoices={0,0,0,1,2,0,0,1,0,1};
        for(int i=0;i<starts.length;i++){
            Client boot=new Client(rom,Files.readAllBytes(root.resolve("build/dawn-title-select/"+starts[i]+"-ewram.bin")),new byte[512]);
            DawnOfSoulsReader launch=new DawnOfSoulsReader(boot);
            check(launch.readNative()==null&&launch.title!=null&&launch.title.id==startChoices[i],"Opening screen delayed title art: "+starts[i]);
        }
        Client blank=new Client(rom,new byte[0x40000],new byte[512]);DawnOfSoulsReader starting=new DawnOfSoulsReader(blank);
        check(starting.readNative()==null&&starting.title!=null&&starting.title.id==0,"ROM launch waited for native menu initialization");
        check(starting.isTitleSelectionActive(),"Blank native title initialization lost immediate menu art");
        Client intro=new Client(rom,new byte[0x40000],new byte[512]);intro.ram[0x1f24]=1;
        DawnOfSoulsReader loading=new DawnOfSoulsReader(intro);
        check(loading.readNative()==null&&loading.title!=null&&!loading.isTitleSelectionActive(),"Synthetic intro title was mistaken for an active menu");
        byte[] wrong=rom.clone();wrong[0xa0]='X';client=new Client(wrong,first.clone(),new byte[512]);reader=new DawnOfSoulsReader(client);
        check(reader.readNative()==null&&"Different game".equals(reader.status),"Incompatible game was routed as Final Fantasy");
        System.out.println("PASS: "+checks+" combined title/FF1/FF2 routing, resource isolation, native flag polarity and partial-transition checks");
    }
}
