package com.chimeragaming.pixelnavigator.games.metroidfusion;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.InputStream;
import java.lang.reflect.*;
import java.util.*;

/** Keeps authored room colors, updating only cells for persistently collected tanks. */
public final class FusionRooms {
    private final Context context;
    private final Object renderer;
    private final Method render;
    private final Field forceLive,palette;
    public FusionRooms(Context context,Object client) throws Exception {
        this.context=context;
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionRoomRenderer");
        renderer=type.getConstructor(Context.class,client.getClass()).newInstance(context,client);
        render=type.getMethod("render",Class.forName("com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionState"));
        forceLive=type.getField("forceLive");palette=type.getField("backgroundPalette");
    }
    public Bitmap render(Object room,FusionEntities.Snapshot state,FusionSprites sprites) throws Exception {
        Bitmap original;
        try(InputStream in=context.getAssets().open("games/metroid_fusion/rooms/"+state.area+"_"+state.room+".png")) {
            original=BitmapFactory.decodeStream(in);
        }
        if(original==null || original.getWidth()!=state.width || original.getHeight()!=state.height)return null;
        if(state.collected.isEmpty())return original;
        byte[] colors=sprites.backgroundPalette(state.area,state.room);
        if(colors==null)return null;
        palette.set(renderer,colors);forceLive.setBoolean(renderer,true);
        Bitmap cleared=(Bitmap)render.invoke(renderer,withoutLighting(room));
        if(cleared==null)return null;
        Bitmap patched=patch(original,cleared,state.collected);
        original.recycle();cleared.recycle();return patched;
    }
    private static Object get(Object state,String name)throws Exception{return state.getClass().getMethod(name).invoke(state);}
    private static Object withoutLighting(Object room)throws Exception {
        List<?> layers=(List<?>)get(room,"getBackgroundLayers");List<Object> fixed=new ArrayList<>();
        for(Object layer:layers)if(((Number)get(layer,"getIndex")).intValue()!=0)fixed.add(layer);
        return room.getClass().getConstructor(int.class,int.class,int.class,int.class,float.class,float.class,
                int.class,int.class,int.class,int.class,List.class).newInstance(
                get(room,"getArea"),get(room,"getRoom"),get(room,"getMapX"),get(room,"getMapY"),
                get(room,"getPlayerX"),get(room,"getPlayerY"),get(room,"getPose"),get(room,"getDirection"),
                get(room,"getRoomWidth"),get(room,"getRoomHeight"),fixed);
    }
    static Bitmap patch(Bitmap original,Bitmap cleared,List<FusionEntities.Tank> tanks) {
        if(original.getWidth()!=cleared.getWidth() || original.getHeight()!=cleared.getHeight())throw new IllegalArgumentException("Room dimensions changed");
        Bitmap result=original.copy(Bitmap.Config.ARGB_8888,true);int[] pixels=new int[256];
        for(FusionEntities.Tank tank:tanks){int x=tank.x*16,y=tank.y*16;
            if(x<0 || y<0 || x+16>result.getWidth() || y+16>result.getHeight())continue;
            cleared.getPixels(pixels,0,16,x,y,16,16);result.setPixels(pixels,0,16,x,y,16,16);}
        return result;
    }
    public static String signature(FusionEntities.Snapshot state){StringBuilder value=new StringBuilder();
        for(FusionEntities.Tank tank:state.collected)value.append(tank.x).append(',').append(tank.y).append(':').append(tank.type).append(';');return value.toString();}
}
