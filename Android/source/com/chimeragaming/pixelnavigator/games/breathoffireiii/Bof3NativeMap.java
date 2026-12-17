package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import android.graphics.*;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;

/** Original textured terrain, separated into the game's navigation rooms. */
public final class Bof3NativeMap {
    private static final String ROOT = "games/breath_of_fire_iii/maps/";
    private static final ExecutorService worker = Executors.newSingleThreadExecutor();
    private static JSONObject catalog;
    private static volatile Area area;
    private static volatile Picture picture;
    private static volatile String failure;
    private static Request pending;
    private static volatile JSONObject markers;
    private static boolean loadingMarkers;
    private static JSONObject partySprites;
    private static boolean running;
    private static volatile String failedRequest;
    private static final Map<String,Picture> pictures = new LinkedHashMap<String,Picture>(4,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Picture> entry) { return size()>4; }
    };
    private static final class Area { int id,cols,rows,mainRoom; byte[] grid; Bof3Geometry.Mesh mesh; JSONObject sprites; Map<Integer,JSONObject> rooms=new HashMap<>(); }
    private static final class Layer { Bitmap image; float x,y; }
    private static final class Picture { Area area; int room; Bof3Geometry.Rendered rendered; Bitmap image; float minX,minY,scale,margin; Map<Integer,Layer> layers=new HashMap<>(); }
    private static final class Request { View view; int id; float x,y; }
    private static volatile Prepared prepared;
    private static final class Prepared {
        final Picture picture; final Bof3FieldState.Frame field; final List<Figure> figures;
        Prepared(Picture picture,Bof3FieldState.Frame field,List<Figure> figures) {
            this.picture=picture;this.field=field;this.figures=figures;
        }
    }
    private static final class Figure { Bitmap image; float x,y,height,originX,originY; boolean player,bag; int slot; }
    private static final Map<String,Bitmap> sprites=new LinkedHashMap<String,Bitmap>(256,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>256;}
    };
    private Bof3NativeMap() {}

    private static Object get(Object value,String name)throws ReflectiveOperationException {
        Method method=value.getClass().getMethod("get"+name);method.setAccessible(true);return method.invoke(value);
    }
    private static float number(Object value,String name)throws ReflectiveOperationException { return ((Number)get(value,name)).floatValue(); }
    private static byte[] read(Context context,String path)throws IOException {
        try(InputStream in=Bof3MapPack.open(context,ROOT+path);ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];int n;while((n=in.read(buffer))>=0)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    private static int half(byte[] bytes,int at) { return(bytes[at]&255)|((bytes[at+1]&255)<<8); }
    private static int cell(Area map,float x,float y) {
        int c=Math.max(0,Math.min(map.cols-1,(int)x)),r=Math.max(0,Math.min(map.rows-1,(int)y));return r*map.cols+c;
    }
    private static int room(Area map,float x,float y) {return x==-1&&y==-1?map.mainRoom:half(map.grid,8+map.cols*map.rows*4+cell(map,x,y)*2);}
    private static float height(Area map,float x,float y) {
        int at=8+cell(map,x,y)*4;float u=x-(float)Math.floor(x),v=y-(float)Math.floor(y);
        return(map.grid[at]*(1-u)*(1-v)+map.grid[at+1]*u*(1-v)+map.grid[at+2]*(1-u)*v+map.grid[at+3]*u*v)*2;
    }
    private static PointF point(Picture image,float x,float y) {
        if(image.rendered!=null)return image.rendered.point(x,y,height(image.area,x,y));
        return new PointF(((x-y)*16-image.minX)*image.scale+image.margin,
                ((x+y)*11.2f-height(image.area,x,y)-image.minY)*image.scale+image.margin);
    }
    private static synchronized void request(View view,int id,float x,float y) {
        Area current=area;
        String requestKey=id+":"+(current!=null&&current.id==id?room(current,x,y):"*");
        if(requestKey.equals(failedRequest))return;
        if(failedRequest!=null&&!requestKey.equals(failedRequest))failure=null;
        if(current!=null&&current.id==id) {
            Bof3FieldState.Frame field=Bof3FieldState.frame;if(field!=null&&field.area!=id)field=null;
            Picture cached=pictures.get(id+":"+Bof3Geometry.signature(current.mesh,room(current,x,y),field));
            if(cached!=null){
                picture=cached;Prepared complete=prepared;
                if(complete!=null&&complete.picture==cached&&complete.field==Bof3FieldState.frame)return;
            }
        }
        Request next=new Request();next.view=view;next.id=id;next.x=x;next.y=y;pending=next;
        if(!running){running=true;worker.execute(Bof3NativeMap::drain);}
    }
    private static void drain() {
        while(true) {
            Request job;
            synchronized(Bof3NativeMap.class){job=pending;pending=null;if(job==null){running=false;return;}}
            try {
                Context context=job.view.getContext();Area current=area;
                if(current==null||current.id!=job.id) {
                    if(catalog==null)catalog=new JSONObject(new String(read(context,"rendering/catalog.json"),"UTF-8"));
                    if(markers==null)markers=new JSONObject(new String(read(context,"rendering/markers.json"),"UTF-8"));
                    if(partySprites==null)partySprites=new JSONObject(new String(read(context,"rendering/sprites/party/catalog.json"),"UTF-8"));
                    JSONObject entry=null;JSONArray list=catalog.getJSONArray("areas");
                    for(int i=0;i<list.length();i++)if(list.getJSONObject(i).getInt("id")==job.id){entry=list.getJSONObject(i);break;}
                    if(entry==null)throw new IOException("No original rendering for area "+job.id);
                    current=new Area();current.id=job.id;current.cols=entry.getInt("cols");current.rows=entry.getInt("rows");
                    current.grid=read(context,String.format(Locale.US,"rendering/%03d.bin",job.id));
                    current.sprites=new JSONObject(new String(read(context,String.format(Locale.US,"rendering/sprites/%03d.json",job.id)),"UTF-8"));
                    if(current.grid.length!=8+current.cols*current.rows*7)throw new IOException("Invalid room grid length");
                    JSONArray rooms=entry.getJSONArray("rooms");int largest=0;
                    for(int i=0;i<rooms.length();i++) {
                        JSONObject r=rooms.getJSONObject(i);int id=r.getInt("id");current.rooms.put(id,r);
                        int size=r.getInt("width")*r.getInt("height");if(size>largest){largest=size;current.mainRoom=id;}
                    }
                    current.mesh=Bof3Geometry.load(context,job.id);area=current;
                }
                Bof3FieldState.Frame field=Bof3FieldState.frame;if(field!=null&&field.area!=job.id)field=null;
                int label=room(current,job.x,job.y);String key=job.id+":"+Bof3Geometry.signature(current.mesh,label,field);
                Picture ready;
                synchronized(Bof3NativeMap.class){ready=pictures.get(key);}
                if(ready==null) {
                    if(!current.rooms.containsKey(label)){failure=null;failedRequest=null;job.view.postInvalidate();continue;}
                    ready=new Picture();ready.area=current;ready.room=label;
                    ready.rendered=Bof3Geometry.render(current.mesh,label,field);ready.image=ready.rendered.image;
                    ready.minX=ready.rendered.minX;ready.minY=ready.rendered.minY;ready.scale=ready.rendered.scale;ready.margin=16;
                    synchronized(Bof3NativeMap.class){pictures.put(key,ready);}
                }
                List<Figure> nextFigures=new ArrayList<>();
                if(field!=null&&field.area==job.id)for(int at=0;at<field.objects.length;at+=152) {
                    byte[] objects=field.objects;
                    if((objects[at]&1)==0)continue;
                    int index=half(objects,at+44),frame=Bof3FieldState.word(objects,at+84)+half(objects,at+90)-0x800d3800;
                    JSONObject sprite=current.sprites.optJSONObject(index+":"+frame);Bof3FieldPartySprites.Sprite nativeParty=sprite==null?Bof3FieldPartySprites.find(context,field,objects,at):null;if(sprite==null&&nativeParty==null)continue;
                    float x=Bof3FieldState.word(objects,at+52)/65536f,y=Bof3FieldState.word(objects,at+56)/65536f;
                    if(x<0||y<0||x>=current.cols||y>=current.rows||room(current,x,y)!=label)continue;
                    String file=nativeParty==null?sprite.getString("file"):nativeParty.file,cacheKey=file+(nativeParty!=null&&nativeParty.flip?":mirror":"");Bitmap image=sprites.get(cacheKey);
                    if(image==null){byte[] bytes=read(context,file);image=BitmapFactory.decodeByteArray(bytes,0,bytes.length);if(image==null)continue;if(nativeParty!=null&&nativeParty.flip){Matrix mirror=new Matrix();mirror.setScale(-1,1);image=Bitmap.createBitmap(image,0,0,image.getWidth(),image.getHeight(),mirror,false);}sprites.put(cacheKey,image);}
                    Figure figure=new Figure();figure.image=image;figure.x=x;figure.y=y;
                    figure.bag=sprite!=null&&sprite.optInt("key")==79;figure.slot=at/152;
                    figure.height=Bof3FieldState.word(objects,at+60)/65536f/16;
                    figure.originX=nativeParty==null?(float)sprite.getDouble("originX"):nativeParty.flip?image.getWidth()-nativeParty.originX:nativeParty.originX;figure.originY=nativeParty==null?(float)sprite.getDouble("originY"):nativeParty.originY;nextFigures.add(figure);
                }
                if(field!=null&&field.area==job.id&&field.actors!=null&&field.actors.length==960) {
                    String[] names={"ryu","nina","garr","teepo","rei","momo","peco"};
                    for(int at=0;at<960;at+=320) {
                        byte[] actors=field.actors;int member=actors[at+121]&255;
                        if((actors[at]&0x41)!=1||member>=names.length)continue;
                        String name=names[member];if(field.phase>=8&&(member==0||member==1))name+="_adult";
                        JSONObject sprite=partySprites.optJSONObject(name+":"+(actors[at+8]&7));if(sprite==null)continue;
                        float x=Bof3FieldState.word(actors,at+52)/65536f,y=Bof3FieldState.word(actors,at+56)/65536f;
                        if(x<0||y<0||x>=current.cols||y>=current.rows||room(current,x,y)!=label)continue;
                        String file=sprite.getString("file");Bitmap image=sprites.get(file);
                        if(image==null){byte[] bytes=read(context,file);image=BitmapFactory.decodeByteArray(bytes,0,bytes.length);if(image==null)continue;sprites.put(file,image);}
                        Figure figure=new Figure();figure.image=image;figure.x=x;figure.y=y;figure.height=Bof3FieldState.word(actors,at+60)/65536f/16;figure.player=at==0;
                        figure.originX=(float)sprite.getDouble("originX");figure.originY=(float)sprite.getDouble("originY");nextFigures.add(figure);
                    }
                }
                // Publish the room, sampled state and sprites together. Keep this
                // completed set visible while the next sample is prepared.
                final Picture projection=ready;
                nextFigures.sort(Comparator.comparingDouble(f->projection.rendered.depth(f.x,f.y,f.height)));prepared=new Prepared(ready,field,nextFigures);
                picture=ready;failure=null;failedRequest=null;job.view.postInvalidate();
            } catch(Exception error){
                Area current=area;failedRequest=job.id+":"+(current!=null&&current.id==job.id?room(current,job.x,job.y):"*");
                failure="Original map unavailable. Select Collision Map in Settings.";
                android.util.Log.e("Bof3NativeMap","Area "+job.id,error);job.view.postInvalidate();
            }
        }
    }
    public static boolean draw(Object target,Canvas canvas,RectF content,Object asset,Object player,List<?> unclaimed) {
        View view=(View)target;
        if(!Bof3MapStyle.rendering(view.getContext()))return false;
        try {
            int id=((Number)get(asset,"AreaId")).intValue();float x=number(player,"X"),y=number(player,"Y");
            Area available=area;
            if(available!=null&&available.id==id&&!available.rooms.containsKey(room(available,x,y)))return false;
            request(view,id,x,y);Prepared completed=prepared;Picture ready=completed==null?picture:completed.picture;
            Area current=area;
            if((id+":"+(current!=null&&current.id==id?room(current,x,y):"*")).equals(failedRequest))return false;
            Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);paint.setColor(Color.rgb(2,7,17));canvas.drawRect(content,paint);
            if(ready==null||ready.area.id!=id||ready.room!=room(ready.area,x,y)) {
                paint.setColor(Color.LTGRAY);paint.setTextSize(14*view.getResources().getDisplayMetrics().scaledDensity);paint.setTextAlign(Paint.Align.CENTER);
                canvas.drawText(failure==null?"Loading original map...":failure,content.centerX(),content.centerY(),paint);return true;
            }
            Field zoomField=view.getClass().getDeclaredField("zoom");zoomField.setAccessible(true);float zoom=zoomField.getFloat(view);
            float scale=Math.min(content.width()/ready.image.getWidth(),content.height()/ready.image.getHeight())*zoom;
            PointF p=point(ready,x,y);float width=ready.image.getWidth()*scale,height=ready.image.getHeight()*scale;
            float left=offset(content.centerX()-p.x*scale,width,content.left,content.right);
            float top=offset(content.centerY()-p.y*scale,height,content.top,content.bottom);
            canvas.save();canvas.clipRect(content);
            paint.setFilterBitmap(false);canvas.drawBitmap(ready.image,null,new RectF(left,top,left+width,top+height),paint);
            Bof3FieldState.Frame field=Bof3FieldState.frame;
            if(field!=null&&field.area!=id)field=null;
            for(Map.Entry<Integer,Layer> entry:ready.layers.entrySet())if(Bof3FieldState.visible(entry.getKey(),field)) {
                Layer layer=entry.getValue();float lx=left+layer.x*scale,ly=top+layer.y*scale;
                canvas.drawBitmap(layer.image,null,new RectF(lx,ly,lx+layer.image.getWidth()*scale,ly+layer.image.getHeight()*scale),paint);
            }
            Prepared complete=prepared;
            if(complete!=null&&complete.picture==ready&&field!=null&&complete.field!=null
                    &&complete.field.area==id&&complete.field.entry==field.entry)for(Figure figure:complete.figures) {
                if(figure.bag&&Bof3Pickups.at(field,figure.slot)==null)continue;
                PointF position=ready.rendered.point(figure.x,figure.y,figure.height);
                float fx=position.x,fy=position.y;
                float unit=ready.scale*scale;
                float sx=left+fx*scale-figure.originX*unit,sy=top+fy*scale-figure.originY*unit;
                RectF sprite=new RectF(sx,sy,sx+figure.image.getWidth()*unit,sy+figure.image.getHeight()*unit);
                if(figure.player)playerPulse(view,canvas,paint,sprite);
                canvas.drawBitmap(figure.image,null,sprite,paint);
            }
            navigation(canvas,paint,ready,left,top,scale,view.getResources().getDisplayMetrics().density);
            paint.setColor(Color.rgb(255,209,69));paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2*view.getResources().getDisplayMetrics().density);
            if(view.getContext().getSharedPreferences("pixelnavigator_settings",0).getBoolean("show_pickup_items",true))for(Object chest:unclaimed) {
                Bof3Pickups.Pickup bag=Bof3Pickups.locate(chest,field);
                if("live_sack".equals(get(chest,"Container"))&&bag==null)continue;
                float cx=bag==null?number(chest,"X"):bag.x,cy=bag==null?number(chest,"Y"):bag.y;
                if(room(ready.area,cx,cy)!=ready.room)continue;
                PointF cp=bag==null?point(ready,cx,cy):ready.rendered.point(cx,cy,bag.height);
                if(Bof3Pickups.isBag(chest)) {
                    float unit=ready.scale*scale;
                    Bof3Pickups.pulseRendered(chest,view,canvas,paint,left+cp.x*scale,top+cp.y*scale,unit);
                } else {
                    paint.setColor(Color.rgb(255,209,69));paint.setStyle(Paint.Style.STROKE);
                    canvas.drawCircle(left+cp.x*scale,top+cp.y*scale,7*view.getResources().getDisplayMetrics().density,paint);
                }
            }
            paint.setStyle(Paint.Style.FILL);
            legend(canvas,content,view.getResources().getDisplayMetrics().density);
            canvas.restore();return true;
        } catch(Exception error){android.util.Log.e("Bof3NativeMap","Map rendering failed",error);return false;}
    }
    private static void playerPulse(View view,Canvas canvas,Paint paint,RectF sprite) {
        float density=view.getResources().getDisplayMetrics().density;
        float phase=(android.os.SystemClock.uptimeMillis()%1400)/1400f;
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(1.5f*density);
        paint.setColor(Color.argb((int)(190*(1-phase)),255,70,70));
        canvas.drawCircle(sprite.centerX(),sprite.centerY(),Math.max(sprite.width(),sprite.height())*.55f+10*density*phase,paint);
        paint.setStyle(Paint.Style.FILL);paint.setColor(Color.WHITE);
        view.postInvalidateOnAnimation();
    }
    public static boolean drawArena(View view,Canvas canvas,int id,float x,float y) {
        request(view,id,x,y);Picture ready=picture;
        if(ready==null||ready.area.id!=id||ready.room!=room(ready.area,x,y))return false;
        Paint paint=new Paint();canvas.drawColor(Color.rgb(2,7,17));
        float scale=Math.max(canvas.getWidth()/(float)ready.image.getWidth(),canvas.getHeight()/(float)ready.image.getHeight());
        float width=ready.image.getWidth()*scale,height=ready.image.getHeight()*scale;
        float left=(canvas.getWidth()-width)*.5f,top=(canvas.getHeight()-height)*.5f;
        canvas.drawBitmap(ready.image,null,new RectF(left,top,left+width,top+height),paint);return true;
    }
    private static void navigation(Canvas canvas,Paint paint,Picture ready,float left,float top,float scale,float density)throws JSONException {
        JSONObject catalog=markers;if(catalog==null)return;
        JSONArray list=catalog.optJSONArray(String.valueOf(ready.area.id));if(list==null)return;
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));paint.setTextSize(11*density);paint.setTextAlign(Paint.Align.CENTER);
        for(int i=0;i<list.length();i++) {
            JSONObject marker=list.getJSONObject(i);float x=(float)marker.getDouble("x"),y=(float)marker.getDouble("y");
            if(room(ready.area,x,y)!=ready.room)continue;
            PointF p=point(ready,x,y);String kind=marker.getString("kind");
            paint.setColor(Color.rgb(84,220,231));
            String label="entrance".equals(kind)?"D":"stairs".equals(kind)?"S":"L";
            canvas.drawText(label,left+p.x*scale,top+p.y*scale,paint);
        }
    }
    public static void collisionNavigation(Object target,Canvas canvas,Object asset,Object transform) {
        View view=(View)target;
        if(markers==null) {
            synchronized(Bof3NativeMap.class) {
                if(loadingMarkers)return;loadingMarkers=true;
                worker.execute(()->{
                    try{markers=new JSONObject(new String(read(view.getContext(),"rendering/markers.json"),"UTF-8"));view.postInvalidate();}
                    catch(Exception error){android.util.Log.e("Bof3NativeMap","Navigation unavailable",error);}
                });
            }
            return;
        }
        try {
            int id=((Number)get(asset,"AreaId")).intValue();
            JSONArray list=markers.optJSONArray(String.valueOf(id));if(list==null)return;
            float originX=number(asset,"OriginX"),originY=number(asset,"OriginY"),unit=number(asset,"PixelsPerCell")*number(transform,"Scale");
            float left=number(transform,"Left"),top=number(transform,"Top"),density=view.getResources().getDisplayMetrics().density;
            Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));paint.setTextSize(11*density);paint.setTextAlign(Paint.Align.CENTER);
            for(int i=0;i<list.length();i++) {
                JSONObject marker=list.getJSONObject(i);float x=left+((float)marker.getDouble("x")-originX)*unit,y=top+((float)marker.getDouble("y")-originY)*unit;
                String kind=marker.getString("kind"),label="entrance".equals(kind)?"D":"stairs".equals(kind)?"S":"L";
                paint.setColor(Color.BLACK);canvas.drawCircle(x,y-4*density,7*density,paint);
                paint.setColor(Color.rgb(84,220,231));canvas.drawText(label,x,y,paint);
            }
            if(Bof3MapStyle.rendering(view.getContext())&&failure!=null&&failedRequest!=null&&failedRequest.startsWith(id+":")) {
                Rect clip=canvas.getClipBounds();paint.setColor(Color.rgb(2,7,17));
                canvas.drawRect(clip.left,clip.bottom-22*density,clip.right,clip.bottom,paint);
                paint.setColor(Color.LTGRAY);paint.setTypeface(Typeface.DEFAULT);paint.setTextSize(10*density);paint.setTextAlign(Paint.Align.LEFT);
                canvas.drawText("Collision fallback - original geometry unavailable",clip.left+6*density,clip.bottom-5*density,paint);
            }
        } catch(Exception error){android.util.Log.e("Bof3NativeMap","Navigation failed",error);}
    }
    private static void legend(Canvas canvas,RectF content,float density) {
        Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);paint.setColor(Color.rgb(2,7,17));
        canvas.drawRect(content.left,content.bottom-18*density,content.right,content.bottom,paint);
        paint.setColor(Color.rgb(84,220,231));paint.setTextSize(10*density);
        canvas.drawText("D Door/Exit   S Stairs   L Ladder",content.left+6*density,content.bottom-4*density,paint);
    }
    private static float offset(float desired,float size,float start,float end) {
        return size<=end-start?start+(end-start-size)*.5f:Math.max(end-size,Math.min(start,desired));
    }
}
