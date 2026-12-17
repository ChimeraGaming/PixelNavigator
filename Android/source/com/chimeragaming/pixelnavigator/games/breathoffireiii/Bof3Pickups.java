package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import android.graphics.*;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Live item sacks use their active object slots, including temporary drops. */
public final class Bof3Pickups {
    private static volatile Map<Integer,Set<String>> banks=Collections.emptyMap();
    private static volatile Map<String,Sprite> itemSprites=Collections.emptyMap();
    private static volatile Sprite sack;
    private static final class Sprite { Bitmap image;float originX,originY;int key; }
    private Bof3Pickups() {}

    public static void load(Context context)throws Exception {
        JSONObject catalog=new JSONObject(new String(read(context,"items/live_pickups.json"),"UTF-8"));
        Map<Integer,Set<String>> next=new HashMap<>();JSONObject areas=catalog.getJSONObject("areas");
        for(int area=0;area<200;area++) {
            Set<String> frames=new HashSet<>();JSONArray rows=areas.getJSONArray(String.valueOf(area));
            for(int i=0;i<rows.length();i++)frames.add(rows.getString(i));next.put(area,frames);
        }
        Map<String,Sprite> decoded=new HashMap<>(),items=new HashMap<>();JSONObject rows=catalog.getJSONObject("items");Iterator<String> keys=rows.keys();
        while(keys.hasNext()){String key=keys.next();items.put(key,sprite(context,rows.getJSONObject(key),decoded));}
        sack=sprite(context,catalog.getJSONObject("sprite"),decoded);itemSprites=Collections.unmodifiableMap(items);banks=Collections.unmodifiableMap(next);
    }
    private static Sprite sprite(Context context,JSONObject row,Map<String,Sprite> decoded)throws Exception {
        String file=row.getString("file");Sprite sprite=decoded.get(file);if(sprite!=null)return sprite;
        byte[] bytes=read(context,"maps/"+file);sprite=new Sprite();sprite.image=BitmapFactory.decodeByteArray(bytes,0,bytes.length);
        if(sprite.image==null)throw new IOException("Original item sprite unavailable");
        sprite.originX=(float)row.getDouble("originX");sprite.originY=(float)row.getDouble("originY");sprite.key=row.getInt("key");decoded.put(file,sprite);return sprite;
    }
    private static Sprite sprite(Object item)throws ReflectiveOperationException {
        if("live_sack".equals(get(item,"Container")))return sack;
        return itemSprites.get(get(item,"AreaId")+":"+get(item,"X")+":"+get(item,"Y")+":"+get(item,"Name"));
    }
    public static boolean isSack(Object item)throws ReflectiveOperationException {
        Sprite sprite=sprite(item);return sprite!=null&&sprite.key==79;
    }
    private static byte[] read(Context context,String path)throws IOException {
        try(InputStream input=path.startsWith("maps/")?Bof3MapPack.open(context,path):context.getAssets().open("games/breath_of_fire_iii/"+path);
                ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] bytes=new byte[8192];int n;while((n=input.read(bytes))!=-1)out.write(bytes,0,n);return out.toByteArray();
        }
    }
    private static Object get(Object value,String name)throws ReflectiveOperationException {
        Method method=value.getClass().getMethod("get"+name);method.setAccessible(true);return method.invoke(value);
    }
    private static float number(Object value,String name)throws ReflectiveOperationException{return ((Number)get(value,name)).floatValue();}
    public static final class Pickup {
        public final int slot;public final float x,y,height;
        Pickup(int slot,float x,float y,float height){this.slot=slot;this.x=x;this.y=y;this.height=height;}
    }
    public static Pickup at(Bof3FieldState.Frame field,int slot) {
        if(field==null||slot<0||slot>=34)return null;
        byte[] objects=field.objects;int at=slot*152;Set<String> bank=banks.get(field.area);
        if(objects.length<at+152||(objects[at]&0x41)!=1||bank==null)return null;
        int index=Bof3FieldState.half(objects,at+44);
        int frame=Bof3FieldState.word(objects,at+84)+Bof3FieldState.half(objects,at+90)-0x800d3800;
        if(!bank.contains(index+":"+frame))return null;
        float x=Bof3FieldState.word(objects,at+52)/65536f,y=Bof3FieldState.word(objects,at+56)/65536f;
        if(x<0||y<0||x>=256||y>=256)return null;
        return new Pickup(slot,x,y,Bof3FieldState.word(objects,at+60)/65536f/16);
    }
    public static List<Pickup> active(int area) {
        Bof3FieldState.Frame field=Bof3FieldState.frame;List<Pickup> result=new ArrayList<>();
        if(field!=null&&field.area==area)for(int slot=0;slot<34;slot++){Pickup bag=at(field,slot);if(bag!=null)result.add(bag);}
        return result;
    }
    public static boolean isBag(Object item)throws ReflectiveOperationException {
        String container=(String)get(item,"Container");return "sack".equals(container)||"live_sack".equals(container);
    }
    public static List<Object> withoutBags(List<?> items) {
        List<Object> result=new ArrayList<>();
        try{for(Object item:items)if(!isBag(item))result.add(item);}
        catch(ReflectiveOperationException error){throw new IllegalStateException(error);}return result;
    }
    public static Pickup locate(Object item,Bof3FieldState.Frame field)throws ReflectiveOperationException {
        if(field==null||number(item,"AreaId")!=field.area)return null;
        if("sack".equals(get(item,"Container"))) {
            for(int slot=0;slot<34;slot++) {
                Pickup bag=at(field,slot);
                if(bag!=null&&Math.abs(number(item,"X")-bag.x)<1&&Math.abs(number(item,"Y")-bag.y)<1)return bag;
            }
            return null;
        }
        if(!"live_sack".equals(get(item,"Container")))return null;
        // Negative flags encode this visit's entry and live slot, never a save bit.
        int code=-((Number)get(item,"StateIndex")).intValue()-2;
        return code>=0&&code/34==field.entry?at(field,code%34):null;
    }
    public static void pulse(View view,Canvas canvas,Paint paint,float x,float y,float radius) {
        float density=view.getResources().getDisplayMetrics().density,phase=(android.os.SystemClock.uptimeMillis()%1200)/1200f;
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2*density);paint.setColor(Color.argb((int)(220*(1-phase)),255,196,38));
        canvas.drawCircle(x,y,radius+8*density*phase,paint);paint.setStyle(Paint.Style.FILL);paint.setColor(Color.WHITE);view.postInvalidateOnAnimation();
    }
    public static void pulseRendered(Object item,View view,Canvas canvas,Paint paint,float x,float y,float unit)throws ReflectiveOperationException {
        Sprite art=sprite(item);if(art==null)return;
        pulse(view,canvas,paint,x+(art.image.getWidth()*.5f-art.originX)*unit,y+(art.image.getHeight()*.5f-art.originY)*unit,
                Math.max(Math.max(art.image.getWidth(),art.image.getHeight())*.6f*unit,7*view.getResources().getDisplayMetrics().density));
    }
    public static void drawCollision(Object target,Canvas canvas,Object asset,Object transform,List<?> items) {
        View view=(View)target;if(sack==null||!view.getContext().getSharedPreferences("pixelnavigator_settings",0).getBoolean("show_pickup_items",true))return;
        try {
            int area=(int)number(asset,"AreaId");Bof3FieldState.Frame field=Bof3FieldState.frame;if(field!=null&&field.area!=area)field=null;
            float unit=number(asset,"PixelsPerCell")*number(transform,"Scale"),density=view.getResources().getDisplayMetrics().density;
            float left=number(transform,"Left"),top=number(transform,"Top"),ox=number(asset,"OriginX"),oy=number(asset,"OriginY");
            Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);paint.setFilterBitmap(false);
            for(Object item:items) {
                if(!isBag(item))continue;Sprite art=sprite(item);if(art==null)continue;Pickup bag=locate(item,field);
                if("live_sack".equals(get(item,"Container"))&&bag==null)continue;
                float x=bag==null?number(item,"X"):bag.x,y=bag==null?number(item,"Y"):bag.y;
                float px=left+(x-ox)*unit,py=top+(y-oy)*unit;
                float scale=Math.max(density,Math.min(2*density,unit/8));
                RectF sprite=new RectF(px-art.originX*scale,py-art.originY*scale,px+(art.image.getWidth()-art.originX)*scale,py+(art.image.getHeight()-art.originY)*scale);
                pulse(view,canvas,paint,sprite.centerX(),sprite.centerY(),Math.max(sprite.width(),sprite.height())*.6f);
                canvas.drawBitmap(art.image,null,sprite,paint);
            }
        } catch(Exception error){android.util.Log.e("Bof3Pickups","Collision item sprites failed",error);}
    }
}
