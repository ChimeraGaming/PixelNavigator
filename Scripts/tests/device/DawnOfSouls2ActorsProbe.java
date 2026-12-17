package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Read-only current Altair resources and original-code-derived vehicle publication audit. */
public final class DawnOfSouls2ActorsProbe {
    static void check(boolean value,String message){DawnOfSoulsProbe.check(value,message);}
    static final class CircleCanvas extends Canvas{
        int circles;CircleCanvas(Bitmap image){super(image);}
        @Override public void drawCircle(float x,float y,float radius,Paint paint){circles++;super.drawCircle(x,y,radius,paint);}
    }
    static byte[] palette(Path path)throws Exception{
        byte[] bytes=Files.readAllBytes(path);check(bytes.length==512||bytes.length==1024,"Expected captured OBJ512 or complete1024-byte palette");
        return bytes.length==1024?Arrays.copyOfRange(bytes,512,1024):bytes;
    }
    static int half(byte[] bytes,int at){return DawnOfSoulsState.half(bytes,at);}
    static long word(byte[] bytes,int at){return DawnOfSoulsState.word(bytes,at);}
    static int color(byte[] palette,int bank,int index){
        int value=half(palette,bank*32+index*2),r=value&31,g=(value>>>5)&31,b=(value>>>10)&31;
        return 0xff000000|(((r<<3)|(r>>>2))<<16)|(((g<<3)|(g>>>2))<<8)|((b<<3)|(b>>>2));
    }
    static int resource(DawnOfSoulsAtlas atlas,JSONObject sprites,Map<String,Bitmap> indices,byte[] rom,byte[] ram,
            DawnOfSoulsState.Snapshot state,DawnOfSoulsState.Actor actor)throws Exception{
        int field=(int)(state.rootAddress-0x02000000L),slot=actor.slot;
        check(word(ram,field+0x8490+slot*32)==state.rootAddress+0x8370+slot*12,"Native animator no longer references its published shape cache");
        long shape=word(ram,field+0x8370+slot*12+8),expected=word(rom,0x243398+actor.spriteId*4);
        check(shape==expected||(actor.spriteId==45&&shape==word(rom,0x243398+97*4)),"Resolved visual ID differs from published native shape");
        check(actor.frameAddress==word(ram,field+0x8490+slot*32+12),"Resolved frame differs from native animator");
        check(actor.paletteBank==(ram[field+0xb804+slot*16+5]&255)&&actor.paletteBank<=15,"Actor retained logical palette instead of the published draw bank");
        JSONObject meta=sprites.getJSONObject(Integer.toString(actor.spriteId)).getJSONObject("frames")
                .getJSONObject(String.format(java.util.Locale.ROOT,"%08x",actor.frameAddress));
        check(meta.getBoolean("indexed"),"Effective actor resource lost original palette indices");
        String file=meta.getString("file");Bitmap source=atlas.bitmap("sprites/ff2/"+file,indices);DawnOfSoulsAtlas.Frame frame=atlas.actor(actor,state);
        check(frame!=null&&frame.image.getWidth()==source.getWidth()&&frame.image.getHeight()==source.getHeight(),"Effective visual/frame asset did not resolve");
        int mirror=(actor.flags>>>16)&3,count=0;
        for(int y=0;y<source.getHeight();y++)for(int x=0;x<source.getWidth();x++){
            int raw=source.getPixel((mirror&1)!=0?source.getWidth()-1-x:x,(mirror&2)!=0?source.getHeight()-1-y:y),index=(raw>>>16)&255;
            int pixel=(raw>>>24)==0||(index&15)==0?0:color(state.objectPalette,(actor.paletteBank+(index>>>4))&15,index&15);
            check(frame.image.getPixel(x,y)==pixel,"Effective actor pixels did not use published palette/parent mirrors");if(pixel!=0)count++;
        }
        check(count>0,"Current effective frame is blank");return count;
    }
    static DawnOfSoulsState.Snapshot withDoors(DawnOfSoulsState.Snapshot state,byte[] ram,DawnOfSouls2Doors doors){
        Map<Integer,Integer> tiles=new LinkedHashMap<>();int[] cells=doors.probes().get(state.mapId);int field=(int)(state.rootAddress-0x02000000L);
        if(cells!=null)for(int cell:cells)tiles.put(cell,half(ram,field+0x4d70+(cell>>>12)*4608+(cell&4095)*2));
        return DawnOfSoulsState.Snapshot.forFinalFantasy2(state.mapId,state.width,state.height,state.tilesetId,state.playerX,state.playerY,
                state.playerDirection,state.rootAddress,state.layoutAddress,state.actors,state.player,state.chestFlags,state.objectPalette,state.worldVariant,tiles,System.nanoTime());
    }
    static DawnOfSoulsTrackingView.Update update(DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state,DawnOfSouls2Doors doors)throws Exception{
        DawnOfSoulsTrackingView.Update actors=DawnOfSouls2Probe.update(atlas,state);List<DawnOfSoulsTrackingView.Drawing> base=new ArrayList<>(),foreground=new ArrayList<>();
        for(DawnOfSoulsDoors.Door door:doors.drawings(state))base.add(new DawnOfSoulsTrackingView.Drawing(door.x+door.frame.x,door.y+door.frame.y,door.frame.image));
        for(DawnOfSoulsDoors.Door door:doors.foregroundDrawings(state))foreground.add(new DawnOfSoulsTrackingView.Drawing(door.x+door.frame.x,door.y+door.frame.y,door.frame.image));
        return new DawnOfSoulsTrackingView.Update(state,actors.map,actors.actors,actors.items,base,foreground);
    }
    static void render(Context context,DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state,DawnOfSouls2Doors doors,int width)throws Exception{
        DawnOfSoulsTrackingView.Update update=update(atlas,state,doors);check(update.actors.size()==6&&update.items.isEmpty(),"Current Altair actor/chest context differs");
        DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update);DawnOfSouls2Probe.size(view,width);view.fit();
        DawnOfSoulsAtlas.Frame frame=atlas.actor(state.player,state);DawnOfSoulsTrackingView.Drawing player=DawnOfSoulsTrackingView.drawing(state,state.player,frame);float scale=view.scale();
        check(view.panX+player.x*scale>=0&&view.panY+player.y*scale>=0&&view.panX+(player.x+frame.image.getWidth())*scale<=width&&view.panY+(player.y+frame.image.getHeight())*scale<=1080,"Current FF2 player lies outside the fitted view");
        Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);CircleCanvas canvas=new CircleCanvas(image);view.draw(canvas);
        check(canvas.circles==0,"Non-chest Altair view drew a player pulse");int visible=0;
        for(int y=0;y<frame.image.getHeight();y++)for(int x=0;x<frame.image.getWidth();x++){
            int expected=frame.image.getPixel(x,y);if((expected>>>24)!=255)continue;
            int px=(int)Math.floor(view.panX+(player.x+x+.5f)*scale),py=(int)Math.floor(view.panY+(player.y+y+.5f)*scale);
            check(image.getPixel(px,py)==expected,"Current original player pixel was omitted or obscured at its captured open-ground position");visible++;
        }
        check(visible>=32,"Current player frame is blank");
        try(FileOutputStream out=new FileOutputStream("/data/local/tmp/dawn-ff2-current-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
        System.out.println("PASS: current Altair "+width+"x1080 six native actor resources, "+visible+" original player pixels onscreen, native door/foreground context and zero circles");
    }
    static void vehicles(Path directory,DawnOfSoulsAtlas atlas,JSONObject sprites,Map<String,Bitmap> indices,byte[] rom,byte[] palette)throws Exception{
        JSONObject audit=new JSONObject(new String(Files.readAllBytes(directory.resolve("audit.json")),StandardCharsets.UTF_8));JSONArray cases=audit.getJSONArray("completeNativeVehicleUpdateCases");
        check(cases.length()==10,"Original native vehicle audit is incomplete");int replacements=0;
        for(int i=0;i<cases.length();i++){
            JSONObject expected=cases.getJSONObject(i);int mode=expected.getInt("mode");byte[] ram=Files.readAllBytes(directory.resolve("mode-"+mode+"-ewram.bin"));
            DawnOfSoulsState.Snapshot state=DawnOfSouls2State.decodeCaptured(rom,ram,palette);check(state!=null&&state.player!=null,"Native-code-derived mode fixture rejected");
            check(state.player.spriteId==expected.getInt("effectiveId")&&state.player.paletteBank==expected.getInt("publishedPalette")
                    &&state.player.frameAddress==Long.parseLong(expected.getString("frame"),16),"Native replacement retained stale logical art, frame or palette");
            resource(atlas,sprites,indices,rom,ram,state,state.player);if(state.player.spriteId!=expected.getInt("logicalId"))replacements++;
        }
        check(replacements==6,"Native vehicle replacement cases were not exercised");
        System.out.println("PASS: ten original-code-derived modes resolve six vehicle visual replacements and published banks; indexed recoloring checked using the supplied captured palette");
        System.out.println("Vehicle scope: disposable original-Thumb RAM fixtures; BIOS texture/palette uploads were skipped by their source harness, so no live vehicle color/video match is claimed");
    }
    public static void main(String[] args)throws Exception{
        Context context=DawnOfSoulsProbe.context();byte[] rom=Files.readAllBytes(Paths.get("/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] ram=Files.readAllBytes(Paths.get(args.length>0?args[0]:"/data/local/tmp/dawn-ff2-current-ewram.bin"));
        byte[] palette=palette(Paths.get(args.length>1?args[1]:"/data/local/tmp/dawn-ff2-current-palette.bin"));
        check((ram[0x1f20]&255)==0&&word(ram,0x1f20)==0x40837400L,"Exact current FF2 constructor-padding fixture differs");
        DawnOfSoulsState.Snapshot state=DawnOfSouls2State.decodeCaptured(rom,ram,palette);
        check(state!=null&&state.gamePart==2&&state.mapId==1&&state.playerX==296&&state.playerY==424,"Exact current Altair checkpoint rejected");
        check(state.player!=null&&state.actors.size()==5,"Current player or five native NPCs were lost");
        int[] ids={0,5,10,27,29,27},banks={8,8,11,12,12,12};long[] frames={0x0867c72cL,0x086658a8L,0x0867f038L,0x08662abcL,0x08662758L,0x08662a68L};
        DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);JSONObject sprites=atlas.json("sprites/ff2/catalog.json").getJSONObject("sprites");Map<String,Bitmap> indices=new HashMap<>();int pixels=0;
        for(DawnOfSoulsState.Actor actor:DawnOfSouls2Probe.actors(state)){
            check(actor.slot>=0&&actor.slot<6&&actor.spriteId==ids[actor.slot]&&actor.paletteBank==banks[actor.slot]&&actor.frameAddress==frames[actor.slot],"Current captured actor publication differs from original audit");
            pixels+=resource(atlas,sprites,indices,rom,ram,state,actor);
        }
        check(atlas.json("items/ff2_catalog.json").getJSONObject("maps").getJSONArray("1").length()==0,"Altair no-chest fixture changed");
        DawnOfSouls2Doors doors=new DawnOfSouls2Doors(context);state=withDoors(state,ram,doors);
        for(int width:new int[]{1240,1920})render(context,atlas,state,doors,width);
        System.out.println("PASS: all six current actors and "+pixels+" opaque indexed pixels use effective native shapes, animator frames and published palette banks; padded FF2 signature accepted");
        if(args.length>2)vehicles(Paths.get(args[2]),atlas,sprites,indices,rom,palette);
        System.out.println("Scope: preserved Altair RAM/palette and original assets only; no live connection, input, state loading, save write or active-game mutation");
    }
}
