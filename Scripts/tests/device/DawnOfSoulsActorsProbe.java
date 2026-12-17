package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Paint;
import android.graphics.Canvas;
import android.view.View;
import java.io.FileOutputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import org.json.JSONArray;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Read-only current-shop capture audit for the FF1 lead actor's native draw anchor. */
public final class DawnOfSoulsActorsProbe {
    static void check(boolean value,String message){DawnOfSoulsProbe.check(value,message);}
    static final class NativeCanvas extends Canvas{
        int circleDraws;
        NativeCanvas(Bitmap image){super(image);}
        @Override public void drawCircle(float x,float y,float radius,Paint paint){circleDraws++;super.drawCircle(x,y,radius,paint);}
    }
    static void nativePixels(Context context,DawnOfSoulsTrackingView.Update update)throws Exception{
        DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update);
        view.measure(View.MeasureSpec.makeMeasureSpec(240,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(160,View.MeasureSpec.EXACTLY));view.layout(0,0,240,160);
        view.referenceWidth=240;view.referenceHeight=160;view.zoom=1;view.panX=-80;view.panY=-56;view.following=false;view.overview=false;
        check(view.scale()==1,"Native actual-view audit changed source pixel scale");
        Bitmap actual=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);NativeCanvas canvas=new NativeCanvas(actual);view.draw(canvas);
        check(canvas.circleDraws==0,"Item-free native shop view drew an unexpected player pulse");
        Bitmap expected=BitmapFactory.decodeFile("/data/local/tmp/dawn-shop-native.png");check(expected!=null&&expected.getWidth()==240&&expected.getHeight()==160,"Native idle shop video fixture missing");
        int differences=0;
        for(int y=0;y<160;y++)for(int x=0;x<240;x++)
            if(DawnOfSouls2Probe.rgb555(actual.getPixel(x,y),false)!=DawnOfSouls2Probe.rgb555(expected.getPixel(x,y),true))differences++;
        try(FileOutputStream output=new FileOutputStream("/data/local/tmp/dawn-shop-native-view.png")){actual.compress(Bitmap.CompressFormat.PNG,100,output);}
        actual.recycle();expected.recycle();check(differences==0,"Actual shop view differs from native idle frame at "+differences+" of38400 pixels");
        System.out.println("PASS: actual Dawn view.draw matches all38400 native shop pixels, including counter occlusion; zero circle draws and no drawing suppression");
    }
    public static void main(String[] args)throws Exception{
        Context context=DawnOfSoulsProbe.context();
        byte[] rom=Files.readAllBytes(Paths.get("/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] ram=Files.readAllBytes(Paths.get(args.length==0?"/data/local/tmp/dawn-shop-ewram.bin":args[0]));
        DawnOfSoulsState.Snapshot state=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(state!=null&&state.gamePart==1&&state.mapId==60,"Current FF1 shop capture was rejected");
        check(state.width==416&&state.height==256&&state.playerX==200&&state.playerY==136,"Current native shop/player identity differs");
        check(state.player!=null&&state.player.spriteId==149&&state.player.frameAddress==0x084a8710L,"Current native player shape/frame missing");
        check(state.player.drawOffsetX==0&&state.player.drawOffsetY==-3,"Lead actor used uninitialized NPC-only draw-offset fields");
        check(state.actors.size()==1&&state.actors.get(0).spriteId==64&&state.actors.get(0).frameAddress==0x0849a144L,
                "Current shop must contain one native NPC plus the player, matching its captured allocation flags");
        DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);DawnOfSoulsItems items=new DawnOfSoulsItems(context);DawnOfSoulsDoors doors=new DawnOfSoulsDoors(context);
        DawnOfSoulsTrackingView.Update base=DawnOfSoulsProbe.update(atlas,items,doors,state);
        List<DawnOfSoulsTrackingView.Drawing> images=new ArrayList<>(base.actors);List<DawnOfSoulsState.Actor> nativeActors=new ArrayList<>(state.actors);nativeActors.add(state.player);
        int nativeDrawings=0;boolean[] actorImages=new boolean[images.size()];
        for(DawnOfSoulsState.Actor actor:nativeActors){
            DawnOfSoulsAtlas.Frame frame=atlas.actor(actor,state);check(frame!=null,"Native actor frame omitted");boolean found=false;
            for(int i=0;i<images.size();i++){
                DawnOfSoulsTrackingView.Drawing image=images.get(i);
                if(image.image==frame.image&&image.x==actor.x+actor.drawOffsetX+frame.x&&image.y==actor.y+actor.drawOffsetY+frame.y){
                    check(!found,"Native actor drawn twice");images.set(i,DawnOfSoulsTrackingView.drawing(state,actor,frame));actorImages[i]=true;found=true;
                }
            }
            check(found,"Native actor missing from shared probe actor/item/door context");nativeDrawings++;
        }
        check(nativeDrawings==2,"Shop must draw exactly two native actors including the player");
        for(int i=0;i<images.size();i++)if(!actorImages[i]){
            DawnOfSoulsTrackingView.Drawing image=images.get(i);
            images.set(i,DawnOfSoulsTrackingView.objectDrawing(state,image.x,image.y,new DawnOfSoulsAtlas.Frame(image.image,0,0)));
        }
        check(base.map.foreground!=null,"Native shop foreground plane missing");
        for(int i=0;i<100;i++)check(atlas.map(state)==base.map,"Stationary map calls allocated a different MapImage or lost foreground");
        System.out.println("PASS: native foreground present and the exact same MapImage retained across100 repeated shop reads");
        images.sort((first,second)->{int order=Integer.compare(first.layer,second.layer);return order!=0?order:Integer.compare(first.depth,second.depth);});
        DawnOfSoulsTrackingView.Update update=new DawnOfSoulsTrackingView.Update(state,base.map,Collections.unmodifiableList(images),base.items,base.terrainOverlays,base.foregroundOverlays);
        DawnOfSoulsAtlas.Frame player=atlas.actor(state.player,state);
        check(player!=null,"Original lead actor image missing");int left=state.playerX+player.x,top=state.playerY-3+player.y;
        DawnOfSoulsTrackingView.Drawing drawing=null;
        for(DawnOfSoulsTrackingView.Drawing value:update.actors)if(value.image==player.image&&value.x==left&&value.y==top){check(drawing==null,"Native lead actor was drawn more than once");drawing=value;}
        check(drawing!=null,"Correctly anchored native lead actor was omitted from actual view drawings");
        check(update.items.size()==items.items(state).size(),"Native shop item context was dropped or invented");
        check(update.items.isEmpty(),"Player-pulse absence fixture unexpectedly contains chest markers");
        JSONArray bounds=atlas.maps.getJSONObject("60").optJSONArray("contentBounds");
        int roomLeft=bounds==null?0:bounds.getInt(0),roomTop=bounds==null?0:bounds.getInt(1);
        int roomRight=bounds==null?state.width:bounds.getInt(2),roomBottom=bounds==null?state.height:bounds.getInt(3);
        for(int width:new int[]{1240,1920}){
            DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update);
            view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));view.layout(0,0,width,1080);view.fit();
            float scale=view.scale();
            check(view.panX+roomLeft*scale>=-.1f&&view.panY+roomTop*scale>=-.1f&&view.panX+roomRight*scale<=width+.1f&&view.panY+roomBottom*scale<=1080.1f,"Full authored shop room was clipped");
            check(view.panX+left*scale>=0&&view.panY+top*scale>=0&&view.panX+(left+player.image.getWidth())*scale<=width&&view.panY+(top+player.image.getHeight())*scale<=1080,"Native lead actor lies offscreen");
            Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);NativeCanvas canvas=new NativeCanvas(image);view.draw(canvas);
            check(canvas.circleDraws==0,"Item-free shop drew an unexpected player pulse at "+width);int opaque=0;
            for(int y=0;y<player.image.getHeight();y++)for(int x=0;x<player.image.getWidth();x++){
                int color=player.image.getPixel(x,y);if((color>>>24)!=255)continue;
                int px=(int)Math.floor(view.panX+(left+x+.5f)*scale),py=(int)Math.floor(view.panY+(top+y+.5f)*scale);
                check(image.getPixel(px,py)==color,"Original lead actor pixel was blank, misplaced or painted over");opaque++;
            }
            check(opaque>=32,"Original lead actor frame is blank");
            try(FileOutputStream output=new FileOutputStream("/data/local/tmp/dawn-shop-fixed-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,output);}image.recycle();
            System.out.println("PASS: actual FF1 shop "+width+"x1080 full room, sprite149/frame084a8710 offset(0,-3), "+opaque+" original player pixels, one native NPC, retained item/door context and zero circle draws");
        }
        nativePixels(context,update);
        System.out.println("Scope: current user's preserved shop EWRAM and original assets only; no game input, live memory writes, state loading or save changes");
    }
}
