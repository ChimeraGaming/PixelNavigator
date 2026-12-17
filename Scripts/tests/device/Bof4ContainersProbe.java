import android.content.*;
import android.graphics.*;
import android.os.Looper;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import org.json.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiv.*;

/** Replay native treasure states against the original common container assets. */
public final class Bof4ContainersProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static int pixels(Bitmap image){int n=0;for(int y=0;y<image.getHeight();y++)for(int x=0;x<image.getWidth();x++)if((image.getPixel(x,y)&0xffffff)!=0)n++;return n;}
    static Bof4FieldMap.Picture ready(Bof4FieldMap.Rendered view,byte[] actor,int at)throws Exception {
        long deadline=android.os.SystemClock.uptimeMillis()+2000;
        do {Bof4FieldMap.Picture picture=Bof4FieldMap.containerPicture(view,actor,at);if(picture!=null)return picture;Thread.sleep(10);}while(android.os.SystemClock.uptimeMillis()<deadline);
        throw new AssertionError("Background container render did not finish");
    }
    static Bitmap actors(Context context,byte[] ram,Object asset) {
        Bof4FieldActors.update(new Bof4Probe.Replay(ram));Bitmap out=Bitmap.createBitmap(1400,1100,Bitmap.Config.ARGB_8888);
        Bof4FieldActors.drawOthers(context,new Canvas(out),asset,new Bof4CameraProbe.Transform(0,0,1),new Bof4CameraProbe.Frame(0));return out;
    }
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);
        Context app=((Context)thread.getMethod("getSystemContext").invoke(at)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        File root=new File(args[0]);Context context=new ContextWrapper(app){public File getFilesDir(){return root;}};
        JSONObject catalog=new JSONObject(new String(Files.readAllBytes(new File(root,"catalog.json").toPath()),"UTF-8"));
        JSONObject entry=null;JSONArray entries=catalog.getJSONArray("maps");for(int i=0;i<entries.length();i++)if(entries.getJSONObject(i).getString("key").equals("D169:0"))entry=entries.getJSONObject(i);
        byte[] live=Files.readAllBytes(new File(root,"d169-open-ram.bin").toPath());
        check((Bof4CameraProbe.word(live,0x11c944)&65535)==0x4a9,"Fixture is not D169");
        byte[] camera=Arrays.copyOfRange(live,0x1381bc,0x1381ce);
        Bof4FieldMap.Rendered view=Bof4FieldMap.render(context,Bof4CameraProbe.asset(entry),camera);
        for(int i=0;i<3;i++)check(pixels(view.props.get(16+i).image)>100,"Original container art missing: "+i);
        byte[] only=live.clone();for(int i=0;i<3;i++)only[0x116fb0+i*252]=0;
        for(int i=1;i<32;i++)only[0x1172b0+i*200]=0;
        int chest=0x1172b0;
        check((only[chest+98]&255)+((only[chest+99]&255)<<8)==2048,"Native chest yaw changed");
        float[] origin=Bof4FieldMap.containerOrigin(only,chest);
        check(origin[0]==12&&origin[1]==0&&origin[2]==68,"Native container offset lost");
        Bof4FieldMap.Picture reversed=Bof4FieldMap.containerPicture(view,only,chest),unrotated=view.props.get(17);
        check(reversed!=null&&pixels(reversed.image)>100&&!reversed.image.sameAs(unrotated.image),"Native 180-degree chest rotation missing");
        // Rotating the original 0..8 model footprint around its origin must put
        // its center back on the actor position after the native +4 offsets.
        float[] nativeCenter=Bof4FieldMap.coordinates(view.asset,origin[0]-4,origin[1],origin[2]-4);
        float[] actorCenter=Bof4FieldMap.coordinates(view.asset,8,0,64);
        check(Math.abs(nativeCenter[0]-actorCenter[0])<.001&&Math.abs(nativeCenter[1]-actorCenter[1])<.001,"Rotated container shifted from its native position");
        Bitmap[] facings=new Bitmap[4];
        for(int turn=0;turn<4;turn++) {
            byte[] rotated=only.clone();rotated[chest+98]=0;rotated[chest+99]=(byte)(turn*4);
            Bof4FieldMap.Picture picture=Bof4FieldMap.containerPicture(view,rotated,chest);
            check(picture!=null&&pixels(picture.image)>100,"Treasure quarter-turn missing: "+turn);
            facings[turn]=picture.image;
            actors(context,rotated,view.asset);check(!Bof4FieldActors.pickupPending(view.asset,0),"Opened rotated chest still pings");
            for(int previous=0;previous<turn;previous++)check(!facings[previous].sameAs(facings[turn]),"Treasure facings reuse the same image");
        }
        byte[] diagonal=only.clone();diagonal[chest+98]=0;diagonal[chest+99]=2;
        check(pixels(ready(view,diagonal,chest).image)>100,"Non-cardinal native yaw missing");
        byte[] enlarged=only.clone();for(int offset:new int[]{120,122,124}){enlarged[chest+offset]=0;enlarged[chest+offset+1]=32;}
        Bof4FieldMap.Picture doubled=ready(view,enlarged,chest);
        check(Math.abs(doubled.x-reversed.x*2)<.001&&Math.abs(doubled.y-reversed.y*2)<.001,"Native model scale missing");
        Bitmap opened=actors(context,only,view.asset);check(pixels(opened)>100,"Opened chest not drawn");
        check(!Bof4FieldActors.pickupPending(view.asset,0),"Opened chest still pings");
        byte[] closed=only.clone();closed[0x1172b0+84]=16;
        Bitmap shut=actors(context,closed,view.asset);check(Bof4FieldActors.pickupPending(view.asset,0),"Closed chest does not ping");check(!opened.sameAs(shut),"Closed and opened chest use the same asset");
        byte[] bag=only.clone();bag[0x1172b0+84]=18;bag[chest+98]=0;bag[chest+99]=0;
        check(pixels(actors(context,bag,view.asset))>100&&Bof4FieldActors.pickupPending(view.asset,0),"Available bag art/ping missing");
        bag[0x1172b0]=0;check(pixels(actors(context,bag,view.asset))==0&&!Bof4FieldActors.pickupPending(view.asset,0),"Collected bag still shown or pinging");
        for(int width:new int[]{1920,1240}) {
            Bitmap output=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(output);canvas.drawColor(Color.rgb(2,7,17));
            float scale=Math.min((width-48f)/view.field.image.getWidth(),1032f/view.field.image.getHeight()),x=(width-view.field.image.getWidth()*scale)/2,y=(1080-view.field.image.getHeight()*scale)/2;
            canvas.drawBitmap(view.field.image,null,new RectF(x,y,x+view.field.image.getWidth()*scale,y+view.field.image.getHeight()*scale),null);
            Bof4FieldActors.update(new Bof4Probe.Replay(live));Bof4CameraProbe.Transform transform=new Bof4CameraProbe.Transform(x,y,scale);
            Bof4FieldActors.drawOthers(context,canvas,view.asset,transform,new Bof4CameraProbe.Frame(0));Bof4FieldActors.drawPlayer(context,canvas,view.asset,transform);
            try(OutputStream out=new FileOutputStream(new File(root,"containers-"+width+".png"))){output.compress(Bitmap.CompressFormat.PNG,100,out);}
        }
        System.out.println("PASS: native D169 chest yaw/offset retained; four original 3D facings differ; opened chest has no ping; closed chest/bag ping; collected bag disappears; both Thor sizes rendered.");
        System.exit(0);
    }
}
