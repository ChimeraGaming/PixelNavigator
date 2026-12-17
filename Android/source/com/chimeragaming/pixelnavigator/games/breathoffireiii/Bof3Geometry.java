package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.PointF;
import java.io.*;
import java.nio.*;
import java.util.*;

/** Reproject disc geometry with the game's sampled camera and palette clock. */
public final class Bof3Geometry {
    private Bof3Geometry() {}
    static final class Material { int key,row,col; byte[] pixels; int[] palette; }
    static final class Quad { int room,condition,material,shade,blend; float[] vertices; int[] colors; Quad[] frames; int period; int[] ends; Bof3RuntimeFeatures.Feature runtime; }
    static final class Step { int tick,row,col; int[] palette; }
    static final class Cycle { int period,condition; Step[] steps; }
    static final class Mesh { Material[] materials; Quad[] quads; Cycle[] cycles; }
    static final class Rendered {
        Bitmap image; float minX,minY,scale; float[] camera;
        PointF point(float x,float y,float height) {
            return new PointF((projectX(camera,x*16,y*16,height)-minX)*scale+16,
                    (projectY(camera,x*16,y*16,height)-minY)*scale+16);
        }
        float depth(float x,float y,float height) { return projectDepth(camera,x*16,y*16,height); }
    }
    static Mesh load(Context context,int area)throws IOException {
        byte[] data;
        try(InputStream in=Bof3MapPack.open(context,String.format(Locale.US,"games/breath_of_fire_iii/maps/rendering/geometry/%03d.bin",area));
                ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];int n;while((n=in.read(buffer))>=0)out.write(buffer,0,n);data=out.toByteArray();
        }
        try {
            ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
            if(b.getInt()!=0x31473342)throw new IOException("Invalid original geometry header");
            int materials=b.getInt(),quads=b.getInt(),cycles=b.getInt();
            if(materials<0||materials>128||quads<0||quads>100000||cycles<0||cycles>4096)throw new IOException("Invalid geometry counts");
            Mesh mesh=new Mesh();mesh.materials=new Material[materials];mesh.quads=new Quad[quads];mesh.cycles=new Cycle[cycles];
            for(int i=0;i<materials;i++) {
                Material m=new Material();m.key=b.getShort()&65535;m.row=b.getShort()&65535;m.col=b.getShort()&65535;int colors=b.getShort()&65535;
                if(colors!=16&&colors!=256)throw new IOException("Invalid palette size");
                m.pixels=new byte[65536];b.get(m.pixels);m.palette=palette(b,colors);mesh.materials[i]=m;
            }
            for(int i=0;i<quads;i++) {
                Quad q=new Quad();q.room=b.getShort()&65535;q.condition=b.getShort()&65535;q.material=b.getShort()&65535;
                q.shade=b.get()&255;q.blend=b.get()&255;if(q.material>=materials)throw new IOException("Invalid texture reference");
                q.vertices=new float[20];for(int k=0;k<20;k++)q.vertices[k]=b.getFloat();mesh.quads[i]=q;
            }
            for(int i=0;i<cycles;i++) {
                Cycle c=new Cycle();c.period=b.getShort()&65535;c.condition=b.getShort()&65535;int steps=b.getInt();
                if(c.period==0||steps<1||steps>256)throw new IOException("Invalid palette cycle");c.steps=new Step[steps];
                for(int k=0;k<steps;k++) {
                    Step s=new Step();s.tick=b.getShort()&65535;s.row=b.getShort()&65535;s.col=b.getShort()&65535;int colors=b.getShort()&65535;
                    if(colors!=16)throw new IOException("Invalid palette copy");s.palette=palette(b,colors);c.steps[k]=s;
                }
                mesh.cycles[i]=c;
            }
            if(b.hasRemaining())throw new IOException("Trailing original geometry data");appendFeatures(context,area,mesh);Bof3RuntimeFeatures.append(context,area,mesh);Bof3SmokeFeatures.append(context,area,mesh);return mesh;
        } catch(BufferUnderflowException error){throw new IOException("Incomplete original geometry",error);}
    }
    private static void appendFeatures(Context context,int area,Mesh mesh)throws IOException {
        byte[] data;
        try(InputStream input=Bof3MapPack.open(context,String.format(Locale.US,"games/breath_of_fire_iii/maps/rendering/features/%03d.bin",area));ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[4096];int count;while((count=input.read(buffer))!=-1)out.write(buffer,0,count);data=out.toByteArray();
        }
        appendFeatures(data,mesh);
    }
    static void appendFeatures(byte[] data,Mesh mesh)throws IOException {
        try {
            ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
            if(b.getInt()!=0x32463342)throw new IOException("Invalid native feature header");
            int count=b.getInt(),animations=b.getInt();if(count<0||count>8192||animations<0||animations>mesh.quads.length||b.remaining()<count*72)throw new IOException("Invalid native feature length");
            Quad[] quads=Arrays.copyOf(mesh.quads,mesh.quads.length+count);
            for(int i=mesh.quads.length;i<quads.length;i++) {
                Quad q=new Quad();q.room=b.getShort()&65535;q.condition=b.getShort()&65535;q.blend=b.getInt();q.material=-1;q.shade=128;
                if((q.blend&~112)!=0)throw new IOException("Invalid native blend mode");
                q.vertices=new float[20];for(int vertex=0;vertex<4;vertex++)for(int axis=0;axis<3;axis++){float value=b.getFloat();if(!Float.isFinite(value))throw new IOException("Invalid native vertex");q.vertices[vertex*5+axis]=value;}
                q.colors=new int[4];for(int vertex=0;vertex<4;vertex++){q.colors[vertex]=b.getInt();if((q.colors[vertex]&0xff000000)!=0)throw new IOException("Invalid native color");}
                quads[i]=q;
            }
            Set<Integer> bindings=new HashSet<>();
            for(int i=0;i<animations;i++) {
                int index=b.getInt(),period=b.getShort()&65535,frames=b.getShort()&65535,room=b.getShort()&65535,condition=b.getShort()&65535;
                if(index<0||index>=mesh.quads.length||!bindings.add(index)||period==0||frames==0||frames>256||b.remaining()<48+frames*40)throw new IOException("Invalid native animation binding");
                Quad target=mesh.quads[index];if(target.colors!=null||target.room!=room||target.condition!=condition)throw new IOException("Native animation source mismatch");
                for(int vertex=0;vertex<4;vertex++)for(int axis=0;axis<3;axis++)if(Float.compare(b.getFloat(),target.vertices[vertex*5+axis])!=0)throw new IOException("Native animation geometry mismatch");
                Quad[] sequence=new Quad[frames];int[] ends=new int[frames];int previous=0;
                for(int frame=0;frame<frames;frame++) {
                    int end=b.getShort()&65535,key=b.getShort()&65535,shade=b.get()&255,blend=b.get()&255,padding=b.getShort()&65535,material=-1;
                    for(int m=0;m<mesh.materials.length;m++)if(mesh.materials[m].key==key){material=m;break;}
                    if(end<=previous||end>period||material<0||(blend&~112)!=0||padding!=0)throw new IOException("Invalid native animation frame");
                    Quad q=new Quad();q.room=room;q.condition=condition;q.material=material;q.shade=shade;q.blend=blend;q.vertices=target.vertices.clone();
                    for(int vertex=0;vertex<4;vertex++)for(int axis=3;axis<5;axis++){float uv=b.getFloat();if(!Float.isFinite(uv))throw new IOException("Invalid native animation UV");q.vertices[vertex*5+axis]=uv;}
                    if(frame==0&&(target.material!=material||target.shade!=shade||target.blend!=blend||!Arrays.equals(target.vertices,q.vertices)))throw new IOException("Native animation first frame mismatch");
                    sequence[frame]=q;ends[frame]=end;previous=end;
                }
                if(previous!=period)throw new IOException("Incomplete native animation period");
                target.frames=sequence;target.period=period;target.ends=ends;
            }
            if(b.hasRemaining())throw new IOException("Trailing native feature data");
            mesh.quads=quads;
        }catch(BufferUnderflowException bad){throw new IOException("Incomplete native features",bad);}
    }
    private static int[] palette(ByteBuffer b,int size) { int[] colors=new int[size];for(int i=0;i<size;i++)colors[i]=b.getShort()&65535;return colors; }
    private static final short[] DEFAULT={2892,-2896,0,1446,1444,3545,-2507,-2503,2046};
    static float[] camera(Bof3FieldState.Frame field) {
        float[] matrix=new float[9];boolean valid=field!=null&&field.camera!=null&&field.camera.length==18;
        for(int i=0;i<9;i++)matrix[i]=(valid?(short)Bof3FieldState.half(field.camera,i*2):DEFAULT[i])/4096f;
        for(int row=0;row<3&&valid;row++) {
            float norm=0;for(int col=0;col<3;col++)norm+=matrix[row*3+col]*matrix[row*3+col];valid=norm>.8f&&norm<1.2f;
        }
        if(valid) {
            float determinant=matrix[0]*(matrix[4]*matrix[8]-matrix[5]*matrix[7])-matrix[1]*(matrix[3]*matrix[8]-matrix[5]*matrix[6])+matrix[2]*(matrix[3]*matrix[7]-matrix[4]*matrix[6]);
            valid=Math.abs(determinant)>.5f&&Math.abs(determinant)<1.5f;
        }
        if(!valid)for(int i=0;i<9;i++)matrix[i]=DEFAULT[i]/4096f;
        for(int i=0;i<9;i++)matrix[i]*=1.41421356f;return matrix;
    }
    private static int phase(Cycle cycle,Bof3FieldState.Frame field) {
        int tick=field==null?0:(int)((field.clock&0xffffffffL)%cycle.period),selected=cycle.steps.length-1,best=-1;
        for(int i=0;i<cycle.steps.length;i++)if(cycle.steps[i].tick<=tick&&cycle.steps[i].tick>best){selected=i;best=cycle.steps[i].tick;}
        return selected;
    }
    static String signature(Mesh mesh,int room,Bof3FieldState.Frame field) {
        StringBuilder key=new StringBuilder().append(room).append(':').append(Arrays.toString(camera(field)));
        for(Cycle cycle:mesh.cycles)key.append(':').append(Bof3FieldState.visible(cycle.condition,field)?phase(cycle,field):-1);
        Set<Integer> conditions=new TreeSet<>();for(Quad q:mesh.quads)if(q.room==room){if(q.frames!=null)key.append(':').append(phase(q,field));if(q.runtime!=null)key.append(':').append(Bof3RuntimeFeatures.phaseKey(q.runtime,field));if(q.condition!=0x4001)conditions.add(q.condition);}
        for(int condition:conditions)key.append(Bof3FieldState.visible(condition,field)?'1':'0');return key.toString();
    }
    private static int phase(Quad quad,Bof3FieldState.Frame field) {
        long tick=field==null?0:(field.clock&0xffffffffL)%quad.period;
        for(int i=0;i<quad.ends.length;i++)if(tick<quad.ends[i])return i;
        return quad.ends.length-1;
    }
    private static float projectX(float[] m,float x,float y,float h){return m[0]*x+m[1]*y-m[2]*h;}
    private static float projectY(float[] m,float x,float y,float h){return m[3]*x+m[4]*y-m[5]*h;}
    private static float projectDepth(float[] m,float x,float y,float h){return -(m[6]*x+m[7]*y-m[8]*h);}
    static Rendered render(Mesh mesh,int room,Bof3FieldState.Frame field)throws IOException {
        Rendered result=new Rendered();result.camera=camera(field);float[] m=result.camera;
        float minX=Float.MAX_VALUE,minY=Float.MAX_VALUE,maxX=-Float.MAX_VALUE,maxY=-Float.MAX_VALUE;
        List<Quad> visible=new ArrayList<>();
        for(Quad source:mesh.quads) {
            Quad q=source.runtime!=null?Bof3RuntimeFeatures.resolve(source,m,field):source.frames==null?source:source.frames[phase(source,field)];if(q.room!=room)continue;
            if(source.runtime!=null&&source.runtime.type==0x0f) {
                float[] bounds=Bof3RuntimeFeatures.smokeBounds(source.runtime,m);minX=Math.min(minX,bounds[0]);minY=Math.min(minY,bounds[1]);maxX=Math.max(maxX,bounds[2]);maxY=Math.max(maxY,bounds[3]);
            }else for(int k=0;k<20;k+=5) {
                float x=projectX(m,q.vertices[k],q.vertices[k+2],q.vertices[k+1]),y=projectY(m,q.vertices[k],q.vertices[k+2],q.vertices[k+1]);
                minX=Math.min(minX,x);maxX=Math.max(maxX,x);minY=Math.min(minY,y);maxY=Math.max(maxY,y);
            }
            if(Bof3FieldState.visible(q.condition,field))visible.add(q);
        }
        if(minX==Float.MAX_VALUE)throw new IOException("No original geometry for room "+room);
        result.minX=minX;result.minY=minY;result.scale=Math.min(3,1168/Math.max(1,Math.max(maxX-minX,maxY-minY)));
        int width=(int)Math.ceil((maxX-minX)*result.scale+32),height=(int)Math.ceil((maxY-minY)*result.scale+32);
        int[] canvas=new int[width*height];float[] depth=new float[canvas.length];Arrays.fill(depth,Float.NEGATIVE_INFINITY);
        int[][] palettes=new int[mesh.materials.length][];
        for(int i=0;i<palettes.length;i++)palettes[i]=mesh.materials[i].palette.clone();
        for(Cycle cycle:mesh.cycles)if(Bof3FieldState.visible(cycle.condition,field)) {
            Step step=cycle.steps[phase(cycle,field)];
            for(int i=0;i<mesh.materials.length;i++) {
                Material material=mesh.materials[i];if(material.row!=step.row)continue;
                int start=Math.max(step.col,material.col),end=Math.min(step.col+16,material.col+palettes[i].length);
                for(int col=start;col<end;col++)palettes[i][col-material.col]=step.palette[col-step.col];
            }
        }
        visible.sort(Comparator.comparingDouble(q->{float sum=0;for(int k=0;k<20;k+=5)sum+=projectDepth(m,q.vertices[k],q.vertices[k+2],q.vertices[k+1]);return sum*.25f;}));
        float[] xy=new float[8],z=new float[4];
        // Establish the opaque bank and bed before blending water over them.
        for(int pass=0;pass<2;pass++)for(Quad q:visible) {
            if(pass==1&&(q.blend&16)==0)continue;
            for(int i=0;i<4;i++){int k=i*5;xy[i*2]=(projectX(m,q.vertices[k],q.vertices[k+2],q.vertices[k+1])-minX)*result.scale+16;
                xy[i*2+1]=(projectY(m,q.vertices[k],q.vertices[k+2],q.vertices[k+1])-minY)*result.scale+16;
                z[i]=projectDepth(m,q.vertices[k],q.vertices[k+2],q.vertices[k+1]);}
            Material material=q.colors==null?mesh.materials[q.material]:null;int[] palette=q.colors==null?palettes[q.material]:null;
            triangle(canvas,depth,width,height,xy,z,q,material,palette,0,1,2,true,pass==1);
            triangle(canvas,depth,width,height,xy,z,q,material,palette,1,2,3,false,pass==1);
        }
        result.image=Bitmap.createBitmap(canvas,width,height,Bitmap.Config.ARGB_8888);return result;
    }
    private static void triangle(int[] canvas,float[] depth,int width,int height,float[] xy,float[] z,Quad q,Material material,int[] palette,int a,int b,int c,boolean excludeShared,boolean transparentPass) {
        float ax=xy[a*2],ay=xy[a*2+1],bx=xy[b*2],by=xy[b*2+1],cx=xy[c*2],cy=xy[c*2+1];
        float determinant=(by-cy)*(ax-cx)+(cx-bx)*(ay-cy);if(Math.abs(determinant)<.0001f)return;
        int minX=Math.max(0,(int)Math.floor(Math.min(ax,Math.min(bx,cx)))),maxX=Math.min(width-1,(int)Math.ceil(Math.max(ax,Math.max(bx,cx))));
        int minY=Math.max(0,(int)Math.floor(Math.min(ay,Math.min(by,cy)))),maxY=Math.min(height-1,(int)Math.ceil(Math.max(ay,Math.max(by,cy))));
        float au=q.vertices[a*5+3],av=q.vertices[a*5+4],bu=q.vertices[b*5+3],bv=q.vertices[b*5+4],cu=q.vertices[c*5+3],cv=q.vertices[c*5+4];
        for(int y=minY;y<=maxY;y++)for(int x=minX;x<=maxX;x++) {
            float wa=((by-cy)*(x+.5f-cx)+(cx-bx)*(y+.5f-cy))/determinant;
            float wb=((cy-ay)*(x+.5f-cx)+(ax-cx)*(y+.5f-cy))/determinant,wc=1-wa-wb;
            if(wa<0||wb<0||wc<0||(excludeShared&&wa==0))continue;
            int at=y*width+x;float pixelDepth=wa*z[a]+wb*z[b]+wc*z[c];
            // Large water planes cross smaller bank tiles. Average quad order
            // cannot resolve their intersection at the shoreline.
            if(pixelDepth<depth[at]-.001f)continue;
            int u=((int)Math.floor(wa*au+wb*bu+wc*cu+.0001f))&255,v=((int)Math.floor(wa*av+wb*bv+wc*cv+.0001f))&255;
            int packed=q.colors==null?palette[material.pixels[v*256+u]&255]:0;
            if(q.colors==null&&packed==0)continue;
            boolean semi=(q.blend&16)!=0&&(q.colors!=null||(packed&32768)!=0);
            if(semi!=transparentPass)continue;
            int r=Math.min(255,((packed&31)<<3)*q.shade/128),g=Math.min(255,(((packed>>5)&31)<<3)*q.shade/128),blue=Math.min(255,(((packed>>10)&31)<<3)*q.shade/128);
            if(q.colors!=null) {
                r=color(q.colors,a,b,c,16,wa,wb,wc);g=color(q.colors,a,b,c,8,wa,wb,wc);blue=color(q.colors,a,b,c,0,wa,wb,wc);
            }
            if(semi) {
                int back=canvas[at],br=(back>>16)&255,bg=(back>>8)&255,bb=back&255;
                switch((q.blend>>5)&3) {
                    case 0:r=(r+br)/2;g=(g+bg)/2;blue=(blue+bb)/2;break;
                    case 1:r=Math.min(255,r+br);g=Math.min(255,g+bg);blue=Math.min(255,blue+bb);break;
                    case 2:r=Math.max(0,br-r);g=Math.max(0,bg-g);blue=Math.max(0,bb-blue);break;
                    case 3:r=Math.min(255,br+r/4);g=Math.min(255,bg+g/4);blue=Math.min(255,bb+blue/4);break;
                }
            }
            canvas[at]=0xff000000|(r<<16)|(g<<8)|blue;if(!semi)depth[at]=pixelDepth;
        }
    }
    private static int color(int[] colors,int a,int b,int c,int shift,float wa,float wb,float wc) {
        return Math.max(0,Math.min(255,(int)(wa*((colors[a]>>shift)&255)+wb*((colors[b]>>shift)&255)+wc*((colors[c]>>shift)&255)+.0001f)));
    }

}
