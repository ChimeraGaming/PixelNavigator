import com.chimeragaming.pixelnavigator.games.dragonquestv.DragonQuestVState;
import java.io.*;
import java.nio.*;
import java.nio.file.*;
import java.util.*;

public final class Dq5StateHostTest {
    static int checks;
    static void check(boolean condition,String message){checks++;if(!condition)throw new AssertionError(message);}
    static class Memory implements DragonQuestVState.Memory {
        final byte[] data;int calls,bytes;boolean transition;
        Memory(byte[] b){data=b;}
        public byte[] read(int address,int count)throws IOException {
            calls++;bytes+=count;
            if(address<0||address>data.length-count)throw new IOException("Bounds");
            byte[] b=Arrays.copyOfRange(data,address,address+count);
            if(transition&&address==0x72b694&&calls>1)b[0]^=16;
            return b;
        }
    }
    static void integer(byte[] data,int at,int value){ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN).putInt(at,value);}
    public static void main(String[] args)throws Exception {
        for(int i=0;i<2;i++){
            byte[] data=Files.readAllBytes(Paths.get(args[i]));Memory memory=new Memory(data);
            check(DragonQuestVState.matchesExecutable(memory),"Verified original executable signature");
            memory.calls=0;memory.bytes=0;DragonQuestVState.Field state=DragonQuestVState.readField(memory);
            check(state!=null,"Native field recognized");check(state.sceneId.equals(i==0?"snb1a":"snf1a"),"Exact native room identity");
            ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
            check(Float.floatToRawIntBits(state.playerX)==b.getInt(0x936400),"Player X equals native model transform");
            check(Float.floatToRawIntBits(state.playerY)==b.getInt(0x936404),"Player ground Y equals native model transform");
            check(Float.floatToRawIntBits(state.playerZ)==b.getInt(0x936408),"Player Z equals native model transform");
            check(memory.bytes==1464&&memory.calls==7,"Bounded seven-request tracking read");
            float first=state.ambient()[0];float[] light=state.ambient();light[0]=1234;check(state.ambient()[0]==first,"Immutable native light values");
            float[] camera=state.camera();check(DragonQuestVState.validCamera(camera),"Rigid native view matrix");
            check(Float.floatToRawIntBits(camera[8])==b.getInt(0x72bbb0+32),"Native view orientation retained");
            camera[0]=123;check(state.camera()[0]!=123,"Immutable native camera");
            byte[] invalidCamera=data.clone();integer(invalidCamera,0x72bbb0,0x7fc00000);check(DragonQuestVState.readField(new Memory(invalidCamera))==null,"Nonfinite camera rejected");
            invalidCamera=data.clone();integer(invalidCamera,0x72bbb0,Float.floatToIntBits(4));check(DragonQuestVState.readField(new Memory(invalidCamera))==null,"Invalid camera scale rejected");
            Memory change=new Memory(data);change.transition=true;check(DragonQuestVState.readField(change)==null,"Mixed transition discarded");
            int root=b.getInt(0x72b694);int[] badRoots={0,-1,0x2000000-16,0xf00001};
            for(int bad:badRoots){byte[] altered=data.clone();integer(altered,0x72b694,bad);check(DragonQuestVState.readField(new Memory(altered))==null,"Invalid scene pointer rejected");}
            byte[] nan=data.clone();integer(nan,0x7abd40,0x7fc00000);check(DragonQuestVState.readField(new Memory(nan))==null,"Nonfinite player state rejected");
            byte[] nanW=data.clone();integer(nanW,0x7abd40+12,0x7fc00000);check(DragonQuestVState.readField(new Memory(nanW))==null,"Nonfinite homogeneous point rejected");
            byte[] badScene=data.clone();badScene[root+8]='!';check(DragonQuestVState.readField(new Memory(badScene))==null,"Invalid scene identity rejected");
            byte[] wrongTranslation=data.clone();wrongTranslation[0x4a2960]^=1;check(!DragonQuestVState.matchesExecutable(new Memory(wrongTranslation)),"Different translation code rejected");
            byte[] wrongBuild=data.clone();wrongBuild[0x480008]^=1;check(!DragonQuestVState.matchesExecutable(new Memory(wrongBuild)),"Different code rejected");
        }
        try{DragonQuestVState.readField((a,n)->new byte[0]);throw new AssertionError("Truncated read accepted");}catch(IOException expected){checks++;}
        String result="{\"passed\":true,\"checks\":"+checks+",\"nativeSnapshots\":2,\"bytesPerPoll\":1464,\"memoryRequestsPerPoll\":7,\"ramWrites\":0,\"scope\":\"Native field identity, player ground coordinates and camera view; actors and pickups remain pending.\"}";
        Files.write(Paths.get(args[2]),(result+"\n").getBytes("UTF-8"));System.out.println(result);
    }
}
