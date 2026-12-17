package com.chimeragaming.pixelnavigator.dq5previewaudit;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
public final class Dq5ReadOnlyRamCapture{
 public static void main(String[] args){try{capture(args);}catch(Throwable failure){failure.printStackTrace(System.out);System.exit(1);}}
 static void capture(String[] args)throws Exception{
  if(args.length!=2||!args[0].matches("/data/local/tmp/dq5-launch-audit/field-ee-ram-[0-9]{2}\\.bin"))throw new IllegalArgumentException("Private capture path");
  int port=Integer.parseInt(args[1]);if(port!=55355&&port!=55357)throw new IllegalArgumentException("Verified local RetroArch port");
  File file=new File(args[0]);if(file.exists())throw new IOException("Preserve earlier capture");
  int total=0x2000000;byte[] buffer=new byte[65535];MessageDigest digest=MessageDigest.getInstance("SHA-256");String gameStatus="";long start=System.nanoTime();
  try(DatagramSocket socket=new DatagramSocket();FileOutputStream out=new FileOutputStream(file)){
   socket.connect(InetAddress.getByName("127.0.0.1"),port);socket.setSoTimeout(2000);
   byte[] status="GET_STATUS".getBytes(StandardCharsets.US_ASCII);socket.send(new DatagramPacket(status,status.length));DatagramPacket response=new DatagramPacket(buffer,buffer.length);socket.receive(response);
   gameStatus=new String(buffer,0,response.getLength(),StandardCharsets.US_ASCII).trim();if(!gameStatus.startsWith("GET_STATUS PLAYING PCEE2,")&&!gameStatus.startsWith("GET_STATUS PLAYING playstation2,"))throw new IOException("Different core: "+gameStatus);
   for(int address=0;address<total;address+=16384){int count=Math.min(16384,total-address);String header="READ_CORE_RAM "+Integer.toHexString(address)+" ";byte[] command=(header+count).getBytes(StandardCharsets.US_ASCII);socket.send(new DatagramPacket(command,command.length));response=new DatagramPacket(buffer,buffer.length);socket.receive(response);
    String line=new String(buffer,0,response.getLength(),StandardCharsets.US_ASCII);if(!line.startsWith(header))throw new IOException("Read address mismatch");String[] parts=line.substring(header.length()).trim().split(" +");if(parts.length!=count)throw new IOException("Read byte count");byte[] chunk=new byte[count];for(int i=0;i<count;i++)chunk[i]=(byte)Integer.parseInt(parts[i],16);if(address<=0x480008&&address+count>0x48000b&&(chunk[0x480008-address]!=0x28||chunk[0x48000b-address]!=0x70))throw new IOException("Unexpected DQ5 executable");out.write(chunk);digest.update(chunk);
   }
   out.getFD().sync();
  }
  StringBuilder hash=new StringBuilder();for(byte b:digest.digest())hash.append(String.format(java.util.Locale.ROOT,"%02x",b&255));
  System.out.println("{\"passed\":true,\"bytes\":"+total+",\"sha256\":\""+hash+"\",\"seconds\":"+((System.nanoTime()-start)/1e9)+",\"ramWrites\":0,\"gameInputs\":0,\"atomic\":false}");
 }
}
