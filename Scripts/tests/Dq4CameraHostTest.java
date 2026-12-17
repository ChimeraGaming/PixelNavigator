package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import java.nio.file.*;

/** Camera reads use real matrices while native actor positions remain unchanged. */
public final class Dq4CameraHostTest {
    static int checks;
    static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
    public static void main(String[] args)throws Exception{
        Path root=Paths.get(args[0]);
        for(String direction:new String[]{"eight-camera","eight-camera-left"}){
            DragonQuestIVState reader=null;
            for(int index=0;index<9;index++){
                byte[] ram=Files.readAllBytes(root.resolve(direction).resolve(String.format("camera-%02d-ram.bin",index)));
                Dq4StateHostTest.Client client=new Dq4StateHostTest.Client(ram);reader=new DragonQuestIVState(client);
                DragonQuestIVState.Snapshot state=reader.readNative();check(state!=null&&state.camera!=null,"Native camera is resident");
                int heading=Math.floorMod(direction.equals("eight-camera")?index*512:-index*512,4096);check(state.camera.heading==heading,"Eight native L2/R2 headings");
                check(state.player.x==150&&state.player.y==0&&state.player.z==-1000,"Camera controls do not move the player");
                int camera=(int)(DragonQuestIVState.word(ram,(int)DragonQuestIVState.CAMERA)&0x1fffff);
                for(int n=0;n<9;n++)check(state.camera.rotation[n]==(short)DragonQuestIVState.half(ram,camera+0xac+n*2)/4096f,"Exact native view coefficient");
                check(reader.readNative()!=null&&client.calls<=5,"Camera remains in the normal two-batch steady poll");
            }
        }
        byte[] ram=Files.readAllBytes(root.resolve("eight-camera/camera-00-ram.bin"));Dq4StateHostTest.Client client=new Dq4StateHostTest.Client(ram);client.dropped=DragonQuestIVState.CAMERA;DragonQuestIVState reader=new DragonQuestIVState(client);
        check(reader.readNative()==null&&reader.status.equals("Connection interrupted"),"Incomplete camera sample cannot publish a mismatched view");
        System.out.println("PASS "+checks+" native L2/R2 camera checks");
    }
}
