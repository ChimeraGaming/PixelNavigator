package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONObject;

/** Tap targets follow the same unclaimed Odyssey items and map transform as the markers. */
public final class OdysseyMapItemPreview {
    private static final String BASE = "odyssey_native/";
    private static final Map<View, State> states = new WeakHashMap<>();

    private static final class Target {
        final float x, y, radius;
        final int id;
        final String name, kind;
        Target(float x, float y, float radius, int id, String name, String kind) {
            this.x=x; this.y=y; this.radius=radius; this.id=id; this.name=name; this.kind=kind;
        }
    }

    private static final class State {
        final List<Target> targets = new ArrayList<>();
        final Map<Integer, Bitmap> icons = new HashMap<>();
        final Rect bounds = new Rect();
        Target pressed;
        Bitmap label;
        float downX, downY;
        boolean moved;
        long expires;
        byte[] font, widths;
        JSONObject characters;
    }

    private OdysseyMapItemPreview() {}

    public static void clear(View view) {
        State state=states.get(view);
        if(state!=null){state.targets.clear();state.pressed=null;state.label=null;}
    }

    public static void update(View view, Canvas canvas, List<?> items, float left, float top, float scale) {
        State state=states.get(view);
        if(state==null){state=new State();states.put(view,state);}
        state.targets.clear();
        canvas.getClipBounds(state.bounds);
        if(items==null)return;
        boolean pickups=enabled(view,"show_pickup_items"),hidden=enabled(view,"show_hidden_items");
        float tile=16f*scale;
        float radius=Math.max(12*view.getResources().getDisplayMetrics().density,tile*1.4f);
        for(Object item:items){
            try{
                Class<?> type=item.getClass();
                String kind=(String)type.getMethod("getKind").invoke(item);
                if(!(pickups&&"pickup".equals(kind)||hidden&&"hidden".equals(kind)))continue;
                float x=left+(((Number)type.getMethod("getX").invoke(item)).intValue()+.5f)*tile;
                float y=top+(((Number)type.getMethod("getY").invoke(item)).intValue()+.5f)*tile;
                if(!state.bounds.contains((int)x,(int)y))continue;
                String name=(String)type.getMethod("getName").invoke(item);
                int id=((Number)type.getMethod("getItemId").invoke(item)).intValue();
                if(name==null||name.trim().isEmpty()||name.contains("????"))name="Item";
                state.targets.add(new Target(x,y,radius,id,name.trim(),kind));
            }catch(Exception unavailable){
                // Older item records without metadata have no tap target.
            }
        }
    }

    private static boolean enabled(View view,String key){
        try{
            Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.PixelNavigatorSettings");
            Object instance=type.getField("INSTANCE").get(null);
            return (Boolean)type.getMethod("boolean",android.content.Context.class,String.class,boolean.class)
                    .invoke(instance,view.getContext(),key,true);
        }catch(Exception unavailable){return true;}
    }

    public static boolean touch(View view,MotionEvent event){
        State state=states.get(view);if(state==null)return false;
        int action=event.getActionMasked();float x=event.getX(),y=event.getY();
        if(action==MotionEvent.ACTION_DOWN){
            state.pressed=null;float best=Float.MAX_VALUE;
            for(Target target:state.targets){
                float distance=(float)Math.hypot(x-target.x,y-target.y);
                if(distance<=target.radius&&distance<best){state.pressed=target;best=distance;}
            }
            state.downX=x;state.downY=y;state.moved=false;
            return state.pressed!=null;
        }
        if(state.pressed==null)return false;
        if(action==MotionEvent.ACTION_MOVE){
            if(Math.hypot(x-state.downX,y-state.downY)>ViewConfiguration.get(view.getContext()).getScaledTouchSlop())state.moved=true;
            return true;
        }
        if(action==MotionEvent.ACTION_UP){
            if(!state.moved){
                try{state.label=label(view,state,state.pressed);state.expires=SystemClock.uptimeMillis()+2500;}
                catch(Exception unavailable){state.label=null;android.util.Log.w("OdysseyMapItemPreview","Item label unavailable",unavailable);}
                view.invalidate();view.postInvalidateDelayed(2500);view.performClick();
            }
            state.pressed=null;return true;
        }
        if(action==MotionEvent.ACTION_CANCEL||action==MotionEvent.ACTION_POINTER_DOWN){state.pressed=null;return true;}
        return true;
    }

