import android.content.*;
import android.graphics.*;
import android.os.Looper;
import java.io.*;
import java.nio.file.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiv.*;

/** Replay the native field snapshot against the packaged NPC textures. */
public final class Bof4ActorsProbe {
    public static final class Asset {
        public String getProjection(){return "iso-se";}
        public float getRenderScale(){return 2;}public float getMargin(){return 0;}
        public float getProjectedMinX(){return 0;}public float getProjectedMinY(){return 0;}
        public java.util.List<Integer> getLayerOrder(){return java.util.Arrays.asList(0);}
    }
    public static final class Transform {
        public float getScale(){return 1;}
        public Point point(float x,float y){return new Point(900-x,200+y);}
    }
    public static final class Point {float x,y;Point(float x,float y){this.x=x;this.y=y;}public float getFirst(){return x;}public float getSecond(){return y;}}
    public static final class Frame {public int getBaseDescriptor(){return 0;}}
    static Bitmap objects(Context context,byte[] ram) {
        byte[] only=ram.clone();for(int i=0;i<3;i++)only[0x116fb0+i*252]=0;only[0x1172b0]=0;
        Bof4FieldActors.update(new Bof4Probe.Replay(only));Bitmap b=Bitmap.createBitmap(960,480,Bitmap.Config.ARGB_8888);
        Bof4FieldActors.drawOthers(context,new Canvas(b),new Asset(),new Transform(),new Frame());return b;
    }
    static int pixels(Bitmap b){int count=0;for(int y=0;y<b.getHeight();y++)for(int x=0;x<b.getWidth();x++)if(Color.alpha(b.getPixel(x,y))!=0)count++;return count;}
    static float[] center(Bitmap b){long xsum=0,ysum=0,count=0;for(int y=0;y<b.getHeight();y++)for(int x=0;x<b.getWidth();x++)if(Color.alpha(b.getPixel(x,y))!=0){xsum+=x;ysum+=y;count++;}return new float[]{(float)xsum/count,(float)ysum/count};}
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static int half(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8);}
    static int word(byte[] b,int at){return half(b,at)|(half(b,at+2)<<16);}
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);
        Context system=(Context)thread.getMethod("getSystemContext").invoke(at);
        Context app=system.createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        final File root=new File(args[0]);Context context=new ContextWrapper(app){public File getFilesDir(){return root;}};
        boolean e015=args.length>1&&args[1].equals("E015");
        byte[] ram=Files.readAllBytes(new File(root,e015?"e015-ram.bin":"sprite-live-ram.bin").toPath());
        Bof4FieldActors.update(new Bof4Probe.Replay(ram));
        Bitmap image=Bitmap.createBitmap(960,480,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);canvas.drawColor(Color.rgb(2,7,17));Paint paint=new Paint();paint.setColor(Color.WHITE);paint.setTextSize(16);
        int visible=0;
        for(int slot=0;slot<32;slot++) {
            boolean nativeVisible=(ram[0x1172b0+slot*200]&7)==3;
            Bof4FieldActors.Sprite sprite=Bof4FieldActors.sprite(context,false,slot);
            check((sprite!=null)==nativeVisible,"NPC "+slot+" visibility/art mismatch");
            if(sprite!=null){int x=(visible%8)*120,y=(visible/8)*140;canvas.drawBitmap(sprite.image,null,new RectF(x+30,y+30,x+30+sprite.image.getWidth()*2,y+30+sprite.image.getHeight()*2),null);canvas.drawText("NPC "+slot,x+10,y+18,paint);visible++;}
        }
        check(visible==(e015?1:12),"Visible actor count changed");
        for(int slot=0;slot<3;slot++) {
            boolean nativeVisible=(ram[0x116fb0+slot*252]&3)==3;
            Bof4FieldActors.Sprite sprite=Bof4FieldActors.sprite(context,true,slot);check((sprite!=null)==nativeVisible,"Party sprite "+slot+" visibility/art mismatch");if(sprite==null)continue;
            int x=slot*160;canvas.drawBitmap(sprite.image,null,new RectF(x+30,330,x+30+sprite.image.getWidth()*2,330+sprite.image.getHeight()*2),null);canvas.drawText("Party "+slot,x+10,310,paint);
        }
        java.lang.reflect.Method unpack=Bof4FieldActors.class.getDeclaredMethod("unpack",byte[].class,int.class);unpack.setAccessible(true);
        int compressed=0;
        for(int slot=0;slot<3;slot++){
            if((ram[0x116fb0+slot*252]&3)!=3)continue;
            int bank=word(ram,0x116fb0+slot*252+120)&0x1fffff,images=bank+word(ram,bank),count=word(ram,images)/4;
            for(int i=0;i<count;i++){int atlas=images+word(ram,images+i*4);if(word(ram,atlas+4)==2){
                byte[] decoded=(byte[])unpack.invoke(null,ram,atlas+8);check(decoded.length==half(ram,atlas)*half(ram,atlas+2)*2,"Compressed party texture size");compressed++;
            }}
        }
        check(compressed>0,"No compressed animation texture tested");
        if(e015) {
            java.lang.reflect.Method source=Bof4FieldActors.class.getDeclaredMethod("source",Context.class,String.class);source.setAccessible(true);
            Object bank=source.invoke(null,context,"E015");java.lang.reflect.Field props=bank.getClass().getDeclaredField("props");props.setAccessible(true);
            java.util.Map<?,?> objects=(java.util.Map<?,?>)props.get(bank);check(objects.size()==2&&objects.containsKey(5)&&objects.containsKey(6),"Native boat sections missing");
            int index=0;for(Object prop:objects.values()){java.lang.reflect.Field bitmap=prop.getClass().getDeclaredField("image");bitmap.setAccessible(true);Bitmap b=(Bitmap)bitmap.get(prop);canvas.drawBitmap(b,null,new RectF(index++*440,130,index*440,300),null);}
            Bitmap original=objects(context,ram);check(pixels(original)>500,"Live native boat was not drawn");
            byte[] moved=ram.clone();for(int slot=1;slot<=2;slot++){int p=0x1172b0+slot*200+12,v=word(moved,p)+20*8192;for(int i=0;i<4;i++)moved[p+i]=(byte)(v>>(i*8));}
            Bitmap shifted=objects(context,moved);float[] before=center(original),after=center(shifted);
            check(Math.abs(after[0]-before[0]+40)<1&&Math.abs(after[1]-before[1]-28)<1,"Boat did not follow native position/mirrored projection");
            check(Math.abs(pixels(original)-pixels(shifted))<pixels(original)*.03,"Boat shape changed during translation");for(int slot=1;slot<=2;slot++)moved[0x1172b0+slot*200]=0;
            check(pixels(objects(context,moved))==0,"Hidden boat remains visible");
        }
        try(OutputStream out=new FileOutputStream(new File(root,"actors.png"))){image.compress(Bitmap.CompressFormat.PNG,100,out);}
        System.out.println("PASS: "+visible+" original visible NPC sprites, native visible party sprites, hidden event actors excluded; "+compressed+" compressed animation textures decoded."+(e015?" Both live boat models loaded.":""));
    }
}
