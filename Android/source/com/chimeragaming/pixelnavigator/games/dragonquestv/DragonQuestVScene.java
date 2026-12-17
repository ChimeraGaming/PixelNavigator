package com.chimeragaming.pixelnavigator.games.dragonquestv;

import java.io.*;
import java.nio.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/** Loads staged native meshes without resampling their geometry or texture pixels. */
public final class DragonQuestVScene {
    public final String id;
    public final List<Mesh> meshes;private List<Mesh> framing;private Map<String,Set<String>> additive=Collections.emptyMap(),subtractive=Collections.emptyMap(),framebufferOnly=Collections.emptyMap();
    private Map<String,Map<String,Palette>> palettes=Collections.emptyMap();
    private final float[] sceneColor;
    private final byte[] nativeLights;
    public final int vertexCount, triangleCount;

    public static final class Mesh {
        public final String name;
        public final List<Part> parts;
        private final DragonQuestVCurves.Curve[] curves;
        Mesh(String name,List<Part> parts,DragonQuestVCurves.Curve[] curves){
            this.name=name;this.parts=Collections.unmodifiableList(parts);this.curves=curves;
        }
        public float[] pose(long tick){
            float[] out=new float[10];for(int i=0;i<10;i++)out[i]=curves[i].fixedAt(tick);return out;
        }
    }
    public static final class Part {
        public final String texture, material;
        public final int vertexCount, indexCount, auxiliaryPackets;
        private final FloatBuffer vertices;
        private final ShortBuffer indices;
        private final Auxiliary[] auxiliary;
        Part(String texture,String material,int verticesCount,int indicesCount,int auxiliary,
                FloatBuffer vertices,ShortBuffer indices,Auxiliary[] packets){
            this.texture=texture;this.material=material;vertexCount=verticesCount;indexCount=indicesCount;
            auxiliaryPackets=auxiliary;this.vertices=vertices;this.indices=indices;this.auxiliary=packets;
        }
        /** Position3, native normal3, UV2, native color4; 48 bytes per vertex. */
        public FloatBuffer vertices(){FloatBuffer out=vertices.asReadOnlyBuffer();out.position(0);return out;}
        public ShortBuffer indices(){ShortBuffer out=indices.asReadOnlyBuffer();out.position(0);return out;}
        public FloatBuffer vertices(float[] weights,FloatBuffer output){
            if(weights==null||auxiliary.length==0)return vertices();
            if(output==null||output.capacity()!=vertexCount*12)throw new IllegalArgumentException("Native animated vertex buffer");
            for(int i=0;i<vertexCount*12;i++)output.put(i,vertices.get(i));boolean normal=false;
            for(Auxiliary packet:auxiliary){
                if(packet.channel>=weights.length)continue;float weight=weights[packet.channel];if(!Float.isFinite(weight))throw new IllegalArgumentException("Native morph weight");if(weight<=0)continue;
                int dimensions=packet.type==2?2:3,component=packet.type==0?0:packet.type==1?3:6;
                for(int i=0;i<packet.indices.length;i++)for(int c=0;c<dimensions;c++){
                    int at=packet.indices[i]*12+component+c;float value=output.get(at)+packet.values[i*dimensions+c]*weight;
                    if(packet.type!=0)value=(int)(value*4096f)/4096f;output.put(at,value);
                }
                normal|=packet.type==1;
            }
            if(normal)for(int i=0;i<vertexCount;i++){
                int at=i*12+3;float x=output.get(at),y=output.get(at+1),z=output.get(at+2),squared=x*x+y*y+z*z;
                float inverse=squared>0?(float)(1/Math.sqrt(squared)):0;
                output.put(at,(int)(x*inverse*4096f)/4096f);output.put(at+1,(int)(y*inverse*4096f)/4096f);output.put(at+2,(int)(z*inverse*4096f)/4096f);
            }
            output.position(0);return output;
        }
    }
    private static final class Auxiliary{
        final int channel,type;final int[] indices;final float[] values;
        Auxiliary(int channel,int type,int[] indices,float[] values){this.channel=channel;this.type=type;this.indices=indices;this.values=values;}
        static Auxiliary read(Reader input,int vertices)throws IOException{
            int key=input.integer(),channel=key&65535,type=key>>>16,uploads=input.count(1024);if(type>2||channel>=4096||uploads!=3)throw new IOException("Native morph layout");
            byte[][] payload=new byte[3][];int[] code=new int[3],count=new int[3];
            for(int i=0;i<3;i++){code[i]=input.integer();count[i]=input.integer();int location=input.integer();payload[i]=input.bytes(input.count(1048576));if((location&1023)!=i+1)throw new IOException("Native morph upload location");}
            if(payload[0].length!=4)throw new IOException("Native morph header");int dimensions=type==2?2:3,n=payload[0][0]&255;
            if(code[0]!=0x66||code[1]!=0x61||code[2]!=(type==0?0x68:type==1?0x69:0x65)||count[0]!=1||count[1]!=n||count[2]!=n||payload[0][1]!=(byte)type||payload[1].length!=((n*2+3)&~3)||payload[2].length!=((n*dimensions*(type==0?4:2)+3)&~3))throw new IOException("Native morph upload bounds");
            int[] indices=new int[n];float[] values=new float[n*dimensions];ByteBuffer index=ByteBuffer.wrap(payload[1]).order(ByteOrder.LITTLE_ENDIAN),data=ByteBuffer.wrap(payload[2]).order(ByteOrder.LITTLE_ENDIAN);
            int origin=type==0?2:type==1?3:5;
            for(int i=0;i<n;i++){int raw=index.getShort()&65535;if(raw<origin||(raw-origin)%4!=0||(raw-origin)/4>=vertices)throw new IOException("Native morph vertex index");indices[i]=(raw-origin)/4;for(int c=0;c<dimensions;c++){float value=type==0?data.getFloat():data.getShort()/4096f;if(!Float.isFinite(value))throw new IOException("Native morph delta");values[i*dimensions+c]=value;}}
            return new Auxiliary(channel,type,indices,values);
        }
    }
    private DragonQuestVScene(String id,List<Mesh> meshes,float[] colors,byte[] lights,int vertices,int triangles){
        this.id=id;this.meshes=Collections.unmodifiableList(meshes);framing=this.meshes;sceneColor=colors;nativeLights=lights;
        vertexCount=vertices;triangleCount=triangles;
    }
    public DragonQuestVScene bindInstances(List<String> names)throws IOException {
        if(names.size()!=meshes.size())throw new IOException("Native instance binding count");
        Map<String,Mesh> poses=new HashMap<>();for(Mesh mesh:meshes)if(poses.put(mesh.name,mesh)!=null)throw new IOException("Duplicate native instance name");
        Set<String> seen=new HashSet<>();List<Mesh> bound=new ArrayList<>();
        for(int i=0;i<names.size();i++){String name=names.get(i);Mesh pose=poses.get(name);if(pose==null||!seen.add(name))throw new IOException("Native geometry instance binding");bound.add(new Mesh(name,meshes.get(i).parts,pose.curves));}
        return new DragonQuestVScene(id,bound,sceneColor,nativeLights,vertexCount,triangleCount);
    }
    public void useAdditiveMaterials(Map<String,Set<String>> materials)throws IOException {
        Map<String,Set<String>> remaining=new HashMap<>(materials),validated=new HashMap<>();
        for(Mesh mesh:meshes){Set<String> names=remaining.remove(mesh.name);if(names==null)continue;Set<String> found=new HashSet<>();for(Part part:mesh.parts)if(names.contains(part.material))found.add(part.material);if(!found.equals(names))throw new IOException("Native additive material binding");validated.put(mesh.name,Collections.unmodifiableSet(new HashSet<>(names)));}
        if(!remaining.isEmpty())throw new IOException("Native additive instance binding");additive=Collections.unmodifiableMap(validated);
    }
    public void useSubtractiveMaterials(Map<String,Set<String>> materials)throws IOException {
        Map<String,Set<String>> remaining=new HashMap<>(materials),validated=new HashMap<>();
        for(Mesh mesh:meshes){Set<String> names=remaining.remove(mesh.name);if(names==null)continue;Set<String> found=new HashSet<>();for(Part part:mesh.parts)if(names.contains(part.material)){if(isAdditive(mesh,part))throw new IOException("Conflicting native blend binding");found.add(part.material);}if(!found.equals(names))throw new IOException("Native subtractive material binding");validated.put(mesh.name,Collections.unmodifiableSet(new HashSet<>(names)));}
        if(!remaining.isEmpty())throw new IOException("Native subtractive instance binding");subtractive=Collections.unmodifiableMap(validated);
    }
    public void useFramebufferOnlyMaterials(Map<String,Set<String>> materials)throws IOException{
        Map<String,Set<String>> remaining=new HashMap<>(materials),validated=new HashMap<>();
        for(Mesh mesh:meshes){Set<String> names=remaining.remove(mesh.name);if(names==null)continue;Set<String> found=new HashSet<>();for(Part part:mesh.parts)if(names.contains(part.material))found.add(part.material);if(!found.equals(names))throw new IOException("Native framebuffer-only material binding");validated.put(mesh.name,Collections.unmodifiableSet(new HashSet<>(names)));}
        if(!remaining.isEmpty())throw new IOException("Native framebuffer-only instance binding");framebufferOnly=Collections.unmodifiableMap(validated);
    }
    public static final class Palette{
        public final String texture,index;public final int width,height,colors;
        public Palette(String texture,String index,int width,int height,int colors)throws IOException{if(!texture.matches("[0-9a-f]{64}")||!index.matches("[0-9a-f]{64}")||width<1||height<1||width>4096||height>4096||(colors!=16&&colors!=256))throw new IOException("Native indexed palette binding");this.texture=texture;this.index=index;this.width=width;this.height=height;this.colors=colors;}
    }
    public void usePalettes(Map<String,Map<String,Palette>> values)throws IOException{
        Map<String,Map<String,Palette>> remaining=new HashMap<>(values),validated=new HashMap<>();for(Mesh mesh:meshes){Map<String,Palette> materials=remaining.remove(mesh.name);if(materials==null)continue;Set<String> found=new HashSet<>();for(Part part:mesh.parts){Palette palette=materials.get(part.material);if(palette!=null){if(!palette.texture.equals(part.texture))throw new IOException("Native palette texture identity");found.add(part.material);}}if(!found.equals(materials.keySet()))throw new IOException("Native palette material binding");validated.put(mesh.name,Collections.unmodifiableMap(new HashMap<>(materials)));}if(!remaining.isEmpty())throw new IOException("Native palette instance binding");palettes=Collections.unmodifiableMap(validated);
    }
    public Palette palette(Mesh mesh,Part part){Map<String,Palette> values=palettes.get(mesh.name);return values==null?null:values.get(part.material);}
    public boolean isFramebufferOnly(Mesh mesh,Part part){Set<String> names=framebufferOnly.get(mesh.name);return names!=null&&names.contains(part.material);}
    public boolean isSubtractive(Mesh mesh,Part part){Set<String> names=subtractive.get(mesh.name);return names!=null&&names.contains(part.material);}
    public boolean isAdditive(Mesh mesh,Part part){Set<String> names=additive.get(mesh.name);return names!=null&&names.contains(part.material);}
    public List<Mesh> framingMeshes(){return framing;}
    public void useFramingInstances(Set<String> names)throws IOException{List<Mesh> found=new ArrayList<>();for(Mesh mesh:meshes)if(names.contains(mesh.name))found.add(mesh);if(found.size()!=names.size()||found.isEmpty())throw new IOException("Native framing instance");framing=Collections.unmodifiableList(found);}
    public float[] sceneColor(){return sceneColor.clone();}
    public byte[] nativeLights(){return nativeLights.clone();}

