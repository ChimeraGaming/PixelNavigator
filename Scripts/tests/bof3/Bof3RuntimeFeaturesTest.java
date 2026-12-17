package com.chimeragaming.pixelnavigator.games.breathoffireiii;
import java.io.*;import java.nio.*;import java.nio.file.*;import java.util.*;
public final class Bof3RuntimeFeaturesTest {
 static int checks;static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
 static ByteBuffer read(Path p)throws Exception{return ByteBuffer.wrap(Files.readAllBytes(p)).order(ByteOrder.LITTLE_ENDIAN);}
 static float[] project(float[] matrix,float[] xyz,int vertex){int i=vertex*5;return new float[]{matrix[0]*xyz[i]+matrix[1]*xyz[i+2]-matrix[2]*xyz[i+1],matrix[3]*xyz[i]+matrix[4]*xyz[i+2]-matrix[5]*xyz[i+1],matrix[6]*xyz[i]+matrix[7]*xyz[i+2]-matrix[8]*xyz[i+1]};}
 public static void main(String[] args)throws Exception {
  Path root=Paths.get(args[0]),base=root.resolve("build/no-preview-053/bof3");Bof3RuntimeFeatures.setTrig(Files.readAllBytes(base.resolve("native-rotation-table.bin")));ByteBuffer matrices=read(base.resolve("native-rotation-matrix-goldens.bin"));check(matrices.getInt()==0x4d523342,"Original matrix golden format");int matrixCases=matrices.getInt();
  for(int i=0;i<matrixCases;i++){int x=matrices.getShort(),y=matrices.getShort(),z=matrices.getShort();int[] actual=Bof3RuntimeFeatures.matrix(x,y,z);for(int v:actual)check(v==matrices.getShort(),"Exact native fixed-point matrix");}
  Map<Integer,List<Bof3Geometry.Quad>> rotations=new HashMap<>(),billboards=new HashMap<>();int materialCount=0,rotationCount=0,billboardCount=0;
  for(int area=0;area<200;area++) {
   Bof3Geometry.Mesh mesh=Bof3NativeFeaturesTest.original(root.resolve(String.format("build/issues/bof3/rebuilt/maps/rendering/geometry/%03d.bin",area)));Bof3Geometry.appendFeatures(Files.readAllBytes(base.resolve(String.format("native-feature-stage/maps/rendering/features/%03d.bin",area))),mesh);int before=mesh.quads.length,materials=mesh.materials.length;Bof3Geometry.Quad[] original=mesh.quads.clone();
   Bof3RuntimeFeatures.append(Files.readAllBytes(base.resolve(String.format("runtime-feature-stage/maps/rendering/runtime/%03d.bin",area))),mesh);materialCount+=mesh.materials.length-materials;List<Bof3Geometry.Quad> r=new ArrayList<>(),b=new ArrayList<>();
   for(int i=0;i<before;i++)check(mesh.quads[i]==original[i],"All existing native geometry preserved");for(int i=before;i<mesh.quads.length;i++){Bof3Geometry.Quad q=mesh.quads[i];check(q.runtime!=null,"Native object binding");if(q.runtime.type==0x22)r.add(q);else b.add(q);}rotations.put(area,r);billboards.put(area,b);rotationCount+=r.size();billboardCount+=b.size();
  }
  check(materialCount==87&&rotationCount==266&&billboardCount==1156,"Complete original runtime data counts");Bof3FieldState.Frame field=new Bof3FieldState.Frame(0,0,new byte[0],new byte[288],0,new byte[0]);float[] camera=Bof3Geometry.camera(null);
  ByteBuffer rg=read(base.resolve("native-runtime-rotation-goldens.bin"));check(rg.getInt()==0x47523342,"Original rotating-object goldens");int rotationCases=rg.getInt();
  for(int i=0;i<rotationCases;i++){int area=rg.getInt(),index=rg.getInt();field.clock=rg.getInt();Bof3Geometry.Quad source=rotations.get(area).get(index),q=Bof3RuntimeFeatures.resolve(source,camera,field);for(int v=0;v<4;v++)for(int axis=0;axis<3;axis++)check(Math.abs(q.vertices[v*5+axis]-rg.getFloat())<=.00015f,"Exact native local geometry and rotation binding");check(source.runtime.type==0x22,"Original rotating source retained");}
  ByteBuffer bg=read(base.resolve("native-runtime-billboard-goldens.bin"));check(bg.getInt()==0x47423342,"Original billboard goldens");int billboardCases=bg.getInt();
  for(int i=0;i<billboardCases;i++){
   int area=bg.getInt(),index=bg.getInt();Bof3Geometry.Quad source=billboards.get(area).get(index);float[] anchor={bg.getFloat(),bg.getFloat(),bg.getFloat()};byte[] offsets=new byte[4];bg.get(offsets);int entry=bg.getInt();short[] xy=new short[8];for(int j=0;j<8;j++)xy[j]=bg.getShort();byte[] uv=new byte[8];bg.get(uv);
   for(int j=0;j<3;j++)check(source.runtime.anchor[j]==anchor[j],"Original native object anchor");check(Arrays.equals(source.runtime.offsets[0],offsets),"Original native source dimensions");
   for(int turn=0;turn<8;turn++){
    field.camera=new byte[18];int[] nativeCamera=Bof3RuntimeFeatures.matrix(256,0,turn*512);for(int j=0;j<9;j++){field.camera[j*2]=(byte)nativeCamera[j];field.camera[j*2+1]=(byte)(nativeCamera[j]>>8);}camera=Bof3Geometry.camera(field);field.clock=-1;Bof3Geometry.Quad q=Bof3RuntimeFeatures.resolve(source,camera,field);
    float[] a={anchor[0],anchor[1],anchor[2],0,0};float[] origin=project(camera,a,0);
    for(int vertex=0;vertex<4;vertex++){float[] point=project(camera,q.vertices,vertex);double x=160+(point[0]-origin[0])/1.41421356*8*1000/(4*1024),y=120+(point[1]-origin[1])/1.41421356*8*1000/(4*1024);check(Math.abs(x-xy[vertex*2])<2.1&&Math.abs(y-xy[vertex*2+1])<2.1,"Original native GPU rectangle with expected orthographic quantization");check(Math.abs(point[2]-origin[2])<.001,"Native screen-facing depth retained");check(((int)q.vertices[vertex*5+3]&255)==(uv[vertex*2]&255)&&((int)q.vertices[vertex*5+4]&255)==(uv[vertex*2+1]&255),"Original native texture UV corners");}
   }
  }
  field.camera=new byte[18];for(int row=0;row<3;row++){field.camera[row*6]=0;field.camera[row*6+1]=16;}check(Arrays.equals(Bof3Geometry.camera(field),Bof3Geometry.camera(null)),"Incomplete singular camera uses original valid basis");
  for(byte[] invalid:new byte[][]{new byte[0],new byte[16],ByteBuffer.allocate(16).order(ByteOrder.LITTLE_ENDIAN).putInt(0x31523342).putInt(-1).putInt(0).putInt(0).array()}){Bof3Geometry.Mesh mesh=new Bof3Geometry.Mesh();mesh.materials=new Bof3Geometry.Material[0];mesh.quads=new Bof3Geometry.Quad[0];try{Bof3RuntimeFeatures.append(invalid,mesh);throw new AssertionError("Invalid original runtime data accepted");}catch(IOException expected){checks++;}}
  System.out.println("PASS "+checks+" original runtime checks; "+matrixCases+" native matrices, "+rotationCases+" native rotating cases, "+billboardCases+" original billboard packets across eight camera directions; all200areas retained");
 }
}
