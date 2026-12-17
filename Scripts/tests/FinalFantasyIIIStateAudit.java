package com.chimeragaming.pixelnavigator.games.finalfantasyiii;
import java.nio.file.*;
import java.util.*;
public final class FinalFantasyIIIStateAudit {
    static int checks;
    static void check(boolean pass,String message){checks++;if(!pass)throw new AssertionError(message);}
    static byte[] ram(){
        byte[] r=new byte[0x800];r[0xfa]=0x77;r[0x100]=0x40;r[0x101]=0x2a;r[0x102]=(byte)0xff;
        r[0x33]=4;r[0x2d]=1;r[0xff]=(byte)0x88;r[0x3c1]=0x30;return r;
    }
    static byte[] sram(){byte[] s=new byte[0x2000];for(int i=0;i<4;i++)s[0x10e+i*64]=30;Arrays.fill(s,0x40,0x80,(byte)0xff);return s;}
    public static void main(String[] args)throws Exception{
        byte[] r=ram(),s=sram();r[0x29]=3;r[0x2a]=4;r[0x20]=1;r[0x35]=6;r[0x34]=1;
        FinalFantasyIIIState.Snapshot moving=FinalFantasyIIIState.decode(r,s);
        check(moving!=null&&moving.field,"Held movement stays live");
        check(moving.x==174&&moving.y==184,"Subtile position changes before button release");
        check(moving.tileX==10&&moving.tileY==11,"Viewport coordinates are converted to native tile coordinates");
        check(!moving.treasureCollected(0),"Set treasure bit is unopened");
        s[0x40]=(byte)0xfe;check(FinalFantasyIIIState.decode(r,s).treasureCollected(0),"Cleared treasure bit is collected");
        s[0x1000]=7;s[0x1004]=20;s[0x1005]=21;s[0x1006]=15;s[0x1008]=(byte)0xff;s[0x100a]=7;
        FinalFantasyIIIState.Snapshot npc=FinalFantasyIIIState.decode(r,s);
        check(npc.actors.size()==1&&npc.actors.get(0).x==335,"Offscreen NPC uses the native current-tile and subtile coordinate");
        r[0x2d]=0;r[0x27]=(byte)250;r[0x35]=0;
        check(FinalFantasyIIIState.decode(r,s).x==24,"World position wraps at 256 tiles");
        r[0x2d]=1;r[0x78]=1;check("m1-0".equals(FinalFantasyIIIState.decode(r,s).mapKey()),"World-one local property bank remains distinct");
        r[0x78]=0;r[0x100]=0x4c;r[0x101]=0x57;r[0x102]=(byte)0xfb;r[0x103]=0x4c;r[0x104]=0x30;r[0x105]=(byte)0xfb;
        check(FinalFantasyIIIState.decode(r,s).battle&&!FinalFantasyIIIState.decode(r,s).field,"Battle does not replace the current map");
        r[0xfa]=0;r[0x100]=0;check(FinalFantasyIIIState.decode(r,s)==null,"Uninitialized or foreign RAM is not treated as gameplay");
        if(args.length>0){
            Path root=Paths.get(args[0]);try(java.util.stream.Stream<Path> paths=Files.walk(root)){
                paths.filter(p->p.getFileName().toString().endsWith(".ram.bin")).forEach(p->{
                    try{
                        String name=p.toString();Path save=Paths.get(name.substring(0,name.length()-8)+".sram.bin");
                        if(!Files.exists(save))return;
                        FinalFantasyIIIState.Snapshot state=FinalFantasyIIIState.decode(Files.readAllBytes(p),Files.readAllBytes(save));
                        System.out.println(p+" field="+(state!=null&&state.field)+" battle="+(state!=null&&state.battle)+(state!=null?" key="+state.mapKey()+" x="+state.x+" y="+state.y:""));
                    }catch(Exception failure){throw new RuntimeException(failure);}
                });
            }
        }
        System.out.println("Passed "+checks+" checks");
    }
}
