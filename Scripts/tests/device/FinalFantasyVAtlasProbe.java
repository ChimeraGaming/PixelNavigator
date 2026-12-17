package com.chimeragaming.pixelnavigator.games.finalfantasyv;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;

/** Compare original native background and OBJ pixels with naturally captured mGBA frames. */
public final class FinalFantasyVAtlasProbe {
    static byte[] read(String path)throws Exception{return Files.readAllBytes(new File(path).toPath());}
    static Field field(Class<?> type,String name)throws Exception{Field field=type.getDeclaredField(name);field.setAccessible(true);return field;}
    static int nativePixel(int argb){int r=(argb>>>19)&31,g=(argb>>>11)&31,b=(argb>>>3)&31;return 0xff000000|((r*255/31)<<16)|((g*2*255/63)<<8)|(b*255/31);}
    static void save(Bitmap bitmap,String path)throws Exception{try(FileOutputStream file=new FileOutputStream(path)){bitmap.compress(Bitmap.CompressFormat.PNG,100,file);}}
    public static void main(String[] args)throws Exception{
        String stage=args[0],rom=args[1],capture=args[2],output=args[3];new File(output).mkdirs();
        JSONObject catalog=new JSONObject(new String(read(stage+"/maps/catalog.json"),StandardCharsets.UTF_8));
        Constructor<FinalFantasyVAtlas> ac=FinalFantasyVAtlas.class.getDeclaredConstructor(JSONObject.class);ac.setAccessible(true);FinalFantasyVAtlas atlas=ac.newInstance(catalog);
        Class<?> sc=Class.forName(FinalFantasyVAtlas.class.getName()+"$Source"),pc=Class.forName(FinalFantasyVAtlas.class.getName()+"$Program");
        Constructor<?> sourceConstructor=sc.getDeclaredConstructor(byte[].class),programConstructor=pc.getDeclaredConstructor(JSONObject.class);sourceConstructor.setAccessible(true);programConstructor.setAccessible(true);
        Method phases=FinalFantasyVAtlas.class.getDeclaredMethod("phases",FinalFantasyVState.Snapshot.class),render=FinalFantasyVAtlas.class.getDeclaredMethod("render",sc,byte[][].class,pc,int[].class,byte[].class,byte[].class,byte[].class);phases.setAccessible(true);render.setAccessible(true);
        byte[] cartridge=read(rom);String[] frames=args.length>4?args[4].split(","):new String[]{"pulse-010","pulse-020","pulse-040","pulse-060","pulse-070"};
        for(String name:frames){
            String base=capture+"/"+name;FinalFantasyVState.Snapshot state=FinalFantasyVState.decodeCaptured(cartridge,read(base+"-ewram.bin"),read(base+"-vram.bin"),read(base+"-palette.bin"),read(base+"-oam.bin"),read(base+"-io.bin"));
            if(state==null||state.world){System.out.println(name+" SKIP unsupported capture");continue;}
            JSONObject metadata=catalog.getJSONArray("maps").getJSONObject(state.mapId);int profile=state.backgroundProfile;
            Object source=sourceConstructor.newInstance((Object)read(stage+"/"+metadata.getString("source"))),program=programConstructor.newInstance(metadata.has("backgroundProgram")?metadata.getJSONObject("backgroundProgram"):catalog.getJSONArray("backgroundPrograms").getJSONObject(profile));
            long began=System.nanoTime();Object result=render.invoke(null,source,state.layouts,program,phases.invoke(null,state),state.palette,state.io,state.vramBg);long elapsed=(System.nanoTime()-began)/1000000;
            Bitmap terrain=(Bitmap)field(result.getClass(),"image").get(result);@SuppressWarnings("unchecked") List<FinalFantasyVAtlas.Layer> layers=(List<FinalFantasyVAtlas.Layer>)field(result.getClass(),"layers").get(result);
            FinalFantasyVAtlas.MapImage map=new FinalFantasyVAtlas.MapImage(state.mapId,1024,1024,metadata.getString("name"),terrain,layers,Collections.emptyList(),0xff000000);
            List<FinalFantasyVTrackingView.ActorFrame> actors=new ArrayList<>();for(FinalFantasyVState.Actor actor:state.actors){FinalFantasyVAtlas.Frame frame=atlas.actor(state,actor);if(frame!=null)actors.add(new FinalFantasyVTrackingView.ActorFrame((int)Math.floor(actor.worldX),(int)Math.floor(actor.worldY),frame,actor.drawBucket,actor.index));}
            Bitmap screen=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(screen);canvas.drawBitmap(terrain,-state.cameraX,-state.cameraY,null);
            for(FinalFantasyVTrackingView.Drawing patch:FinalFantasyVCompositor.compose(map,state,actors))canvas.drawBitmap(patch.image,patch.x-state.cameraX,patch.y-state.cameraY,null);
            Bitmap expected=BitmapFactory.decodeFile(base+".png"),difference=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);int matches=0,minX=240,minY=160,maxX=-1,maxY=-1;
            for(int y=0;y<160;y++)for(int x=0;x<240;x++){int value=nativePixel(screen.getPixel(x,y)),wanted=expected.getPixel(x,y);screen.setPixel(x,y,value);if(value==wanted){matches++;difference.setPixel(x,y,0xff000000);}else{minX=Math.min(minX,x);minY=Math.min(minY,y);maxX=Math.max(maxX,x);maxY=Math.max(maxY,y);difference.setPixel(x,y,0xffff0000);}}
            save(screen,output+"/"+name+"-actual.png");save(difference,output+"/"+name+"-difference.png");
            System.out.println(name+" map="+state.mapId+" profile="+profile+" camera="+state.cameraX+","+state.cameraY+" pixels="+matches+"/38400 mismatchBounds="+minX+","+minY+","+maxX+","+maxY+" renderMs="+elapsed);
        }
        System.exit(0);
    }
}
