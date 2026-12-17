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
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.Executor;
import org.json.JSONArray;
import org.json.JSONObject;

/** Read-only Crown map links and item previews from original ROM data. */
public final class CrownMapBrowser {
    private static final String ROOT="games/pokemon_crown/";
    private static final Map<View,State> states=Collections.synchronizedMap(new WeakHashMap<View,State>());
    private static final class Target {
        final RectF bounds;final String map,name;final int item;
        Target(RectF bounds,String map,String name,int item){this.bounds=bounds;this.map=map;this.name=name;this.item=item;}
    }
    private static final class Picture {
        final Bitmap map,objects;final int objectLeft,objectTop;
        Picture(Bitmap map,Bitmap objects,int objectLeft,int objectTop){this.map=map;this.objects=objects;this.objectLeft=objectLeft;this.objectTop=objectTop;}
    }
    private static final class State {
        final JSONObject maps,objectLayers;
        final List<Target> targets=new ArrayList<>();
        final RectF viewport=new RectF();
        Picture picture;String current,baseline,returnMap;Target down;String itemName;int itemId,generation;
        Bitmap itemLabel;long itemExpires;
        float zoom=1,panX,panY,downX,downY,lastX,lastY,span;
        boolean captured,moved;
        State(View view)throws Exception {
            maps=new JSONObject(new String(asset(view,"catalog/map_exits.json"),"UTF-8")).getJSONObject("maps");
            objectLayers=new JSONObject();
        }
    }
    private CrownMapBrowser(){}
    private static byte[] asset(View view,String path)throws Exception {
        try(InputStream input=PokemonBundleInput.open(view.getContext().getAssets(),ROOT+path)){
            ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[8192];
            for(int n;(n=input.read(buffer))!=-1;)output.write(buffer,0,n);
            return output.toByteArray();
        }
    }
    private static byte[] mapAsset(View view,String path)throws Exception {
        Object pack=field(view,"assetPack");
        Class<?> packType=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack");
        Class<?> storeType=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore");
        Object store=storeType.getField("INSTANCE").get(null);
        Method open=storeType.getMethod("open",android.content.Context.class,packType,String.class,String.class);
        try(InputStream input=(InputStream)open.invoke(store,view.getContext(),pack,path,ROOT+path)){
            if(input==null)throw new IllegalStateException("Map package unavailable");
            ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[8192];
            for(int n;(n=input.read(buffer))!=-1;)output.write(buffer,0,n);
            return output.toByteArray();
        }
    }
    private static Object field(Object owner,String name)throws Exception {
        Field found=owner.getClass().getDeclaredField(name);found.setAccessible(true);return found.get(owner);
    }
    private static int number(Object owner,String getter)throws Exception {
        Method method=owner.getClass().getMethod(getter);return ((Number)method.invoke(owner)).intValue();
    }
    private static String map(Object location)throws Exception {
        return number(location,"getMapGroup")+":"+number(location,"getMapNumber");
    }
    private static String position(View view)throws Exception {
        Object location=field(view,"location");
        return location==null?"":map(location)+":"+number(location,"getX")+":"+number(location,"getY");
    }
    private static State state(View view){
        State result=states.get(view);
        if(result==null)try{result=new State(view);states.put(view,result);}catch(Exception unavailable){android.util.Log.w("CrownMapBrowser","Map links unavailable",unavailable);}
        return result;
    }
    private static void reset(State state){
        state.generation++;state.current=null;state.picture=null;state.baseline=null;
        state.returnMap=null;state.targets.clear();state.down=null;state.captured=false;
    }
    public static void returnToLive(View root){
        State state=states.get(root);if(state!=null){reset(state);root.invalidate();}
        if(root instanceof android.view.ViewGroup){android.view.ViewGroup group=(android.view.ViewGroup)root;
            for(int n=0;n<group.getChildCount();n++)returnToLive(group.getChildAt(n));}
    }
    public static boolean draw(View view,Canvas canvas){
        State state=state(view);if(state==null||state.current==null)return false;
        try{
            @SuppressWarnings("unchecked") List<Object> opponents=(List<Object>)field(view,"battleOpponents");
            if(opponents!=null&&!opponents.isEmpty()){reset(state);return false;}
            if(!position(view).equals(state.baseline)){reset(state);return false;}
            canvas.drawColor(0xff020711);
            state.viewport.set(0,0,view.getWidth(),view.getHeight());state.targets.clear();
            Picture picture=state.picture;
            if(picture!=null){
                float fit=Math.min(state.viewport.width()/picture.map.getWidth(),state.viewport.height()/picture.map.getHeight());
                float scale=fit*state.zoom;
                float left=state.viewport.centerX()-picture.map.getWidth()*scale/2+state.panX;
                float top=state.viewport.centerY()-picture.map.getHeight()*scale/2+state.panY;
                Paint paint=new Paint();paint.setFilterBitmap(false);
                canvas.save();canvas.clipRect(state.viewport);
                canvas.drawBitmap(CrownNightShade.bitmap(view,picture.map),null,new RectF(left,top,left+picture.map.getWidth()*scale,top+picture.map.getHeight()*scale),paint);
                if(picture.objects!=null)canvas.drawBitmap(picture.objects,null,new RectF(left+picture.objectLeft*scale,top+picture.objectTop*scale,left+(picture.objectLeft+picture.objects.getWidth())*scale,top+(picture.objectTop+picture.objects.getHeight())*scale),paint);
                CrownNightShade.draw(canvas);
                targets(view,state,state.current,left,top,scale);
                canvas.restore();
            }
            Paint label=new Paint(3);label.setColor(Color.WHITE);label.setTextSize(14*view.getResources().getDisplayMetrics().density);label.setShadowLayer(3,0,0,Color.BLACK);
            canvas.drawText((picture==null?"Loading map ":"Map ")+state.current+"   Tap Map to return",12*view.getResources().getDisplayMetrics().density,25*view.getResources().getDisplayMetrics().density,label);
            itemLabel(view,state,canvas);
            return true;
        }catch(Exception unavailable){android.util.Log.w("CrownMapBrowser","Could not draw linked map",unavailable);reset(state);return false;}
    }
    /** Use the transform Crown used to draw the current frame. */
    public static void update(View view,Canvas canvas,float left,float top,float scale){
        State state=state(view);if(state==null||state.current!=null)return;
        state.viewport.set(canvas.getClipBounds());state.targets.clear();
        try{
            Object location=field(view,"location");if(location==null)return;
            targets(view,state,map(location),left,top,scale);
            @SuppressWarnings("unchecked") List<Object> items=(List<Object>)field(view,"unclaimedMapItems");
            if(items==null)return;
            float radius=Math.max(12*view.getResources().getDisplayMetrics().density,8*scale);
            for(Object item:items){
                String kind=(String)item.getClass().getMethod("getKind").invoke(item);
                if(!kind.equals("pickup")&&!kind.equals("hidden"))continue;
                float x=left+(number(item,"getX")+.5f)*16*scale,y=top+(number(item,"getY")+.5f)*16*scale;
                if(!state.viewport.contains(x,y))continue;
                String name=(String)item.getClass().getMethod("getName").invoke(item);
                state.targets.add(new Target(new RectF(x-radius,y-radius,x+radius,y+radius),null,name,kind.equals("hidden")?-1:number(item,"getItemId")));
            }
        }catch(Exception unavailable){state.targets.clear();}
    }
    private static void targets(View view,State state,String map,float left,float top,float scale)throws Exception {
        JSONObject data=state.maps.optJSONObject(map);if(data==null)return;
        float radius=Math.max(12*view.getResources().getDisplayMetrics().density,8*scale);
        JSONArray warps=data.getJSONArray("warps");
        for(int n=0;n<warps.length();n++){
            JSONObject warp=warps.getJSONObject(n);String destination=warp.getString("target");
            if(destination.equals("127:127")&&state.returnMap!=null)destination=state.returnMap;
            float x=left+(warp.getInt("x")+.5f)*16*scale,y=top+(warp.getInt("y")+.5f)*16*scale;
            if(state.viewport.contains(x,y))state.targets.add(new Target(new RectF(x-radius,y-radius,x+radius,y+radius),destination,null,0));
        }
        JSONArray edges=data.getJSONArray("connections");
        for(int n=0;n<edges.length();n++){
            JSONObject edge=edges.getJSONObject(n),destination=state.maps.optJSONObject(edge.getString("target"));
            if(destination==null)continue;
            int direction=edge.getInt("direction"),shift=edge.getInt("shift"),width=data.getInt("width"),height=data.getInt("height");RectF bounds;
            if(direction==1||direction==2){
                float start=Math.max(0,shift)*16*scale,end=Math.min(width,shift+destination.getInt("width"))*16*scale;
                float y=top+(direction==1?height-.5f:.5f)*16*scale;
                if(end<=start)continue;bounds=new RectF(left+start,y-radius,left+end,y+radius);
            }else if(direction==3||direction==4){
                float start=Math.max(0,shift)*16*scale,end=Math.min(height,shift+destination.getInt("height"))*16*scale;
                float x=left+(direction==3?.5f:width-.5f)*16*scale;
                if(end<=start)continue;bounds=new RectF(x-radius,top+start,x+radius,top+end);
            }else continue;
            if(RectF.intersects(state.viewport,bounds))state.targets.add(new Target(bounds,edge.getString("target"),null,0));
        }
    }
    public static void drawLabel(View view,Canvas canvas){State state=states.get(view);if(state!=null)itemLabel(view,state,canvas);}
    private static void itemLabel(View view,State state,Canvas canvas){
        if(state.itemLabel==null||SystemClock.uptimeMillis()>=state.itemExpires)return;
        float density=view.getResources().getDisplayMetrics().density;
        float scale=Math.min(4*density/2.3f,state.viewport.width()*.85f/state.itemLabel.getWidth());
        float width=state.itemLabel.getWidth()*scale,height=state.itemLabel.getHeight()*scale;
        float cx=state.viewport.centerX(),cy=state.viewport.centerY();
        Paint paint=new Paint();paint.setFilterBitmap(false);
        canvas.drawBitmap(state.itemLabel,null,new RectF(cx-width/2,cy-height/2,cx+width/2,cy+height/2),paint);
    }
    public static boolean touch(View view,MotionEvent event){
        State state=states.get(view);if(state==null)return false;
        int action=event.getActionMasked();float x=event.getX(),y=event.getY();
        if(action==MotionEvent.ACTION_DOWN){
            state.down=null;float best=Float.MAX_VALUE;
            for(Target target:state.targets)if(target.bounds.contains(x,y)){
                float distance=(float)Math.hypot(x-target.bounds.centerX(),y-target.bounds.centerY());
                if(target.map==null)distance-=1000;
                if(distance<best){best=distance;state.down=target;}
            }
            state.captured=state.current!=null||state.down!=null;
            state.downX=state.lastX=x;state.downY=state.lastY=y;state.moved=false;state.span=0;
        }
        if(!state.captured)return false;
        if(action==MotionEvent.ACTION_POINTER_DOWN){state.moved=true;state.down=null;state.span=span(event);}
        else if(action==MotionEvent.ACTION_MOVE){
            if(Math.hypot(x-state.downX,y-state.downY)>ViewConfiguration.get(view.getContext()).getScaledTouchSlop())state.moved=true;
            if(state.current!=null){
                if(event.getPointerCount()>1){float next=span(event);if(state.span>0){float old=state.zoom;state.zoom=Math.max(1,Math.min(8,state.zoom*next/state.span));float ratio=state.zoom/old;state.panX=(state.panX-(x-state.viewport.centerX()))*ratio+x-state.viewport.centerX();state.panY=(state.panY-(y-state.viewport.centerY()))*ratio+y-state.viewport.centerY();}state.span=next;}
                else if(state.moved){state.panX+=x-state.lastX;state.panY+=y-state.lastY;}
                clamp(state);view.invalidate();
            }
            state.lastX=x;state.lastY=y;
        }else if(action==MotionEvent.ACTION_POINTER_UP){state.span=0;int keep=event.getActionIndex()==0?1:0;state.lastX=event.getX(keep);state.lastY=event.getY(keep);}
        else if(action==MotionEvent.ACTION_UP){
            if(!state.moved&&state.down!=null){if(state.down.map==null)showItem(view,state,state.down);else open(view,state,state.down.map);view.performClick();}
            state.captured=false;state.down=null;
        }else if(action==MotionEvent.ACTION_CANCEL){state.captured=false;state.down=null;}
        return true;
    }
    private static float span(MotionEvent event){return event.getPointerCount()<2?0:(float)Math.hypot(event.getX(0)-event.getX(1),event.getY(0)-event.getY(1));}
    private static void clamp(State state){
        if(state.picture==null)return;
        float fit=Math.min(state.viewport.width()/state.picture.map.getWidth(),state.viewport.height()/state.picture.map.getHeight());
        float halfX=Math.max(0,(state.picture.map.getWidth()*fit*state.zoom-state.viewport.width())/2);
        float halfY=Math.max(0,(state.picture.map.getHeight()*fit*state.zoom-state.viewport.height())/2);
        state.panX=Math.max(-halfX,Math.min(halfX,state.panX));state.panY=Math.max(-halfY,Math.min(halfY,state.panY));
    }
    private static void showItem(View view,State state,Target target){
        state.itemName=target.name;state.itemId=target.item;state.itemLabel=null;
        try{state.itemLabel=makeItemLabel(view,target);}catch(Exception unavailable){android.util.Log.w("CrownMapBrowser","Item picture unavailable",unavailable);}
        state.itemExpires=SystemClock.uptimeMillis()+2500;view.invalidate();view.postInvalidateDelayed(2500);
    }
    /** Original Crown item icon, divider and native font name on a transparent background. */
    private static Bitmap makeItemLabel(View view,Target target)throws Exception {
        byte[] font=asset(view,"hud/native/font_normal.bin"),widths=asset(view,"hud/native/width_normal.bin");
        JSONObject characters=new JSONObject(new String(asset(view,"hud/native/font_map.json"),"UTF-8"));
        byte[] raw=asset(view,target.item<0?"items/hidden_item.png":"hud/native/icons/"+target.item+".png");
        Bitmap icon=BitmapFactory.decodeByteArray(raw,0,raw.length);
        if(icon==null)throw new IllegalStateException("Item icon unavailable");
        String name=target.name;int width=0;
        for(int n=0;n<name.length();n++)width+=widths[characters.optInt(name.substring(n,n+1),172)]&255;
        Bitmap result=Bitmap.createBitmap(58+width,36,Bitmap.Config.ARGB_8888);
        Canvas canvas=new Canvas(result);Paint paint=new Paint();paint.setFilterBitmap(false);
        canvas.drawBitmap(icon,null,new Rect(0,2,32,34),paint);
        paint.setColor(0xff777777);canvas.drawRect(43,2,44,34,paint);
        int column=58;int[] pixels=new int[256];
        for(int n=0;n<name.length();n++){
            int code=characters.optInt(name.substring(n,n+1),172),advance=widths[code]&255;Arrays.fill(pixels,0);
            for(int y=0;y<14;y++)for(int x=0;x<Math.min(16,advance);x++){
                int at=code*64+(y/8*2+x/8)*16+(y&7)*2,row=(font[at]&255)|((font[at+1]&255)<<8),color=(row>>((7-(x&7))*2))&3;
                pixels[y*16+x]=color==1?Color.WHITE:color==2?0xff303030:Color.TRANSPARENT;
            }
            Bitmap glyph=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);
            canvas.drawBitmap(glyph,column,11,paint);glyph.recycle();column+=advance;
        }
        return result;
    }
    private static void open(View view,State state,String destination){
        if(state.maps.optJSONObject(destination)==null){Toast.makeText(view.getContext(),"This exit depends on a game event.",Toast.LENGTH_SHORT).show();return;}
        try{
            String previous=state.current==null?map(field(view,"location")):state.current;
            if(state.current==null)state.baseline=position(view);
            state.current=destination;state.returnMap=previous;state.picture=null;state.targets.clear();state.zoom=1;state.panX=state.panY=0;
            int generation=++state.generation;
            ((Executor)field(view,"worker")).execute(()->{
                Picture picture=null;
                try{
                    String name="layout_"+state.maps.getJSONObject(destination).getString("layout")+".png";
                    byte[] data=mapAsset(view,"maps/"+name);Bitmap map=BitmapFactory.decodeByteArray(data,0,data.length);
                    if(map==null)throw new IllegalStateException("Map image unavailable");
                    Bitmap objects=null;int left=0,top=0;JSONObject position=state.objectLayers.optJSONObject(destination);
                    if(position!=null){
                        try{byte[] raw=mapAsset(view,"objects/"+name);objects=BitmapFactory.decodeByteArray(raw,0,raw.length);}catch(Exception unavailable){}
                        left=position.optInt("left");top=position.optInt("top");
                    }
                    picture=new Picture(map,objects,left,top);
                }catch(Exception unavailable){android.util.Log.w("CrownMapBrowser","Linked map unavailable: "+destination,unavailable);}
                Picture result=picture;
                view.post(()->{if(state.generation!=generation)return;if(result==null){reset(state);Toast.makeText(view.getContext(),"Map picture unavailable.",Toast.LENGTH_SHORT).show();}else state.picture=result;view.invalidate();});
            });
            view.invalidate();
        }catch(Exception unavailable){reset(state);}
    }
}
