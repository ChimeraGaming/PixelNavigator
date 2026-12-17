package com.chimeragaming.pixelnavigator.dq5previewaudit;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

/** Temporary read-only bridge for the already running private RetroArch session. */
public final class Dq5SessionRelay {
 static volatile boolean stop;
 static boolean running(String pkg)throws Exception{Process p=new ProcessBuilder("pidof",pkg).start();int status=p.waitFor();p.getInputStream().close();p.getErrorStream().close();return status==0;}
 public static void main(String[] args)throws Exception{
  if(args.length!=0)throw new IllegalArgumentException("No relay configuration accepted");
  if(running("com.retroarch")||!running("com.chimeragaming.dq5coreaudit"))throw new IOException("Existing private game required and normal RetroArch must be stopped");
  Thread guard=new Thread(()->{try{while(!stop){Thread.sleep(500);if(running("com.retroarch")||!running("com.chimeragaming.dq5coreaudit"))stop=true;}}catch(Exception failure){stop=true;}},"dq5-relay-guard");guard.setDaemon(true);guard.start();
  InetAddress loop=InetAddress.getByName("127.0.0.1");int reads=0;
  try(DatagramSocket server=new DatagramSocket(new InetSocketAddress(loop,55355));DatagramSocket upstream=new DatagramSocket()){
   server.setSoTimeout(100);upstream.connect(loop,55357);upstream.setSoTimeout(200);
   byte[] input=new byte[4096],output=new byte[8192];System.out.println("READY read-only local DQ5 session relay");System.out.flush();
   while(!stop){
    DatagramPacket request=new DatagramPacket(input,input.length);try{server.receive(request);}catch(SocketTimeoutException idle){continue;}
    String text=new String(request.getData(),request.getOffset(),request.getLength(),StandardCharsets.US_ASCII);String[] commands=text.trim().split("\n");boolean valid=commands.length>0&&commands.length<=8;
    for(String command:commands){if(command.equals("GET_STATUS"))continue;if(!command.matches("READ_CORE_RAM [0-9a-fA-F]{1,8} [0-9]{1,4}")){valid=false;break;}String[] tokens=command.split(" ");long address=Long.parseLong(tokens[1],16);int count=Integer.parseInt(tokens[2]);if(count<1||count>1024||address>0x2000000L-count){valid=false;break;}}
    if(!valid)continue;byte[] bytes=text.getBytes(StandardCharsets.US_ASCII);upstream.send(new DatagramPacket(bytes,bytes.length));
    for(int i=0;i<commands.length;i++){DatagramPacket response=new DatagramPacket(output,output.length);upstream.receive(response);server.send(new DatagramPacket(response.getData(),response.getLength(),request.getAddress(),request.getPort()));reads++;}
   }
  }finally{stop=true;System.out.println("STOP read-only responses="+reads);}
 }
}
