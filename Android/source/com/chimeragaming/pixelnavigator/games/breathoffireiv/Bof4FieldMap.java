package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.content.Context;
import android.graphics.*;
import android.view.View;
import android.util.Log;
import java.io.*;
import java.lang.reflect.*;
import java.lang.ref.WeakReference;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;

/** Render original field geometry using the game's active camera matrix. */
public final class Bof4FieldMap {
    private static volatile byte[] camera;
    private static final ExecutorService worker=Executors.newSingleThreadExecutor();
    private static final Map<String,Mesh> meshes=new LinkedHashMap<String,Mesh>(2,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Mesh> e){return size()>2;}
    };
    private static final Map<String,Rendered> views=new LinkedHashMap<String,Rendered>(4,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Rendered> e){return size()>4;}
    };
    private static final Map<Object,WeakReference<Rendered>> assets=new WeakHashMap<>();
    private static Request pending;
    private static boolean running;
    private static String failed;
    private static JSONObject containerModels;
    private static short[] containerPalette;
    private static Texture containerTexture;
    private static List<Polygon>[] containers;
    private static final class Request {
        Context context;Object asset;View target;byte[] matrix;String key;
    }
    private static final class Polygon {
        int page,palette,flags;float[] xyz,u,v,r,g,b;
    }
    private static final class Texture {int width,height;byte[] pixels;}
    private static final class Mesh {
        short[] palette;Map<Integer,Texture> textures=new HashMap<>();
        List<Polygon>[] floors,scenes;int[][] linked;int[] sceneFloors;Map<Integer,List<Polygon>> props=new HashMap<>();
        Map<Integer,Integer> containerKinds=new HashMap<>();
    }
    public static final class Picture {
        public Bitmap image;public float x,y,scale;
    }
    public static final class Rendered {
        public Object asset;public Picture field;public float[] matrix;public Map<Integer,Picture> props=new HashMap<>();
        public Map<Integer,Integer> containerKinds=new HashMap<>();
        private Mesh mesh;private volatile View target;
        private final Map<String,Picture> containers=new LinkedHashMap<String,Picture>(32,.75f,true) {
            protected boolean removeEldestEntry(Map.Entry<String,Picture> e){return size()>32;}
        };
        private final Set<String> queued=new HashSet<>();
    }
    private static Object get(Object o,String key)throws Exception {Method m=o.getClass().getMethod("get"+key);m.setAccessible(true);return m.invoke(o);}
    private static float number(Object o,String key)throws Exception{return ((Number)get(o,key)).floatValue();}
    private static int half(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
    public static void update(byte[] bytes) {
        if(bytes==null||bytes.length!=18)return;
        float[] m=matrix(bytes);
        for(int row=0;row<3;row++) {float length=0;for(int i=0;i<3;i++)length+=m[row*3+i]*m[row*3+i];if(Math.abs(length-2)> .03f)return;}
        camera=bytes.clone();
    }
    private static float[] matrix(byte[] b){float[] m=new float[9];for(int i=0;i<9;i++)m[i]=(short)half(b,i*2)/(4096f*(float)Math.sqrt(.5));return m;}
    public static byte[] defaultCamera() {
        short[] values={2896,0,2896,-1837,-3166,1837,2238,-2598,-2238};byte[] bytes=new byte[18];
        for(int i=0;i<values.length;i++){bytes[i*2]=(byte)values[i];bytes[i*2+1]=(byte)(values[i]>>8);}return bytes;
    }
    private static boolean nativeDefault(Object asset) {try{return "native-default".equals(get(asset,"Projection"));}catch(Exception e){return false;}}
    private static String key(Object asset,byte[] m)throws Exception {return get(asset,"Key")+":"+Arrays.toString(m);}
    public static synchronized Object[] resolve(Context context,Object asset,View target) {
        byte[] m=camera;if(m==null||asset==null)return null;
        try {
            if(Boolean.TRUE.equals(get(asset,"RuntimeDependent")))return null;
            String key=key(asset,m);Rendered ready=views.get(key);
            if(ready!=null){ready.target=target;return new Object[]{ready.asset,ready.field.image};}
            if(!key.equals(failed)) {
                Request request=new Request();request.context=context;request.asset=asset;request.target=target;request.matrix=m;request.key=key;pending=request;
                if(!running){running=true;worker.execute(()->drain());}
            }
            String scene=(String)get(asset,"Key");Rendered previous=null;
            for(Rendered value:views.values())if(scene.equals(get(value.asset,"Key")))previous=value;
            return previous==null?null:new Object[]{previous.asset,previous.field.image};
        }catch(Exception e){return null;}
    }
    private static void drain() {
        while(true) {
            Request request;
            synchronized(Bof4FieldMap.class){request=pending;pending=null;if(request==null){running=false;return;}}
            try {
                Rendered rendered;
                synchronized(Bof4FieldMap.class){rendered=views.get(request.key);}
                if(rendered==null)rendered=render(request.context,request.asset,request.matrix);
                synchronized(Bof4FieldMap.class){views.put(request.key,rendered);assets.put(rendered.asset,new WeakReference<>(rendered));}
                rendered.target=request.target;request.target.postInvalidate();
            }catch(Exception e){synchronized(Bof4FieldMap.class){failed=request.key;}Log.e("Bof4FieldMap","Native field rendering failed",e);}
        }
    }
    public static synchronized Rendered find(Object asset){WeakReference<Rendered> reference=assets.get(asset);return reference==null?null:reference.get();}
    public static int containerKind(Object asset,int model){Rendered r=find(asset);Integer kind=r==null?null:r.containerKinds.get(model);return kind==null?-1:kind;}
    private static int[] objectTransform(byte[] actor,int at) {
        return new int[]{half(actor,at+96)&4095,half(actor,at+98)&4095,half(actor,at+100)&4095,
            (short)half(actor,at+120),(short)half(actor,at+122),(short)half(actor,at+124)};
    }
    private static String containerKey(int kind,int[] values){return kind+":"+Arrays.toString(values);}
    /** Static treasure models use the actor's native rotation and scale. */
    public static Picture containerPicture(Rendered view,byte[] actor,int at) {
        int model=actor[at+84]&255;Integer kind=view.containerKinds.get(model);if(kind==null)return view.props.get(model);
        int[] values=objectTransform(actor,at);String key=containerKey(kind,values);
        synchronized(view) {
            Picture ready=view.containers.get(key);if(ready!=null)return ready;
            if(!view.queued.add(key))return null;
        }
        worker.execute(()->{
            try {
                Picture ready=picture(view.mesh,view.mesh.props.get(model),objectMatrix(view.matrix,values),640);
                synchronized(view){view.containers.put(key,ready);}
                View target=view.target;if(target!=null)target.postInvalidate();
            }catch(Exception e){Log.w("Bof4FieldMap","Container rotation unavailable",e);}
            finally{synchronized(view){view.queued.remove(key);}}
        });
        return null;
    }
    private static float[] objectMatrix(float[] camera,int[] values) {
        double unit=Math.PI/2048;float sx=(float)Math.sin(values[0]*unit),cx=(float)Math.cos(values[0]*unit);
        float sy=(float)Math.sin(values[1]*unit),cy=(float)Math.cos(values[1]*unit),sz=(float)Math.sin(values[2]*unit),cz=(float)Math.cos(values[2]*unit);
        float[] rotation={cy*cz,sx*sy*cz-cx*sz,cx*sy*cz+sx*sz,cy*sz,sx*sy*sz+cx*cz,cx*sy*sz-sx*cz,-sy,sx*cy,cx*cy};
        float[] result=new float[9];
        for(int row=0;row<3;row++)for(int column=0;column<3;column++) {
            float sum=0;for(int k=0;k<3;k++)sum+=camera[row*3+k]*rotation[k*3+column];
            result[row*3+column]=sum*values[3+column]/4096f;
        }
        return result;
    }
    public static float[] containerOrigin(byte[] actor,int at) {
        return new float[]{word(actor,at+12)/8192f+(short)half(actor,at+112)/32f-4,
            word(actor,at+16)/8192f+(short)half(actor,at+114)/32f,
            word(actor,at+20)/8192f+(short)half(actor,at+116)/32f-4};
    }
    private static int word(byte[] bytes,int at){return half(bytes,at)|(half(bytes,at+2)<<16);}
    public static Matrix camera(Object asset,float width) {
        Matrix m=new Matrix();if(find(asset)==null&&!nativeDefault(asset))m.setValues(new float[]{-1,0,width,0,1,0,0,0,1});return m;
    }
    public static float[] coordinates(Object asset,float x,float y,float z)throws Exception {
        Rendered view=find(asset);if(view!=null)return project(view.matrix,x,y,z);
        if(nativeDefault(asset))return project(matrix(defaultCamera()),x,y,z);
        String projection=(String)get(asset,"Projection");
        if(projection.equals("top"))return new float[]{x,z};
        if(projection.equals("iso-ne"))return new float[]{x-z,(x+z)*.7f-y};
        if(projection.equals("iso-nw"))return new float[]{-x-z,(-x+z)*.7f-y};
        if(projection.equals("iso-se"))return new float[]{x+z,(x-z)*.7f-y};
        return new float[]{-x+z,(-x-z)*.7f-y};
    }
    public static Object project(Object asset,Object point) {
        try {float[] p=coordinates(asset,number(point,"X"),number(point,"Y"),number(point,"Z"));return Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class).newInstance(p[0],p[1]);}
        catch(Exception e){throw new IllegalStateException(e);}
    }
    private static float[] project(float[] m,float x,float y,float z){return new float[]{m[0]*x+m[1]*y+m[2]*z,m[3]*x+m[4]*y+m[5]*z};}
    public static float depth(Object asset,float x,float y,float z) {
        Rendered v=find(asset);float[] m=v==null?(nativeDefault(asset)?matrix(defaultCamera()):null):v.matrix;
        return m==null?x-z+1.4f*y:-(m[6]*x+m[7]*y+m[8]*z);
    }
    private static int integer(InputStream in)throws IOException {return byteValue(in)|(byteValue(in)<<8)|(byteValue(in)<<16)|(byteValue(in)<<24);}
    private static int byteValue(InputStream in)throws IOException {int b=in.read();if(b<0)throw new EOFException();return b;}
    private static int count(InputStream in,int limit)throws IOException {int n=integer(in);if(n<0||n>limit)throw new IOException("Invalid geometry length");return n;}
    private static byte[] bytes(InputStream in,int n)throws IOException {byte[] b=new byte[n];int at=0;while(at<n){int k=in.read(b,at,n-at);if(k<0)throw new EOFException();at+=k;}return b;}
    private static List<Polygon> polygons(InputStream in)throws IOException {
        int count=count(in,50000);List<Polygon> result=new ArrayList<>(count);
        for(int i=0;i<count;i++) {
            Polygon p=new Polygon();int n=count(in,4);if(n!=3&&n!=4)throw new IOException("Invalid polygon");
            p.page=integer(in);p.palette=integer(in);p.flags=integer(in);p.xyz=new float[n*3];p.u=new float[n];p.v=new float[n];p.r=new float[n];p.g=new float[n];p.b=new float[n];
            for(int j=0;j<n;j++){for(int k=0;k<3;k++)p.xyz[j*3+k]=Float.intBitsToFloat(integer(in));p.u[j]=byteValue(in);p.v[j]=byteValue(in);int color=byteValue(in)|(byteValue(in)<<8);p.r[j]=(color&31)*8;p.g[j]=((color>>5)&31)*8;p.b[j]=((color>>10)&31)*8;}
            result.add(p);
        }
        return result;
    }
    private static boolean mask(Mesh mesh,Polygon p) {
        float red=0,green=0,blue=0;
        for(int i=0;i<p.u.length;i++){red=Math.max(red,p.r[i]);green=Math.max(green,p.g[i]);blue=Math.max(blue,p.b[i]);}
        if(red==0&&green==0&&blue==0)return true;
        Texture texture=mesh.textures.get(p.page);int base=p.palette*16;
        if(texture==null||base<0||base+((p.page&128)!=0?256:16)>mesh.palette.length)return false;
        int left=255,top=255,right=0,bottom=0;
        for(int i=0;i<p.u.length;i++){left=Math.min(left,(int)p.u[i]);right=Math.max(right,(int)p.u[i]);top=Math.min(top,(int)p.v[i]);bottom=Math.max(bottom,(int)p.v[i]);}
        for(int v=top;v<=bottom;v++)for(int u=left;u<=right;u++) {
            int color=mesh.palette[base+(texture.pixels[(v%texture.height)*texture.width+u%texture.width]&255)]&65535;
            if(((color&31)!=0&&red!=0)||(((color>>5)&31)!=0&&green!=0)||(((color>>10)&31)!=0&&blue!=0))return false;
        }
        return true;
    }
    private static boolean material(Mesh mesh,Polygon p) {
        return mesh.textures.containsKey(p.page)&&p.palette>=0&&p.palette*16+((p.page&128)!=0?256:16)<=mesh.palette.length;
    }
    private static void addContainers(Context context,String area,Mesh mesh)throws Exception {
        if(containers==null) {
            try(InputStream in=Bof4MapAssets.open(context,"container_models.json")) {
                ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[4096];int n;
                while((n=in.read(buffer))>=0)out.write(buffer,0,n);
                containerModels=new JSONObject(new String(out.toByteArray(),"UTF-8"));
            }
            try(InputStream in=new BufferedInputStream(Bof4MapAssets.open(context,"containers.bin"))) {
                if(integer(in)!=0x31434642)throw new IOException("Invalid container bank");
                int n=count(in,8192);byte[] palette=bytes(in,n*2);containerPalette=new short[n];
                for(int i=0;i<n;i++)containerPalette[i]=(short)half(palette,i*2);
                containerTexture=new Texture();containerTexture.width=count(in,256);containerTexture.height=count(in,256);
                containerTexture.pixels=bytes(in,containerTexture.width*containerTexture.height);
                List<Polygon>[] groups=new List[3];for(int i=0;i<3;i++)groups[i]=polygons(in);
                if(in.read()!=-1)throw new IOException("Trailing container geometry");containers=groups;
            }
        }
        JSONObject models=containerModels.optJSONObject(area);if(models==null)return;
        int base=mesh.palette.length;mesh.palette=Arrays.copyOf(mesh.palette,base+containerPalette.length);
        System.arraycopy(containerPalette,0,mesh.palette,base,containerPalette.length);mesh.textures.put(256,containerTexture);
        for(Iterator<String> it=models.keys();it.hasNext();) {
            String id=it.next();int model=Integer.parseInt(id),kind=models.getInt(id);List<Polygon> group=new ArrayList<>();
            for(Polygon original:containers[kind]) {
                Polygon p=new Polygon();p.page=original.page;p.palette=original.palette+base/16;p.flags=original.flags;
                p.xyz=original.xyz;p.u=original.u;p.v=original.v;p.r=original.r;p.g=original.g;p.b=original.b;group.add(p);
            }
            mesh.props.put(model,group);mesh.containerKinds.put(model,kind);
        }
    }
    private static Mesh mesh(Context context,String area)throws Exception {
        Mesh m=meshes.get(area);if(m!=null)return m;
        try(InputStream in=new BufferedInputStream(Bof4MapAssets.open(context,"geometry/"+area+".bin"))) {
            int magic=integer(in);if(magic!=0x31564642&&magic!=0x32564642)throw new IOException("Invalid native geometry");
            int textures=count(in,256),palettes=count(in,8192),floors=count(in,32),scenes=count(in,256),props=count(in,256);
            m=new Mesh();byte[] colors=bytes(in,palettes*2);m.palette=new short[palettes];for(int i=0;i<palettes;i++)m.palette[i]=(short)half(colors,i*2);
            for(int i=0;i<textures;i++){int id=count(in,255);Texture t=new Texture();t.width=count(in,256);t.height=count(in,256);if(t.width==0||t.height==0)throw new IOException("Empty texture");t.pixels=bytes(in,t.width*t.height);m.textures.put(id,t);}
            m.floors=new List[floors];m.scenes=new List[scenes];m.linked=new int[scenes][];m.sceneFloors=new int[scenes];
            // Native layers use opaque black surfaces to mask other rooms. A full-area
            // cutaway must not let those surfaces cover adjacent terrain and scenery.
            for(int i=0;i<floors;i++){m.floors[i]=polygons(in);for(Iterator<Polygon> it=m.floors[i].iterator();it.hasNext();){Polygon p=it.next();if(!material(m,p)||mask(m,p))it.remove();}}
            for(int i=0;i<scenes;i++){m.sceneFloors[i]=magic==0x32564642?count(in,floors-1):Math.min(i,floors-1);m.linked[i]=new int[count(in,scenes)];for(int j=0;j<m.linked[i].length;j++)m.linked[i][j]=count(in,scenes-1);m.scenes[i]=polygons(in);for(Iterator<Polygon> it=m.scenes[i].iterator();it.hasNext();){Polygon p=it.next();if(!material(m,p)||mask(m,p))it.remove();}}
            for(int i=0;i<props;i++){int id=count(in,255);m.props.put(id,polygons(in));}
            if(in.read()!=-1)throw new IOException("Trailing native geometry");
        }
        try{addContainers(context,area,m);}catch(Exception e){Log.w("Bof4FieldMap","Container assets unavailable",e);}
        meshes.put(area,m);return m;
    }
    public static Rendered render(Context context,Object asset,byte[] camera)throws Exception {
        String area=(String)get(asset,"AreaKey");Mesh mesh=mesh(context,area);List<Polygon> polys=new ArrayList<>();
        int descriptor=((Number)get(asset,"Descriptor")).intValue();List<Integer> layers=new ArrayList<>();
        if(descriptor>=0&&descriptor<mesh.linked.length)collect(mesh,descriptor,polys,layers);
        else for(Object layer:(List<?>)get(asset,"LayerOrder")){int n=((Number)layer).intValue();if(n>=0&&n<mesh.floors.length){layers.add(n);polys.addAll(mesh.floors[n]);}}
        boolean solid=false;for(Polygon p:polys)if((p.flags&16)==0){solid=true;break;}
        // Weather-only descriptors need their underlying room. Subtractive fog
        // painted on an empty canvas produces black instead of a map.
        if(!solid&&mesh.scenes.length>0){polys.clear();layers.clear();collect(mesh,0,polys,layers);}
        Rendered r=new Rendered();r.matrix=matrix(camera);r.field=polys.isEmpty()?null:picture(mesh,polys,r.matrix,1400);
        if(r.field==null||!opaque(r.field.image)) {
            polys.clear();layers.clear();
            if(mesh.scenes.length>0)collect(mesh,0,polys,layers);
            else for(int i=0;i<mesh.floors.length;i++){layers.add(i);polys.addAll(mesh.floors[i]);}
            r.field=picture(mesh,polys,r.matrix,1400);
        }
        r.mesh=mesh;
        for(Map.Entry<Integer,List<Polygon>> entry:mesh.props.entrySet()) {
            Integer kind=mesh.containerKinds.get(entry.getKey());
            if(kind==null){r.props.put(entry.getKey(),picture(mesh,entry.getValue(),r.matrix,640));continue;}
            for(int turn=0;turn<4;turn++) {
                int[] values={0,turn*1024,0,4096,4096,4096};String key=containerKey(kind,values);
                Picture ready=r.containers.get(key);
                if(ready==null){ready=picture(mesh,entry.getValue(),objectMatrix(r.matrix,values),640);r.containers.put(key,ready);}
                if(turn==0)r.props.put(entry.getKey(),ready);
            }
        }
        r.containerKinds.putAll(mesh.containerKinds);
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVMapAsset");
        r.asset=type.getConstructor(String.class,String.class,int.class,String.class,String.class,int.class,int.class,String.class,float.class,float.class,float.class,float.class,float.class,float.class,float.class,List.class,boolean.class).newInstance(
            get(asset,"Key"),area,descriptor,get(asset,"Name"),get(asset,"Path"),r.field.image.getWidth(),r.field.image.getHeight(),"native-camera:"+Arrays.toString(camera),r.field.x,r.field.y,r.field.scale,24f,0f,0f,0f,layers,false);
        synchronized(Bof4FieldMap.class){assets.put(r.asset,new WeakReference<>(r));}return r;
    }
    private static void collect(Mesh mesh,int descriptor,List<Polygon> polygons,List<Integer> layers) {
        TreeSet<Integer> floors=new TreeSet<>(Collections.reverseOrder());
        for(int linked:mesh.linked[descriptor])floors.add(mesh.sceneFloors[linked]);
        layers.addAll(floors);for(int floor:floors)polygons.addAll(mesh.floors[floor]);
        for(int linked:mesh.linked[descriptor])polygons.addAll(mesh.scenes[linked]);
    }
    private static boolean opaque(Bitmap image){int[] pixels=new int[image.getWidth()];for(int y=0;y<image.getHeight();y++){image.getPixels(pixels,0,pixels.length,0,y,pixels.length,1);for(int pixel:pixels)if((pixel>>>24)!=0)return true;}return false;}
    private static Picture picture(Mesh mesh,List<Polygon> polygons,float[] matrix,int size)throws IOException {
        if(polygons.isEmpty())throw new IOException("Empty native scene");
        float lowX=Float.MAX_VALUE,lowY=Float.MAX_VALUE,highX=-Float.MAX_VALUE,highY=-Float.MAX_VALUE;
        List<float[]> positions=new ArrayList<>();List<Integer> order=new ArrayList<>();float[] depths=new float[polygons.size()];
        for(int i=0;i<polygons.size();i++){
            Polygon p=polygons.get(i);float[] xy=new float[p.u.length*2];float d=0;
            for(int j=0;j<p.u.length;j++){float[] pos=project(matrix,p.xyz[j*3],p.xyz[j*3+1],p.xyz[j*3+2]);xy[j*2]=pos[0];xy[j*2+1]=pos[1];lowX=Math.min(lowX,pos[0]);lowY=Math.min(lowY,pos[1]);highX=Math.max(highX,pos[0]);highY=Math.max(highY,pos[1]);d+=matrix[6]*p.xyz[j*3]+matrix[7]*p.xyz[j*3+1]+matrix[8]*p.xyz[j*3+2];}
            positions.add(xy);order.add(i);depths[i]=d/p.u.length;
        }
        final float[] sort=depths;Collections.sort(order,(a,b)->Float.compare(sort[b],sort[a]));
        Picture picture=new Picture();picture.x=lowX;picture.y=lowY;picture.scale=Math.min(10,(size-48)/Math.max(1,Math.max(highX-lowX,highY-lowY)));
        int width=(int)Math.ceil((highX-lowX)*picture.scale+48),height=(int)Math.ceil((highY-lowY)*picture.scale+48);int[] pixels=new int[width*height];
        for(int index:order){Polygon p=polygons.get(index);float[] xy=positions.get(index);for(int i=0;i<xy.length;i+=2){xy[i]=(xy[i]-lowX)*picture.scale+24;xy[i+1]=(xy[i+1]-lowY)*picture.scale+24;}
            float determinant=(xy[2]-xy[0])*(xy[5]-xy[1])-(xy[4]-xy[0])*(xy[3]-xy[1]);if(determinant<0&&(p.flags&8)==0)continue;
            Texture t=mesh.textures.get(p.page);int palette=p.palette*16;if(t==null||palette<0||palette+((p.page&128)!=0?256:16)>mesh.palette.length)continue;
            triangle(pixels,width,height,xy,p,t,mesh.palette,palette,0,1,2);if(p.u.length==4)triangle(pixels,width,height,xy,p,t,mesh.palette,palette,1,2,3);
        }
        picture.image=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);return picture;
    }
    private static int clamp(float v){return Math.max(0,Math.min(255,(int)v));}
    private static void triangle(int[] pixels,int width,int height,float[] xy,Polygon p,Texture t,short[] palette,int base,int a,int b,int c) {
        float x0=xy[a*2],y0=xy[a*2+1],x1=xy[b*2],y1=xy[b*2+1],x2=xy[c*2],y2=xy[c*2+1];
        float det=(x1-x0)*(y2-y0)-(x2-x0)*(y1-y0);if(Math.abs(det)<.001f)return;
        int left=Math.max(0,(int)Math.floor(Math.min(x0,Math.min(x1,x2)))),right=Math.min(width-1,(int)Math.ceil(Math.max(x0,Math.max(x1,x2))));
        int top=Math.max(0,(int)Math.floor(Math.min(y0,Math.min(y1,y2)))),bottom=Math.min(height-1,(int)Math.ceil(Math.max(y0,Math.max(y1,y2))));
        float bx=(y2-y0)/det,by=-(x2-x0)/det,cx=-(y1-y0)/det,cy=(x1-x0)/det;
        for(int y=top;y<=bottom;y++){
            float wb=(left+.5f-x0)*bx+(y+.5f-y0)*by,wc=(left+.5f-x0)*cx+(y+.5f-y0)*cy;
            for(int x=left;x<=right;x++,wb+=bx,wc+=cx){float wa=1-wb-wc;if(wa<-.00001f||wb<-.00001f||wc<-.00001f)continue;
                int u=((int)Math.floor(wa*p.u[a]+wb*p.u[b]+wc*p.u[c])&255)%t.width,v=((int)Math.floor(wa*p.v[a]+wb*p.v[b]+wc*p.v[c])&255)%t.height;
                int packed=palette[base+(t.pixels[v*t.width+u]&255)]&65535;if(packed==0)continue;
                float factor=255f/(31*128);float red=(packed&31)*(wa*p.r[a]+wb*p.r[b]+wc*p.r[c])*factor,green=((packed>>5)&31)*(wa*p.g[a]+wb*p.g[b]+wc*p.g[c])*factor,blue=((packed>>10)&31)*(wa*p.b[a]+wb*p.b[b]+wc*p.b[c])*factor;
                int at=y*width+x;if((p.flags&16)!=0&&(packed&32768)!=0){int old=pixels[at],mode=(p.flags>>5)&3;float r=(old>>16)&255,g=(old>>8)&255,bv=old&255;if(mode==0){red=(r+red)/2;green=(g+green)/2;blue=(bv+blue)/2;}else if(mode==1){red+=r;green+=g;blue+=bv;}else if(mode==2){red=r-red;green=g-green;blue=bv-blue;}else{red=r+red/4;green=g+green/4;blue=bv+blue/4;}}
                pixels[at]=0xff000000|(clamp(red)<<16)|(clamp(green)<<8)|clamp(blue);
            }
        }
    }
}