    private static byte[] asset(View view,String name)throws Exception{
        try(InputStream in=PokemonBundleInput.open(view.getContext().getAssets(),BASE+name)){
            ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] bytes=new byte[4096];
            for(int n;(n=in.read(bytes))!=-1;)out.write(bytes,0,n);
            return out.toByteArray();
        }
    }

    private static Bitmap label(View view,State state,Target target)throws Exception{
        if(state.font==null){
            state.font=asset(view,"font_normal.bin");state.widths=asset(view,"width_normal.bin");
            state.characters=new JSONObject(new String(asset(view,"font_map.json"),"UTF-8"));
        }
        Bitmap icon=state.icons.get(target.id);
        if(icon==null&&target.id>0){
            try{byte[] bytes=asset(view,"icons/"+target.id+".png");icon=BitmapFactory.decodeByteArray(bytes,0,bytes.length);}
            catch(Exception missing){}
            if(icon!=null)state.icons.put(target.id,icon);
        }
        if(icon==null&&"hidden".equals(target.kind)){
            try(InputStream in=PokemonBundleInput.open(view.getContext().getAssets(),"games/pokemon_odyssey/items/hidden_item.png")){
                icon=BitmapFactory.decodeStream(in);
            }
        }
        int width=0;
        for(int i=0;i<target.name.length();i++)width+=state.widths[state.characters.optInt(target.name.substring(i,i+1),172)]&255;
        Bitmap result=Bitmap.createBitmap(Math.max(78,54+width),40,Bitmap.Config.ARGB_8888);
        Canvas canvas=new Canvas(result);Paint paint=new Paint();paint.setFilterBitmap(false);
        paint.setColor(0xff777777);canvas.drawRect(40,3,41,37,paint);
        if(icon!=null)canvas.drawBitmap(icon,null,new Rect(4,4,36,36),paint);
        int column=50;int[] pixels=new int[256];
        for(int i=0;i<target.name.length();i++){
            int code=state.characters.optInt(target.name.substring(i,i+1),172),advance=state.widths[code]&255;
            java.util.Arrays.fill(pixels,0);
            for(int y=0;y<14;y++)for(int x=0;x<16;x++){
                int at=code*64+(y/8*2+x/8)*16+(y&7)*2;
                int row=(state.font[at]&255)|((state.font[at+1]&255)<<8);
                int value=(row>>((7-(x&7))*2))&3;
                pixels[y*16+x]=value==1?Color.WHITE:value==2?0xff303030:Color.TRANSPARENT;
            }
            Bitmap glyph=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);
            canvas.drawBitmap(glyph,column,12,paint);glyph.recycle();column+=advance;
        }
        return result;
    }

    public static void draw(View view,Canvas canvas){
        State state=states.get(view);
        if(state==null||state.label==null||SystemClock.uptimeMillis()>=state.expires)return;
        float density=view.getResources().getDisplayMetrics().density;
        float scale=Math.min(4*density/2.3f,state.bounds.width()*.85f/state.label.getWidth());
        float width=state.label.getWidth()*scale,height=state.label.getHeight()*scale;
        Paint paint=new Paint();paint.setFilterBitmap(false);
        canvas.drawBitmap(state.label,null,new RectF(state.bounds.exactCenterX()-width/2,
                state.bounds.exactCenterY()-height/2,state.bounds.exactCenterX()+width/2,
                state.bounds.exactCenterY()+height/2),paint);
    }
}
