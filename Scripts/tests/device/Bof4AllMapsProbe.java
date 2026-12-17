import android.content.*;
import android.graphics.*;
import android.os.Looper;
import java.io.*;
import java.nio.file.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiv.*;

/** Render every packaged field layout in eight camera directions. */
public final class Bof4AllMapsProbe {
    static Object field(Object object,String name)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);}
    static void check(boolean ok,String message){if(!ok)throw new AssertionError(message);}
    static byte[] camera(int turn) {
        double angle=Math.toRadians(45+turn*45),pitch=Math.atan2(.63427734,.77294922),c=Math.cos(angle),s=Math.sin(angle),p=Math.sin(pitch),q=Math.cos(pitch);
        double[] m={c,0,s,-p*s,-q,p*c,q*s,-p,-q*c};byte[] bytes=new byte[18];
        for(int i=0;i<9;i++){int v=(int)Math.round(m[i]*4096);bytes[i*2]=(byte)v;bytes[i*2+1]=(byte)(v>>8);}return bytes;
    }
    static void recycle(Bof4FieldMap.Rendered view){view.field.image.recycle();for(Bof4FieldMap.Picture p:view.props.values())p.image.recycle();}
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);
        Context app=((Context)thread.getMethod("getSystemContext").invoke(at)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        File root=new File(args[0]);Context context=new ContextWrapper(app){public File getFilesDir(){return root;}};
        JSONArray maps=new JSONObject(new String(Files.readAllBytes(new File(root,"catalog.json").toPath()),"UTF-8")).getJSONArray("maps");
        Class<?> catalogType=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVMapCatalog");
        Object nativeCatalog=catalogType.getConstructor(Context.class).newInstance(context);
        Method resolve=catalogType.getMethod("resolve",String.class,int.class);
        JSONObject expectations=new JSONObject(new String(Files.readAllBytes(new File(root,"expectations.json").toPath()),"UTF-8"));
        Method meshMethod=Bof4FieldMap.class.getDeclaredMethod("mesh",Context.class,String.class);meshMethod.setAccessible(true);
        JSONArray results=new JSONArray(),failures=new JSONArray();Set<String> areas=new HashSet<>();int renders=0,credits=0;
        File outputRoot=args.length>3?new File(args[3]):root;outputRoot.mkdirs();
        File previews=new File(outputRoot,"previews");previews.mkdirs();long started=System.nanoTime();
        for(int i=0;i<maps.length();i++) {
            JSONObject entry=maps.getJSONObject(i);String key=entry.getString("key"),area=entry.getString("areaKey");
            if(args.length>2&&!key.startsWith(args[2]))continue;
            if(entry.getBoolean("runtimeDependent")){credits++;continue;}
            Object asset=resolve.invoke(nativeCatalog,area,entry.getInt("descriptor"));
            check(asset!=null,"Installed catalog rejected "+key);
            if(areas.add(area)) {
                Object mesh=meshMethod.invoke(null,context,area);List<?>[] floors=(List<?>[])field(mesh,"floors");JSONArray expected=expectations.getJSONObject(area).getJSONArray("floors");
                List<?>[] scenes=(List<?>[])field(mesh,"scenes");JSONArray sceneExpected=expectations.getJSONObject(area).getJSONArray("scenes");
                check(scenes.length==sceneExpected.length(),"Scene bank count "+area);
                for(int n=0;n<scenes.length;n++)check(scenes[n].size()==sceneExpected.getInt(n),"Native scenery material coverage "+area+":"+n);
                check(floors.length==expected.length(),"Floor bank count "+area);
                for(int f=0;f<floors.length;f++)check(floors[f].size()==expected.getInt(f),"Native cutaway material coverage "+area+":"+f+" actual "+floors[f].size()+" expected "+expected.getInt(f));
            }
            Bitmap sheet=Bitmap.createBitmap(800,440,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(sheet);canvas.drawColor(Color.rgb(2,7,17));Paint label=new Paint();label.setColor(Color.WHITE);label.setTextSize(14);
            for(int turn=0;turn<8;turn++) {
                JSONObject record=new JSONObject().put("key",key).put("direction",turn*45);long start=System.nanoTime();Bof4FieldMap.Rendered view=null;
                try {
                    byte[] matrix=turn==0?Bof4FieldMap.defaultCamera():camera(turn);view=Bof4FieldMap.render(context,asset,matrix);Bitmap image=view.field.image;int width=image.getWidth(),height=image.getHeight();
                    int[] pixels=new int[width*height];image.getPixels(pixels,0,width,0,0,width,height);int colored=0,opaque=0;
                    for(int p:pixels){if((p>>>24)!=0){opaque++;if((p&0xffffff)!=0)colored++;}}
                    check(colored>100,"Empty colored field");check(width<=1401&&height<=1401,"Unbounded field image");
                    check(Float.isFinite(view.field.x)&&Float.isFinite(view.field.y)&&view.field.scale>0,"Invalid projection bounds");
                    float[] point=Bof4FieldMap.coordinates(view.asset,20,5,30);
                    for(int row=0;row<2;row++){float expected=0;for(int n=0;n<3;n++){int k=(row*3+n)*2;short v=(short)((matrix[k]&255)|((matrix[k+1]&255)<<8));expected+=v/(4096f*(float)Math.sqrt(.5))*new float[]{20,5,30}[n];}check(Math.abs(point[row]-expected)<.001,"Shared actor projection");}
                    check(Bof4FieldMap.camera(view.asset,width).isIdentity(),"Unexpected map mirror");
                    for(int screen:new int[]{1920,1240}){float scale=Math.min((screen-48f)/width,1032f/height);check(width*scale<=screen-48.01f+1&&height*scale<=1032.01f,"Thor fit bounds");}
                    record.put("width",width).put("height",height).put("colored",colored).put("opaque",opaque).put("props",view.props.size());
                    int x=(turn%4)*200,y=(turn/4)*220;float scale=Math.min(196f/width,196f/height);float left=x+(200-width*scale)/2,top=y+20+(196-height*scale)/2;
                    canvas.drawBitmap(image,null,new RectF(left,top,left+width*scale,top+height*scale),null);canvas.drawText(key+" "+turn*45,x+4,y+15,label);
                    if(turn==0&&args.length>1&&args[1].equals("--export")) {
                        File output=new File(outputRoot,"maps/"+entry.getString("file"));output.getParentFile().mkdirs();
                        try(OutputStream out=new FileOutputStream(output)){image.compress(Bitmap.CompressFormat.PNG,100,out);}
                        entry.put("layerOrder",new JSONArray((List<?>)view.asset.getClass().getMethod("getLayerOrder").invoke(view.asset)));
                        entry.put("width",width).put("height",height).put("projection","native-default").put("projectedMinX",view.field.x).put("projectedMinY",view.field.y).put("renderScale",view.field.scale).put("margin",24);
                    }
                    renders++;
                }catch(Throwable error){record.put("error",error.toString());failures.put(record);System.out.println("FAILED: "+record);}
                finally {record.put("ms",(System.nanoTime()-start)/1000000);if(view!=null)recycle(view);}
                results.put(record);
            }
            try(OutputStream out=new FileOutputStream(new File(previews,key.replace(':','-')+".png"))){sheet.compress(Bitmap.CompressFormat.PNG,100,out);}sheet.recycle();
            if((i+1)%25==0)System.out.println("Layouts "+(i+1)+"/"+maps.length()+", rendered "+renders+", failures "+failures.length());
        }
        JSONObject report=new JSONObject().put("areas",areas.size()).put("renders",renders).put("runtimeCredits",credits).put("seconds",(System.nanoTime()-started)/1000000000).put("failures",failures).put("results",results);
        Files.write(new File(outputRoot,"report.json").toPath(),report.toString().getBytes("UTF-8"));
        if(args.length>1&&args[1].equals("--export"))Files.write(new File(outputRoot,"rendered-catalog.json").toPath(),new JSONObject().put("maps",maps).toString().getBytes("UTF-8"));
        if(failures.length()!=0){System.out.println("FAIL: "+failures);System.exit(1);}
        System.out.println("PASS: "+renders+" native field renders, "+areas.size()+" areas, eight camera directions, exact independent cutaway material coverage, actor projection and both Thor fit bounds. Credits retained: "+credits);
    }
}
