package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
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

/** Synthetic captured-state chest rendering audit. Does not change emulator memory. */
public final class DawnOfSoulsItemsProbe {
    static final int TEMP=0x11800,LAYOUT=0x12000;
    static void check(boolean value,String message){DawnOfSoulsProbe.check(value,message);}
    static int half(byte[] bytes,int at){return DawnOfSoulsState.half(bytes,at);}
    static long word(byte[] bytes,int at){return DawnOfSoulsState.word(bytes,at);}
    static void half(byte[] bytes,int at,int value){bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>>8);}
    static void word(byte[] bytes,int at,long value){for(int i=0;i<4;i++)bytes[at+i]=(byte)(value>>>(i*8));}
    static byte[] layout(byte[] rom,int at){
        check((rom[at]&255)==0x10,"Invalid native compressed layout");
        int size=(rom[at+1]&255)|((rom[at+2]&255)<<8)|((rom[at+3]&255)<<16);
        byte[] out=new byte[size];int read=at+4,written=0;
        while(written<size){int flags=rom[read++]&255;
            for(int bit=7;bit>=0&&written<size;bit--){
                if((flags&(1<<bit))==0)out[written++]=rom[read++];
                else{int first=rom[read++]&255,second=rom[read++]&255;
                    int count=(first>>>4)+3,distance=((first&15)<<8)+second+1;
                    check(distance<=written,"Invalid native compression backreference");
                    for(int i=0;i<count&&written<size;i++){out[written]=out[written-distance];written++;}
                }
            }
        }
        return out;
    }
    static byte[] fixture(byte[] rom,byte[] captured,int mapId,boolean alternate){
        byte[] ram=Arrays.copyOf(captured,0x40000);int root=(int)(word(ram,0x1f1c)-0x02000000L)+16,scene=root+0xbe0;
        int record=0x21f274+mapId*32;long pointer=word(rom,record);byte[] decoded=layout(rom,(int)(pointer-0x08000000L));
        Arrays.fill(ram,scene,scene+0x40,(byte)0);Arrays.fill(ram,0x2074,0x2094,(byte)0);
        word(ram,0x1f20,mapId);half(ram,0x1f28,32);half(ram,0x1f2a,32);word(ram,0x1f2c,2);
        word(ram,scene+12,mapId);word(ram,scene+16,alternate?1:0);word(ram,scene+20,pointer);
        word(ram,scene+24,0x02000000L+LAYOUT);word(ram,scene+32,half(decoded,4));word(ram,scene+36,half(decoded,6));
        word(ram,scene+40,0x02000000L+LAYOUT+8);word(ram,scene+48,word(rom,record+8));
        System.arraycopy(decoded,0,ram,LAYOUT,decoded.length);
        for(int slot=0;slot<38;slot++)half(ram,root+0x90ec+slot*0xac+0x88,0);
        // Preserve the captured player's original shape and frame while clearing motion offsets.
        half(ram,root+0x9050+0x64,0);half(ram,root+0x9050+0x66,0);
        if(mapId>=135){word(ram,root+0x768,0x02000000L+TEMP);half(ram,TEMP,0);half(ram,TEMP+2,3);half(ram,TEMP+4,0);ram[0x24b8]=0;ram[0x24b9]=0;}
        return ram;
    }
    static DawnOfSoulsState.Snapshot state(byte[] rom,byte[] ram){
        DawnOfSoulsState.Snapshot value=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(value!=null,"Synthetic ROM-backed field state was rejected");check(value.actors.isEmpty(),"Synthetic fixture retained NPCs");
        check(value.player!=null,"Captured player shape or flags were lost");return value;
    }
    static DawnOfSoulsItems.Item item(List<DawnOfSoulsItems.Item> values,int id){
        for(DawnOfSoulsItems.Item value:values)if(value.id==id)return value;
        throw new AssertionError("Missing native item "+id);
    }
    static DawnOfSoulsTrackingView.Update update(DawnOfSoulsAtlas atlas,DawnOfSoulsItems items,DawnOfSoulsState.Snapshot state,int onlyId,boolean markers)throws Exception{
        List<DawnOfSoulsTrackingView.Drawing> drawings=new ArrayList<>();List<DawnOfSoulsTrackingView.MarkedItem> marked=new ArrayList<>();
        for(DawnOfSoulsItems.Item value:items.items(state)){
            if(onlyId>=0&&value.id!=onlyId)continue;
            DawnOfSoulsAtlas.Frame frame=items.chest(value,state);
            drawings.add(new DawnOfSoulsTrackingView.Drawing(value.x+frame.x,value.y+frame.y,frame.image));
            if(markers)marked.add(new DawnOfSoulsTrackingView.MarkedItem(value,items.collected(value,state)));
        }
        return new DawnOfSoulsTrackingView.Update(state,atlas.map(state),Collections.unmodifiableList(drawings),Collections.unmodifiableList(marked));
    }
    static Bitmap render(DawnOfSoulsTrackingView view){Bitmap image=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));return image;}
    static void save(Bitmap image,String name)throws Exception{try(FileOutputStream out=new FileOutputStream("/data/local/tmp/"+name)){image.compress(Bitmap.CompressFormat.PNG,100,out);}}
    static int changedOutsideChest(Bitmap first,Bitmap second,DawnOfSoulsTrackingView view,DawnOfSoulsItems.Item item){
        float scale=view.scale(),cx=view.panX+item.x*scale,cy=view.panY+item.y*scale;
        int radius=(int)Math.ceil(Math.max(view.dp(12),12*scale)+4),changed=0;
        float half=8*scale+2;
        for(int y=Math.max(0,(int)cy-radius);y<Math.min(first.getHeight(),(int)cy+radius+1);y++)
            for(int x=Math.max(0,(int)cx-radius);x<Math.min(first.getWidth(),(int)cx+radius+1);x++){
                if(Math.abs(x-cx)<=half&&Math.abs(y-cy)<=half)continue;
                if(first.getPixel(x,y)!=second.getPixel(x,y))changed++;
            }
        return changed;
    }
    static void tap(DawnOfSoulsTrackingView view,DawnOfSoulsItems.Item item){
        float x=view.panX+item.x*view.scale(),y=view.panY+item.y*view.scale();long time=SystemClock.uptimeMillis();
        MotionEvent down=MotionEvent.obtain(time,time,MotionEvent.ACTION_DOWN,x,y,0),up=MotionEvent.obtain(time,time+16,MotionEvent.ACTION_UP,x,y,0);
        view.onTouchEvent(down);view.onTouchEvent(up);down.recycle();up.recycle();
    }
    static void pulseAndLabel(Context context,DawnOfSoulsAtlas atlas,DawnOfSoulsItems items,DawnOfSoulsState.Snapshot closed,DawnOfSoulsState.Snapshot opened,int id,int width,String tag)throws Exception{
        DawnOfSoulsItems.Item target=item(items.items(closed),id);
        DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update(atlas,items,closed,id,true));
        view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));view.layout(0,0,width,1080);view.fit();
        Bitmap closedImage=render(view);view.apply(update(atlas,items,closed,id,false));Bitmap closedPlain=render(view);
        check(changedOutsideChest(closedImage,closedPlain,view,target)>0,"Uncollected chest pulse missing at "+width+" for "+tag);
        view.apply(update(atlas,items,closed,id,true));tap(view,target);
        check(target.label.equals(view.selectedItem),"Chest tap did not expose original item label");
        view.apply(update(atlas,items,opened,id,true));
        check((target.label+" (collected)").equals(view.selectedItem),"Selected chest label did not update immediately after collection");
        Bitmap openedImage=render(view);view.apply(update(atlas,items,opened,id,false));Bitmap openedPlain=render(view);
        check(changedOutsideChest(openedImage,openedPlain,view,target)==0,"Collected chest retained a pulse at "+width+" for "+tag);
        view.apply(update(atlas,items,opened,id,true));tap(view,target);
        check((target.label+" (collected)").equals(view.selectedItem),"Collected chest tap label is incorrect");
        save(closedImage,"dawn-items-"+tag+"-closed-"+width+".png");save(openedImage,"dawn-items-"+tag+"-opened-"+width+".png");
        closedImage.recycle();closedPlain.recycle();openedImage.recycle();openedPlain.recycle();
        System.out.println("PASS: synthetic "+tag+" "+width+"x1080 original chest artwork, collection pulse removal, native item label and immediate selected-label refresh");
    }
    static Bitmap expected(Context context,String descriptor)throws Exception{
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),"games/"+DawnOfSoulsAtlas.GAME+"/sprites/objects/chest/"+descriptor+".png")){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;Bitmap image=BitmapFactory.decodeStream(stream,null,options);check(image!=null,"Expected original chest frame missing");return image;
        }
    }
    public static void main(String[] args)throws Exception{
        Context context=DawnOfSoulsProbe.context();
        byte[] rom=Files.readAllBytes(Paths.get("/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] captured=Files.readAllBytes(Paths.get("/data/local/tmp/dawn-cornelia-ewram.bin"));
        DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);DawnOfSoulsItems items=new DawnOfSoulsItems(context);
        byte[] permanent=fixture(rom,captured,31,false);DawnOfSoulsState.Snapshot closed=state(rom,permanent);
        List<DawnOfSoulsItems.Item> nativeItems=items.items(closed);check(nativeItems.size()==6,"Native map31 chest count differs");
        check("Tent".equals(item(nativeItems,0).label)&&"Potion".equals(item(nativeItems,1).label),"Original modified-ROM item labels differ");
        byte[] collected=permanent.clone();collected[0x2074]|=1;DawnOfSoulsState.Snapshot opened=state(rom,collected);
        check(items.items(opened).size()==nativeItems.size(),"Collection removed native opened chest artwork");
        for(DawnOfSoulsItems.Item value:nativeItems){
            check(!items.collected(value,closed),"Synthetic chest starts collected");
            check(items.collected(value,opened)==(value.id==0),"A single persistent bit changed another chest");
            check(items.chest(value,opened)==items.chest(value.id==0),"A single persistent bit selected the wrong chest frame");
        }
        check(items.items(state(rom,fixture(rom,captured,31,true))).isEmpty(),"Permanent chests ignored native alternate-mode visibility");
        byte[] soc=fixture(rom,captured,136,false);DawnOfSoulsState.Snapshot ghost=state(rom,soc);
        check(ghost.socValid&&ghost.actorModeMask==0x10,"Synthetic SOC ghost state is invalid");
        List<DawnOfSoulsItems.Item> socItems=items.items(ghost);check(socItems.size()==2,"SOC native presence bits omitted chests");
        check(item(socItems,0x8000).x==104&&item(socItems,0x8000).y==232,"SOC native anchor differs");
        Bitmap ghostClosed=expected(context,"085b9edc"),ghostOpened=expected(context,"085b9ee6");
        check(items.chest(item(socItems,0x8000),ghost).image.sameAs(ghostClosed),"SOC ghost chest did not use original frame2");
        byte[] socCollected=soc.clone();half(socCollected,TEMP+4,1);DawnOfSoulsState.Snapshot ghostAfter=state(rom,socCollected);
        check(items.collected(item(socItems,0x8000),ghostAfter)&&!items.collected(item(socItems,0x8001),ghostAfter),"SOC temporary collection changed another chest");
        check(items.chest(item(socItems,0x8000),ghostAfter).image.sameAs(ghostOpened),"SOC collected ghost did not use original frame3");
        byte[] hidden=soc.clone();half(hidden,TEMP+2,1);check(items.items(state(rom,hidden)).size()==1,"SOC absent chest was displayed");
        byte[] wrongBank=soc.clone();wrongBank[0x2074]|=1;check(!items.collected(item(socItems,0x8000),state(rom,wrongBank)),"Permanent flags changed a temporary SOC chest");
        byte[] visible=fixture(rom,captured,136,true);DawnOfSoulsState.Snapshot normal=state(rom,visible);
        check(normal.actorModeMask==8&&!normal.chestsVisible&&items.items(normal).size()==2,"SOC mode8 was hidden by permanent chest gate");
        check(items.chest(item(items.items(normal),0x8000),normal)==items.chest(false),"SOC mode8 did not select normal closed frame0");
        byte[] visibleCollected=visible.clone();half(visibleCollected,TEMP+4,1);DawnOfSoulsState.Snapshot normalAfter=state(rom,visibleCollected);
        check(items.chest(item(items.items(normalAfter),0x8000),normalAfter)==items.chest(true),"SOC mode8 did not select normal opened frame1");
        byte[] modeOne=fixture(rom,captured,144,false);half(modeOne,TEMP+2,15);check(items.items(state(rom,modeOne)).size()==4,"SOC mode1 chests were omitted in native mode16");
        byte[] modeOneHidden=fixture(rom,captured,144,true);half(modeOneHidden,TEMP+2,15);check(items.items(state(rom,modeOneHidden)).isEmpty(),"SOC mode1 chest remained visible in native mode8");
        for(int width:new int[]{1240,1920}){
            DawnOfSoulsTrackingView labelView=new DawnOfSoulsTrackingView(context);
            labelView.apply(update(atlas,items,closed,-1,true));
            labelView.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));
            labelView.layout(0,0,width,1080);labelView.fit();
            tap(labelView,item(nativeItems,1));
            check("Potion".equals(labelView.selectedItem),"Adjacent Potion chest tap selected a different chest at "+width);
            pulseAndLabel(context,atlas,items,closed,opened,0,width,"permanent");
            pulseAndLabel(context,atlas,items,normal,normalAfter,0x8000,width,"soc");
        }
        ghostClosed.recycle();ghostOpened.recycle();
        System.out.println("PASS: synthetic ROM-backed fixtures only; no live game transitions, chest collection or emulator memory writes were performed");
    }
}
