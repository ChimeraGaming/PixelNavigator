package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Canvas;
import android.graphics.Color;
import android.view.View;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.HashSet;
import java.util.WeakHashMap;

/** Monomyth v1.0 offsets checked against the ROM code and mGBA captures. */
public final class MonomythTrackerConfig {
    public static final String GAME="pokemon_monomyth";
    public static final long SAVE1=0x03001240L,SAVE2=0x03001244L;
    public static final long MAP_HEADER=0x02038210L,OBJECT_EVENTS=0x02038280L;
    public static final long PARTY_COUNT=0x02025905L,PARTY=0x02025908L;
    public static final int FLAGS=0x18c4;
    private static Object cached;
    private static final WeakHashMap<View,GameWaitingArt> ART=new WeakHashMap<>();
    private MonomythTrackerConfig() {}
    public static synchronized Object find(Object configs,String id) {
        if(!GAME.equals(id))return null;
        if(cached!=null)return cached;
        try {
            Method emerald=configs.getClass().getDeclaredMethod("emerald",String.class,String.class);
            emerald.setAccessible(true);
            Object base=emerald.invoke(configs,id,"Pokémon Monomyth");
            Object[] f=components(base);
            f[2]=SAVE1;f[3]=SAVE2;f[4]=PARTY_COUNT;f[5]=PARTY;f[6]=100;
            // Saved party copies are only refreshed when saving; prefer the live party.
            f[7]=null;f[8]=null;f[9]=(long)FLAGS;f[10]=0x887;
            f[11]=new int[]{0x887,0x888,0x889,0x88a,0x88b,0x88c,0x88d,0x88e};
            f[13]=true;f[14]=true;f[15]=MAP_HEADER;f[16]=512;f[17]=0x3ff;
            f[18]=Class.forName("com.chimeragaming.pixelnavigator.emulation.GbaTilesetFormat").getField("EMERALD").get(null);
            f[19]=new HashSet<>(Arrays.asList(2,3));f[20]=false;f[21]=false;
            f[22]=null;f[28]=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader$Format").getField("STANDARD_ENCRYPTED").get(null);
            f[29]=true;f[31]=Class.forName("com.chimeragaming.pixelnavigator.games.generic.ShinyStarterMode").getField("NONE").get(null);
            f[33]=true;f[34]=4;f[35]=6;f[36]=8;f[37]=9;f[38]=0x36;
            f[40]=true;f[41]=true;f[42]=false;
            Method expanded=configs.getClass().getDeclaredMethod("expandedScene",long.class);expanded.setAccessible(true);
            Object scene=expanded.invoke(null,OBJECT_EVENTS);Object[] s=components(scene);
            s[0]=OBJECT_EVENTS;s[1]=16;s[2]=36;s[3]=4;s[4]=true;s[5]=8;
            s[6]=16;s[7]=18;s[8]=24;s[9]=-7;
            s[11]=false;s[12]=false;s[15]=true;s[16]=false;s[17]=true;s[18]=false;
            s[19]=true;s[20]=false;s[21]=true;s[23]=true;s[24]=false;s[25]=false;
            s[26]=false;s[27]=null;s[28]=true;s[29]=64;s[30]=true;
            s[33]=SAVE1;s[34]=0x1144L;s[35]=80;s[36]=null;s[37]=24;s[38]=2;s[39]=true;
            s[40]=(long)FLAGS;s[41]=MAP_HEADER;s[42]=false;s[43]=null;s[44]=0L;s[45]=0;
            f[45]=copy(scene,s);cached=copy(base,f);return cached;
        } catch(Exception failed) {android.util.Log.e("MonomythConfig","Cannot create native tracker config",failed);return null;}
    }
    public static Object battleReader(Object tracker,Object existing) {
        try {
            Object config=field(tracker,"config");if(!GAME.equals(config.getClass().getMethod("getGameId").invoke(config)))return existing;
            MonomythActorScene.register(tracker);
            Object[] f={0x0202541cL,88,12,15,16,18,46,0x020253ffL,SAVE1,0L,404,0,9,null,0,null,new int[0],0x3827L,-1,null};
            // The native isCaught hook resolves species through Monomyth's own Dex table.
            Class<?> function=Class.forName("kotlin.jvm.functions.Function1");
            f[19]=java.lang.reflect.Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(proxy,method,args)->{
                if(method.getName().equals("invoke"))return args[0];if(method.getName().equals("toString"))return "Monomyth species identity";
                if(method.getName().equals("hashCode"))return System.identityHashCode(proxy);if(method.getName().equals("equals"))return proxy==args[0];return null;
            });
            Class<?> layoutType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3BattleLayout");Object next=null;
            for(java.lang.reflect.Constructor<?> constructor:layoutType.getConstructors())if(constructor.getParameterTypes().length==20){next=constructor.newInstance(f);break;}
            if(next==null)throw new NoSuchMethodException("Native Monomyth BattleLayout constructor");
            Object client=field(tracker,"client");Class<?> readerType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3BattleDexReader");Object reader=readerType.getConstructor(client.getClass(),layoutType).newInstance(client,next);
            Field id=reader.getClass().getField("gameId");id.set(reader,GAME);return reader;
        }catch(Exception failed){android.util.Log.e("MonomythConfig","Cannot create native battle reader",failed);return existing;}
    }

    private static Object[] components(Object value)throws Exception {
        Object[] fields=new Object[46];
        for(int i=0;i<fields.length;i++)fields[i]=value.getClass().getMethod("component"+(i+1)).invoke(value);
        return fields;
    }
    private static Object copy(Object value,Object[] fields)throws Exception {
        for(Method method:value.getClass().getMethods())if(method.getName().equals("copy")&&method.getParameterTypes().length==fields.length)return method.invoke(value,fields);
        throw new NoSuchMethodException("Native tracker copy");
    }
    private static Object field(Object value,String name)throws Exception {Field f=value.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(value);}
    private static GameWaitingArt art(View view) {
        synchronized(ART){GameWaitingArt art=ART.get(view);if(art==null){art=new GameWaitingArt(view.getContext(),"shared/pokemon_monomyth/waiting.png",Color.BLACK,Color.WHITE);ART.put(view,art);view.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener(){public void onViewAttachedToWindow(View v){}public void onViewDetachedFromWindow(View v){synchronized(ART){ART.remove(v);}}});}return art;}
    }
    public static void configureReadiness(View view,TextView text) {
        try {Object config=field(view,"config");if(GAME.equals(config.getClass().getMethod("getGameId").invoke(config)))art(view).configureReadiness(view,text);}catch(Exception otherTracker){}
    }
    public static boolean drawWaiting(Object tracker,Canvas canvas) {
        if(!(tracker instanceof View))return false;
        try {Object config=field(tracker,"config");if(!GAME.equals(config.getClass().getMethod("getGameId").invoke(config))||field(tracker,"mapBitmap")!=null)return false;
            GameWaitingArt art=art((View)tracker);if(!art.hasArtwork())return false;art.draw(canvas,(View)tracker);return true;
        }catch(Exception unavailable){return false;}
    }
}
