package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import java.io.*;
import java.nio.*;
import java.util.*;

/** Original rising smoke quads with native clock, wind and UV phases. */
final class Bof3SmokeFeatures {
    private Bof3SmokeFeatures() {}
    static void append(Context context,int area,Bof3Geometry.Mesh mesh)throws IOException {
        byte[] data;try(InputStream in=Bof3MapPack.open(context,String.format(Locale.US,"games/breath_of_fire_iii/maps/rendering/smoke/%03d.bin",area));ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] block=new byte[8192];int n;while((n=in.read(block))!=-1)out.write(block,0,n);data=out.toByteArray();}append(data,mesh);
    }
    static void append(byte[] data,Bof3Geometry.Mesh mesh)throws IOException {
        try {
            ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);if(b.getInt()!=0x31533342)throw new IOException("Invalid original smoke header");int materials=b.getInt(),count=b.getInt();if(materials<0||materials>1||count<0||count>256)throw new IOException("Invalid original smoke counts");
            List<Bof3Geometry.Material> all=new ArrayList<>(Arrays.asList(mesh.materials));
            for(int i=0;i<materials;i++){
                Bof3Geometry.Material m=new Bof3Geometry.Material();m.key=b.getShort()&65535;m.row=b.getShort()&65535;m.col=b.getShort()&65535;int colors=b.getShort()&65535;if((colors!=16&&colors!=256)||m.row>=512||m.col+colors>1024)throw new IOException("Invalid smoke palette");m.pixels=new byte[65536];b.get(m.pixels);m.palette=new int[colors];for(int c=0;c<colors;c++)m.palette[c]=b.getShort()&65535;for(byte pixel:m.pixels)if((pixel&255)>=colors)throw new IOException("Invalid smoke texel");
                Bof3Geometry.Material previous=null;for(Bof3Geometry.Material old:all)if(old.key==m.key)previous=old;if(previous==null)all.add(m);else if(previous.row!=m.row||previous.col!=m.col||!Arrays.equals(previous.pixels,m.pixels)||!Arrays.equals(previous.palette,m.palette))throw new IOException("Conflicting native smoke material");
            }
            mesh.materials=all.toArray(new Bof3Geometry.Material[0]);List<Bof3Geometry.Quad> quads=new ArrayList<>(Arrays.asList(mesh.quads));
            for(int source=0;source<count;source++){
                int room=b.getShort()&65535,condition=b.getShort()&65535,col=b.getShort()&65535,row=b.getShort()&65535,height=b.getShort(),material=Bof3RuntimeFeatures.material(mesh,b.getShort()&65535),shade=b.get()&255,blend=b.get()&255;if(col>255||row>255||(blend&~112)!=0)throw new IOException("Invalid native smoke source");
                for(int layer=0;layer<8;layer++){
                    Bof3RuntimeFeatures.Feature f=new Bof3RuntimeFeatures.Feature();f.type=15;f.smokeCol=col;f.smokeRow=row;f.smokeHeight=height;f.smokeLayer=layer;f.smokeOrder=source;f.frames=new Bof3Geometry.Quad[8];
                    for(int phase=0;phase<8;phase++){
                        Bof3Geometry.Quad q=new Bof3Geometry.Quad();q.room=room;q.condition=condition;q.material=material;q.shade=b.get()&255;q.blend=b.get()&255;if(b.getShort()!=0||(q.blend&~112)!=0)throw new IOException("Invalid native smoke frame");q.vertices=new float[20];for(int v=0;v<4;v++)for(int axis=3;axis<5;axis++){float value=b.getFloat();if(!Float.isFinite(value))throw new IOException("Invalid smoke UV");q.vertices[v*5+axis]=value;}f.frames[phase]=q;
                    }
                    Bof3Geometry.Quad q=new Bof3Geometry.Quad();q.room=room;q.condition=condition;q.material=material;q.shade=shade;q.blend=blend;q.vertices=f.frames[0].vertices.clone();q.runtime=f;quads.add(q);
                }
            }
            if(b.hasRemaining())throw new IOException("Trailing original smoke data");mesh.quads=quads.toArray(new Bof3Geometry.Quad[0]);
        }catch(BufferUnderflowException bad){throw new IOException("Incomplete original smoke",bad);}
    }
}
