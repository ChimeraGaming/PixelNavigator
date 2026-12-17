package com.chimeragaming.pixelnavigator.ui;

import android.graphics.*;
import android.view.*;
import android.widget.Toast;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.Executor;
import org.json.*;

/** Read-only previews follow the supported ROM's warp and connection records. */
public final class UnboundMapBrowser {
    private static final Map<View,State> states=Collections.synchronizedMap(new WeakHashMap<>());
    private static final String ROOT="com.chimeragaming.pixelnavigator.games.pokemonunbound.";
    private static final class Target {
        final RectF bounds;final String destination;final int warp;
        Target(RectF bounds,String destination,int warp){this.bounds=bounds;this.destination=destination;this.warp=warp;}
    }
    private static final class State {
        JSONObject maps;Object live,preview;String current,baseline,returnMap;int generation;
        volatile int caveProgress=-1;Bitmap passage;boolean passageLoaded;
        float zoom=1,panX,panY,downX,downY,lastX,lastY,span;boolean moved,captured,itemGesture;
        final List<Target> targets=new ArrayList<>();final RectF viewport=new RectF();Target down;
        State(View view){
            try(InputStream input=PokemonBundleInput.open(view.getContext().getAssets(),"games/pokemon_unbound/catalog/map_exits.json")){
                ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] bytes=new byte[8192];for(int n;(n=input.read(bytes))!=-1;)out.write(bytes,0,n);
                maps=new JSONObject(new String(out.toByteArray(),"UTF-8")).getJSONObject("maps");
            }catch(Exception unavailable){maps=new JSONObject();}
        }
    }
    private UnboundMapBrowser(){}
    private static Object field(Object object,String name)throws Exception{Field field=object.getClass().getDeclaredField(name);field.setAccessible(true);return field.get(object);}
    private static Object call(Object object,String name)throws Exception{Method method=object.getClass().getMethod(name);method.setAccessible(true);return method.invoke(object);}
    private static int number(Object object,String name)throws Exception{return ((Number)call(object,name)).intValue();}
    private static Method method(Object object,String name,Class<?>...types)throws Exception{Method method=object.getClass().getDeclaredMethod(name,types);method.setAccessible(true);return method;}
    private static String key(Object location)throws Exception{return number(location,"getMapGroup")+":"+number(location,"getMapNumber");}
    private static String position(Object live)throws Exception{Object location=call(live,"getLocation");return key(location)+":"+number(location,"getX")+":"+number(location,"getY");}
    private static State state(View view){State state=states.get(view);if(state==null){state=new State(view);states.put(view,state);}return state;}
    private static void reset(State state){state.generation++;state.current=null;state.preview=null;state.baseline=null;state.returnMap=null;state.targets.clear();state.captured=false;state.itemGesture=false;}
    public static void cancel(View view){State state=states.get(view);if(state!=null)reset(state);}
    public static void returnToLive(View view){
        State state=states.get(view);
        if(state!=null){reset(state);MapItemTapLabels.clear(view);view.invalidate();}
        if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int i=0;i<group.getChildCount();i++)returnToLive(group.getChildAt(i));}
    }

    /** Story variable 0x5019 controls the seven native passage metatiles. Read during the existing poll. */
    public static void readMapChanges(View view){
        State state=states.get(view);if(state==null)return;
        try{
            byte[] bytes=UnboundMemoryFrame.read(field(view,"client"),0x0203B3A6L,2);
            if(bytes==null||bytes.length!=2)return;
            int progress=(bytes[0]&255)|((bytes[1]&255)<<8);
            boolean changed=(state.caveProgress>=3)!=(progress>=3);state.caveProgress=progress;
            if(changed)view.postInvalidate();
        }catch(Exception unavailable){android.util.Log.w("UnboundMapBrowser","Could not read cave story state",unavailable);}
    }
    private static void mapChanges(View view,State state,Canvas canvas,Object scene,float left,float top,float scale)throws Exception{
        if(state.caveProgress<3||!key(call(scene,"getLocation")).equals("43:0"))return;
        if(!state.passageLoaded){
            try(InputStream input=PokemonBundleInput.open(view.getContext().getAssets(),"games/pokemon_unbound/hud/native/map_changes/icicle_passage.png")){state.passage=BitmapFactory.decodeStream(input);}
            state.passageLoaded=true;
        }
        if(state.passage!=null){Paint paint=new Paint();paint.setFilterBitmap(false);canvas.drawBitmap(state.passage,null,new RectF(left+16*scale,top+96*scale,left+64*scale,top+144*scale),paint);}
    }

    /** Called before normal rendering. The live scene always remains owned by the tracker. */
    public static boolean draw(View view,Canvas canvas,Object live){
        State state=state(view);if(live!=null)state.live=live;
        if(state.current==null)return false;
        try{
            if(live!=null&&!position(live).equals(state.baseline)){android.util.Log.d("UnboundMapBrowser","Return to live map after character position changed");reset(state);return false;}
            ((PossibleCatchesPanel)field(view,"possibleCatchesPanel")).hide();
            float density=view.getResources().getDisplayMetrics().density;
            state.viewport.set(0,0,view.getWidth(),view.getHeight());
            state.targets.clear();Paint paint=new Paint();paint.setFilterBitmap(false);
            if(state.preview!=null){
                Bitmap bitmap=(Bitmap)call(state.preview,"getBitmap");
                float fit=Math.min(state.viewport.width()/bitmap.getWidth(),state.viewport.height()/bitmap.getHeight()),scale=fit*state.zoom;
                float left=state.viewport.centerX()-bitmap.getWidth()*scale/2+state.panX,top=state.viewport.centerY()-bitmap.getHeight()*scale/2+state.panY;
                canvas.save();canvas.clipRect(state.viewport);
                canvas.drawBitmap(bitmap,null,new RectF(left,top,left+bitmap.getWidth()*scale,top+bitmap.getHeight()*scale),paint);
                mapChanges(view,state,canvas,state.preview,left,top,scale);
                Class<?> scene=state.preview.getClass();
                for(String name:new String[]{"drawAuthoredObjects","drawHiddenItems","drawItemPulses"})
                    method(view,name,Canvas.class,scene,float.class,float.class,float.class).invoke(view,canvas,state.preview,left,top,scale);
                MapItemTapLabels.update(view,canvas,state.preview,left,top,scale);
                targets(state,canvas,state.current,left,top,scale,density);
                canvas.restore();
                MapItemTapLabels.draw(view,canvas);
            }
            paint.setTextSize(14*density);paint.setTypeface(Typeface.DEFAULT_BOLD);paint.setColor(Color.WHITE);paint.setShadowLayer(2*density,0,0,Color.BLACK);
            canvas.drawText((state.preview==null?"Loading map ":"Browsing map ")+state.current+" - tap HUD Map to return",10*density,22*density,paint);
            return true;
        }catch(Exception unavailable){android.util.Log.w("UnboundMapBrowser","Could not render map preview",unavailable);reset(state);return false;}
    }
    /** Register exit hit targets using precisely the live map's rendered transform. */
    public static void update(View view,Canvas canvas,Object live,float left,float top,float scale){
        State state=state(view);state.live=live;state.viewport.set(canvas.getClipBounds());state.targets.clear();
        try{mapChanges(view,state,canvas,live,left,top,scale);targets(state,canvas,key(call(live,"getLocation")),left,top,scale,view.getResources().getDisplayMetrics().density);}catch(Exception unavailable){state.targets.clear();}
    }
    private static void targets(State state,Canvas canvas,String map,float left,float top,float scale,float density)throws Exception{
        JSONObject data=state.maps.optJSONObject(map);if(data==null)return;Rect clip=canvas.getClipBounds();
        JSONArray warps=data.getJSONArray("warps");
        float radius=Math.max(10*density,16*scale);
        for(int i=0;i<warps.length();i++){
            JSONObject warp=warps.getJSONObject(i);String destination=warp.getString("target");
            if(destination.equals("127:127")&&state.returnMap!=null)destination=state.returnMap;
            float x=left+(warp.getInt("x")+.5f)*16*scale,y=top+(warp.getInt("y")+.5f)*16*scale;
            RectF bounds=new RectF(x-radius,y-radius,x+radius,y+radius);
            if(state.caveProgress>=3&&map.equals("43:0")&&warp.getInt("warp")==3)
                bounds.union(new RectF(left+16*scale,top+96*scale,left+64*scale,top+144*scale));
            if(bounds.intersect(new RectF(clip)))state.targets.add(new Target(bounds,destination,warp.getInt("targetWarp")));
        }
        JSONArray edges=data.getJSONArray("connections");int width=data.getInt("width"),height=data.getInt("height");
        for(int i=0;i<edges.length();i++){
            JSONObject edge=edges.getJSONObject(i),destination=state.maps.optJSONObject(edge.getString("target"));if(destination==null)continue;
            int direction=edge.getInt("direction"),shift=edge.getInt("shift");RectF bounds;
            if(direction==1||direction==2){
                float start=Math.max(0,shift)*16*scale,end=Math.min(width,shift+destination.getInt("width"))*16*scale,y=top+(direction==1?height-.5f:.5f)*16*scale;
                if(end<=start)continue;bounds=new RectF(left+start,y-radius,left+end,y+radius);
            }else if(direction==3||direction==4){
                float start=Math.max(0,shift)*16*scale,end=Math.min(height,shift+destination.getInt("height"))*16*scale,x=left+(direction==3?.5f:width-.5f)*16*scale;
                if(end<=start)continue;bounds=new RectF(x-radius,top+start,x+radius,top+end);
            }else continue;
            if(bounds.intersect(new RectF(clip)))state.targets.add(new Target(bounds,edge.getString("target"),-1));
        }
    }
    public static boolean touch(View view,MotionEvent event){
        State state=states.get(view);if(state==null)return false;float x=event.getX(),y=event.getY();int action=event.getActionMasked();
        if(action==MotionEvent.ACTION_DOWN){
            state.down=null;float best=Float.MAX_VALUE;
            for(Target target:state.targets)if(target.bounds.contains(x,y)){float distance=(float)Math.hypot(x-target.bounds.centerX(),y-target.bounds.centerY());if(distance<best){best=distance;state.down=target;}}
            state.itemGesture=false;
            if(state.current!=null&&state.down==null){MapItemTapLabels.touch(view,event);state.itemGesture=MapItemTapLabels.isTracking(view);}
            state.captured=state.current!=null&&state.viewport.contains(x,y)||state.down!=null;
            state.downX=state.lastX=x;state.downY=state.lastY=y;state.moved=false;state.span=0;
        }
        if(!state.captured)return false;
        if(state.itemGesture&&action!=MotionEvent.ACTION_DOWN)MapItemTapLabels.touch(view,event);
        if(action==MotionEvent.ACTION_POINTER_DOWN){state.moved=true;state.down=null;state.span=distance(event);}
        else if(action==MotionEvent.ACTION_MOVE){
            if(Math.hypot(x-state.downX,y-state.downY)>ViewConfiguration.get(view.getContext()).getScaledTouchSlop())state.moved=true;
            if(state.current!=null){
                if(event.getPointerCount()>1){float span=distance(event);if(state.span>0){float prior=state.zoom;state.zoom=Math.max(1,Math.min(8,state.zoom*span/state.span));float factor=state.zoom/prior,fx=(event.getX(0)+event.getX(1))/2,fy=(event.getY(0)+event.getY(1))/2;state.panX=(state.panX-(fx-state.viewport.centerX()))*factor+fx-state.viewport.centerX();state.panY=(state.panY-(fy-state.viewport.centerY()))*factor+fy-state.viewport.centerY();}state.span=span;}
                else if(state.moved){state.panX+=x-state.lastX;state.panY+=y-state.lastY;}
                clamp(state);view.invalidate();
            }
            state.lastX=x;state.lastY=y;
        }else if(action==MotionEvent.ACTION_POINTER_UP){state.span=0;state.lastX=event.getX(event.getActionIndex()==0?1:0);state.lastY=event.getY(event.getActionIndex()==0?1:0);}
        else if(action==MotionEvent.ACTION_UP){
            if(!state.moved&&!state.itemGesture){if(state.down!=null)open(view,state,state.down);view.performClick();view.invalidate();}
            state.captured=false;state.down=null;state.itemGesture=false;
        }else if(action==MotionEvent.ACTION_CANCEL){state.captured=false;state.down=null;state.itemGesture=false;}
        return true;
    }
    private static float distance(MotionEvent event){return event.getPointerCount()<2?0:(float)Math.hypot(event.getX(0)-event.getX(1),event.getY(0)-event.getY(1));}
    private static void clamp(State state){
        if(state.preview==null)return;try{Bitmap bitmap=(Bitmap)call(state.preview,"getBitmap");float fit=Math.min(state.viewport.width()/bitmap.getWidth(),state.viewport.height()/bitmap.getHeight());float x=Math.max(0,(bitmap.getWidth()*fit*state.zoom-state.viewport.width())/2),y=Math.max(0,(bitmap.getHeight()*fit*state.zoom-state.viewport.height())/2);state.panX=Math.max(-x,Math.min(x,state.panX));state.panY=Math.max(-y,Math.min(y,state.panY));}catch(Exception ignored){}
    }
    private static void open(View view,State state,Target target){
        JSONObject data=state.maps.optJSONObject(target.destination);
        if(data==null){Toast.makeText(view.getContext(),"This exit's destination depends on the game event.",Toast.LENGTH_SHORT).show();return;}
        try{
            Object live=state.live;if(live==null)return;
            String previous=state.current==null?key(call(live,"getLocation")):state.current;
            if(state.current==null)state.baseline=position(live);
            state.returnMap=previous;state.current=target.destination;state.preview=null;state.zoom=1;state.panX=state.panY=0;state.targets.clear();
            int generation=++state.generation;
            ((Executor)field(view,"worker")).execute(()->{
                Object preview=null;
                try{
                    Bitmap bitmap=(Bitmap)method(view,"loadMapBitmap",String.class).invoke(view,String.format(Locale.US,"games/pokemon_unbound/maps/layout_%06x.png",data.getInt("layout")));
                    if(bitmap==null)throw new IOException("Map unavailable");
                    String[] parts=target.destination.split(":");Class<?> locationClass=Class.forName(ROOT+"UnboundLocation");
                    Object location=locationClass.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(0,0,Integer.parseInt(parts[0]),Integer.parseInt(parts[1]),data.getInt("layout"),data.getInt("events"));
                    Object items=field(view,"mapItemCatalog"),objects=field(view,"mapObjectCatalog"),flags=call(live,"getFlagSnapshot");
                    Object all=items.getClass().getMethod("items",locationClass).invoke(items,location),unclaimed=all;
                    if(flags!=null){Object reader=field(view,"flagReader");unclaimed=reader.getClass().getMethod("unclaimed",List.class,flags.getClass()).invoke(reader,all,flags);}
                    Object authored=objects.getClass().getMethod("objects",locationClass).invoke(objects,location);
                    Constructor<?> constructor=live.getClass().getDeclaredConstructors()[0];constructor.setAccessible(true);
                    preview=constructor.newInstance(location,bitmap,call(live,"getPlayerBitmap"),all,unclaimed,authored,Collections.emptyList(),Collections.emptySet(),flags,Collections.emptyList(),call(live,"getEncounterSurface"));
                }catch(Exception unavailable){android.util.Log.w("UnboundMapBrowser","Could not load destination "+target.destination,unavailable);}
                Object result=preview;
                view.post(()->{if(state.generation!=generation)return;if(result==null){reset(state);Toast.makeText(view.getContext(),"Map picture unavailable.",Toast.LENGTH_SHORT).show();}else state.preview=result;view.invalidate();});
            });
        }catch(Exception unavailable){reset(state);}
    }
}
