import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;

/** Read-only, short-lived room and player-coordinate trace for Oracle doorway diagnostics. */
public final class OracleTransitionProbe {
    private static byte[] read(DatagramSocket socket,long address,int length) throws Exception {
        byte[] command=("READ_CORE_MEMORY "+Long.toHexString(address)+" "+length+"\n")
            .getBytes(StandardCharsets.US_ASCII);
        socket.send(new DatagramPacket(command,command.length,
            InetAddress.getByName("127.0.0.1"),55355));
        byte[] reply=new byte[1024];
        DatagramPacket packet=new DatagramPacket(reply,reply.length);
        socket.receive(packet);
        String[] fields=new String(reply,0,packet.getLength(),StandardCharsets.US_ASCII)
            .trim().split("\\s+");
        if(fields.length!=length+2 || !fields[0].equals("READ_CORE_MEMORY") ||
                Long.parseLong(fields[1],16)!=address)
            throw new IllegalStateException("Invalid read at "+Long.toHexString(address));
        byte[] result=new byte[length];
        for(int i=0;i<length;i++)result[i]=(byte)Integer.parseInt(fields[i+2],16);
        return result;
    }

    public static void main(String[] args) throws Exception {
        long start=System.currentTimeMillis();
        long duration=args.length>0?Long.parseLong(args[0]):25000;
        try(DatagramSocket socket=new DatagramSocket()){
            socket.setSoTimeout(1000);
            System.out.println("ms,group,room,x,y,season,transition");
            while(System.currentTimeMillis()-start<duration){
                try{
                    byte[] state=read(socket,0xcc49,18);
                    byte[] player=read(socket,0xd000,32);
                    System.out.println((System.currentTimeMillis()-start)+","+
                        (state[0]&255)+","+(state[3]&255)+","+
                        (player[13]&255)+","+(player[11]&255)+","+
                        (state[5]&255)+","+(state[8]&255));
                }catch(Exception unavailable){
                    System.out.println((System.currentTimeMillis()-start)+",unavailable");
                }
                Thread.sleep(40);
            }
        }
    }
}
