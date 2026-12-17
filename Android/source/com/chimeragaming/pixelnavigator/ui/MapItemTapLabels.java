package com.chimeragaming.pixelnavigator.ui;

import android.graphics.*;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import org.json.JSONObject;
import java.io.*;
import java.util.*;

/** Hit targets are rebuilt from the same visible items and transform used to draw the map. */
public final class MapItemTapLabels {
    private static final Map<View,State> states=new WeakHashMap<>();
    private static final class Target {float x,y,radius;int item;String name;Target(float x,float y,float radius,int item,String name){this.x=x;this.y=y;this.radius=radius;this.item=item;this.name=name;}}
    private static final class State {final List<Target> targets=new ArrayList<>();final Map<Integer,Bitmap> pictures=new HashMap<>();final Rect mapBounds=new Rect();Target target;float downX,downY;boolean moved;Bitmap label;long expires;byte[] font,widths;JSONObject characters,items;}
    private MapItemTapLabels(){}
    public static void clear(View view){State state=states.get(view);if(state!=null)state.targets.clear();}
    public static boolean isTracking(View view){State state=states.get(view);return state!=null&&state.target!=null;}
    public static void update(View view,Canvas canvas,Object scene,float left,float top,float scale){
        State state=states.get(view);if(state==null){state=new State();states.put(view,state);}state.targets.clear();
        try{
            Class<?> settings=Class.forName("com.chimeragaming.pixelnavigator.PixelNavigatorSettings");Object instance=settings.getField("INSTANCE").get(null);
            java.lang.reflect.Method enabled=settings.getMethod("boolean",android.content.Context.class,String.class,boolean.class);
            boolean pickup=(Boolean)enabled.invoke(instance,view.getContext(),"show_pickup_items",true);
            boolean hidden=(Boolean)enabled.invoke(instance,view.getContext(),"show_hidden_items",true);
            Rect clip=canvas.getClipBounds();
            state.mapBounds.set(clip);
            java.lang.reflect.Method remaining=scene.getClass().getMethod("getUnclaimedMapItems");remaining.setAccessible(true);
            for(Object item:(List<?>)remaining.invoke(scene)){
                Class<?> type=item.getClass();String kind=(String)type.getMethod("getKind").invoke(item);
                if(!(pickup&&kind.equals("pickup")||hidden&&kind.equals("hidden")))continue;
                float x=left+(((Number)type.getMethod("getX").invoke(item)).intValue()+.5f)*16*scale;
                float y=top+(((Number)type.getMethod("getY").invoke(item)).intValue()+.5f)*16*scale;
                if(!clip.contains((int)x,(int)y))continue;
                String name=(String)type.getMethod("getName").invoke(item);
                int id=((Number)type.getMethod("getItemId").invoke(item)).intValue();
                if(name!=null&&!name.isEmpty())state.targets.add(new Target(x,y,Math.max(12*view.getResources().getDisplayMetrics().density,8*scale),id,name));
            }
        }catch(Exception unavailable){state.targets.clear();}
    }
    public static boolean touch(View view,MotionEvent event){
        State state=states.get(view);if(state==null)return false;float x=event.getX(),y=event.getY();
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){
            state.target=null;float best=Float.MAX_VALUE;
            for(Target target:state.targets){float distance=(float)Math.hypot(x-target.x,y-target.y);if(distance<=target.radius&&distance<best){state.target=target;best=distance;}}
            if(state.target==null)return false;state.downX=x;state.downY=y;state.moved=false;
        }else if(event.getActionMasked()==MotionEvent.ACTION_MOVE){
            if(state.target!=null&&Math.hypot(x-state.downX,y-state.downY)>ViewConfiguration.get(view.getContext()).getScaledTouchSlop())state.moved=true;
        }else if(event.getActionMasked()==MotionEvent.ACTION_UP){
            if(state.target!=null&&!state.moved){
                try{state.label=label(view,state,state.target);state.expires=SystemClock.uptimeMillis()+2000;view.invalidate();view.postInvalidateDelayed(2000);}catch(Exception unavailable){state.label=null;}
                state.target=null;view.performClick();return true;
            }state.target=null;
        }else if(event.getActionMasked()==MotionEvent.ACTION_CANCEL||event.getActionMasked()==MotionEvent.ACTION_POINTER_DOWN)state.target=null;
        return false;
    }
    private static byte[] asset(View view,String name)throws IOException {
        try(InputStream input=PokemonBundleInput.open(view.getContext().getAssets(),"games/pokemon_unbound/hud/native/"+name)){
            ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] bytes=new byte[4096];for(int n;(n=input.read(bytes))!=-1;)out.write(bytes,0,n);return out.toByteArray();
        }
    }
    private static Bitmap label(View view,State state,Target target)throws Exception {
        if(state.font==null){state.font=asset(view,"font_normal.bin");state.widths=asset(view,"width_normal.bin");JSONObject data=new JSONObject(new String(asset(view,"native.json"),"UTF-8"));state.characters=data.getJSONObject("characters");state.items=data.getJSONObject("items");}
        JSONObject item=state.items.optJSONObject(Integer.toString(target.item));String name=item==null?target.name:item.optString("name",target.name);
        Bitmap picture=state.pictures.get(target.item);
        if(picture==null){byte[] raw=asset(view,"items/"+target.item+".png");picture=BitmapFactory.decodeByteArray(raw,0,raw.length);if(picture==null)throw new IOException("Item picture unavailable");state.pictures.put(target.item,picture);}
        return nativeLabel(view,name,picture);
    }
    public static Bitmap nativeLabel(View view,String name,Bitmap picture)throws Exception {
        State state=states.get(view);if(state==null){state=new State();states.put(view,state);}
        if(state.font==null){state.font=asset(view,"font_normal.bin");state.widths=asset(view,"width_normal.bin");JSONObject data=new JSONObject(new String(asset(view,"native.json"),"UTF-8"));state.characters=data.getJSONObject("characters");state.items=data.getJSONObject("items");}
        int width=0;for(int n=0;n<name.length();n++)width+=state.widths[state.characters.optInt(name.substring(n,n+1),0xac)]&255;
        Bitmap result=Bitmap.createBitmap(58+width,36,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(result);Paint paint=new Paint();paint.setFilterBitmap(false);
        if(picture!=null)canvas.drawBitmap(picture,null,new Rect(0,2,32,34),paint);paint.setColor(0xff777777);canvas.drawRect(43,2,44,34,paint);
        int column=58;int[] pixels=new int[256];
        for(int n=0;n<name.length();n++){
            int code=state.characters.optInt(name.substring(n,n+1),0xac),advance=state.widths[code]&255;Arrays.fill(pixels,0);
            for(int y=0;y<14;y++)for(int x=0;x<Math.min(16,advance);x++){
                int at=code*64+(y/8*2+x/8)*16+(y&7)*2,row=(state.font[at]&255)|((state.font[at+1]&255)<<8),color=(row>>((7-(x&7))*2))&3;
                pixels[y*16+x]=color==1?Color.WHITE:color==2?0xff303030:Color.TRANSPARENT;
            }
            Bitmap glyph=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);canvas.drawBitmap(glyph,column,11,paint);glyph.recycle();column+=advance;
        }
        return result;
    }
    public static void draw(View view,Canvas canvas){
        State state=states.get(view);if(state==null||state.label==null||SystemClock.uptimeMillis()>=state.expires)return;
        float scale=Math.min(4*view.getResources().getDisplayMetrics().density/2.3f,state.mapBounds.width()*.85f/state.label.getWidth());
        float width=state.label.getWidth()*scale,height=state.label.getHeight()*scale;
        Paint paint=new Paint();paint.setFilterBitmap(false);
        canvas.drawBitmap(state.label,null,new RectF(state.mapBounds.exactCenterX()-width/2,state.mapBounds.exactCenterY()-height/2,state.mapBounds.exactCenterX()+width/2,state.mapBounds.exactCenterY()+height/2),paint);
    }
}
