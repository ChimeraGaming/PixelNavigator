package com.chimeragaming.pixelnavigator.games.breathoffireiii;
import java.io.*;import java.nio.*;import java.nio.file.*;import java.lang.reflect.*;import java.util.*;
public final class Bof3NativeFeaturesTest {
 static int checks,quads,animations;static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
 static ByteBuffer read(Path p)throws Exception{return ByteBuffer.wrap(Files.readAllBytes(p)).order(ByteOrder.LITTLE_ENDIAN);}
 static Bof3Geometry.Mesh original(Path file)throws Exception{
  ByteBuffer b=read(file);check(b.getInt()==0x31473342,"Original geometry format");int nm=b.getInt(),nq=b.getInt();b.getInt();Bof3Geometry.Mesh mesh=new Bof3Geometry.Mesh();mesh.materials=new Bof3Geometry.Material[nm];mesh.quads=new Bof3Geometry.Quad[nq];
  for(int i=0;i<nm;i++){Bof3Geometry.Material m=new Bof3Geometry.Material();m.key=b.getShort()&65535;m.row=b.getShort()&65535;m.col=b.getShort()&65535;int colors=b.getShort()&65535;b.position(b.position()+65536+colors*2);mesh.materials[i]=m;}
  for(int i=0;i<nq;i++){Bof3Geometry.Quad q=new Bof3Geometry.Quad();q.room=b.getShort()&65535;q.condition=b.getShort()&65535;q.material=b.getShort()&65535;q.shade=b.get()&255;q.blend=b.get()&255;q.vertices=new float[20];for(int j=0;j<20;j++)q.vertices[j]=b.getFloat();mesh.quads[i]=q;}return mesh;
 }
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);ByteBuffer g=read(root.resolve("build/no-preview-053/bof3/native-gouraud-goldens.bin"));check(g.getInt()==0x4e473342,"Original native CPU goldens");int count=g.getInt();Map<Integer,List<ByteBuffer>> goldens=new HashMap<>();
  for(int i=0;i<count;i++){int area=g.getInt();byte[] record=new byte[72];g.get(record);goldens.computeIfAbsent(area,k->new ArrayList<>()).add(ByteBuffer.wrap(record).order(ByteOrder.LITTLE_ENDIAN));}
  Method phase=Bof3Geometry.class.getDeclaredMethod("phase",Bof3Geometry.Quad.class,Bof3FieldState.Frame.class);phase.setAccessible(true);Bof3FieldState.Frame field=new Bof3FieldState.Frame(0,0,new byte[0],new byte[288],0,new byte[0]);
  for(int area=0;area<200;area++){
   Bof3Geometry.Mesh mesh=original(root.resolve(String.format("build/issues/bof3/rebuilt/maps/rendering/geometry/%03d.bin",area)));int before=mesh.quads.length;Bof3Geometry.Quad[] previous=mesh.quads.clone();ByteBuffer data=read(root.resolve(String.format("build/no-preview-053/bof3/native-feature-stage/maps/rendering/features/%03d.bin",area)));check(data.getInt()==0x32463342,"Native feature format");int extra=data.getInt(),animated=data.getInt();Bof3Geometry.appendFeatures(data.array(),mesh);check(mesh.quads.length==before+extra,"Full native feature count");
   for(int i=0;i<before;i++)check(mesh.quads[i]==previous[i],"Existing original geometry retained");List<ByteBuffer> expected=goldens.getOrDefault(area,Collections.emptyList());check(expected.size()==extra,"Native CPU surface count");
   for(int i=0;i<extra;i++){
    Bof3Geometry.Quad q=mesh.quads[before+i];ByteBuffer nativeOutput=expected.get(i);check(q.condition==nativeOutput.getInt(),"Original source visibility condition retained");check(q.blend==nativeOutput.getInt(),"Original CPU blend mode");
    for(int vertex=0;vertex<4;vertex++)for(int axis=0;axis<3;axis++)check(q.vertices[vertex*5+axis]==nativeOutput.getFloat(),"Exact original native CPU expanded vertex");
    for(int vertex=0;vertex<4;vertex++)check(q.colors[vertex]==nativeOutput.getInt(),"Exact original GPU packet color");quads++;
   }
   int found=0;for(Bof3Geometry.Quad q:mesh.quads)if(q.frames!=null){found++;animations++;for(int clock=-2;clock<=q.period*2;clock++){field.clock=clock;int expectedPhase=0;long tick=(clock&0xffffffffL)%q.period;while(tick>=q.ends[expectedPhase])expectedPhase++;check((Integer)phase.invoke(null,q,field)==expectedPhase,"Unsigned native duration boundaries");}check(q.ends[q.ends.length-1]==q.period,"Native frame sequence covers whole period");}
   check(found==animated,"All original animated walls bound");
  }
  check(quads==698&&animations==86,"Complete original native additions");for(byte[] invalid:new byte[][]{new byte[0],new byte[12],ByteBuffer.allocate(12).order(ByteOrder.LITTLE_ENDIAN).putInt(0x32463342).putInt(-1).putInt(0).array()}){Bof3Geometry.Mesh mesh=new Bof3Geometry.Mesh();mesh.quads=new Bof3Geometry.Quad[0];try{Bof3Geometry.appendFeatures(invalid,mesh);throw new AssertionError("Invalid native file accepted");}catch(IOException expected){checks++;}}
  System.out.println("PASS "+checks+" original feature checks, "+quads+" native colored surfaces, "+animations+" animated walls, all200areas; old geometry retained");
 }
}
