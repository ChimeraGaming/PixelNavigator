package com.chimeragaming.pixelnavigator.games.dragonwarrior;
import java.nio.file.*;
import java.util.*;
public final class DragonWarriorStateTest{
    static Path root;static int checks;
    static void check(boolean yes,String message){checks++;if(!yes)throw new AssertionError(message);}
    static byte[] bytes(String stem,String suffix)throws Exception{return Files.readAllBytes(root.resolve(stem+suffix));}
    static DragonWarriorState.Snapshot fixture(String stem)throws Exception{
        byte[] w=bytes(stem,"-wram.bin"),h=bytes(stem,"-high.bin"),v=bytes(stem,"-vram.bin");
        return DragonWarriorState.decode(Arrays.copyOfRange(w,0x700,0x1100),Arrays.copyOfRange(h,0x80,0xc0),Arrays.copyOfRange(w,0x1230,0x1280),bytes(stem,"-oam.bin"),Arrays.copyOf(v,2048),Arrays.copyOfRange(v,0x10a0,0x10b0),Arrays.copyOfRange(v,0x17f0,0x1800));
    }
    public static void main(String[] args)throws Exception{
        root=Paths.get(args[0]).resolve("build/dragon-warrior-i-ii");
        DragonWarriorState.Snapshot a=fixture("dw1-walk-07-none"),b=fixture("dw1-chest-03-none"),c=fixture("dw2-ready-01-none");
        check(a!=null&&a.field&&a.part==1,"First game is a native field");
        check(a.group==1&&a.variant==1&&a.mapKey().equals("local-01-01"),"First game native room");
        check(a.x==200&&a.y==136,"Draw coordinates match native OAM, not blocked target");
        byte[] raw=bytes("dw1-walk-07-none","-wram.bin");
        check(DragonWarriorState.word(raw,0xc3a)==152&&a.y!=152,"Blocked chest target does not move player");
        int closed=0,opened=0;for(DragonWarriorState.Terrain t:a.terrain)if(t.closed())closed++;
        check(closed==3,"All three unopened chest objects found");
        for(DragonWarriorState.Terrain t:b.terrain){if(t.closed())closed--;if(t.chest()&&!t.closed())opened++;}
        check(closed==1&&opened==1,"Opened chest changes graphic and stops pulsing");
        boolean player=false,king=false;for(DragonWarriorState.Actor actor:a.actors){
            check(actor.x>=0&&actor.x<768&&actor.y>=0&&actor.y<768,"Actor draw position lies inside map");
            if(actor.player){player=true;check(actor.character==3&&actor.direction==0&&actor.x==200&&actor.y==136,"Native player graphics and position");}
            if(actor.character==10){king=true;check(actor.x==152&&actor.y==104,"Native king position");}
        }
        check(player&&king,"Player and NPC roster found");
        check(c!=null&&c.field&&c.part==2&&c.group==8&&c.variant==1,"Second game starts in its own native area");
        check(c.x==392&&c.y==328,"Second game draw coordinates");
        DragonWarriorState.Snapshot first=fixture("selector-00-none"),second=fixture("dw2-start-00-down");
        check(first.selection==0&&!first.field&&second.selection==1&&!second.field,"Title selection follows both cursor positions");
        DragonWarriorState.Snapshot exited=fixture("dw1-around-07-none"),stairs=fixture("dw1-downstairs-01-none");
        check(exited.group==0&&exited.x==712&&exited.y==712&&exited.brightness==2,"Natural first-game world exit and native brightness");
        check(stairs.group==1&&stairs.variant==0,"Natural staircase changes the native room");
        DragonWarriorState.Snapshot chest2=fixture("dw2-chest-open");
        boolean secondCollected=false;for(DragonWarriorState.Terrain t:chest2.terrain)if(t.index==19)secondCollected=t.chest()&&!t.closed();
        check(chest2.part==2&&secondCollected,"Second-game chest independently changes to collected native graphic");
        DragonWarriorState.Snapshot battle=fixture("dw1-battle-23-up");
        check(battle.battle&&!battle.field&&battle.actors.isEmpty()&&battle.terrain.isEmpty(),"Native battle never publishes field actors or chest markers");
        byte[] ram=a.ram.clone();ram[0x1ea]=2;
        check(DragonWarriorState.decode(ram,new byte[64],new byte[80],new byte[160],new byte[2048],new byte[16],new byte[16])==null,"Invalid cartridge part rejected");
        ram=a.ram.clone();ram[0x223]=0;ram[0x1ea]=1;
        DragonWarriorState.Snapshot world=DragonWarriorState.decode(ram,new byte[64],new byte[80],new byte[160],new byte[2048],new byte[16],new byte[16]);
        check(world.mapKey().equals("world-2-0"),"Second world uses unmodified story state");
        byte[] flags=new byte[80];flags[6]=(byte)128;
        world=DragonWarriorState.decode(ram,new byte[64],flags,new byte[160],new byte[2048],new byte[16],new byte[16]);
        check(world.mapKey().equals("world-2-1"),"Second world switches its actual story tiles");
        ram[0x1ea]=0;flags[0x46]=1;
        world=DragonWarriorState.decode(ram,new byte[64],flags,new byte[160],new byte[2048],new byte[16],new byte[16]);
        check(world.mapKey().equals("world-1-1"),"First world changes its native graphics flag");
        check(DragonWarriorState.chunk(0xcf00,512)==256&&DragonWarriorState.chunk(0xd000,256)==256,"Gambatte memory reads stop at native descriptor boundary");
        System.out.println("PASS "+checks+" native two-game state checks");
    }
}
