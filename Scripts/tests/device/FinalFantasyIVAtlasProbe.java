package com.chimeragaming.pixelnavigator.games.finalfantasyiv;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import java.io.File;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.List;

/** Captured cartridge pixel checks. Runs only when explicitly invoked by a test harness. */
public final class FinalFantasyIVAtlasProbe {
    private FinalFantasyIVAtlasProbe(){}
    private static void require(boolean value,String message){if(!value)throw new AssertionError(message);}
    private static byte[] read(File directory,String name)throws Exception{return Files.readAllBytes(new File(directory,name).toPath());}
    private static FinalFantasyIVState.Snapshot state(File root,String stem,byte[] rom)throws Exception{
        FinalFantasyIVState.Snapshot state=FinalFantasyIVState.decodeCaptured(rom,read(root,stem+"-ewram.bin"),read(root,stem+"-vram.bin"),read(root,stem+"-palette.bin"),read(root,stem+"-oam.bin"),read(root,stem+"-io.bin"));
        require(state!=null,"Captured state did not decode");return state;
    }
    private static int[] pixels(Bitmap image){int[] values=new int[image.getWidth()*image.getHeight()];image.getPixels(values,0,image.getWidth(),0,0,image.getWidth(),image.getHeight());return values;}
    private static int[] cell(Bitmap image,int x,int y){int[] values=new int[256];image.getPixels(values,0,16,x,y,16,16);return values;}
    private static int rgb565(int color){int red=(color>>>19)&31,green=(color>>>11)&31,blue=(color>>>3)&31;return 0xff000000|((red*255/31)<<16)|((green*2*255/63)<<8)|(blue*255/31);}
    private static int compare(Bitmap actual,Bitmap expected,int x,int y,int width,int height){
        int[] a=new int[width*height],b=new int[width*height];actual.getPixels(a,0,width,x,y,width,height);expected.getPixels(b,0,width,x,y,width,height);int matched=0;
        for(int i=0;i<a.length;i++)if(rgb565(a[i])==b[i])matched++;return matched;
    }
    private static Bitmap draw(FinalFantasyIVAtlas atlas,FinalFantasyIVState.Snapshot state,FinalFantasyIVAtlas.MapImage map)throws Exception{
        Bitmap image=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);Paint paint=new Paint();paint.setFilterBitmap(false);
        canvas.drawBitmap(map.terrain,-state.cameraX,-state.cameraY,paint);
        for(int i=state.actors.size()-1;i>=0;i--){
            FinalFantasyIVState.Actor actor=state.actors.get(i);FinalFantasyIVAtlas.Frame frame=atlas.actor(state,actor);if(frame==null)continue;
            canvas.drawBitmap(frame.image,(int)actor.x+actor.drawOffsetX+frame.x-state.cameraX,(int)actor.y+actor.drawOffsetY+frame.y-state.cameraY,paint);
        }
        if(map.foreground!=null)canvas.drawBitmap(map.foreground,-state.cameraX,-state.cameraY,paint);return image;
    }
    private static FinalFantasyIVAtlas.Chest chest(FinalFantasyIVAtlas.MapImage image,int id){for(FinalFantasyIVAtlas.Chest chest:image.chests)if(chest.id==id)return chest;throw new AssertionError("Missing native chest");}

    private static FinalFantasyIVState.Actor actor(int bank,int packed,int renderFlags,int limit,boolean hidden,byte[] tiles,List<FinalFantasyIVState.Chunk> chunks){
        return new FinalFantasyIVState.Actor(31,0,0,4,1,0,0,false,hidden,-2,bank,packed,renderFlags,0,limit,0,0,tiles,chunks);
    }
    public static String verify(Context context,File captures,byte[] rom)throws Exception{
        FinalFantasyIVAtlas atlas=new FinalFantasyIVAtlas(context);
        FinalFantasyIVState.Snapshot castle=state(captures,"story2/pulse-080",rom);FinalFantasyIVAtlas.MapImage room=atlas.map(castle);
        require(room!=null&&room.id==7&&room.width==496&&room.height==208,"Native map 7 dimensions");
        Bitmap expected=BitmapFactory.decodeFile(new File(captures,"story2/pulse-080.png").getPath());require(expected!=null,"Missing native map 7 screenshot");
        require(compare(draw(atlas,castle,room),expected,0,0,240,160)==38400,"Map 7 terrain and native objects differ from cartridge frame");
        int actorCount=0;for(FinalFantasyIVState.Actor actor:castle.actors)if(atlas.actor(castle,actor)!=null)actorCount++;
        require(actorCount==8,"Full native object array must include five offscreen actors");

        FinalFantasyIVState.Snapshot before=state(captures,"chest-switch-east/07-none-212",rom),after=state(captures,"chest-switch-east/09-none-338",rom);
        FinalFantasyIVAtlas.MapImage closed=atlas.map(before);int[] retainedCell=cell(closed.terrain,15*16,4*16);
        require(!chest(closed,0x641).collected&&"Ether".equals(chest(closed,0x641).label),"Native Ether label and closed flag");
        require("480 Gil".equals(chest(closed,0x640).label)&&"Tent".equals(chest(closed,0x642).label),"Native Gil and Tent labels");
        FinalFantasyIVAtlas.MapImage opened=atlas.map(after);
        require(opened!=closed&&opened.terrain!=closed.terrain&&opened.foreground!=closed.foreground,"Chest change must publish new map images");
        require(chest(opened,0x641).collected&&!chest(opened,0x640).collected&&!chest(closed,0x641).collected,"Native switch collection and immutable previous state");
        require(Arrays.equals(retainedCell,cell(closed.terrain,15*16,4*16)),"Previously displayed terrain was mutated");
        require(!Arrays.equals(retainedCell,cell(opened.terrain,15*16,4*16)),"Opened chest graphic did not change");
        expected=BitmapFactory.decodeFile(new File(captures,"chest-switch-east/09-none-338.png").getPath());require(expected!=null,"Missing native Ether screenshot");
        require(compare(draw(atlas,after,opened),expected,15*16-after.cameraX,4*16-after.cameraY,16,16)==256,"Opened Ether cell differs from natural pickup");
        require(atlas.map(after)==opened,"Unchanged native chest state should reuse the prepared map");

        FinalFantasyIVState.Actor player=castle.player;FinalFantasyIVAtlas.Frame original=atlas.actor(castle,player);int[] originalPixels=pixels(original.image);int paletteAt=512+player.paletteBank*32;
        byte saved=castle.palette[paletteAt+2];castle.palette[paletteAt+2]^=31;
        FinalFantasyIVAtlas.Frame changed=atlas.actor(castle,player);
        require(changed!=original&&!Arrays.equals(originalPixels,pixels(changed.image)),"Live palette changes must invalidate object cache");
        require(Arrays.equals(originalPixels,pixels(original.image)),"Cached object image was mutated");castle.palette[paletteAt+2]=saved;
        require(atlas.actor(castle,player)==original,"Restored native object content should reuse its frame");

        byte[] tiles=new byte[64];Arrays.fill(tiles,0,32,(byte)0x11);Arrays.fill(tiles,32,64,(byte)0x22);
        List<FinalFantasyIVState.Chunk> chunks=Arrays.asList(new FinalFantasyIVState.Chunk(-8,-8,0),new FinalFantasyIVState.Chunk(-8,-8,1));
        FinalFantasyIVState.Actor overlap=actor(player.paletteBank,0,0,255,false,tiles,chunks);
        FinalFantasyIVAtlas.Frame frame=atlas.actor(castle,overlap);int color=FinalFantasyIVState.half(castle.palette,paletteAt+2),red=color&31,green=(color>>>5)&31,blue=(color>>>10)&31;
        int expectedColor=0xff000000|(((red<<3)|(red>>>2))<<16)|(((green<<3)|(green>>>2))<<8)|((blue<<3)|(blue>>>2));
        require(frame.x==-8&&frame.y==-8&&frame.image.getWidth()==8&&frame.image.getHeight()==8&&pixels(frame.image)[0]==expectedColor,"Native first OAM chunk must win overlapping pixels");
        FinalFantasyIVState.Actor hidden=actor(player.paletteBank,0,0,255,true,tiles,chunks);
        require(atlas.actor(castle,hidden)==null,"Hidden actor must not render");
        List<FinalFantasyIVState.Chunk> mixed=Arrays.asList(new FinalFantasyIVState.Chunk(-8,-8,0),new FinalFantasyIVState.Chunk(0,-8,0x2001));
        FinalFantasyIVState.Actor twoPriorities=actor(player.paletteBank,0,0,255,false,tiles,mixed);
        FinalFantasyIVAtlas.Frame split=atlas.actor(castle,twoPriorities);require(split.parts.size()==2,"Native mixed chunk priorities need two parts");
        int[] joined=new int[split.image.getWidth()*split.image.getHeight()];
        for(FinalFantasyIVAtlas.Part part:split.parts){
            require(part.x==split.x&&part.y==split.y&&(part.priority==2||part.priority==3),"Native priority part offsets");
            int[] values=pixels(part.image);for(int i=0;i<values.length;i++)if((values[i]>>>24)!=0){require(joined[i]==0,"Visible priority parts must not overlap");joined[i]=values[i];}
        }
        require(Arrays.equals(joined,pixels(split.image)),"Priority parts must preserve the combined frame");
        boolean immutable=false;try{split.parts.clear();}catch(UnsupportedOperationException expectedError){immutable=true;}require(immutable,"Priority parts must be immutable");
        List<FinalFantasyIVState.Chunk> covered=Arrays.asList(new FinalFantasyIVState.Chunk(-8,-8,0),new FinalFantasyIVState.Chunk(-8,-8,0x2001));
        FinalFantasyIVState.Actor coveredPriority=actor(player.paletteBank,0,0,255,false,tiles,covered);
        FinalFantasyIVAtlas.Frame visible=atlas.actor(castle,coveredPriority);require(visible.parts.size()==1&&visible.parts.get(0).priority==3&&visible.parts.get(0).image==visible.image,"Earlier OAM pixels must hide later chunks across priorities");
        byte[] asymmetric=new byte[32];for(int y=0;y<8;y++){asymmetric[y*4]=(byte)(y==0?0x21:0x22);asymmetric[y*4+3]=0x12;}
        List<FinalFantasyIVState.Chunk> offset=Arrays.asList(new FinalFantasyIVState.Chunk(-16,-8,0));
        FinalFantasyIVState.Actor normal=actor(player.paletteBank,0,0,255,false,asymmetric,offset);
        FinalFantasyIVState.Actor mirrored=actor(player.paletteBank,0,1,255,false,asymmetric,offset);
        FinalFantasyIVAtlas.Frame left=atlas.actor(castle,normal),right=atlas.actor(castle,mirrored);require(left.x==-16&&right.x==8&&left!=right,"Global native flip must change geometry and cache identity");
        int[] leftPixels=pixels(left.image),rightPixels=pixels(right.image);
        for(int y=0;y<8;y++)for(int x=0;x<8;x++)require(leftPixels[y*8+x]==rightPixels[y*8+7-x],"Global native flip must toggle chunk pixel flip");
        require(!Arrays.equals(leftPixels,rightPixels),"Mirroring fixture must contain asymmetric pixels");
        FinalFantasyIVState.Actor packedHorizontal=actor(player.paletteBank,0x4000,0,255,false,asymmetric,offset);
        FinalFantasyIVState.Actor packedVertical=actor(player.paletteBank,0x8000,0,255,false,asymmetric,offset);
        FinalFantasyIVState.Actor doubleHorizontal=actor(player.paletteBank,0x4000,1,255,false,asymmetric,offset);
        FinalFantasyIVAtlas.Frame packedLeft=atlas.actor(castle,packedHorizontal),packedUp=atlas.actor(castle,packedVertical),cancelled=atlas.actor(castle,doubleHorizontal);
        require(packedLeft.x==-16&&Arrays.equals(pixels(packedLeft.image),rightPixels),"Packed native H flip must affect chunk pixels without mirroring geometry");
        int[] upPixels=pixels(packedUp.image);for(int y=0;y<8;y++)for(int x=0;x<8;x++)require(leftPixels[y*8+x]==upPixels[(7-y)*8+x],"Packed native V flip must affect chunk pixels");
        require(cancelled.x==8&&Arrays.equals(pixels(cancelled.image),leftPixels),"Global native H flip must XOR the packed chunk H flip");
        FinalFantasyIVState.Snapshot world=new FinalFantasyIVState.Snapshot(castle.gameAddress,6,6,0,0,1,0,0,0,0,0,castle.actors,castle.party,castle.partySlots,castle.eventFlags,castle.extendedEventFlags,castle.palette,castle.oam,castle.io,0);
        FinalFantasyIVAtlas.Frame worldFrame=atlas.actor(world,twoPriorities);require(worldFrame!=split&&worldFrame.parts.size()==2,"World priority must have a distinct cache entry");
        for(FinalFantasyIVAtlas.Part part:worldFrame.parts)require(part.priority==1||part.priority==2,"Native world priority is lowered by one");
        byte[] fourTiles=new byte[128];Arrays.fill(fourTiles,0,64,(byte)0x11);Arrays.fill(fourTiles,64,128,(byte)0x22);
        List<FinalFantasyIVState.Chunk> fourChunks=Arrays.asList(new FinalFantasyIVState.Chunk(-8,-8,0),new FinalFantasyIVState.Chunk(0,-8,1),new FinalFantasyIVState.Chunk(-8,0,2),new FinalFantasyIVState.Chunk(0,0,3));
        FinalFantasyIVState.Actor unlimited=actor(player.paletteBank,0,0,255,false,fourTiles,fourChunks),limited=actor(player.paletteBank,0,0x10,2,false,fourTiles,fourChunks);
        FinalFantasyIVAtlas.Frame full=atlas.actor(castle,unlimited),top=atlas.actor(castle,limited);
        require(full.image.getWidth()==16&&full.image.getHeight()==16&&top.image.getWidth()==16&&top.image.getHeight()==8&&top.x==-8&&top.y==-8,"Native chunk restriction must crop bounds to the first two chunks");
        require(full!=top&&atlas.actor(castle,limited)==top,"Native chunk limit must change cache identity and retain stable frames");
        int[] topPixels=pixels(top.image),fullPixels=pixels(full.image);require(Arrays.equals(topPixels,Arrays.copyOf(fullPixels,topPixels.length)),"Native chunk restriction must preserve the first two chunk pixels");
        List<FinalFantasyIVState.Chunk> invalidTail=Arrays.asList(fourChunks.get(0),fourChunks.get(1),new FinalFantasyIVState.Chunk(-8,0,999));
        require(atlas.actor(castle,actor(player.paletteBank,0,0x10,2,false,fourTiles,invalidTail))!=null,"Excluded chunks must not reject the native visible prefix");
        require(atlas.actor(castle,actor(player.paletteBank,0,0,255,false,fourTiles,invalidTail))==null,"Unrestricted invalid chunk geometry must remain excluded");
        return "38400 map pixels, 256 opened chest pixels, 8 actors, immutable chest updates, live palette cache, overlapping geometry, global mirroring, priority parts and two-chunk visibility passed";
    }
}
