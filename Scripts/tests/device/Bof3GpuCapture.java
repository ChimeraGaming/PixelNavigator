import java.net.*;
import java.nio.charset.StandardCharsets;

/** Request diagnostic snapshots from RetroArch's local command interface. */
public class Bof3GpuCapture {
    public static void main(String[] args)throws Exception {
        try(DatagramSocket socket=new DatagramSocket()) {
            socket.setSoTimeout(2000);
            for(String command:args) {
                byte[] request=(command+"\n").getBytes(StandardCharsets.US_ASCII);
                socket.send(new DatagramPacket(request,request.length,InetAddress.getByName("127.0.0.1"),55355));
                byte[] bytes=new byte[8192];DatagramPacket reply=new DatagramPacket(bytes,bytes.length);
                try {socket.receive(reply);System.out.println(new String(bytes,0,reply.getLength(),StandardCharsets.US_ASCII));}
                catch(SocketTimeoutException timeout){System.out.println(command+": no reply");}
            }
        }
    }
}
