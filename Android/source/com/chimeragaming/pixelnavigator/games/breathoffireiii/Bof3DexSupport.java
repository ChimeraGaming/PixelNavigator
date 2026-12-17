package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.graphics.*;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Native rewards and original party sprite identities for the existing BattleDex. */
public final class Bof3DexSupport {
    private static JSONObject banks;
    private static int selectedSlot;
    private static Bof3NativeBattle.Snapshot frame;
    public static boolean arenaDrawn;
    private Bof3DexSupport() {}
    private static Object get(Object value,String name)throws ReflectiveOperationException {
        return value.getClass().getMethod("get"+name).invoke(value);
    }
    public static void prepare(Object target,Canvas canvas) {
        View view=(View)target;frame=Bof3NativeBattle.snapshot;arenaDrawn=false;selectedSlot=-1;
        if(frame==null)return;
        try {
            Field index=target.getClass().getDeclaredField("selectedEnemyIndex");index.setAccessible(true);
            Field live=target.getClass().getDeclaredField("liveBattle");live.setAccessible(true);
            List<?> enemies=(List<?>)get(live.get(target),"Enemies");
            int selected=Math.max(0,Math.min(index.getInt(target),enemies.size()-1));
            selectedSlot=((Number)get(enemies.get(selected),"Slot")).intValue();
            if(banks==null) {
                try(InputStream input=view.getContext().getAssets().open("games/breath_of_fire_iii/battle_dex/party/banks.json");ByteArrayOutputStream out=new ByteArrayOutputStream()) {
                    byte[] buffer=new byte[8192];int n;while((n=input.read(buffer))!=-1)out.write(buffer,0,n);banks=new JSONObject(out.toString("UTF-8"));
                }
            }
            int arena=Bof3Guide.arena(frame.area);
            arenaDrawn=Bof3NativeMap.drawArena(view,canvas,arena,arena==frame.area?frame.x:-1,arena==frame.area?frame.y:-1);
        } catch(Exception error){android.util.Log.e("Bof3DexSupport","Battle metadata unavailable",error);}
    }
    public static int experience(int fallback) {
        if(frame==null||selectedSlot<0)return fallback;
        return Bof3NativeBattle.experienceEach(frame.totalExperience,frame.recipients);
    }
    public static int zenny(int fallback) {return frame==null||selectedSlot<0?fallback:frame.zenny(selectedSlot);}
    public static int level(int fallback) {
        if(frame==null||selectedSlot<0)return fallback;
        return frame.enemies[selectedSlot*280+20]&255;
    }
    public static String partyPath(String name) {
        String key=name.toLowerCase(Locale.US);
        if(frame!=null&&banks!=null&&("ryu".equals(key)||"nina".equals(key))) {
            String expected="ryu".equals(key)?"7":"8";
            for(byte[] bytes:frame.spriteBanks) {
                StringBuilder signature=new StringBuilder();for(byte b:bytes)signature.append(String.format(Locale.US,"%02x",b&255));
                JSONArray figures=banks.optJSONArray(signature.toString());
                if(figures!=null&&figures.length()==1&&expected.equals(figures.optString(0)))return "party/"+key+"_adult.png";
            }
        }
        return "party/"+key+".png";
    }
    public static void weaknesses(Canvas canvas,Paint paint) {
        if(frame==null||selectedSlot<0)return;
        String[] elements={"Fire","Ice","Thunder","Earth","Wind","Holy","Psionic"};
        List<String> weak=new ArrayList<>();
        for(int i=0;i<elements.length;i++) {
            int value=frame.enemies[selectedSlot*280+59+i]&255;
            if(value<=1)weak.add(elements[i]);
        }
        float width=canvas.getWidth(),height=canvas.getHeight(),left=width*.67f,right=width*.985f;
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));paint.setColor(Color.WHITE);
        paint.setTextAlign(Paint.Align.LEFT);paint.setTextSize(height*.018f);
        canvas.drawText("WEAKNESSES",left,height*.895f,paint);
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.NORMAL));
        String text=weak.isEmpty()?"None":String.join(", ",weak);
        float size=height*.018f;paint.setTextSize(size);
        while(paint.measureText(text)>right-left&&size>height*.011f)paint.setTextSize(size-=height*.001f);
        canvas.drawText(text,left,height*.927f,paint);
    }
}
