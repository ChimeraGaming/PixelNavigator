import java.net.*;
import java.nio.charset.StandardCharsets;

/** Local RetroArch commands used while auditing backed-up cartridges. */
public final class RetroArchAuditCommand {
 public static void main(String[] args)throws Exception {
  if(args.length!=1)throw new IllegalArgumentException("One command required");
  String command=args[0];
  if(!command.matches("(VERSION|GET_STATUS|SAVE_FILES|SCREENSHOT|SAVE_STATE_SLOT [0-9]+|LOAD_STATE_SLOT [0-9]+|GET_CONFIG_PARAM [a-z_]+|LOAD_CONTENT .+\\|.+)"))throw new IllegalArgumentException("Unsupported audit command");
  try(DatagramSocket socket=new DatagramSocket()){
   socket.setSoTimeout(2000);byte[] bytes=(command+"\n").getBytes(StandardCharsets.UTF_8);
   socket.send(new DatagramPacket(bytes,bytes.length,InetAddress.getByName("127.0.0.1"),55355));
   try{byte[] reply=new byte[4096];DatagramPacket packet=new DatagramPacket(reply,reply.length);socket.receive(packet);System.out.println(new String(reply,0,packet.getLength(),StandardCharsets.UTF_8));}catch(SocketTimeoutException unavailable){System.out.println("No reply; verify the resulting screen or file.");}
  }
 }
}
