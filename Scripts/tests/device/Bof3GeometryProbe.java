package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import android.graphics.*;
import java.io.*;
import java.util.*;

/** Device checks using real quads and captured native camera matrices. */
public final class Bof3GeometryProbe {
    public static void run(Context context,Bof3FieldState.Frame field)throws Exception {
        Bof3Geometry.Mesh mesh=Bof3Geometry.load(context,8);
        Bof3FieldState.Frame sample=new Bof3FieldState.Frame(8,field.entry,field.objects,field.flags,field.phase,field.actors);
        sample.camera=field.camera;sample.clock=8;
        Bof3Geometry.Rendered before=Bof3Geometry.render(mesh,1,sample);
        Bof3Geometry.Mesh bed=new Bof3Geometry.Mesh();bed.materials=mesh.materials;bed.cycles=mesh.cycles;
        List<Bof3Geometry.Quad> opaque=new ArrayList<>();
        for(Bof3Geometry.Quad q:mesh.quads) {
            Bof3Geometry.Material material=mesh.materials[q.material];
            if(!(q.blend==112&&material.row==483&&material.col==96))opaque.add(q);
        }
        bed.quads=opaque.toArray(new Bof3Geometry.Quad[0]);
        Bof3Geometry.Rendered dry=Bof3Geometry.render(bed,1,sample);
        int[] wetPixels=new int[before.image.getWidth()*before.image.getHeight()],dryPixels=new int[wetPixels.length];
        before.image.getPixels(wetPixels,0,before.image.getWidth(),0,0,before.image.getWidth(),before.image.getHeight());
        dry.image.getPixels(dryPixels,0,dry.image.getWidth(),0,0,dry.image.getWidth(),dry.image.getHeight());
        int changed=0;
        for(int i=0;i<wetPixels.length;i++)if(wetPixels[i]!=dryPixels[i]) {
            changed++;
            for(int shift:new int[]{0,8,16})if(((wetPixels[i]>>shift)&255)<((dryPixels[i]>>shift)&255))
                throw new AssertionError("Additive pond erased its bank or bed at pixel "+i);
        }
        if(changed==0)throw new AssertionError("Original pond disappeared behind its bed");
        dry.image.recycle();System.out.println("PASS original additive pond preserves bank and bed: "+changed+" water pixels");
        long first=hash(before.image);Set<Long> phases=new HashSet<>();
        for(int clock:new int[]{0,8,16,24}) {
            sample.clock=clock;Bof3Geometry.Rendered view=Bof3Geometry.render(mesh,1,sample);phases.add(hash(view.image));
            save(view.image,"water-"+clock);view.image.recycle();
        }
        if(phases.size()!=4)throw new AssertionError("Original four water palette phases did not change the terrain");
        Set<Long> angles=new HashSet<>();PointF previous=null;
        // Captured default (512) and R1 (864) matrices enclose intermediate angles.
        for(int angle:new int[]{512,600,688,776,864}) {
            double yaw=angle*Math.PI/2048;short[] matrix={(short)Math.round(Math.cos(yaw)*4096),(short)Math.round(-Math.sin(yaw)*4096),0,
                (short)Math.round(Math.sin(yaw)*2048),(short)Math.round(Math.cos(yaw)*2048),3545,
                (short)Math.round(-Math.sin(yaw)*3545),(short)Math.round(-Math.cos(yaw)*3545),2046};
            if(angle==512)matrix=new short[]{2892,-2896,0,1446,1444,3545,-2507,-2503,2046};
            if(angle==864)matrix=new short[]{989,-3973,0,1984,494,3545,-3439,-856,2046};
            sample.camera=new byte[18];for(int i=0;i<9;i++){sample.camera[i*2]=(byte)matrix[i];sample.camera[i*2+1]=(byte)(matrix[i]>>8);}
            long start=System.nanoTime();Bof3Geometry.Rendered view=Bof3Geometry.render(mesh,1,sample);long elapsed=(System.nanoTime()-start)/1000000;angles.add(hash(view.image));
            PointF anchor=view.point(42.5f,43,44);
            if(previous!=null&&Math.abs(previous.x-anchor.x)+Math.abs(previous.y-anchor.y)<.01f)throw new AssertionError("Camera did not move the sprite anchor");
            previous=anchor;save(view.image,"camera-"+angle);
            System.out.println("Camera "+angle+": "+view.image.getWidth()+"x"+view.image.getHeight()+", native quad raster "+elapsed+" ms, anchor "+anchor);
            view.image.recycle();
        }
        if(angles.size()!=5)throw new AssertionError("Intermediate native camera angles collapsed into fixed views");
        before.image.recycle();System.out.println("PASS: all 4 original water phases and 5 camera angles render distinctly; sprite anchors follow geometry");
    }
    public static void audit(Context context)throws Exception {
        audit(context,0,200);
    }
    public static void audit(Context context,int firstArea,int lastArea)throws Exception {
        org.json.JSONObject catalog;
        try(InputStream in=context.getAssets().open("games/breath_of_fire_iii/maps/rendering/catalog.json");ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];int n;while((n=in.read(buffer))>=0)out.write(buffer,0,n);catalog=new org.json.JSONObject(out.toString("UTF-8"));
        }
        org.json.JSONArray areas=catalog.getJSONArray("areas");int renders=0,quads=0,cycles=0,blank=0;long longest=0;
        for(int i=firstArea;i<Math.min(lastArea,areas.length());i++) {
            org.json.JSONObject area=areas.getJSONObject(i);Bof3Geometry.Mesh mesh=Bof3Geometry.load(context,area.getInt("id"));
            quads+=mesh.quads.length;cycles+=mesh.cycles.length;org.json.JSONArray rooms=area.getJSONArray("rooms");
            for(int room=0;room<rooms.length();room++)for(boolean rotated:new boolean[]{false,true}) {
                Bof3FieldState.Frame frame=null;
                if(rotated) {
                    frame=new Bof3FieldState.Frame(area.getInt("id"),0,new byte[5168],new byte[288],0,null);frame.camera=new byte[18];
                    short[] matrix={-2892,2896,0,-1446,-1444,3545,2507,2503,2046};
                    for(int k=0;k<9;k++){frame.camera[k*2]=(byte)matrix[k];frame.camera[k*2+1]=(byte)(matrix[k]>>8);}
                }
                long start=System.nanoTime();Bof3Geometry.Rendered image=Bof3Geometry.render(mesh,rooms.getJSONObject(room).getInt("id"),frame);
                longest=Math.max(longest,(System.nanoTime()-start)/1000000);
                if(image.image.getWidth()<32||image.image.getHeight()<32||image.image.getWidth()>1201||image.image.getHeight()>1201)throw new AssertionError("Unbounded camera image "+i);
                PointF p=image.point(0,0,0);if(Float.isNaN(p.x)||Float.isNaN(p.y))throw new AssertionError("Invalid projection "+i);
                int[] pixels=new int[image.image.getWidth()*image.image.getHeight()];image.image.getPixels(pixels,0,image.image.getWidth(),0,0,image.image.getWidth(),image.image.getHeight());
                boolean nonempty=false;for(int pixel:pixels)if((pixel&0xffffff)!=0){nonempty=true;break;}if(!nonempty)blank++;
                image.image.recycle();renders++;
            }
            if((i+1)%10==0){System.out.println("Geometry audit "+(i+1)+"/"+areas.length()+": "+renders+" room camera renders");System.gc();}
        }
        if(areas.length()!=200||(firstArea==0&&lastArea==200&&renders!=1454))throw new AssertionError("Incomplete room coverage");
        System.out.println("PASS geometry audit: areas "+firstArea+" through "+(lastArea-1)+", "+renders+" room-camera renders, "+quads+" original quads, "+cycles+" palette groups, "+blank+" conditional views without visible color, longest raster "+longest+" ms");
    }
    private static long hash(Bitmap image) {
        int[] pixels=new int[image.getWidth()*image.getHeight()];image.getPixels(pixels,0,image.getWidth(),0,0,image.getWidth(),image.getHeight());long hash=1;
        for(int pixel:pixels)hash=hash*31+pixel;return hash;
    }
    private static void save(Bitmap image,String name)throws IOException {
        try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof3-"+name+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}
    }
}