    private static final class Reader {
        final DataInputStream in;long total;
        Reader(InputStream stream){in=new DataInputStream(new BufferedInputStream(stream,16384));}
        byte[] bytes(int n)throws IOException {
            if(n<0||n>16777216||total+n>67108864)throw new IOException("Native scene bounds");
            byte[] out=new byte[n];in.readFully(out);total+=n;return out;
        }
        int integer()throws IOException {byte[] b=bytes(4);return (b[0]&255)|((b[1]&255)<<8)|((b[2]&255)<<16)|(b[3]<<24);}
        int count(int maximum)throws IOException {int n=integer();if(n<0||n>maximum)throw new IOException("Native scene count");return n;}
        int half()throws IOException {byte[] b=bytes(2);return (b[0]&255)|((b[1]&255)<<8);}
        String name(int maximum)throws IOException {
            int length=half();if(length>maximum)throw new IOException("Native name bounds");
            byte[] raw=bytes(length);for(byte b:raw)if(b<32||b>126)throw new IOException("Native name encoding");
            return new String(raw,StandardCharsets.US_ASCII);
        }
        float number()throws IOException {float n=Float.intBitsToFloat(integer());if(!Float.isFinite(n))throw new IOException("Nonfinite native value");return n;}
    }
    public static DragonQuestVScene read(InputStream stream)throws IOException {
        Reader input=new Reader(stream);
        if(input.integer()!=0x53355144||input.integer()!=1)throw new IOException("Unsupported native scene format");
        int meshCount=input.count(4096);if(meshCount==0)throw new IOException("Empty native scene");
        String id=input.name(128);if(!id.matches("[a-z0-9_]+_[0-9]+"))throw new IOException("Native scene ID");
        float[] colors=new float[4];for(int i=0;i<4;i++)colors[i]=input.number();
        int lightCount=input.count(4096);byte[] lights=input.bytes(lightCount*80);List<Mesh> meshes=new ArrayList<>();int totalVertices=0,totalIndices=0;
        for(int m=0;m<meshCount;m++){
            String name=input.name(128);DragonQuestVCurves.Curve[] curves=new DragonQuestVCurves.Curve[10];
            for(int c=0;c<10;c++){
                int bytes=input.count(1048576);byte[] raw=input.bytes(bytes);
                try{curves[c]=DragonQuestVCurves.read(raw,0,raw.length);if(curves[c].nativeBytes!=raw.length)throw new IllegalArgumentException("Curve tail");}
                catch(IllegalArgumentException error){throw new IOException("Native motion encoding",error);}
            }
            int partCount=input.count(65536);List<Part> parts=new ArrayList<>();
            for(int p=0;p<partCount;p++){
                String texture=input.name(64);if(!texture.isEmpty()&&!texture.matches("[0-9a-f]{64}"))throw new IOException("Native texture ID");
                String material=input.name(128);int vertexCount=input.count(256),indexCount=input.count(762),auxiliary=input.count(65535);
                if(vertexCount==0||indexCount%3!=0||indexCount>Math.max(0,vertexCount-2)*3)throw new IOException("Native triangle bounds");
                if(totalVertices>1500000-vertexCount)throw new IOException("Native vertex limit");
                byte[] raw=input.bytes(vertexCount*28);ByteBuffer source=ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN);
                FloatBuffer vertices=ByteBuffer.allocateDirect(vertexCount*48).order(ByteOrder.nativeOrder()).asFloatBuffer();
                for(int i=0;i<vertexCount;i++){
                    float x=source.getFloat(),y=source.getFloat(),z=source.getFloat();
                    if(!Float.isFinite(x)||!Float.isFinite(y)||!Float.isFinite(z))throw new IOException("Nonfinite native vertex");
                    vertices.put(x).put(y).put(z);float nx=source.getShort()/4096f,ny=source.getShort()/4096f,nz=source.getShort()/4096f;
                    int red=source.get()&255,green=source.get()&255,blue=source.get()&255,alpha=source.get()&255;
                    float u=source.getShort()/4096f,v=source.getShort()/4096f;source.getShort();
                    vertices.put(nx).put(ny).put(nz).put(u).put(v).put(red/128f).put(green/128f).put(blue/128f).put(alpha/128f);
                }
                vertices.position(0);ShortBuffer indices=ByteBuffer.allocateDirect(indexCount*2).order(ByteOrder.nativeOrder()).asShortBuffer();
                for(int i=0;i<indexCount;i++){int index=input.half();if(index>=vertexCount)throw new IOException("Native vertex index");indices.put((short)index);}indices.position(0);
                Auxiliary[] packets=new Auxiliary[auxiliary];for(int a=0;a<auxiliary;a++)packets[a]=Auxiliary.read(input,vertexCount);
                parts.add(new Part(texture,material,vertexCount,indexCount,auxiliary,vertices,indices,packets));totalVertices+=vertexCount;totalIndices+=indexCount;
            }
            meshes.add(new Mesh(name,parts,curves));
        }
        if(input.in.read()!=-1)throw new IOException("Native scene trailing bytes");
        return new DragonQuestVScene(id,meshes,colors,lights,totalVertices,totalIndices/3);
    }
}
