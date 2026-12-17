package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Shared treasure and furniture search flags, read in the field-state batch. */
public final class Bof3Items {
    public static final int STATE_SIZE = 1416;
    private static Context context;
    private Bof3Items() {}

    public static Map<Integer,List<Object>> load(Context value) {
        context = value.getApplicationContext();
        Map<Integer,List<Object>> result = new HashMap<>();
        try {
            Bof3Pickups.load(context);
            Constructor<?> constructor = Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiii.BreathOfFireIIIChestDefinition")
                    .getConstructor(int.class,int.class,int.class,String.class,int.class,String.class);
            for (String file : new String[]{"map_items.json","hidden_items.json","genes.json"}) {
                JSONObject root;
                try (InputStream input = context.getAssets().open("games/breath_of_fire_iii/items/"+file);
                     ByteArrayOutputStream output = new ByteArrayOutputStream()) {
                    byte[] buffer = new byte[8192]; int n;
                    while ((n=input.read(buffer))!=-1) output.write(buffer,0,n);
                    root = new JSONObject(output.toString("UTF-8"));
                }
                Iterator<String> keys = root.keys();
                while(keys.hasNext()) {
                    String key=keys.next(); int area=Integer.parseInt(key); JSONArray rows=root.getJSONArray(key);
                    List<Object> items=result.get(area);
                    if(items==null){items=new ArrayList<>();result.put(area,items);}
                    for(int i=0;i<rows.length();i++) {
                        JSONObject row=rows.getJSONObject(i); int flag=row.getInt("flag");
                        if(flag>=STATE_SIZE*8||flag< -1)throw new IOException("Invalid treasure flag");
                        items.add(constructor.newInstance(area,row.getInt("x"),row.getInt("y"),row.getString("name"),flag,row.getString("container")));
                    }
                }
            }
        } catch(Exception failure){throw new IllegalStateException("BOF3 item catalog could not be loaded",failure);}
        return result;
    }

    public static boolean claimed(int flag,byte[] state) {
        return flag>=0&&state!=null&&flag<state.length*8&&(state[flag/8]&(1<<(flag&7)))!=0;
    }

    private static Object get(Object value,String name)throws ReflectiveOperationException {
        return value.getClass().getMethod("get"+name).invoke(value);
    }

    public static List<Object> unclaimed(List<?> entries,byte[] state) {
        if(state==null||state.length!=STATE_SIZE)return Collections.emptyList();
        boolean hidden=context!=null&&context.getSharedPreferences("pixelnavigator_settings",0).getBoolean("game.breath_of_fire_iii.show_hidden_items",true);
        Map<String,List<Object>> groups=new LinkedHashMap<>();
        try {
            for(Object item:entries) {
                // Repeatable searches have no collected state and are not
                // unclaimed treasures. Keep one-time furniture rewards.
                if("hidden".equals(get(item,"Container"))&&((Number)get(item,"StateIndex")).intValue()<0)continue;
                if(!hidden&&"hidden".equals(get(item,"Container")))continue;
                String key=get(item,"X")+":"+get(item,"Y");
                List<Object> group=groups.get(key);if(group==null){group=new ArrayList<>();groups.put(key,group);}group.add(item);
            }
            List<Object> result=new ArrayList<>();
            for(List<Object> group:groups.values()) {
                boolean opened=false;
                for(Object item:group)if(claimed(((Number)get(item,"StateIndex")).intValue(),state)){opened=true;break;}
                if(!opened)result.add(group.get(0));
            }
            return result;
        } catch(ReflectiveOperationException failure){throw new IllegalStateException(failure);}
    }

    public static List<Object> unclaimedForArea(int area,List<?> entries,byte[] state) {
        List<Object> result=new ArrayList<>(unclaimed(entries,state));
        Bof3FieldState.Frame field=Bof3FieldState.frame;
        if(field==null||field.area!=area)return result;
        try {
            Constructor<?> constructor=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiii.BreathOfFireIIIChestDefinition")
                    .getConstructor(int.class,int.class,int.class,String.class,int.class,String.class);
            for(Bof3Pickups.Pickup bag:Bof3Pickups.active(area)) {
                boolean cataloged=false;
                for(Object item:entries)if(Bof3Pickups.isSack(item)
                        &&Math.abs(((Number)get(item,"X")).floatValue()-bag.x)<1
                        &&Math.abs(((Number)get(item,"Y")).floatValue()-bag.y)<1){cataloged=true;break;}
                if(!cataloged)result.add(constructor.newInstance(area,Math.round(bag.x),Math.round(bag.y),"Item bag",-2-field.entry*34-bag.slot,"live_sack"));
            }
            return result;
        } catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
}
