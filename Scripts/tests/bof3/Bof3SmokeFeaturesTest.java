package com.chimeragaming.pixelnavigator.games.breathoffireiii;
import java.io.*;import java.nio.*;import java.nio.file.*;import java.util.*;
public final class Bof3SmokeFeaturesTest {
 static int checks;static void check(boolean value,String why){checks++;if(!value)throw new AssertionError(why);}
 static ByteBuffer read(Path p)throws Exception{return ByteBuffer.wrap(Files.readAllBytes(p)).order(ByteOrder.LITTLE_ENDIAN);}
 static Bof3Geometry.Mesh original(Path file)throws Exception {
  ByteBuffer b=read(file);check(b.getInt()==0x31473342,"Original geometry header");int materials=b.getInt(),quads=b.getInt();b.getInt();Bof3Geometry.Mesh mesh=new Bof3Geometry.Mesh();mesh.materials=new Bof3Geometry.Material[materials];mesh.quads=new Bof3Geometry.Quad[quads];
  for(int i=0;i<materials;i++){Bof3Geometry.Material m=new Bof3Geometry.Material();m.key=b.getShort()&65535;m.row=b.getShort()&65535;m.col=b.getShort()&65535;int colors=b.getShort()&65535;m.pixels=new byte[65536];b.get(m.pixels);m.palette=new int[colors];for(int c=0;c<colors;c++)m.palette[c]=b.getShort()&65535;mesh.materials[i]=m;}
  for(int i=0;i<quads;i++){Bof3Geometry.Quad q=new Bof3Geometry.Quad();q.room=b.getShort()&65535;q.condition=b.getShort()&65535;q.material=b.getShort()&65535;q.shade=b.get()&255;q.blend=b.get()&255;q.vertices=new float[20];for(int j=0;j<20;j++)q.vertices[j]=b.getFloat();mesh.quads[i]=q;}return mesh;
 }
 public static void main(String[] args)throws Exception {
  Path root=Paths.get(args[0]),base=root.resolve("build/no-preview-053/bof3");Map<Integer,List<Bof3Geometry.Quad>> smokes=new HashMap<>();Map<Integer,Bof3Geometry.Material[]> materials=new HashMap<>();int added=0;
  for(int area=0;area<200;area++){
   Bof3Geometry.Mesh mesh=original(root.resolve(String.format("build/issues/bof3/rebuilt/maps/rendering/geometry/%03d.bin",area)));Bof3Geometry.appendFeatures(Files.readAllBytes(base.resolve(String.format("native-feature-stage/maps/rendering/features/%03d.bin",area))),mesh);Bof3RuntimeFeatures.append(Files.readAllBytes(base.resolve(String.format("runtime-feature-stage/maps/rendering/runtime/%03d.bin",area))),mesh);Bof3Geometry.Quad[] old=mesh.quads.clone();Bof3SmokeFeatures.append(Files.readAllBytes(base.resolve(String.format("smoke-feature-stage/maps/rendering/smoke/%03d.bin",area))),mesh);
   for(int i=0;i<old.length;i++)check(old[i]==mesh.quads[i],"Existing native geometry retained");List<Bof3Geometry.Quad> q=new ArrayList<>();for(int i=old.length;i<mesh.quads.length;i++){check(mesh.quads[i].runtime.type==15,"Original type0f source binding");q.add(mesh.quads[i]);}smokes.put(area,q);if(!q.isEmpty())materials.put(area,mesh.materials);added+=q.size();
  }
  Bof3RuntimeFeatures.setTrig(Files.readAllBytes(base.resolve("native-rotation-table.bin")));
  check(added==216,"All27original sources retain8native layers");ByteBuffer g=read(base.resolve("native-smoke-rng-goldens.bin"));check(g.getInt()==0x47533342,"Original CPU smoke goldens");int cases=g.getInt();Bof3FieldState.Frame field=new Bof3FieldState.Frame(0,0,new byte[0],new byte[288],0,new byte[0]);field.randomValid=true;
  for(int i=0;i<cases;i++){
   int area=g.getInt(),source=g.getInt();field.clock=g.getInt();field.randomSeed=g.getInt();int preservedSeed=field.randomSeed;
   for(int layer=0;layer<8;layer++){
    Bof3Geometry.Quad original=smokes.get(area).get(source*8+layer),actual=Bof3RuntimeFeatures.resolve(original,new float[9],field);short[] xyz=new short[12];for(int j=0;j<12;j++)xyz[j]=g.getShort();byte[] uv=new byte[8];g.get(uv);int red=g.get()&255,green=g.get()&255,blue=g.get()&255,command=g.get()&255,tpage=g.getShort()&65535,clut=g.getShort()&65535;
    check(red==green&&red==blue&&actual.shade==red,"Exact native GPU fade");check(actual.blend==((command&2)!=0?16|((tpage>>>5)&3)<<5:0),"Exact native GPU semi-transparency");Bof3Geometry.Material material=materials.get(area)[actual.material];check((material.row<<6|material.col>>>4)==clut,"Exact native GPU CLUT");
    for(int turn=0;turn<8;turn++){
     int[] nativeMatrix=Bof3RuntimeFeatures.matrix(256,0,turn*512);float[] camera=new float[9];for(int j=0;j<9;j++)camera[j]=nativeMatrix[j]/4096f;
     float[] bounds=Bof3RuntimeFeatures.smokeBounds(original.runtime,camera);check(bounds==Bof3RuntimeFeatures.smokeBounds(original.runtime,camera.clone()),"Immutable native pose envelope cached by camera");
     for(int v=0;v<4;v++){float x=(xyz[v*3]+16448)/8f,z=(xyz[v*3+1]+16448)/8f,h=-xyz[v*3+2]/8f,px=camera[0]*x+camera[1]*z-camera[2]*h,py=camera[3]*x+camera[4]*z-camera[5]*h;check(px>=bounds[0]-.0001f&&px<=bounds[2]+.0001f&&py>=bounds[1]-.0001f&&py<=bounds[3]+.0001f,"Original CPU pose enclosed at every native camera direction");}
    }
    for(int v=0;v<4;v++){check(actual.vertices[v*5]==(xyz[v*3]+16448)/8f,"Exact original smoke X");check(actual.vertices[v*5+1]==-xyz[v*3+2]/8f,"Exact original smoke height");check(actual.vertices[v*5+2]==(xyz[v*3+1]+16448)/8f,"Exact original smoke Z");for(int axis=0;axis<2;axis++)check(((int)actual.vertices[v*5+3+axis]&255)==(uv[v*2+axis]&255),"Exact native GPU UV");}
   }
   check(field.randomSeed==preservedSeed,"Rendering consumes only a private copy of native random state");
  }
  check(!g.hasRemaining(),"All original CPU goldens consumed");System.out.println("PASS "+checks+" native smoke checks; "+cases+" original CPU cases,216quads, all200area records and existing geometry retained");
 }
}