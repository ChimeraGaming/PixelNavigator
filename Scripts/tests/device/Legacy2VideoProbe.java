import android.graphics.Bitmap;
import android.graphics.Color;
import android.media.MediaMetadataRetriever;

/** Checks a live display recording for map dropouts and a pulse on the NPC. */
public class Legacy2VideoProbe {
 public static void main(String[] args)throws Exception {
  android.os.Looper.prepare();
  Class<?> thread=Class.forName("android.app.ActivityThread");
  java.lang.reflect.Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  android.content.Context context=(android.content.Context)thread.getMethod("getSystemContext").invoke(system);
  android.app.Application app=new android.app.Application();java.lang.reflect.Method attach=android.app.Application.class.getDeclaredMethod("attach",android.content.Context.class);attach.setAccessible(true);attach.invoke(app,context);
  java.lang.reflect.Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,app);
  java.lang.reflect.Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
  MediaMetadataRetriever video=new MediaMetadataRetriever();
  try {
   video.setDataSource(args[0]);
   long duration=Long.parseLong(video.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION));
   int frames=0, pulseFrames=0;
   for(long time=0;time<duration;time+=100) {
    Bitmap frame=video.getFrameAtTime(time*1000,MediaMetadataRetriever.OPTION_CLOSEST);
    if(frame==null)throw new AssertionError("Video frame unavailable");
    int mapPixels=0;
    for(int y=100;y<1000;y+=20)for(int x=850;x<1300;x+=20) {
     int color=frame.getPixel(x,y);
     if(Color.red(color)>70 && Color.green(color)>70)mapPixels++;
    }
    if(mapPixels<700)throw new AssertionError("Map flickered away at "+time+"ms");
    int cyan=0;long sumX=0,sumY=0;
    for(int y=510;y<610;y++)for(int x=990;x<1130;x++) {
     int color=frame.getPixel(x,y),r=Color.red(color),g=Color.green(color),b=Color.blue(color);
     if(r<130 && g>120 && b>120 && g>r*1.5 && b>r*1.5){cyan++;sumX+=x;sumY+=y;}
    }
    if(cyan>40) {
     float x=sumX/(float)cyan,y=sumY/(float)cyan;
     if(x<1050 || x>1110 || y<530 || y>590)throw new AssertionError("Pulse moved away from Trunks at "+time+"ms: "+x+","+y);
     pulseFrames++;
    }
    frames++;frame.recycle();
   }
   if(pulseFrames<frames/2)throw new AssertionError("Player pulse was absent in too many frames");
   System.out.println(frames+" live video samples: no map dropout; player pulse stayed on Trunks in "+pulseFrames+" samples");
  } finally {video.release();}
 }
}
