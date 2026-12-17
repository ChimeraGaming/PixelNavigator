package com.chimeragaming.pixelnavigator.games.dragonquestv;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;

/** Read-only RetroArch transport. Call from the tracker worker, never the UI thread. */
public final class DragonQuestVMemory implements DragonQuestVState.Memory, DragonQuestVActors.Memory, AutoCloseable {
    private final InetAddress host;
    private final int port;
    private DatagramSocket socket;
    private boolean verified;
    private int scene;
    private long checkedAt;

    public DragonQuestVMemory()throws IOException { this("127.0.0.1",55355); }
    public DragonQuestVMemory(String address,int port)throws IOException {
        this.host=InetAddress.getByName(address);this.port=port;
    }
    private void connect()throws IOException {
        if(socket!=null)return;
        socket=new DatagramSocket();socket.connect(host,port);socket.setSoTimeout(200);socket.setReceiveBufferSize(1048576);
    }
    private static String key(int address,int count) { return address+":"+count; }
    private static int word(byte[] b) { return (b[0]&255)|((b[1]&255)<<8)|((b[2]&255)<<16)|(b[3]<<24); }
    private Map<String,ArrayDeque<byte[]>> exchange(int[] addresses,int[] counts)throws IOException {
        connect();StringBuilder commands=new StringBuilder();Map<String,ArrayDeque<Integer>> pending=new HashMap<>();
        for(int i=0;i<addresses.length;i++){
            if(addresses[i]<0||counts[i]<1||counts[i]>16384||addresses[i]>0x2000000-counts[i])throw new IOException("PS2 read bounds");
            String prefix="READ_CORE_RAM "+Integer.toHexString(addresses[i])+" ";
            commands.append(prefix).append(counts[i]).append('\n');
            ArrayDeque<Integer> queue=pending.get(prefix);if(queue==null){queue=new ArrayDeque<>();pending.put(prefix,queue);}queue.addLast(i);
        }
        String all=commands.toString();int sent=0;while(sent<all.length()){int end=Math.min(sent+1400,all.length());if(end<all.length())end=all.lastIndexOf('\n',end)+1;if(end<=sent)throw new IOException("PS2 command length");byte[] request=all.substring(sent,end).getBytes(StandardCharsets.US_ASCII);socket.send(new DatagramPacket(request,request.length));sent=end;}
        Map<String,ArrayDeque<byte[]>> results=new HashMap<>();byte[] receive=new byte[65535];
        for(int done=0;done<addresses.length;){
            DatagramPacket packet=new DatagramPacket(receive,receive.length);socket.receive(packet);
            int begin=packet.getOffset(),end=begin+packet.getLength(),first=begin;while(first<end&&receive[first]!=' ')first++;int second=first+1;while(second<end&&receive[second]!=' ')second++;
            if(second>=end)throw new IOException("Invalid PS2 response");String prefix=new String(receive,begin,second-begin+1,StandardCharsets.US_ASCII);ArrayDeque<Integer> queue=pending.get(prefix);
            if(queue==null||queue.isEmpty())throw new IOException("Unexpected PS2 response address");int index=queue.removeFirst(),cursor=second+1;byte[] bytes=new byte[counts[index]];
            for(int i=0;i<bytes.length;i++){
                while(cursor<end&&(receive[cursor]==' '||receive[cursor]=='\n'||receive[cursor]=='\r'))cursor++;
                if(cursor+2>end)throw new IOException("Incomplete PS2 response");int high=Character.digit((char)receive[cursor++],16),low=Character.digit((char)receive[cursor++],16);
                if(high<0||low<0||(cursor<end&&receive[cursor]!=' '&&receive[cursor]!='\n'&&receive[cursor]!='\r'))throw new IOException("Invalid PS2 byte");bytes[i]=(byte)((high<<4)|low);
            }
            while(cursor<end&&(receive[cursor]==' '||receive[cursor]=='\n'||receive[cursor]=='\r'))cursor++;if(cursor!=end)throw new IOException("Extra PS2 response bytes");
            String key=key(addresses[index],counts[index]);ArrayDeque<byte[]> blocks=results.get(key);
            if(blocks==null){blocks=new ArrayDeque<>();results.put(key,blocks);}blocks.addLast(bytes);done++;
        }
        return results;
    }
    @Override public byte[][] readMany(int[] addresses,int[] counts)throws IOException {
        if(addresses.length!=counts.length||addresses.length>2048)throw new IOException("Native read batch bounds");
        try{Map<String,ArrayDeque<byte[]>> blocks=exchange(addresses,counts);byte[][] out=new byte[addresses.length][];for(int i=0;i<out.length;i++)out[i]=blocks.get(key(addresses[i],counts[i])).removeFirst();return out;}
        catch(IOException error){close();throw error;}
    }
    @Override public byte[] read(int address,int count)throws IOException {
        try{return exchange(new int[]{address},new int[]{count}).get(key(address,count)).removeFirst();}
        catch(IOException error){close();throw error;}
    }
    public static final class Snapshot{
        public final DragonQuestVState.Field field;public final java.util.List<DragonQuestVActors.Actor> actors;public final java.util.List<DragonQuestVPickups.Pickup> pickups;public final java.util.List<DragonQuestVActors.SceneMesh> sceneMeshes;
        Snapshot(DragonQuestVState.Field field,java.util.List<DragonQuestVActors.Actor> actors,java.util.List<DragonQuestVPickups.Pickup> pickups,java.util.List<DragonQuestVActors.SceneMesh> sceneMeshes){this.field=field;this.actors=actors;this.pickups=pickups;this.sceneMeshes=sceneMeshes;}
    }
    private static final class Prefetched implements DragonQuestVState.Memory,DragonQuestVActors.Memory{
        final Map<String,ArrayDeque<byte[]>> blocks;
        Prefetched(Map<String,ArrayDeque<byte[]>> blocks){this.blocks=blocks;}
        @Override public byte[] read(int address,int count)throws IOException{ArrayDeque<byte[]> queue=blocks.get(key(address,count));if(queue==null||queue.isEmpty())throw new IOException("Native layout changed");return queue.removeFirst();}
        @Override public byte[][] readMany(int[] addresses,int[] counts)throws IOException{byte[][] result=new byte[addresses.length][];for(int i=0;i<result.length;i++)result[i]=read(addresses[i],counts[i]);return result;}
    }
    public Snapshot readSnapshot(DragonQuestVActors actors)throws IOException{return readSnapshot(actors,null);}
    public interface FieldListener{void onField(DragonQuestVState.Field field)throws IOException;}
    public Snapshot readSnapshot(DragonQuestVActors actors,DragonQuestVPickups pickups)throws IOException{return readSnapshot(actors,pickups,null);}
    public Snapshot readSnapshot(DragonQuestVActors actors,DragonQuestVPickups pickups,FieldListener listener)throws IOException{
        if(scene==0||!actors.ready(scene)||(pickups!=null&&!pickups.ready(scene))||!verified||System.nanoTime()-checkedAt>2000000000L){
            DragonQuestVState.Field field=readField();if(field==null)return null;
            if(listener!=null)listener.onField(field);
            try{
                java.util.List<DragonQuestVActors.Actor> nativeActors=actors.read(this,field);
                java.util.List<DragonQuestVPickups.Pickup> nativePickups=pickups==null?java.util.Collections.emptyList():pickups.read(this,field);
                if(word(read(0x72b694,4))!=field.sceneAddress){actors.invalidate();if(pickups!=null)pickups.invalidate();return null;}
                return new Snapshot(field,nativeActors,nativePickups,actors.sceneMeshes());
            }catch(IOException changed){actors.invalidate();if(pickups!=null)pickups.invalidate();throw changed;}
        }
        int[] baseAddresses={0x72b694,scene,0x7abd40,0x72bbb0,0x84ca80,0x84ce80,0x72b694},baseCounts={4,96,16,64,1024,256,4};int[][] plan=actors.requests(),items=pickups==null?new int[][]{new int[0],new int[0]}:pickups.requests();
        int[] addresses=java.util.Arrays.copyOf(baseAddresses,baseAddresses.length+plan[0].length+items[0].length),counts=java.util.Arrays.copyOf(baseCounts,baseCounts.length+plan[1].length+items[1].length);
        System.arraycopy(plan[0],0,addresses,baseAddresses.length,plan[0].length);System.arraycopy(plan[1],0,counts,baseCounts.length,plan[1].length);System.arraycopy(items[0],0,addresses,baseAddresses.length+plan[0].length,items[0].length);System.arraycopy(items[1],0,counts,baseCounts.length+plan[1].length,items[1].length);
        final Map<String,ArrayDeque<byte[]>> frame;try{frame=exchange(addresses,counts);}catch(IOException failure){close();throw failure;}
        int next=word(frame.get(key(0x72b694,4)).getFirst());if(next!=scene){scene=next;actors.invalidate();if(pickups!=null)pickups.invalidate();return null;}
        Prefetched memory=new Prefetched(frame);DragonQuestVState.Field field=DragonQuestVState.readField(memory);if(field==null)return null;
        try{return new Snapshot(field,actors.read(memory,field),pickups==null?java.util.Collections.emptyList():pickups.read(memory,field),actors.sceneMeshes());}catch(IOException changed){actors.invalidate();if(pickups!=null)pickups.invalidate();return null;}
    }
    public DragonQuestVState.Field readField()throws IOException {
        try{
            long now=System.nanoTime();
            if(!verified||now-checkedAt>2000000000L){
                final Map<String,ArrayDeque<byte[]>> signature=exchange(new int[]{0x480008,0x4a2960,0x4a3bc0,0x4a3cc0},new int[]{32,32,32,32});
                if(!DragonQuestVState.matchesExecutable((address,count)->signature.get(key(address,count)).removeFirst()))throw new IOException("DQ5 executable does not match");
                verified=true;checkedAt=now;
            }
            if(scene==0)scene=word(read(0x72b694,4));
            if(scene<0x100000||scene>0x2000000-112||(scene&15)!=0){scene=0;return null;}
            final Map<String,ArrayDeque<byte[]>> frame=exchange(new int[]{0x72b694,scene,0x7abd40,0x72bbb0,0x84ca80,0x84ce80,0x72b694},new int[]{4,96,16,64,1024,256,4});
            ArrayDeque<byte[]> roots=frame.get(key(0x72b694,4));int next=word(roots.getFirst());
            if(next!=scene){scene=next;return null;}
            return DragonQuestVState.readField((address,count)->{
                ArrayDeque<byte[]> blocks=frame.get(key(address,count));
                if(blocks==null||blocks.isEmpty())throw new IOException("Native scene changed during read");
                return blocks.removeFirst();
            });
        }catch(IOException error){close();throw error;}
    }
    @Override public void close(){
        if(socket!=null)socket.close();socket=null;verified=false;scene=0;checkedAt=0;
    }
}
