import java.io.FileOutputStream;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;

/** Captures a short, read-only OAM and video-register trace for dialogue transitions. */
public final class Bof2DialogueTrace {
    private static byte[] read(DatagramSocket socket,long address,int length)throws Exception{
        byte[] command=("READ_CORE_MEMORY "+Long.toHexString(address)+" "+length+"\n")
                .getBytes(StandardCharsets.US_ASCII);
        socket.send(new DatagramPacket(command,command.length,
                InetAddress.getByName("127.0.0.1"),55355));
        byte[] reply=new byte[length*3+100];
        DatagramPacket packet=new DatagramPacket(reply,reply.length);
        socket.receive(packet);
        String[] fields=new String(reply,0,packet.getLength(),StandardCharsets.US_ASCII).trim().split("\\s+");
        if(fields.length!=length+2||!"READ_CORE_MEMORY".equals(fields[0]))
            throw new IllegalStateException("Invalid memory read");
        byte[] output=new byte[length];
        for(int i=0;i<length;i++)output[i]=(byte)Integer.parseInt(fields[i+2],16);
        return output;
    }
    public static void main(String[] args)throws Exception{
        long start=System.currentTimeMillis();
        try(DatagramSocket socket=new DatagramSocket();
                FileOutputStream output=new FileOutputStream("/sdcard/Download/bof2-dialogue-trace.bin")){
            socket.setSoTimeout(250);
            while(System.currentTimeMillis()-start<6000){
                try{
                    byte[] io=read(socket,0x04000000L,0x60);
                    byte[] oam=read(socket,0x07000000L,0x400);
                    int elapsed=(int)(System.currentTimeMillis()-start);
                    output.write(elapsed&255);output.write(elapsed>>8&255);
                    output.write(io);output.write(oam);
                }catch(Exception unavailable){}
            }
        }
    }
}
