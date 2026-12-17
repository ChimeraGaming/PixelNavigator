package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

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
public final class FinalFantasyVIAtlasProbe {
    static byte[] read(String path)throws Exception{return Files.readAllBytes(new File(path).toPath());}
    static Field field(Class<?> type,String name)throws Exception{Field field=type.getDeclaredField(name);field.setAccessible(true);return field;}
    static int nativePixel(int argb){int r=(argb>>>19)&31,g=(argb>>>11)&31,b=(argb>>>3)&31;return 0xff000000|((r*255/31)<<16)|((g*2*255/63)<<8)|(b*255/31);}
    static void save(Bitmap bitmap,String path)throws Exception{try(FileOutputStream file=new FileOutputStream(path)){bitmap.compress(Bitmap.CompressFormat.PNG,100,file);}}
    public static void main(String[] args)throws Exception{
        String stage=args[0],rom=args[1],capture=args[2],output=args[3];new File(output).mkdirs();
        JSONObject catalog=new JSONObject(new String(read(stage+"/maps/catalog.json"),StandardCharsets.UTF_8));
        Constructor<FinalFantasyVIAtlas> ac=FinalFantasyVIAtlas.class.getDeclaredConstructor(JSONObject.class);ac.setAccessible(true);FinalFantasyVIAtlas atlas=ac.newInstance(catalog);
        Class<?> sc=Class.forName(FinalFantasyVIAtlas.class.getName()+"$Source");
        Constructor<?> sourceConstructor=sc.getDeclaredConstructor(byte[].class);sourceConstructor.setAccessible(true);
        Method phases=FinalFantasyVIAtlas.class.getDeclaredMethod("phases",FinalFantasyVIState.Snapshot.class),render=FinalFantasyVIAtlas.class.getDeclaredMethod("render",sc,byte[][].class,int[].class,int[].class,int.class,int.class,int[].class,byte[].class,byte[].class,byte[].class);phases.setAccessible(true);render.setAccessible(true);
        field(FinalFantasyVIAtlas.class,"actorGraphics").set(atlas,new FinalFantasyVIActorGraphics(read(stage+"/"+catalog.getJSONObject("actorTables").getString("fieldTables"))));
        int rowMin=args.length>5?Integer.parseInt(args[5]):0;if(rowMin<0||rowMin>=160)throw new IllegalArgumentException("Invalid comparison row");
        byte[] cartridge=read(rom);String[] frames=args.length>4?args[4].split(","):new String[]{"pulse-070","pulse-080","pulse-100","pulse-120"};
        java.util.Map<Integer,Object> sources=new java.util.HashMap<>();
        for(String name:frames){
            String base=capture+"/"+name;FinalFantasyVIState.Snapshot state=FinalFantasyVIState.decodeCaptured(cartridge,read(base+"-ewram.bin"),read(base+"-iwram.bin"),read(base+"-vram.bin"),read(base+"-palette.bin"),read(base+"-oam.bin"),read(base+"-io.bin"));
            if(state==null||!state.field||state.world){System.out.println(name+" SKIP unsupported capture");continue;}
            JSONObject metadata=catalog.getJSONArray("maps").getJSONObject(state.mapId);
            Object source=sources.get(state.mapId);if(source==null){source=sourceConstructor.newInstance((Object)read(stage+"/"+metadata.getString("source")));sources.put(state.mapId,source);}
            long began=System.nanoTime();Object result=render.invoke(null,source,state.layouts,state.layerWidths,state.layerHeights,state.widthTiles*16,state.heightTiles*16,phases.invoke(null,state),state.palette,state.io,state.vramBg);long elapsed=(System.nanoTime()-began)/1000000;
            Bitmap terrain=(Bitmap)field(result.getClass(),"image").get(result);@SuppressWarnings("unchecked") List<FinalFantasyVIAtlas.Layer> layers=(List<FinalFantasyVIAtlas.Layer>)field(result.getClass(),"layers").get(result);
            FinalFantasyVIAtlas.MapImage map=new FinalFantasyVIAtlas.MapImage(state.mapId,state.widthTiles*16,state.heightTiles*16,metadata.getString("name"),terrain,layers,Collections.emptyList(),0xff000000);
            List<FinalFantasyVITrackingView.ActorFrame> actors=new ArrayList<>();for(FinalFantasyVIState.Actor actor:atlas.actors(state)){FinalFantasyVIAtlas.Frame frame=atlas.actor(state,actor);if(frame!=null)actors.add(new FinalFantasyVITrackingView.ActorFrame((int)Math.floor(actor.worldX),(int)Math.floor(actor.worldY),frame,actor.drawBucket,actor.index));}
            Bitmap screen=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(screen);canvas.drawBitmap(terrain,-state.cameraX,-state.cameraY,null);
            for(FinalFantasyVITrackingView.Drawing patch:FinalFantasyVICompositor.compose(map,state,actors))canvas.drawBitmap(patch.image,patch.x-state.cameraX,patch.y-state.cameraY,null);
            StringBuilder flags=new StringBuilder();for(int n=0;n<metadata.getJSONArray("chests").length();n++)flags.append(state.chestOpened(metadata.getJSONArray("chests").getJSONObject(n).getInt("id"))?'1':'0');
            field(FinalFantasyVIAtlas.class,"retainedSource").set(atlas,source);field(FinalFantasyVIAtlas.class,"retained").set(atlas,map);field(FinalFantasyVIAtlas.class,"retainedFlags").set(atlas,flags.toString());
            Method key=FinalFantasyVIAtlas.class.getDeclaredMethod("key",FinalFantasyVIState.Snapshot.class,int[].class);key.setAccessible(true);field(FinalFantasyVIAtlas.class,"retainedKey").set(atlas,key.invoke(null,state,phases.invoke(null,state)));
            long cacheStart=System.nanoTime();for(int n=0;n<200;n++)if(atlas.map(state)!=map)throw new AssertionError("Native unchanged cache");double cacheUs=(System.nanoTime()-cacheStart)/200000.0;
            Bitmap expected=BitmapFactory.decodeFile(base+".png"),difference=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);int matches=0,minX=240,minY=160,maxX=-1,maxY=-1;
            for(int y=0;y<160;y++)for(int x=0;x<240;x++){int value=nativePixel(screen.getPixel(x,y)),wanted=expected.getPixel(x,y);screen.setPixel(x,y,value);if(y<rowMin){difference.setPixel(x,y,0xff000000);continue;}if(value==wanted){matches++;difference.setPixel(x,y,0xff000000);}else{minX=Math.min(minX,x);minY=Math.min(minY,y);maxX=Math.max(maxX,x);maxY=Math.max(maxY,y);difference.setPixel(x,y,0xffff0000);}}
            save(screen,output+"/"+name+"-actual.png");save(difference,output+"/"+name+"-difference.png");
            System.out.println(name+" map="+state.mapId+" camera="+state.cameraX+","+state.cameraY+" rows="+rowMin+"..159 pixels="+matches+"/"+((160-rowMin)*240)+" mismatchBounds="+minX+","+minY+","+maxX+","+maxY+" renderMs="+elapsed+" cacheMeanUs="+cacheUs);
        }
        System.exit(0);
    }
}
