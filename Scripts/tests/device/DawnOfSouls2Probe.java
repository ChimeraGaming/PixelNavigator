package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;
import org.json.JSONArray;

/** Captured native FF2 rendering and explicitly synthetic mirror/navigation checks. */
public final class DawnOfSouls2Probe {
    static final String BASE="games/"+DawnOfSoulsAtlas.GAME+"/";
    static void check(boolean value,String message){DawnOfSoulsProbe.check(value,message);}
    static byte[] file(String name)throws Exception{return Files.readAllBytes(Paths.get("/data/local/tmp/"+name));}
    static void save(Bitmap image,String name)throws Exception{
        try(FileOutputStream output=new FileOutputStream("/data/local/tmp/"+name)){image.compress(Bitmap.CompressFormat.PNG,100,output);}
    }
    static List<DawnOfSoulsState.Actor> actors(DawnOfSoulsState.Snapshot state){
        List<DawnOfSoulsState.Actor> values=new ArrayList<>(state.actors);if(state.player!=null)values.add(state.player);return values;
    }
    static DawnOfSoulsState.Actor actor(DawnOfSoulsState.Actor value,int flags,int x){
        return new DawnOfSoulsState.Actor(value.slot,value.spriteId,x,value.y,value.direction,flags,value.frameAddress,
                value.player,value.drawOffsetX,value.drawOffsetY,value.paletteBank,value.drawOrder);
    }
    static DawnOfSoulsState.Snapshot copy(DawnOfSoulsState.Snapshot state,byte[] palette,int playerX){
        DawnOfSoulsState.Actor player=state.player==null?null:actor(state.player,state.player.flags,playerX);
        return DawnOfSoulsState.Snapshot.forFinalFantasy2(state.mapId,state.width,state.height,state.tilesetId,
                playerX,state.playerY,state.playerDirection,state.rootAddress,state.layoutAddress,state.actors,player,
                state.chestFlags,palette,state.worldVariant,state.doorTiles,System.nanoTime());
    }
    static DawnOfSoulsTrackingView.Update update(DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state)throws Exception{
        List<DawnOfSoulsTrackingView.Drawing> drawings=new ArrayList<>();
        for(DawnOfSoulsState.Actor actor:actors(state)){
            DawnOfSoulsAtlas.Frame frame=atlas.actor(actor,state);check(frame!=null,"Missing native actor frame for part"+state.gamePart+" sprite"+actor.spriteId);
            drawings.add(DawnOfSoulsTrackingView.drawing(state,actor,frame));
        }
        drawings.sort((first,second)->{int order=Integer.compare(first.layer,second.layer);return order!=0?order:Integer.compare(first.depth,second.depth);});
        return new DawnOfSoulsTrackingView.Update(state,atlas.map(state),Collections.unmodifiableList(drawings));
    }
    static int rgb555(int argb,boolean nativeGreen565){
        int red=(((argb>>>16)&255)*31+127)/255,green=(((argb>>>8)&255)*(nativeGreen565?63:31)+127)/255;
        if(nativeGreen565)green>>=1;int blue=((argb&255)*31+127)/255;return red|(green<<5)|(blue<<10);
    }
    static void nativeCrop(DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state)throws Exception{
        DawnOfSoulsTrackingView.Update update=update(atlas,state);Bitmap composite=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
        Canvas canvas=new Canvas(composite);Paint paint=new Paint();paint.setFilterBitmap(false);canvas.drawBitmap(update.map.image,0,-40,paint);
        for(DawnOfSoulsTrackingView.Drawing drawing:update.actors)if(drawing.behindForeground)canvas.drawBitmap(drawing.image,drawing.x,drawing.y-40,paint);
        if(update.map.foreground!=null)canvas.drawBitmap(update.map.foreground,0,-40,paint);
        for(DawnOfSoulsTrackingView.Drawing drawing:update.actors)if(!drawing.behindForeground)canvas.drawBitmap(drawing.image,drawing.x,drawing.y-40,paint);
        Bitmap expected=BitmapFactory.decodeFile("/data/local/tmp/dawn-ff2-native.png");check(expected!=null&&expected.getWidth()==240&&expected.getHeight()==160,"Native hospital video fixture missing");
        int mismatches=0;
        for(int y=0;y<160;y++)for(int x=0;x<240;x++)if(rgb555(composite.getPixel(x,y),false)!=rgb555(expected.getPixel(x,y),true))mismatches++;
        save(composite,"dawn-ff2-native-composite.png");check(mismatches==0,"Captured native hospital crop differs at "+mismatches+" of 38400 source-color pixels");
        composite.recycle();expected.recycle();
        System.out.println("PASS: actual FF2 hospital terrain and all 3 actors match all 38400 native video pixels at RGB555, camera(0,40), without tracker pulses");
    }
    static Bitmap indexed(Context context,JSONObject frame)throws Exception{
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+"sprites/ff2/"+frame.getString("file"))){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;Bitmap image=BitmapFactory.decodeStream(stream,null,options);
            check(image!=null,"Original indexed actor asset missing");return image;
        }
    }
    static int color(byte[] palette,int bank,int index){
        int offset=bank*32+index*2,value=(palette[offset]&255)|((palette[offset+1]&255)<<8),red=value&31,green=(value>>>5)&31,blue=(value>>>10)&31;
        return 0xff000000|(((red<<3)|(red>>>2))<<16)|(((green<<3)|(green>>>2))<<8)|((blue<<3)|(blue>>>2));
    }
    static DawnOfSoulsState.Snapshot mirrored(byte[] rom,byte[] ram,DawnOfSoulsState.Snapshot state,int slot,int mirror,int fieldMode){
        byte[] changed=ram.clone();int game=(int)(DawnOfSoulsState.word(changed,0x1f1c)-0x02000000L)+16;
        int field=(int)(DawnOfSoulsState.word(changed,game)-0x02000000L);
        int position=(int)(DawnOfSoulsState.word(changed,field+0x1562c)-0x02000000L),at=position+0x44+slot*0x34+0x32;
        changed[at]=(byte)((changed[at]&~3)|mirror);changed[field+0x14d88+0x2c]=(byte)fieldMode;
        DawnOfSoulsState.Snapshot result=DawnOfSouls2State.decodeCaptured(rom,changed,state.objectPalette);
        if(fieldMode==0)check(result!=null,"Synthetic parent mirror fixture rejected");return result;
    }
    static DawnOfSoulsState.Actor slot(DawnOfSoulsState.Snapshot state,int slot){
        for(DawnOfSoulsState.Actor actor:actors(state))if(actor.slot==slot)return actor;
        throw new AssertionError("Missing native actor slot"+slot);
    }
    static void palettesAndMirrors(Context context,DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state,byte[] rom,byte[] ram)throws Exception{
        JSONObject sprites=atlas.json("sprites/ff2/catalog.json").getJSONObject("sprites");int nativePixels=0;
        for(DawnOfSoulsState.Actor value:actors(state)){
            check(((value.flags>>>16)&3)==0,"Hospital mirror baseline changed");
            JSONObject description=sprites.getJSONObject(Integer.toString(value.spriteId)).getJSONObject("frames")
                    .getJSONObject(String.format(java.util.Locale.ROOT,"%08x",value.frameAddress));
            check(description.getBoolean("indexed"),"FF2 actor lost indexed original art");Bitmap indices=indexed(context,description);
            DawnOfSoulsAtlas.Frame original=atlas.actor(value,state);
            for(int y=0;y<indices.getHeight();y++)for(int x=0;x<indices.getWidth();x++){
                int source=indices.getPixel(x,y),index=(source>>>16)&255;
                int expected=(source>>>24)==0||index==0?0:color(state.objectPalette,value.paletteBank,index);
                check(original.image.getPixel(x,y)==expected,"Native live-palette actor pixel differs");if(expected!=0)nativePixels++;
            }
            for(int mirror=1;mirror<4;mirror++){
                DawnOfSoulsState.Snapshot parent=mirrored(rom,ram,state,value.slot,mirror,0);DawnOfSoulsState.Actor flipped=slot(parent,value.slot);
                check(((flipped.flags>>>16)&3)==mirror,"Captured parent mirror flags were not decoded");
                DawnOfSoulsAtlas.Frame actual=atlas.actor(flipped,parent);int width=original.image.getWidth(),height=original.image.getHeight();
                check(actual.x==((mirror&1)!=0?-original.x-width:original.x)&&actual.y==((mirror&2)!=0?-original.y-height:original.y),"Whole-actor mirror anchor differs");
                for(int y=0;y<height;y++)for(int x=0;x<width;x++)
                    check(actual.image.getPixel(x,y)==original.image.getPixel((mirror&1)!=0?width-1-x:x,(mirror&2)!=0?height-1-y:y),"Whole-actor mirror bitmap differs");
            }
            DawnOfSoulsState.Snapshot gated=mirrored(rom,ram,state,value.slot,3,1);
            check(gated==null,"Normal-map fixture accepted incompatible native world mode");
            indices.recycle();
        }
        // Original large/asymmetric resources test anchors that centered hospital frames cannot expose.
        int[] extraSprites={20,34};String[] extraAddresses={"0867fd7c","086810c0"};
        for(int i=0;i<extraSprites.length;i++){
            DawnOfSoulsState.Actor value=new DawnOfSoulsState.Actor(0,extraSprites[i],120,120,0,1,
                    Long.parseLong(extraAddresses[i],16),true,0,-3,8);
            DawnOfSoulsAtlas.Frame original=atlas.actor(value,state);check(original!=null,"Original large mirror resource missing");
            check(original.image.getWidth()>=32&&original.image.getHeight()>=32,"Large mirror fixture lost original composition");
            check(original.x*2!=-original.image.getWidth()||original.y*2!=-original.image.getHeight(),"Mirror anchor fixture became symmetric");
            for(int mirror=1;mirror<4;mirror++){
                DawnOfSoulsAtlas.Frame actual=atlas.actor(actor(value,value.flags|(mirror<<16),value.x),state);
                int width=original.image.getWidth(),height=original.image.getHeight();
                check(actual.x==((mirror&1)!=0?-original.x-width:original.x)&&actual.y==((mirror&2)!=0?-original.y-height:original.y),"Large/asymmetric whole-actor anchor differs");
                for(int y=0;y<height;y++)for(int x=0;x<width;x++)
                    check(actual.image.getPixel(x,y)==original.image.getPixel((mirror&1)!=0?width-1-x:x,(mirror&2)!=0?height-1-y:y),"Large composed actor was mirrored by pieces instead of its complete frame");
            }
        }
        DawnOfSoulsState.Actor target=null;for(DawnOfSoulsState.Actor value:state.actors)if(value.paletteBank==13)target=value;
        check(target!=null,"Captured separate NPC palette bank missing");byte[] changed=state.objectPalette.clone();
        for(int index=1;index<16;index++){int at=target.paletteBank*32+index*2;changed[at]^=(byte)255;changed[at+1]^=127;}
        DawnOfSoulsAtlas.Frame before=atlas.actor(target,state);DawnOfSoulsState.Snapshot recolored=copy(state,changed,state.playerX);
        check(!before.image.sameAs(atlas.actor(target,recolored).image),"Live palette update reused stale colored actor cache");
        check(before.image.sameAs(atlas.actor(target,state).image),"New palette changed the preserved original actor cache");
        check(atlas.actor(target,copy(state,new byte[0],state.playerX))==null,"Missing live palette drew an unverified fallback actor");
        for(DawnOfSoulsState.Actor value:actors(state))if(value.paletteBank!=target.paletteBank)
            check(atlas.actor(value,state).image.sameAs(atlas.actor(value,recolored).image),"Changing one palette bank changed an unrelated actor");
        System.out.println("PASS: "+nativePixels+" original opaque actor pixels use captured live palettes; all 3 whole-actor mirror modes preserve captured and large/asymmetric original pixels/anchors; palette refresh and cache isolation hold");
    }
    static void size(DawnOfSoulsTrackingView view,int width){
        view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));view.layout(0,0,width,1080);
    }
    static void drag(DawnOfSoulsTrackingView view){
        long time=SystemClock.uptimeMillis();float x=view.getWidth()/2f,y=540;
        int[] actions={MotionEvent.ACTION_DOWN,MotionEvent.ACTION_MOVE,MotionEvent.ACTION_MOVE,MotionEvent.ACTION_UP};
        float[] offsets={0,64,112,112};
        for(int i=0;i<actions.length;i++){MotionEvent event=MotionEvent.obtain(time,time+i*16,actions[i],x+offsets[i],y+offsets[i]/2,0);view.onTouchEvent(event);event.recycle();}
    }
    static void near(float actual,float expected,String message){check(Math.abs(actual-expected)<.01f,message+" actual="+actual+" expected="+expected);}
    static DawnOfSoulsState.Snapshot animated(DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state)throws Exception{
        JSONObject frames=atlas.json("sprites/ff2/catalog.json").getJSONObject("sprites")
                .getJSONObject(Integer.toString(state.player.spriteId)).getJSONObject("frames");
        java.util.Iterator<String> keys=frames.keys();long address=state.player.frameAddress;
        while(keys.hasNext()){long next=Long.parseLong(keys.next(),16);if(next!=address){address=next;break;}}
        check(address!=state.player.frameAddress,"No original stationary animation frame available");DawnOfSoulsState.Actor value=state.player;
        DawnOfSoulsState.Actor player=new DawnOfSoulsState.Actor(value.slot,value.spriteId,value.x,value.y,value.direction,value.flags,
                address,true,value.drawOffsetX,value.drawOffsetY,value.paletteBank);
        return DawnOfSoulsState.Snapshot.forFinalFantasy2(state.mapId,state.width,state.height,state.tilesetId,state.playerX,state.playerY,
                state.playerDirection,state.rootAddress,state.layoutAddress,state.actors,player,state.chestFlags,state.objectPalette,
                state.worldVariant,state.doorTiles,System.nanoTime());
    }
    static void framing(Context context,DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot state,int width)throws Exception{
        DawnOfSoulsTrackingView.Update update=update(atlas,state);DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update);size(view,width);view.fit();
        DawnOfSoulsAtlas.MapImage map=update.map;check(map.viewWidth<state.width&&map.viewHeight<state.height,"Hospital framing includes the unused 768-pixel field canvas");
        check(map.viewLeft<=0&&map.viewTop<=0&&map.viewLeft+map.viewWidth>=240&&map.viewTop+map.viewHeight>=272,"Hospital framing clips original authored room bounds");
        float scale=view.scale();check(view.panX>=-.01f&&view.panY>=-.01f&&view.panX+240*scale<=width+.01f&&view.panY+272*scale<=1080.01f,"Complete authored hospital room is offscreen");
        for(DawnOfSoulsTrackingView.Drawing drawing:update.actors)
            check(view.panX+drawing.x*scale>=0&&view.panY+drawing.y*scale>=0&&view.panX+(drawing.x+drawing.image.getWidth())*scale<=width&&view.panY+(drawing.y+drawing.image.getHeight())*scale<=1080,"Native actor clipped from authored-room view");
        Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(rendered));save(rendered,"dawn-ff2-hospital-"+width+".png");rendered.recycle();
        view.zoom=1.5f;drag(view);check(!view.following&&!view.overview,"Manual drag did not leave fitted-follow mode");float panX=view.panX,panY=view.panY,zoom=view.zoom;
        view.apply(update);near(view.panX,panX,"Same-map update lost manual X pan");near(view.panY,panY,"Same-map update lost manual Y pan");near(view.zoom,zoom,"Same-map update lost manual zoom");
        view.apply(update(atlas,animated(atlas,state)));near(view.panX,panX,"Stationary animation lost manual X pan");
        near(view.panY,panY,"Stationary animation lost manual Y pan");near(view.zoom,zoom,"Stationary animation lost manual zoom");check(!view.following,"Stationary animation restarted following");
        DawnOfSoulsState.Snapshot moved=copy(state,state.objectPalette,state.playerX+16);view.apply(update(atlas,moved));
        check(view.following&&!view.overview,"Genuine player movement failed to resume following");
        near(view.zoom,zoom,"Player movement lost manual zoom");
        near(view.panX,width/2f-moved.playerX*view.scale(),"Resumed follow did not center moved player X");
        near(view.panY,540-moved.playerY*view.scale(),"Resumed follow did not center moved player Y");
        System.out.println("PASS: FF2 "+width+"x1080 keeps the complete original hospital room/actors visible and preserves manual pan/zoom while stationary, then resumes following on genuine player movement");
    }
    static void isolation(Context context,DawnOfSoulsAtlas atlas,DawnOfSoulsState.Snapshot hospital,byte[] rom)throws Exception{
        DawnOfSoulsState.Snapshot first=DawnOfSoulsState.decodeCaptured(rom,file("dawn-cornelia-ewram.bin"));check(first!=null&&first.gamePart==1,"Actual FF1 isolation fixture missing");
        DawnOfSoulsState.Snapshot second=DawnOfSoulsState.Snapshot.forFinalFantasy2(first.mapId,768,768,0,32,32,0,0,0,
                Collections.emptyList(),null,hospital.chestFlags,hospital.objectPalette,System.nanoTime());
        DawnOfSoulsAtlas.MapImage map1=atlas.map(first),map2=atlas.map(second);
        check(map1.image!=map2.image,"Equal numeric map IDs reused terrain from the other game part");
        DawnOfSoulsState.Actor nativeSecond=hospital.player;check(atlas.actor(nativeSecond,first)==null,"FF2 frame address resolved through FF1 sprite cache");
        JSONObject nativeFirstFrames=atlas.sprites.getJSONObject("0").getJSONObject("frames");String address=null;java.util.Iterator<String> addresses=nativeFirstFrames.keys();
        while(addresses.hasNext()){String next=addresses.next();if(nativeFirstFrames.getJSONObject(next).has("file")){address=next;break;}}
        check(address!=null,"Original FF1 sprite0 isolation fixture missing");
        DawnOfSoulsState.Actor nativeFirst=new DawnOfSoulsState.Actor(0,0,32,32,0,3,Long.parseLong(address,16),true,0,0);
        check(atlas.actor(nativeFirst,first)!=null&&atlas.actor(nativeFirst,hospital)==null,"Same sprite number leaked frame resources between game parts");
        for(int width:new int[]{1240,1920}){
            DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update(atlas,first));size(view,width);view.fit();view.zoom=2;view.panX=-123;view.panY=-456;view.overview=false;view.following=false;
            view.apply(update(atlas,second));check(view.current.state.gamePart==2&&view.current.actors.isEmpty(),"Part switch retained FF1 actors");
            near(view.zoom,1,"Equal map ID across parts failed to reset zoom");near(view.referenceWidth,map2.viewWidth,"Part switch retained FF1 framing width");near(view.referenceHeight,map2.viewHeight,"Part switch retained FF1 framing height");check(view.overview&&view.following,"Part switch failed to refit");
            near(view.panX,(width-map2.viewWidth*view.scale())/2-map2.viewLeft*view.scale(),"Part switch did not center new authored bounds");
            view.apply(update(atlas,hospital));check(view.current.actors.size()==3,"Hospital switch retained actors from prior part");
        }
        System.out.println("PASS: FF1/FF2 equal numeric map IDs refit independently at 1240/1920; terrain, sprite-frame caches and actor drawings remain isolated");
    }
    static void foreground(Context context,DawnOfSoulsAtlas atlas,byte[] rom)throws Exception{
        byte[] palette=file("dawn-ff2-foreground-palette.bin");check(palette.length==1024,"Altair full palette fixture missing");
        DawnOfSoulsState.Snapshot state=DawnOfSouls2State.decodeCaptured(rom,file("dawn-ff2-foreground-ewram.bin"),Arrays.copyOfRange(palette,512,1024));
        JSONObject mask=new JSONObject(new String(file("dawn-ff2-foreground-mask.json"),java.nio.charset.StandardCharsets.UTF_8));
        check(state!=null&&state.mapId==1&&state.player!=null,"Actual native Altair foreground fixture rejected");
        check(mask.getInt("mapId")==1&&mask.getJSONArray("camera").getInt(0)==224&&mask.getJSONArray("camera").getInt(1)==488,"Altair native occlusion camera differs");
        JSONArray pixels=mask.getJSONArray("pixels");check(pixels.length()==64,"Native foreground mask lost the64 verified covered OBJ pixels");
        DawnOfSoulsAtlas.Frame frame=atlas.actor(state.player,state);DawnOfSoulsTrackingView.Drawing behind=DawnOfSoulsTrackingView.drawing(state,state.player,frame);
        check(behind.behindForeground,"Native OBJpriority3 player was not assigned behind BG2");
        DawnOfSoulsState.Actor value=state.player;
        DawnOfSoulsState.Actor frontPlayer=new DawnOfSoulsState.Actor(value.slot,value.spriteId,value.x,value.y,value.direction,
                (value.flags&~0x3000000)|0x2000000,value.frameAddress,true,value.drawOffsetX,value.drawOffsetY,value.paletteBank,value.drawOrder);
        DawnOfSoulsState.Snapshot front=DawnOfSoulsState.Snapshot.forFinalFantasy2(state.mapId,state.width,state.height,state.tilesetId,
                state.playerX,state.playerY,state.playerDirection,state.rootAddress,state.layoutAddress,state.actors,frontPlayer,
                state.chestFlags,state.objectPalette,state.worldVariant,state.doorTiles,System.nanoTime());
        Bitmap nativeImage=BitmapFactory.decodeFile("/data/local/tmp/dawn-ff2-foreground-native.png");check(nativeImage!=null,"Altair original video fixture missing");
        for(int width:new int[]{1240,1920}){
            DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update(atlas,state));size(view,width);
            check(view.current.map.foreground!=null,"Original BG2 foreground asset missing");view.zoom=2;view.overview=false;view.center();
            Bitmap covered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(covered));view.apply(update(atlas,front));
            Bitmap exposed=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(exposed));int interior=0,differences=0;
            for(int i=0;i<pixels.length();i++){
                JSONObject pixel=pixels.getJSONObject(i);JSONArray world=pixel.getJSONArray("world"),screen=pixel.getJSONArray("screen"),rgb=pixel.getJSONArray("rgb555");
                int x=world.getInt(0),y=world.getInt(1),expected=rgb.getInt(0)|(rgb.getInt(1)<<5)|(rgb.getInt(2)<<10);
                check(rgb555(nativeImage.getPixel(screen.getInt(0),screen.getInt(1)),true)==expected,"Native video differs from preserved occlusion mask");
                check(rgb555(view.current.map.foreground.getPixel(x,y),false)==expected,"Original foreground asset differs from native covered pixel");
                int source=frame.image.getPixel(x-behind.x,y-behind.y);check((source>>>24)==255,"Queued native actor does not occupy verified covered pixel");
                float dx=x+.5f-state.playerX,dy=y+.5f-state.playerY;
                if(dx*dx+dy*dy>16)continue; // Interior pixels avoid the tracker's separate player ring.
                int px=(int)Math.floor(view.panX+(x+.5f)*view.scale()),py=(int)Math.floor(view.panY+(y+.5f)*view.scale());
                check(rgb555(covered.getPixel(px,py),false)==expected,"Native priority3 actor painted over the foreground");
                check(rgb555(exposed.getPixel(px,py),false)==rgb555(source,false),"Synthetic priority2 actor failed to paint over the foreground");
                if(rgb555(source,false)!=expected)differences++;interior++;
            }
            check(interior>=20&&differences>=10,"Foreground view audit did not exercise enough visible covered actor pixels");
            save(covered,"dawn-ff2-foreground-behind-"+width+".png");save(exposed,"dawn-ff2-foreground-front-"+width+".png");covered.recycle();exposed.recycle();
            System.out.println("PASS: FF2 "+width+"x1080 native Altair BG2 covers "+interior+" interior OBJpriority3 pixels; synthetic OBJpriority2 exposes original actor colors");
        }
        nativeImage.recycle();
    }
    public static void main(String[] args)throws Exception{
        Context context=DawnOfSoulsProbe.context();byte[] rom=Files.readAllBytes(Paths.get("/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] palette=file("dawn-ff2-palette.bin");check(palette.length==1024,"Expected the full captured GBA palette fixture");
        byte[] ram=file("dawn-ff2-ewram.bin");DawnOfSoulsState.Snapshot state=DawnOfSouls2State.decodeCaptured(rom,ram,Arrays.copyOfRange(palette,512,1024));
        check(state!=null&&state.gamePart==2&&state.mapId==12&&state.player!=null&&state.actors.size()==2,"Actual native FF2 hospital state was rejected or actors were lost");
        DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);nativeCrop(atlas,state);palettesAndMirrors(context,atlas,state,rom,ram);
        for(int width:new int[]{1240,1920})framing(context,atlas,state,width);isolation(context,atlas,state,rom);foreground(context,atlas,rom);
        System.out.println("Scope: actual read-only hospital capture and original assets; mirror/palette/navigation mutations are synthetic snapshots, with no live emulator or save writes");
    }
}
