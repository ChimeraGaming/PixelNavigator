import com.chimeragaming.pixelnavigator.games.goldensun.*;
import java.nio.file.*;
import java.util.*;

/** Read-only fixture checks using the user's captured native states. */
public final class GoldenSunStateTests {
    public static final class Memory {
        final long[] bases={0x08000000L,0x02000000L,0x03000000L,0x05000000L,0x06000000L,0x04000000L,0x07000000L};
        final byte[][] data=new byte[7][];int calls;boolean endDuringRead;
        public Memory(String capture)throws Exception {
            data[0]=Files.readAllBytes(Paths.get("build/golden-sun/GoldenSun.gba"));String[] names={"ram","iram","pal","vram","io","oam"};
            for(int i=1;i<data.length;i++)data[i]=Files.readAllBytes(Paths.get("build/golden-sun/"+capture+"/0-"+names[i-1]+".bin"));
        }
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
            if(++calls==3 && endDuringRead)data[1][0x60]&=~8;
            Map<Long,byte[]> result=new HashMap<>();
            for(Object pair:requests) {
                long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
                for(int i=0;i<data.length;i++)if(address>=bases[i] && address+length<=bases[i]+data[i].length)result.put(address,Arrays.copyOfRange(data[i],(int)(address-bases[i]),(int)(address-bases[i])+length));
            }
            return result;
        }
    }
    private static void check(boolean condition,String label){if(!condition)throw new AssertionError(label);}
    private static GoldenSunItems.Marker coins(GoldenSunState.Snapshot snapshot){for(GoldenSunItems.Marker marker:snapshot.items)if(marker.coins && marker.id==5 && marker.flag==0xf48)return marker;return null;}
    public static void main(String[] args)throws Exception {
        Memory memory=new Memory("battle");GoldenSunBattleState reader=new GoldenSunBattleState(memory);GoldenSunBattleState.Snapshot battle=reader.read();
        check(battle!=null && battle.group==1 && battle.enemies.size()==1 && battle.party.size()==2,"Native encounter roster");
        check(battle.arena!=null && battle.backgroundPalette!=null,"Native battle arena capture");
        int[] backdrop=GoldenSunArena.pixels(battle.arena,battle.backgroundPalette);
        Set<Integer> colors=new HashSet<>();if(backdrop!=null)for(int pixel:backdrop)colors.add(pixel);
        check(backdrop!=null && backdrop.length==240*112 && colors.size()>16,"Original tiled battle arena pixels");
        GoldenSunBattleState.Unit vermin=battle.enemies.get(0);
        check(vermin.id==9 && vermin.name.equals("Vermin") && vermin.hp==20 && vermin.maxHP==20 && vermin.attack==23 && vermin.defense==7,"Native Vermin stats");
        check(Arrays.equals(vermin.resistance,new int[]{70,25,80,72}),"Native elemental resistance");
        check(battle.party.get(0).name.equals("Isaac") && battle.party.get(0).hp==30 && battle.party.get(1).name.equals("Garet") && battle.party.get(1).hp==32,"Native party stats");
        int units=GoldenSunState.integer(memory.data[2],0x1f28)-0x02000000;memory.data[1][units+0x38]=9;
        check(reader.read().enemies.get(0).hp==9,"Live HP update");
        System.arraycopy(memory.data[1],units,memory.data[1],units+332,332);memory.data[1][units+332+0x128]=10;
        check(reader.read().enemies.size()==2,"Multiple enemy slots");
        memory.data[1][0x60]&=~8;check(reader.read()==null,"Cleared battle flag rejects stale enemy pointers");
        memory=new Memory("battle");memory.endDuringRead=true;check(new GoldenSunBattleState(memory).read()==null,"Battle ending during a read");
        memory=new Memory("battle");memory.data[0][0xac]='X';check(new GoldenSunBattleState(memory).read()==null,"Wrong ROM rejected");
        memory=new Memory("battle");check(new GoldenSunState(memory).read()==null,"Field renderer rejects battle memory");
        memory=new Memory("after-battle");check(new GoldenSunBattleState(memory).read()==null,"Post-battle flag 169 does not keep BattleDex open");
        GoldenSunState.Snapshot field=new GoldenSunState(memory).read();check(field!=null && field.map==6,"Return to field state");
        memory=new Memory("hidden-coins");field=new GoldenSunState(memory).read();check(field!=null && field.map==8 && coins(field)==null,"Collected 5 coins hidden");
        memory.data[1][0x40+(0xf48>>3)]&=~(1<<(0xf48&7));field=new GoldenSunState(memory).read();GoldenSunItems.Marker marker=coins(field);
        check(marker!=null && marker.hidden && marker.x==424 && marker.y==136,"Native hidden 5-coin marker and location");
        memory=new Memory("west-still");field=new GoldenSunState(memory).read();check(field!=null && field.player.flip,"West-facing Isaac uses native affine horizontal flip");
        memory=new Memory("map4-offscreen");field=new GoldenSunState(memory).read();check(field!=null && field.map==4 && field.actors.size()==12,"Whole Vale river actor list");
        boolean distant=false,bridge=false;for(GoldenSunState.Actor actor:field.actors){if(Math.abs(actor.x-87)<2 && Math.abs(actor.y-317)<2 && !actor.nativeFrame)distant=true;if(Math.abs(actor.x-132)<2 && Math.abs(actor.y-780)<2 && !actor.nativeFrame)bridge=true;}
        check(distant && bridge,"Off-screen actors and bridge use original ROM frames");
        memory=new Memory("elixir-after");field=new GoldenSunState(memory).read();check(field!=null && field.map==6,"Vale Kraden jar capture");
        boolean collected=true;for(GoldenSunItems.Marker item:field.items)if(item.id==0xbc && item.flag==0x0f41)collected=false;check(collected,"Collected Elixir marker disappears");
        memory.data[1][0x40+(0x0f41>>3)]&=~(1<<(0x0f41&7));field=new GoldenSunState(memory).read();
        boolean jar=false;for(GoldenSunItems.Marker item:field.items)if(item.id==0xbc && item.flag==0x0f41 && item.x==136 && item.y==136)jar=true;
        check(jar,"Uncollected Elixir marker aligns with Kraden's jar");
        memory=new Memory("chest-live/gs-chest-live");field=new GoldenSunState(memory).read();
        check(field!=null && field.map==16,"Small Jewel chest capture");
        boolean jewel=false;for(GoldenSunItems.Marker item:field.items)if(item.id==0xe1 && item.flag==0xf01 && item.x==280 && item.y==56)jewel=true;
        check(jewel,"Small Jewel chest marker follows its tile event");
        memory=new Memory("chest-after/gs-chest-after");field=new GoldenSunState(memory).read();check(field!=null,"Small Jewel collected capture");
        boolean opened=false;for(GoldenSunItems.Marker item:field.items)if(item.flag==0xf01){check(item.claimed,"Collected Small Jewel no longer pulses");opened=true;}
        check(opened,"Collected chest location remains available for its native sprite");
        memory=new Memory("statues/gs-statues");field=new GoldenSunState(memory).read();check(field!=null && field.terrain.x%8!=0 && field.actors.size()==12,"Statue room has a nonaligned map origin");
        memory=new Memory("closed-chest/gs-closed-chest");field=new GoldenSunState(memory).read();check(field!=null && field.map==14,"Closed chest room capture");
        boolean secondJewel=false;for(GoldenSunItems.Marker item:field.items)if(item.id==0xe1 && item.flag==0xf02 && item.x==248 && item.y==168 && item.chest)secondJewel=true;
        check(secondJewel,"Second Small Jewel chest marker");
        memory=new Memory("triple-battle");battle=new GoldenSunBattleState(memory).read();check(battle!=null && battle.enemies.size()==3,"Captured triple battle");
        backdrop=GoldenSunArena.pixels(battle.arena,battle.backgroundPalette);colors.clear();for(int pixel:backdrop)colors.add(pixel);
        check(colors.size()>100,"Live 8-bit arena colors");
        System.out.println("PASS: native battle and field states, pickups, offscreen actors, and nonaligned statue room");
    }
}
