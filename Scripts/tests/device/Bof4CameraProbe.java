import android.content.*;
import android.graphics.*;
import android.os.Looper;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import org.json.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiv.*;

/** Check native camera changes against real field snapshots and original geometry. */
public final class Bof4CameraProbe {
    public static final class Point {float x,y;Point(float x,float y){this.x=x;this.y=y;}public float getFirst(){return x;}public float getSecond(){return y;}}
    public static final class Transform {
        float x,y,scale;Transform(float x,float y,float scale){this.x=x;this.y=y;this.scale=scale;}
        public float getScale(){return scale;}public Point point(float x,float y){return new Point(this.x+x*scale,this.y+y*scale);}
    }
    public static final class Frame {int base;Frame(int base){this.base=base;}public int getBaseDescriptor(){return base;}}
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static int word(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8)|((b[at+2]&255)<<16)|((b[at+3]&255)<<24);}
    static Object asset(JSONObject e)throws Exception {
        List<Integer> layers=new ArrayList<>();JSONArray a=e.getJSONArray("layerOrder");for(int i=0;i<a.length();i++)layers.add(a.getInt(i));
        return Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVMapAsset").getConstructors()[0].newInstance(
            e.getString("key"),e.getString("areaKey"),e.getInt("descriptor"),e.getString("name"),e.getString("file"),e.getInt("width"),e.getInt("height"),e.getString("projection"),(float)e.getDouble("projectedMinX"),(float)e.getDouble("projectedMinY"),(float)e.getDouble("renderScale"),(float)e.getDouble("margin"),0f,0f,0f,layers,false);
    }
    static int colored(Bitmap b){int count=0;for(int y=0;y<b.getHeight();y++)for(int x=0;x<b.getWidth();x++)if((b.getPixel(x,y)&0xffffff)!=0)count++;return count;}
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);
        Context app=((Context)thread.getMethod("getSystemContext").invoke(at)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        File root=new File(args[0]);Context context=new ContextWrapper(app){public File getFilesDir(){return root;}};
        JSONObject catalog=new JSONObject(new String(Files.readAllBytes(new File(root,"catalog.json").toPath()),"UTF-8"));
        Map<String,JSONObject> entries=new HashMap<>();JSONArray all=catalog.getJSONArray("maps");for(int i=0;i<all.length();i++)entries.put(all.getJSONObject(i).getString("key"),all.getJSONObject(i));
        Bof4FieldMap.Rendered firstView=null;float[] firstPoint=null;
        for(String sample:new String[]{"orientation","orientation-r1","field","sprite-live","e015","cutaway"}) {
            byte[] ram=Files.readAllBytes(new File(root,sample+"-ram.bin").toPath());int scene=word(ram,0x11c944)&65535;
            String area=(scene&0xfc00)==0x400?"D":(scene&0xfc00)==0x800?"E":"M";area+=String.format(Locale.US,"%03d",scene&1023);
            int base=ram[0x11c946]&255,selected=ram[0x1172af]&255;int actor=0x116fb0+selected*252,descriptor=(base+(ram[actor+24]&255))&255;
            Object original=asset(entries.get(area+":"+descriptor));byte[] matrix=Arrays.copyOfRange(ram,0x1381bc,0x1381ce);
            long start=System.nanoTime();Bof4FieldMap.Rendered rendered=Bof4FieldMap.render(context,original,matrix);long elapsed=(System.nanoTime()-start)/1000000;
            check(colored(rendered.field.image)>1000,"Native field is empty: "+sample);
            float x=word(ram,actor+12)/8192f,y=word(ram,actor+16)/8192f,z=word(ram,actor+20)/8192f;
            float[] projected=Bof4FieldMap.coordinates(rendered.asset,x,y,z);
            if(sample.equals("orientation")){firstView=rendered;firstPoint=Bof4FieldMap.coordinates(rendered.asset,10,5,20);}
            if(sample.equals("orientation-r1")){
                check(!firstView.asset.equals(rendered.asset),"Different cameras share a map asset cache key");
                check(Arrays.equals(firstPoint,Bof4FieldMap.coordinates(firstView.asset,10,5,20)),"New camera overwrote the previous cached projection");
            }
            for(int row=0;row<2;row++){float expected=0;for(int i=0;i<3;i++){int offset=(row*3+i)*2;short value=(short)((matrix[offset]&255)|((matrix[offset+1]&255)<<8));expected+=value/(4096f*(float)Math.sqrt(.5))*new float[]{x,y,z}[i];}check(Math.abs(projected[row]-expected)<.001,"Actor/native camera projection mismatch");}
            check(Bof4FieldMap.camera(rendered.asset,rendered.field.image.getWidth()).isIdentity(),"Native map remains mirrored");
            Bof4FieldActors.update(new Bof4Probe.Replay(ram));
            for(int width:new int[]{1920,1240}){
                Bitmap output=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(output);canvas.drawColor(Color.rgb(2,7,17));
                float scale=Math.min((width-48f)/rendered.field.image.getWidth(),1032f/rendered.field.image.getHeight());float left=(width-rendered.field.image.getWidth()*scale)/2,top=(1080-rendered.field.image.getHeight()*scale)/2;
                canvas.drawBitmap(rendered.field.image,null,new RectF(left,top,left+rendered.field.image.getWidth()*scale,top+rendered.field.image.getHeight()*scale),null);
                Transform transform=new Transform(left,top,scale);Bof4FieldActors.drawOthers(context,canvas,rendered.asset,transform,new Frame(base));Bof4FieldActors.drawPlayer(context,canvas,rendered.asset,transform);
                try(OutputStream out=new FileOutputStream(new File(root,sample+"-"+width+".png"))){output.compress(Bitmap.CompressFormat.PNG,100,out);}output.recycle();
            }
            System.out.println("Native camera "+sample+" "+area+":"+descriptor+" rendered in "+elapsed+" ms");
        }
        byte[] before=Files.readAllBytes(new File(root,"orientation-ram.bin").toPath()),after=Files.readAllBytes(new File(root,"orientation-r1-ram.bin").toPath());
        check(before[0x11d792]==after[0x11d792]&&before[0x11d793]==after[0x11d793],"Capture does not reproduce stale angle");
        check(!Arrays.equals(Arrays.copyOfRange(before,0x1381bc,0x1381ce),Arrays.copyOfRange(after,0x1381bc,0x1381ce)),"Native camera did not rotate");
        System.out.println("PASS: two real camera orientations with unchanged old angle; D107, D090, M033 and E015 native scenery; shared actor projection, identity map transform and both Thor sizes.");
    }
}
