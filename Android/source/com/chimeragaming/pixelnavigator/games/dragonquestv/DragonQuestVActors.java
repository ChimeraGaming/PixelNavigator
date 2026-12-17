package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;
import java.util.*;

/** Native active scene membership and current skin matrices, including offscreen characters. */
public final class DragonQuestVActors {
 public interface Memory{byte[] read(int address,int count)throws IOException;byte[][] readMany(int[] addresses,int[] counts)throws IOException;}
 public interface Models{
  DragonQuestVActorModel model(String name)throws IOException;
  default Selection select(String name,int source,Memory memory)throws IOException{return new Selection(model(name),new int[0],new byte[0][]);}
 }
 public static final class Selection{
  public final DragonQuestVActorModel model;final int[] offsets;final byte[][] bytes;
  public Selection(DragonQuestVActorModel model,int[] offsets,byte[][] bytes){if(offsets.length!=bytes.length||offsets.length>8)throw new IllegalArgumentException("Native model signature bounds");this.model=model;this.offsets=offsets.clone();this.bytes=new byte[bytes.length][];for(int i=0;i<bytes.length;i++){if(offsets[i]<8||bytes[i]==null||bytes[i].length<1||bytes[i].length>64)throw new IllegalArgumentException("Native model signature");this.bytes[i]=bytes[i].clone();}}
 }
 public static final class Actor{
  public final int node;public final DragonQuestVActorModel model;public final float[] matrices;
  Actor(int node,DragonQuestVActorModel model,float[] matrices){this.node=node;this.model=model;this.matrices=matrices;}
 }
 public static final class SceneMesh{
  public final String name,nativeIdentity;public final int sceneAddress;public final float[] matrix,weights;public final Map<String,DragonQuestVTextureFrames.Frame> textures;public final Map<String,DragonQuestVMaterials.Value> materials;public final DragonQuestVLighting.Light light;
  SceneMesh(String name,String identity,int sceneAddress,float[] matrix,float[] weights,Map<String,DragonQuestVTextureFrames.Frame> textures,Map<String,DragonQuestVMaterials.Value> materials){this(name,identity,sceneAddress,matrix,weights,textures,materials,DragonQuestVLighting.NONE);}
  SceneMesh(String name,String identity,int sceneAddress,float[] matrix,float[] weights,Map<String,DragonQuestVTextureFrames.Frame> textures,Map<String,DragonQuestVMaterials.Value> materials,DragonQuestVLighting.Light light){this.light=light;this.materials=materials;this.name=name;nativeIdentity=identity;this.sceneAddress=sceneAddress;this.matrix=matrix;this.weights=weights;this.textures=textures;}
 }
 static final class SceneSource{int parent,address;byte[] header;String identity;}
 static final class Node{int address,previous,next,type,source,boneBase,nameRecord,geometry,parent,morphPointer,morphCount;byte[] nameBytes;String meshName;SceneSource sceneSource;Cached actor;Selection selection;}
 static final class Cached{int address,source,boneBase;DragonQuestVActorModel model;}
 /** Heap pages are cached only while discovering one native linked list. */
 static final class Discovery{
  final Memory memory;final Map<Integer,byte[]> pages=new HashMap<>();
  Discovery(Memory memory){this.memory=memory;}
  byte[] read(int address,int count)throws IOException{
   if(!DragonQuestVActors.address(address,count))throw new IOException("Native discovery bounds");byte[] out=new byte[count];int done=0;
   while(done<count){int at=address+done,page=at&~8191,inside=at-page,n=Math.min(count-done,8192-inside);byte[] data=pages.get(page);if(data==null){if(pages.size()>=256)return memory.read(address,count);data=memory.read(page,8192);if(data==null||data.length!=8192)throw new IOException("Incomplete native heap page");pages.put(page,data);}System.arraycopy(data,inside,out,done,n);done+=n;}return out;
  }
 }
 final Models models;DragonQuestVLighting lighting=new DragonQuestVLighting();DragonQuestVBaseLights baseLights=new DragonQuestVBaseLights();DragonQuestVMaterials materials=new DragonQuestVMaterials();DragonQuestVTextureFrames textureFrames=new DragonQuestVTextureFrames();List<Node> nodes;List<SceneSource> sceneSources=Collections.emptyList();List<SceneMesh> sceneMeshes=Collections.emptyList();int scene,head;String sceneId="";
 public List<SceneMesh> sceneMeshes(){return sceneMeshes;}
 public DragonQuestVActors(Models models){this.models=models;}
 static int word(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8)|((b[at+2]&255)<<16)|(b[at+3]<<24);}
 static boolean address(int p,int bytes){return p>=0x100000&&bytes>=0&&p<=0x2000000-bytes&&(p&3)==0;}
 void discover(Memory memory,DragonQuestVState.Field field)throws IOException{
  List<Node> found=new ArrayList<>();int first=word(memory.read(0x7100b4,4),0),link=first;Set<Integer> seen=new HashSet<>();Discovery discovery=new Discovery(memory);LinkedHashSet<Integer> sources=new LinkedHashSet<>();
  while(link!=0){
   if(!address(link-4,20)||!seen.add(link)||found.size()>=4096)throw new IOException("Native scene list bounds");byte[] small=discovery.read(link-4,20);int owner=word(small,12);
   if(owner!=link-4)throw new IOException("Native scene node identity");Node node=new Node();node.address=owner;node.previous=word(small,4);node.next=word(small,8);node.type=word(small,0);
   if(node.type==0x6ffe40){byte[] metadata=discovery.read(owner+0x194,40);node.source=word(metadata,0);node.boneBase=word(metadata,36);if(address(node.source,64)&&address(node.boneBase,416))sources.add(node.source);}
   found.add(node);link=node.next;
  }
  textureFrames=new DragonQuestVTextureFrames();materials=new DragonQuestVMaterials();lighting=new DragonQuestVLighting();lighting.discover(discovery);baseLights=new DragonQuestVBaseLights();
  Map<Integer,SceneSource> terrainSources=new LinkedHashMap<>();
  for(Node node:found)if(node.type==0x6ffd88){
   byte[] data=discovery.read(node.address+0x1d8,16);node.nameRecord=word(data,0);node.geometry=word(data,4);node.parent=word(data,12);
   if(!address(node.nameRecord,32)||!address(node.geometry,80)||!address(node.parent+0x44,4))throw new IOException("Native mesh resource bounds");
   SceneSource source=terrainSources.get(node.parent);if(source==null){source=new SceneSource();source.parent=node.parent;source.address=word(discovery.read(node.parent+0x44,4),0);if(!address(source.address,96))throw new IOException("Native scene source bounds");source.header=discovery.read(source.address,96);if(word(source.header,0)!=0x43534c46||word(source.header,4)!=0x80020004)throw new IOException("Native mesh scene header");source.identity=DragonQuestVState.identity(source.header,source.address);terrainSources.put(node.parent,source);}
   textureFrames.discover(node.address,node.geometry,discovery);materials.discover(node.address,discovery);baseLights.discover(node.address,node.geometry,discovery);
   byte[] morph=discovery.read(node.address+0x198,12);node.morphPointer=word(morph,4);node.morphCount=word(morph,8);if(node.morphCount<0||node.morphCount>4096||node.morphCount>0&&!address(node.morphPointer,node.morphCount*44))throw new IOException("Native morph channel bounds");
   node.sceneSource=source;node.nameBytes=discovery.read(node.nameRecord,32);int end=0;while(end<26&&node.nameBytes[end]!=0){if(node.nameBytes[end]<32||node.nameBytes[end]>126)throw new IOException("Native mesh name");end++;}if(end==0||end==26)throw new IOException("Native mesh name bounds");node.meshName=new String(node.nameBytes,0,end,java.nio.charset.StandardCharsets.US_ASCII);
  }
  List<Integer> sourceList=new ArrayList<>(sources);Map<Integer,byte[]> headers=new HashMap<>();Map<Integer,Selection> selections=new HashMap<>();
  for(int start=0;start<sourceList.size();start+=256){int count=Math.min(256,sourceList.size()-start);int[] addresses=new int[count],sizes=new int[count];for(int i=0;i<count;i++){addresses[i]=sourceList.get(start+i);sizes[i]=64;}byte[][] data=memory.readMany(addresses,sizes);for(int i=0;i<count;i++)headers.put(addresses[i],data[i]);}
  for(Node node:found)if(node.type==0x6ffe40&&headers.containsKey(node.source)){
   byte[] header=headers.get(node.source);if(header.length!=64||word(header,0)!=0x444d4b53||(word(header,4)&0x7fffffff)!=0x60001)throw new IOException("Native character header");int end=10;while(end<40&&header[end]!=0)end++;String name=new String(header,10,end-10,java.nio.charset.StandardCharsets.US_ASCII);Selection selection=selections.get(node.source);
   if(selection==null){Selection picked=models.select(name,node.source,memory);if(picked==null)picked=new Selection(null,new int[0],new byte[0][]);int[] offsets=new int[picked.offsets.length+1];byte[][] bytes=new byte[offsets.length][];offsets[0]=8;bytes[0]=Arrays.copyOfRange(header,8,48);for(int i=0;i<picked.offsets.length;i++){offsets[i+1]=picked.offsets[i];bytes[i+1]=picked.bytes[i];if(!address(node.source+offsets[i+1],bytes[i+1].length))throw new IOException("Native selection signature address");}selection=new Selection(picked.model,offsets,bytes);selections.put(node.source,selection);}
   node.selection=selection;DragonQuestVActorModel model=selection.model;
   if(model!=null){int bones=(header[44]&255)|((header[45]&255)<<8);if(!model.name.equals(name)||bones!=model.bones||!address(node.boneBase,bones*416))throw new IOException("Native character skeleton");Cached cached=new Cached();cached.address=node.address;cached.source=node.source;cached.boneBase=node.boneBase;cached.model=model;node.actor=cached;}
  }
  if(word(memory.read(0x7100b4,4),0)!=first||word(memory.read(0x72b694,4),0)!=field.sceneAddress)throw new IOException("Native scene changed during discovery");nodes=found;sceneSources=new ArrayList<>(terrainSources.values());head=first;scene=field.sceneAddress;sceneId=field.sceneId;
 }
 List<Node> validationNodes(){LinkedHashMap<Integer,Node> unique=new LinkedHashMap<>();for(Node node:nodes)if(node.selection!=null)unique.put(node.source,node);return new ArrayList<>(unique.values());}
 public boolean ready(int address){return nodes!=null&&scene==address;}
 public void invalidate(){nodes=null;}
 public int[][] requests(){
  if(nodes==null)throw new IllegalStateException("Native actor layout not ready");List<Integer> addresses=new ArrayList<>(),sizes=new ArrayList<>();addresses.add(0x7100b4);sizes.add(4);
  for(Node node:nodes){addresses.add(node.address);sizes.add(20);}
  for(Node node:nodes)if(node.type==0x6ffe40){addresses.add(node.address+0x194);sizes.add(40);}
  for(Node node:validationNodes())for(int i=0;i<node.selection.offsets.length;i++){addresses.add(node.source+node.selection.offsets[i]);sizes.add(node.selection.bytes[i].length);}
  for(Node node:nodes)if(node.actor!=null)for(int joint:node.actor.model.usedBones){addresses.add(node.actor.boneBase+joint*416+320);sizes.add(64);}
  for(SceneSource source:sceneSources){addresses.add(source.parent+0x44);sizes.add(4);addresses.add(source.address);sizes.add(96);}
  textureFrames.requests(addresses,sizes);materials.requests(addresses,sizes);lighting.requests(addresses,sizes);baseLights.requests(addresses,sizes);
  for(Node node:nodes)if(node.sceneSource!=null){addresses.add(node.address+0x138);sizes.add(176);addresses.add(node.nameRecord);sizes.add(32);if(node.morphCount>0){addresses.add(node.morphPointer);sizes.add(node.morphCount*44);}}
  addresses.add(0x72b694);sizes.add(4);int[] a=new int[addresses.size()],n=new int[a.length];for(int i=0;i<a.length;i++){a[i]=addresses.get(i);n[i]=sizes.get(i);}return new int[][]{a,n};
 }
 public static float morphWeight(byte[] data,int at)throws IOException{
  if(at<0||at>data.length-44)throw new IOException("Native morph record bounds");if(word(data,at)==0)return 0;
  int total=(data[at+32]&255)|((data[at+33]&255)<<8),elapsed=(data[at+34]&255)|((data[at+35]&255)<<8);
  float previous=Float.intBitsToFloat(word(data,at+24)),target=word(data,at+8)*(1f/4096f),fraction=total>0&&elapsed<total?(float)elapsed/total:1;
  float value=(target-previous)*fraction+previous;if(!Float.isFinite(value))throw new IOException("Native morph channel value");return value;
 }
 public List<Actor> read(Memory memory,DragonQuestVState.Field field)throws IOException{
  if(nodes==null||scene!=field.sceneAddress||!sceneId.equals(field.sceneId))discover(memory,field);int[][] plan=requests();byte[][] blocks=memory.readMany(plan[0],plan[1]);
  if(word(blocks[0],0)!=head||word(blocks[blocks.length-1],0)!=field.sceneAddress){nodes=null;throw new IOException("Native scene membership changed");}
  for(int i=0;i<nodes.size();i++){Node node=nodes.get(i);byte[] data=blocks[1+i];if(word(data,0)!=node.type||word(data,4)!=node.previous||word(data,8)!=node.next||word(data,12)!=node.address){nodes=null;throw new IOException("Native actor list changed");}}
  int block=1+nodes.size();for(Node node:nodes)if(node.type==0x6ffe40){byte[] data=blocks[block++];if(word(data,0)!=node.source||word(data,36)!=node.boneBase){nodes=null;throw new IOException("Native actor resource changed");}}
  for(Node node:validationNodes())for(byte[] expected:node.selection.bytes)if(!Arrays.equals(blocks[block++],expected)){nodes=null;throw new IOException("Native actor payload changed");}
  List<Actor> actors=new ArrayList<>();for(Node node:nodes)if(node.actor!=null){Cached cached=node.actor;float[] matrices=new float[cached.model.bones*16];
   for(int bone:cached.model.usedBones){byte[] raw=blocks[block++];for(int i=0;i<16;i++){float value=Float.intBitsToFloat(word(raw,i*4));if(!Float.isFinite(value)||Math.abs(value)>1000000)throw new IOException("Native bone matrix value");matrices[bone*16+i]=value;}int at=bone*16;if(Math.abs(matrices[at+3])+Math.abs(matrices[at+7])+Math.abs(matrices[at+11])+Math.abs(matrices[at+15]-1)>.001)throw new IOException("Native bone matrix form");}
   actors.add(new Actor(node.address,cached.model,matrices));}
  for(SceneSource source:sceneSources)if(word(blocks[block++],0)!=source.address||!Arrays.equals(blocks[block++],source.header)){invalidate();throw new IOException("Native terrain scene changed");}
  DragonQuestVTextureFrames.Result textures;try{textures=textureFrames.read(blocks,block);block=textures.next;}catch(IOException changed){invalidate();throw changed;}
  DragonQuestVMaterials.Result materialState;try{materialState=materials.read(blocks,block);block=materialState.next;}catch(IOException changed){invalidate();throw changed;}
  DragonQuestVLighting.Light light=lighting.read(blocks,block);block+=lighting.blockCount();try{block=baseLights.read(blocks,block);}catch(IOException changed){invalidate();throw changed;}List<SceneMesh> terrain=new ArrayList<>();Set<String> bound=new HashSet<>();
  for(Node node:nodes)if(node.sceneSource!=null){byte[] raw=blocks[block++],name=blocks[block++];if(word(raw,100)!=node.morphPointer||word(raw,104)!=node.morphCount||word(raw,160)!=node.nameRecord||word(raw,164)!=node.geometry||word(raw,172)!=node.parent||!Arrays.equals(name,node.nameBytes)){invalidate();throw new IOException("Native terrain resource changed");}float[] matrix=new float[16];for(int i=0;i<16;i++){matrix[i]=Float.intBitsToFloat(word(raw,i*4));if(!Float.isFinite(matrix[i])||Math.abs(matrix[i])>1000000)throw new IOException("Native terrain matrix value");}if(Math.abs(matrix[3])+Math.abs(matrix[7])+Math.abs(matrix[11])+Math.abs(matrix[15]-1)>.001f)throw new IOException("Native terrain matrix form");if(!bound.add(node.sceneSource.address+":"+node.meshName))throw new IOException("Duplicate native terrain instance");float[] weights=new float[node.morphCount];if(node.morphCount>0){byte[] channels=blocks[block++];for(int c=0;c<weights.length;c++)weights[c]=morphWeight(channels,c*44);}terrain.add(new SceneMesh(node.meshName,node.sceneSource.identity,node.sceneSource.address,matrix,weights,textures.nodes.getOrDefault(node.address,Collections.emptyMap()),materialState.nodes.getOrDefault(node.address,Collections.emptyMap()),light.withBase(baseLights.value(node.address))));}
  sceneMeshes=Collections.unmodifiableList(terrain);
  return Collections.unmodifiableList(actors);
 }
}
