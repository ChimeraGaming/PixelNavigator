package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import android.view.MotionEvent;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.view.ViewConfiguration;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Original-asset rendering audit with explicitly synthetic FF2 collection snapshots. */
public final class DawnOfSouls2ItemsProbe {
    static void check(boolean value,String message){DawnOfSoulsProbe.check(value,message);}
    static DawnOfSoulsState.Snapshot state(int mapId,byte[] flags){
        return DawnOfSoulsState.Snapshot.forFinalFantasy2(mapId,mapId==0?4096:768,mapId==0?4096:768,
                0,32,32,0,0,0,Collections.emptyList(),null,flags.clone(),System.nanoTime());
    }
    static DawnOfSoulsTrackingView.Update update(DawnOfSoulsAtlas atlas,DawnOfSouls2Items items,DawnOfSoulsState.Snapshot state,int id,boolean markers)throws Exception{
        List<DawnOfSoulsTrackingView.Drawing> drawings=new ArrayList<>(),actors=new ArrayList<>();List<DawnOfSoulsTrackingView.MarkedItem> marked=new ArrayList<>();
        for(DawnOfSoulsState.Actor actor:DawnOfSouls2Probe.actors(state)){DawnOfSoulsAtlas.Frame frame=atlas.actor(actor,state);check(frame!=null,"Synthetic overlapping actor frame missing");actors.add(DawnOfSoulsTrackingView.drawing(state,actor,frame));}
        for(DawnOfSoulsItems.Item item:items.items(state)){
            if(item.id!=id)continue;DawnOfSoulsAtlas.Frame frame=items.chest(item,state);
            check(frame!=null,"Missing native FF2 chest patch");
            drawings.add(new DawnOfSoulsTrackingView.Drawing(item.x+frame.x,item.y+frame.y,frame.image));
            if(markers)marked.add(new DawnOfSoulsTrackingView.MarkedItem(item,items.collected(item,state)));
        }
        return new DawnOfSoulsTrackingView.Update(state,atlas.map(state),actors,marked,drawings);
    }
    static void render(Context context,DawnOfSoulsAtlas atlas,DawnOfSouls2Items items,int mapId,int id,String label,int width)throws Exception{
        byte[] flags=new byte[36];Arrays.fill(flags,(byte)255);DawnOfSoulsState.Snapshot closed=state(mapId,flags);
        DawnOfSoulsItems.Item target=DawnOfSoulsItemsProbe.item(items.items(closed),id);
        check(label.equals(target.label),"Original FF2 chest label differs");flags[id>>>3]&=~(1<<(id&7));
        DawnOfSoulsState.Snapshot opened=state(mapId,flags);
        DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update(atlas,items,closed,id,true));
        view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));
        view.layout(0,0,width,1080);view.fit();Bitmap closedImage=DawnOfSoulsItemsProbe.render(view);
        view.apply(update(atlas,items,closed,id,false));Bitmap closedPlain=DawnOfSoulsItemsProbe.render(view);
        check(DawnOfSoulsItemsProbe.changedOutsideChest(closedImage,closedPlain,view,target)>0,"FF2 available-chest pulse missing");
        view.apply(update(atlas,items,closed,id,true));DawnOfSoulsItemsProbe.tap(view,target);
        check(label.equals(view.selectedItem),"FF2 tap did not show original label");view.apply(update(atlas,items,opened,id,true));
        check((label+" (collected)").equals(view.selectedItem),"FF2 selected label did not update after native bit cleared");
        Bitmap openedImage=DawnOfSoulsItemsProbe.render(view);view.apply(update(atlas,items,opened,id,false));
        Bitmap openedPlain=DawnOfSoulsItemsProbe.render(view);
        check(DawnOfSoulsItemsProbe.changedOutsideChest(openedImage,openedPlain,view,target)==0,"FF2 collected chest retained pulse");
        check(!items.chest(target,closed).image.sameAs(items.chest(target,opened).image),"FF2 collected chest retained closed terrain patch");
        DawnOfSoulsItemsProbe.save(closedImage,"dawn-ff2-items-"+id+"-closed-"+width+".png");
        DawnOfSoulsItemsProbe.save(openedImage,"dawn-ff2-items-"+id+"-opened-"+width+".png");
        closedImage.recycle();closedPlain.recycle();openedImage.recycle();openedPlain.recycle();
        System.out.println("PASS: synthetic FF2 map"+mapId+" chest"+id+" "+width+"x1080 original closed/open patch, label refresh and pulse removal");
    }
    static void layering(Context context,DawnOfSoulsAtlas atlas,DawnOfSouls2Items items,int width)throws Exception{
        byte[] rom=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] palette=DawnOfSouls2Probe.file("dawn-ff2-palette.bin");DawnOfSoulsState.Snapshot hospital=DawnOfSouls2State.decodeCaptured(rom,
                DawnOfSouls2Probe.file("dawn-ff2-ewram.bin"),Arrays.copyOfRange(palette,512,1024));check(hospital!=null,"Hospital actor layering fixture rejected");
        byte[] flags=new byte[36];Arrays.fill(flags,(byte)255);DawnOfSoulsItems.Item target=DawnOfSoulsItemsProbe.item(items.items(state(13,flags)),16);
        DawnOfSoulsState.Actor value=hospital.actors.get(0);DawnOfSoulsState.Actor actor=new DawnOfSoulsState.Actor(value.slot,value.spriteId,
                target.x,target.y+3,value.direction,(value.flags&~0x3000000)|0x2000000,value.frameAddress,false,0,-3,value.paletteBank,value.drawOrder);
        for(int pose=0;pose<2;pose++){
            if(pose==1)flags[16>>>3]&=~(1<<(16&7));
            DawnOfSoulsState.Snapshot state=DawnOfSoulsState.Snapshot.forFinalFantasy2(13,768,768,0,32,32,0,0,0,
                    Collections.singletonList(actor),null,flags.clone(),hospital.objectPalette,System.nanoTime());
            DawnOfSoulsTrackingView.Update update=update(atlas,items,state,16,false);
            check(update.terrainOverlays.size()==1&&update.actors.size()==1,"FF2 chest was not separated from actor drawings");
            DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update);DawnOfSouls2Probe.size(view,width);view.fit();
            Bitmap image=DawnOfSoulsItemsProbe.render(view);DawnOfSoulsTrackingView.Drawing drawing=update.actors.get(0),chest=update.terrainOverlays.get(0);
            int compared=0,differentFromChest=0;
            for(int y=0;y<drawing.image.getHeight();y++)for(int x=0;x<drawing.image.getWidth();x++){
                int expected=drawing.image.getPixel(x,y);if((expected>>>24)!=255)continue;
                float worldX=drawing.x+x+.5f,worldY=drawing.y+y+.5f;
                int px=(int)Math.floor(view.panX+worldX*view.scale()),py=(int)Math.floor(view.panY+worldY*view.scale());
                check(image.getPixel(px,py)==expected,"Opaque chest terrain patch painted over original actor pixel");compared++;
                int cx=drawing.x+x-chest.x,cy=drawing.y+y-chest.y;
                if(cx>=0&&cy>=0&&cx<16&&cy<16&&chest.image.getPixel(cx,cy)!=expected)differentFromChest++;
            }
            check(compared>=32&&differentFromChest>=20,"Chest overlap fixture did not exercise enough distinct actor pixels");
            if(pose==1)DawnOfSoulsItemsProbe.save(image,"dawn-ff2-items-layering-"+width+".png");image.recycle();
        }
        System.out.println("PASS: synthetic FF2 "+width+"x1080 closed/open terrain chest patches remain behind original overlapping actor pixels");
    }
    static void longHold(Context context,DawnOfSoulsAtlas atlas,DawnOfSouls2Items items,DawnOfSoulsState.Snapshot state,boolean collected,int width)throws Exception{
        HandlerThread thread=new HandlerThread("Dawn item hold probe");thread.start();Handler handler=new Handler(thread.getLooper());
        CountDownLatch complete=new CountDownLatch(1);AtomicReference<Throwable> failure=new AtomicReference<>();
        handler.post(()->{
            try{
                DawnOfSoulsItems.Item target=DawnOfSoulsItemsProbe.item(items.items(state),16);
                DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update(atlas,items,state,16,true));DawnOfSouls2Probe.size(view,width);view.fit();
                float x=view.panX+target.x*view.scale(),y=view.panY+target.y*view.scale();long start=SystemClock.uptimeMillis();
                MotionEvent down=MotionEvent.obtain(start,start,MotionEvent.ACTION_DOWN,x,y,0);view.onTouchEvent(down);down.recycle();
                handler.postDelayed(()->{
                    try{
                        check(view.selectedItemId==16,"Sustained touch did not select the nearest item before release");
                        check(("Potion"+(collected?" (collected)":"")).equals(view.selectedItem),"Long hold lost nearest-item HUD selection");
                        MotionEvent up=MotionEvent.obtain(start,SystemClock.uptimeMillis(),MotionEvent.ACTION_UP,x,y,0);view.onTouchEvent(up);up.recycle();
                        check(view.itemDialog==null&&view.dialogItemId==-1,"Detached long hold tried to create an item window");
                    }catch(Throwable error){failure.compareAndSet(null,error);}finally{complete.countDown();}
                },ViewConfiguration.getLongPressTimeout()+200L);
            }catch(Throwable error){failure.compareAndSet(null,error);complete.countDown();}
        });
        try{check(complete.await(5,TimeUnit.SECONDS),"Long-hold gesture timed out");if(failure.get()!=null)throw new AssertionError("Long-hold contents probe failed",failure.get());}
        finally{thread.quitSafely();thread.join(1000);}
        System.out.println("PASS: FF2 "+width+"x1080 sustained Potion hold selects the nearest original item before release; detached view creates no window; Activity dialog is verified in the actual app");
    }
    public static void main(String[] args)throws Exception{
        Context context=DawnOfSoulsProbe.context();DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);
        DawnOfSouls2Items items=new DawnOfSouls2Items(context);byte[] flags=new byte[36];Arrays.fill(flags,(byte)255);
        int placements=0;Set<Integer> ids=new HashSet<>();
        for(int mapId=0;mapId<393;mapId++){
            DawnOfSoulsState.Snapshot closed=state(mapId,flags);
            for(DawnOfSoulsItems.Item item:items.items(closed)){
                placements++;check(ids.add(item.id),"FF2 chest ID has duplicate native placement");
                check(!items.collected(item,closed),"FF2 bit1 was treated as collected");
                byte[] changed=flags.clone();changed[item.id>>>3]&=~(1<<(item.id&7));DawnOfSoulsState.Snapshot opened=state(mapId,changed);
                for(DawnOfSoulsItems.Item other:items.items(opened))
                    check(items.collected(other,opened)==(other.id==item.id),"FF2 one cleared flag changed another chest");
                for(DawnOfSoulsState.Snapshot snapshot:new DawnOfSoulsState.Snapshot[]{closed,opened}){
                    DawnOfSoulsAtlas.Frame frame=items.chest(item,snapshot);
                    check(frame!=null&&frame.x==-8&&frame.y==-8&&frame.image.getWidth()==16&&frame.image.getHeight()==16,"FF2 patch anchor or dimensions differ");
                    for(int y=0;y<16;y++)for(int x=0;x<16;x++)check((frame.image.getPixel(x,y)>>>24)==255,"FF2 patch leaves old chest artwork exposed");
                }
            }
        }
        check(placements==258&&ids.size()==258&&ids.contains(279),"FF2 original item placements incomplete");
        for(int id=0;id<280;id++){
            byte[] changed=flags.clone();changed[id>>>3]&=~(1<<(id&7));DawnOfSoulsState.Snapshot snapshot=state(13,changed);
            for(int other=0;other<280;other++)check(snapshot.chestCollected(other)==(other==id),"FF2 available bit polarity or bank length differs");
        }
        for(int width:new int[]{1240,1920}){
            render(context,atlas,items,13,16,"Potion",width);
            render(context,atlas,items,376,279,"Bracers",width);
            layering(context,atlas,items,width);
            longHold(context,atlas,items,state(13,flags),false,width);
            byte[] openedFlags=flags.clone();openedFlags[16>>>3]&=~(1<<(16&7));
            longHold(context,atlas,items,state(13,openedFlags),true,width);
        }
        System.out.println("PASS: FF2 all258 native placements/opaque patch pairs, all280 independent inverse collection flags, including IDs above255");
        System.out.println("Scope: original ROM-derived assets with synthetic snapshots only; no live emulator or save writes");
    }
}
