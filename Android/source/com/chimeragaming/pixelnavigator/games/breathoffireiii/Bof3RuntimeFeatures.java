package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import java.io.*;
import java.nio.*;
import java.util.*;

/** Original field-object geometry, native frame timing and fixed-point rotations. */
final class Bof3RuntimeFeatures {
    private static volatile short[] trig;
    static final class Feature {
        int type,period,smokeCol,smokeRow,smokeHeight,smokeLayer,smokeOrder;float[] anchor;int[] velocity,rotation,local,ends;Bof3Geometry.Quad[] frames;byte[][] offsets;volatile SmokeEnvelope smokeEnvelope;
    }
    private static final class SmokeEnvelope {
        final float[] camera,bounds;
        SmokeEnvelope(float[] camera,float[] bounds){this.camera=camera.clone();this.bounds=bounds;}
    }
    private static void smokeVertices(Feature f,int phase,int wind,int jitter,float[] vertices) {
        int layer=f.smokeLayer,radius=32*(layer+1)+phase*4+jitter,drift=(phase+layer*8)*wind/10;
        int cx=(f.smokeCol-129)*128,cz=(f.smokeRow-128)*128,y=-f.smokeHeight/2-phase*8-layer*64;
        for(int v=0;v<4;v++){int x=(short)(cx+((v&1)!=0?radius:-radius)+drift),z=(short)(cz+((v&2)!=0?radius:-radius)-drift);vertices[v*5]=(x+16448)/8f;vertices[v*5+1]=-(short)y/8f;vertices[v*5+2]=(z+16448)/8f;}
    }
    static float[] smokeBounds(Feature f,float[] camera) {
        SmokeEnvelope cached=f.smokeEnvelope;if(cached!=null&&Arrays.equals(cached.camera,camera))return cached.bounds;
        float[] bounds={Float.MAX_VALUE,Float.MAX_VALUE,-Float.MAX_VALUE,-Float.MAX_VALUE},vertices=new float[20];
        // Bound every native phase and the extrema of native wind and jitter.
        // The current original pose is still used when drawing the smoke.
        for(int phase=0;phase<8;phase++)for(int wind=0;wind<=16;wind+=16)for(int jitter=0;jitter<=3;jitter+=3){
            smokeVertices(f,phase,wind,jitter,vertices);
            for(int v=0;v<4;v++){int at=v*5;float x=camera[0]*vertices[at]+camera[1]*vertices[at+2]-camera[2]*vertices[at+1],y=camera[3]*vertices[at]+camera[4]*vertices[at+2]-camera[5]*vertices[at+1];bounds[0]=Math.min(bounds[0],x);bounds[1]=Math.min(bounds[1],y);bounds[2]=Math.max(bounds[2],x);bounds[3]=Math.max(bounds[3],y);}
        }
        f.smokeEnvelope=new SmokeEnvelope(camera,bounds);return bounds;
    }
    private Bof3RuntimeFeatures() {}
    static byte[] read(Context context,String name)throws IOException {
        try(InputStream input=Bof3MapPack.open(context,"games/breath_of_fire_iii/maps/rendering/runtime/"+name);ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];int count;while((count=input.read(buffer))!=-1)out.write(buffer,0,count);return out.toByteArray();
        }
    }
    static void append(Context context,int area,Bof3Geometry.Mesh mesh)throws IOException {
        if(trig==null)setTrig(read(context,"native_trig.bin"));
        append(read(context,String.format(Locale.US,"%03d.bin",area)),mesh);
    }
    static synchronized void setTrig(byte[] data)throws IOException {
        if(data.length!=16384)throw new IOException("Invalid native rotation table");
        short[] values=new short[8192];ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);for(int i=0;i<values.length;i++)values[i]=b.getShort();
        if(values[0]!=0||values[1]!=4096||values[2048]!=4096||values[2049]!=0)throw new IOException("Invalid original rotation values");trig=values;
    }
    private static float[] floats(ByteBuffer b,int count)throws IOException {
        float[] result=new float[count];for(int i=0;i<count;i++){result[i]=b.getFloat();if(!Float.isFinite(result[i]))throw new IOException("Invalid native coordinate");}return result;
    }
    static int material(Bof3Geometry.Mesh mesh,int key)throws IOException {
        for(int i=0;i<mesh.materials.length;i++)if(mesh.materials[i].key==key)return i;
        throw new IOException("Missing original runtime material");
    }
    private static Bof3Geometry.Quad quad(ByteBuffer b,Bof3Geometry.Mesh mesh,int room,int condition)throws IOException {
        Bof3Geometry.Quad q=new Bof3Geometry.Quad();q.room=room;q.condition=condition;q.material=material(mesh,b.getShort()&65535);q.shade=b.get()&255;q.blend=b.get()&255;
        if((q.blend&~112)!=0)throw new IOException("Invalid original object blending");q.vertices=new float[20];return q;
    }
    private static void uv(ByteBuffer b,Bof3Geometry.Quad q)throws IOException {
        for(int vertex=0;vertex<4;vertex++)for(int axis=3;axis<5;axis++){float value=b.getFloat();if(!Float.isFinite(value))throw new IOException("Invalid native object UV");q.vertices[vertex*5+axis]=value;}
    }
    static void append(byte[] data,Bof3Geometry.Mesh mesh)throws IOException {
        try {
            ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);if(b.getInt()!=0x31523342)throw new IOException("Invalid native runtime header");
            int materials=b.getInt(),rotating=b.getInt(),billboards=b.getInt();if(materials<0||materials>128||rotating<0||rotating>8192||billboards<0||billboards>8192)throw new IOException("Invalid native runtime counts");
            Bof3Geometry.Material[] all=Arrays.copyOf(mesh.materials,mesh.materials.length+materials);Set<Integer> keys=new HashSet<>();for(Bof3Geometry.Material m:mesh.materials)keys.add(m.key);
            for(int i=mesh.materials.length;i<all.length;i++) {
                Bof3Geometry.Material m=new Bof3Geometry.Material();m.key=b.getShort()&65535;m.row=b.getShort()&65535;m.col=b.getShort()&65535;int colors=b.getShort()&65535;
                if(!keys.add(m.key)||m.row>=512||m.col+colors>1024||(colors!=16&&colors!=256))throw new IOException("Invalid original runtime palette");
                m.pixels=new byte[65536];b.get(m.pixels);m.palette=new int[colors];for(int c=0;c<colors;c++)m.palette[c]=b.getShort()&65535;for(byte pixel:m.pixels)if((pixel&255)>=colors)throw new IOException("Invalid original runtime texel");all[i]=m;
            }
            mesh.materials=all;List<Bof3Geometry.Quad> quads=new ArrayList<>(Arrays.asList(mesh.quads));
            for(int i=0;i<rotating;i++) {
                int room=b.getShort()&65535,condition=b.getShort()&65535;Bof3Geometry.Quad q=quad(b,mesh,room,condition);Feature f=new Feature();f.type=0x22;f.anchor=floats(b,3);f.velocity=new int[3];f.rotation=new int[3];f.local=new int[12];
                for(int a=0;a<3;a++){f.velocity[a]=b.getShort()&65535;if(f.velocity[a]>1023)throw new IOException("Invalid native angular velocity");}
                for(int a=0;a<3;a++){f.rotation[a]=b.getShort()&65535;if(f.rotation[a]>1023)throw new IOException("Invalid native rotation");}
                for(int a=0;a<12;a++){f.local[a]=b.getShort();if(f.local[a]<-512||f.local[a]>511)throw new IOException("Invalid native local vertex");}
                uv(b,q);q.runtime=f;quads.add(q);
            }
            for(int i=0;i<billboards;i++) {
                int room=b.getShort()&65535,condition=b.getShort()&65535,period=b.getShort()&65535,count=b.getShort()&65535;if(period==0||count==0||count>256)throw new IOException("Invalid native object timing");
                Feature f=new Feature();f.type=0x27;f.period=period;f.anchor=floats(b,3);f.frames=new Bof3Geometry.Quad[count];f.ends=new int[count];f.offsets=new byte[count][4];int previous=0;
                for(int j=0;j<count;j++) {
                    int end=b.getShort()&65535;if(end<=previous||end>period)throw new IOException("Invalid native object frame duration");Bof3Geometry.Quad q=quad(b,mesh,room,condition);b.get(f.offsets[j]);if(b.getShort()!=0)throw new IOException("Invalid native object padding");uv(b,q);f.frames[j]=q;f.ends[j]=end;previous=end;
                }
                if(previous!=period)throw new IOException("Incomplete native object period");Bof3Geometry.Quad q=copy(f.frames[0]);q.runtime=f;quads.add(q);
            }
            if(b.hasRemaining())throw new IOException("Trailing native runtime data");mesh.quads=quads.toArray(new Bof3Geometry.Quad[0]);
        }catch(BufferUnderflowException bad){throw new IOException("Incomplete native runtime objects",bad);}
    }
    static int[] matrix(int x,int y,int z) {
        short[] t=trig;if(t==null)throw new IllegalStateException("Original rotation table not loaded");x=(x&4095)*2;y=(y&4095)*2;z=(z&4095)*2;int sx=t[x],cx=t[x+1],sy=t[y],cy=t[y+1],sz=t[z],cz=t[z+1],ny=-sy,a=(cz*ny)>>12,d=(sz*ny)>>12;
        return new int[]{(cz*cy)>>12,(-sz*cy)>>12,sy,((sz*cx)>>12)-((a*sx)>>12),((cz*cx)>>12)+((d*sx)>>12),(-cy*sx)>>12,((sz*sx)>>12)+((a*cx)>>12),((cz*sx)>>12)-((d*cx)>>12),(cy*cx)>>12};
    }
    private static int phase(Feature f,int clock) {long tick=(clock&0xffffffffL)%f.period;for(int i=0;i<f.ends.length;i++)if(tick<f.ends[i])return i;return f.ends.length-1;}
    static int phaseKey(Feature f,Bof3FieldState.Frame field) {
        int clock=field==null?0:field.clock;if(f.type==0x0f)return(clock&8191)^(field!=null&&field.randomValid?field.randomSeed*31:0);if(f.type==0x27)return phase(f,clock);
        return(f.velocity[0]|f.velocity[1]|f.velocity[2])==0?0:clock&1023;
    }
    private static Bof3Geometry.Quad copy(Bof3Geometry.Quad source) {
        Bof3Geometry.Quad q=new Bof3Geometry.Quad();q.room=source.room;q.condition=source.condition;q.material=source.material;q.shade=source.shade;q.blend=source.blend;q.vertices=source.vertices.clone();return q;
    }
    static Bof3Geometry.Quad resolve(Bof3Geometry.Quad source,float[] camera,Bof3FieldState.Frame field) {
        Feature f=source.runtime;int clock=field==null?0:field.clock;Bof3Geometry.Quad q;
        if(f.type==0x0f) {
            int phase=clock&7,wind=Math.abs(16-((clock&8191)>>>8)),layer=f.smokeLayer,jitter=0;
            if(field!=null&&field.randomValid){int seed=field.randomSeed;for(int n=0;n<f.smokeOrder*8+layer+1;n++)seed=seed*1103515245+12345;jitter=(seed>>>16)&3;}
            q=copy(f.frames[phase]);smokeVertices(f,phase,wind,jitter,q.vertices);
        }else if(f.type==0x22) {
            q=copy(source);int tick=clock&1023;int[] m=matrix((f.velocity[0]*tick+f.rotation[0])*4,(f.velocity[1]*tick+f.rotation[1])*4,(f.velocity[2]*tick+f.rotation[2])*4);
            for(int v=0;v<4;v++){int at=v*3,x=f.local[at],y=f.local[at+1],z=f.local[at+2];float xx=(m[0]*x+m[1]*y+m[2]*z)/32768f,yy=(m[3]*x+m[4]*y+m[5]*z)/32768f,zz=(m[6]*x+m[7]*y+m[8]*z)/32768f;q.vertices[v*5]=f.anchor[0]+xx;q.vertices[v*5+1]=f.anchor[1]-zz;q.vertices[v*5+2]=f.anchor[2]+yy;}
        }else {
            int frame=phase(f,clock);q=copy(f.frames[frame]);byte[] offset=f.offsets[frame];double a=camera[0],b=camera[1],c=camera[2],d=camera[3],e=camera[4],g=camera[5],h=camera[6],i=camera[7],j=camera[8],det=a*(e*j-g*i)-b*(d*j-g*h)+c*(d*i-e*h);
            if(Math.abs(det)<.000001)throw new IllegalStateException("Invalid native camera basis");
            for(int v=0;v<4;v++){double x=(-offset[0]+((v&1)!=0?offset[1]:0))*0.5625*1.41421356,y=(-offset[2]+((v&2)!=0?offset[3]:0))*0.5625*1.41421356;double xx=((e*j-g*i)*x+(c*i-b*j)*y)/det,yy=((g*h-d*j)*x+(a*j-c*h)*y)/det,zz=((d*i-e*h)*x+(b*h-a*i)*y)/det;q.vertices[v*5]=f.anchor[0]+(float)xx;q.vertices[v*5+1]=f.anchor[1]-(float)zz;q.vertices[v*5+2]=f.anchor[2]+(float)yy;}
        }
        return q;
    }
}
