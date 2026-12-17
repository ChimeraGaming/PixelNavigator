package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.*;
import android.graphics.*;
import android.hardware.display.DisplayManager;
import android.os.SystemClock;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.util.*;
import org.json.*;

/** Unattached list replay only. Fixture flag changes never reach the running game. */
public final class Dq4PickupListAudit {
    static int checks;
    static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
    static void word(byte[] data,int at,int value){for(int i=0;i<4;i++)data[at+i]=(byte)(value>>>(i*8));}
    static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
    static byte[] bytes(File path)throws Exception{return Dq4OffscreenAudit.bytes(new FileInputStream(path));}
    static DragonQuestIVState.Snapshot sample(Object client,Dq4OffscreenAudit.Memory responder,byte[] ram){
        responder.ram=ram;DragonQuestIVState reader;
        try{reader=new DragonQuestIVState(client);}catch(Exception error){throw new RuntimeException(error);}
        DragonQuestIVState.Snapshot result=reader.readNative();check(result!=null&&result.hasPickups&&result.hasFlags(),"Complete native fixture table and claimed flags");return result;
    }
    static FrameLayout host(Context context,DragonQuestIVPickupList list,int width,int height,float density){
        FrameLayout host=new FrameLayout(context);host.setBackgroundColor(Color.BLACK);
        FrameLayout.LayoutParams params=new FrameLayout.LayoutParams(Math.min(Math.round(240*density),Math.round(width*.30f)),ViewGroup.LayoutParams.WRAP_CONTENT,Gravity.TOP|Gravity.RIGHT);
        int margin=Math.round(12*density);params.setMargins(margin,margin,margin,margin);host.addView(list,params);layout(host,width,height);return host;
    }
    static void layout(View view,int width,int height){view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);}
    static LinearLayout container(DragonQuestIVPickupList list){check(list.getChildCount()==1&&list.getChildAt(0) instanceof LinearLayout,"One vertical native row container");LinearLayout rows=(LinearLayout)list.getChildAt(0);check(rows.getOrientation()==LinearLayout.VERTICAL,"Vertical row order");return rows;}
    static Map<Integer,TextView> rows(DragonQuestIVPickupList list,int... expected){
        LinearLayout content=container(list);check(content.getChildCount()==expected.length,"No retained or blank claimed rows");Map<Integer,TextView> result=new LinkedHashMap<>();
        for(int i=0;i<expected.length;i++){
            View child=content.getChildAt(i);check(child instanceof TextView,"Each native pickup occupies one text row");TextView row=(TextView)child;
            check(Integer.valueOf(expected[i]).equals(row.getTag()),"Remaining native slot order is stable");check(row.getVisibility()==View.VISIBLE&&row.getHeight()>0,"Remaining row is visible and has height");check(result.put(expected[i],row)==null,"Each pickup slot appears once");
        }
        return result;
    }
    static void compact(DragonQuestIVPickupList list,float density){
        LinearLayout content=container(list);int previous=content.getPaddingTop();
        for(int i=0;i<content.getChildCount();i++){
            View row=content.getChildAt(i);int gap=row.getTop()-previous;
            check(gap>=0&&gap<=Math.round(16*density),"No empty row-sized gap before remaining pickup");previous=row.getBottom();
        }
    }
    static void screenBounds(DragonQuestIVPickupList list,int width,int height,float density){
        int margin=Math.round(12*density);check(list.getLeft()>=0&&list.getTop()>=margin,"List stays inside the viewport");check(list.getRight()==width-margin,"List anchored to upper right");check(list.getWidth()<=Math.round(width*.30f)&&list.getWidth()<=Math.round(240*density),"List width capped on both displays");check(list.getHeight()>0&&list.getHeight()<=Math.ceil(height*.40f),"List height is capped at forty percent of screen");check(list.getBottom()<=height-margin,"Rows never run under the bottom screen edge");
    }
    static void png(View host,int width,int height,File target)throws Exception{
        Bitmap image=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);host.draw(new Canvas(image));try(FileOutputStream out=new FileOutputStream(target)){check(image.compress(Bitmap.CompressFormat.PNG,100,out),"List proof PNG saved");}finally{image.recycle();}
    }
    static byte[] manyRows(byte[] original){
        byte[] data=original.clone();int root=(int)(DragonQuestIVState.word(data,(int)DragonQuestIVState.FIELD)&0x1fffff),table=0x1f0000,count=30;
        word(data,root+0x90,0x80000000|table);half(data,root+0xc0,count);Arrays.fill(data,(int)DragonQuestIVState.FLAGS,(int)DragonQuestIVState.FLAGS+DragonQuestIVState.FLAG_BYTES,(byte)0);
        for(int i=0;i<count;i++){
            int at=table+i*40;Arrays.fill(data,at,at+40,(byte)0);word(data,at,0x10000|0x100+i);word(data,at+4,0x6e);word(data,at+8,(11<<18)|(3<<9)|16);
            half(data,at+0x1c,-700);half(data,at+0x20,-1500);
        }
        return data;
    }
    static void swipe(DragonQuestIVPickupList list){
        list.scrollTo(0,0);long down=SystemClock.uptimeMillis();float x=list.getWidth()*.5f,start=list.getHeight()*.85f,end=list.getHeight()*.15f;
        for(int i=0;i<6;i++){
            int action=i==0?MotionEvent.ACTION_DOWN:i==5?MotionEvent.ACTION_UP:MotionEvent.ACTION_MOVE;
            MotionEvent event=MotionEvent.obtain(down,down+i*20,action,x,start+(end-start)*i/5f,0);try{list.dispatchTouchEvent(event);}finally{event.recycle();}
        }
        check(list.getScrollY()>0,"A swipe beginning inside the list scrolls its rows");
    }
    static void rootGesture(DragonQuestIVCameraView camera,float startX,float startY,float endX,float endY){
        long down=SystemClock.uptimeMillis();
        for(int i=0;i<6;i++){
            int action=i==0?MotionEvent.ACTION_DOWN:i==5?MotionEvent.ACTION_UP:MotionEvent.ACTION_MOVE;
            MotionEvent event=MotionEvent.obtain(down,down+i*20,action,startX+(endX-startX)*i/5f,startY+(endY-startY)*i/5f,0);
            boolean handled;try{handled=camera.dispatchTouchEvent(event);}finally{event.recycle();}
            check(handled,"Actual CameraView routes complete touch sequence, action "+action);
        }
    }
    static JSONObject parentTouch(Context context,DragonQuestIVState.Snapshot many,int width,int height,float density)throws Exception{
        DragonQuestIVCameraView camera=new DragonQuestIVCameraView(context);camera.pickupList.update(many);
        // A second traversal honors the production onSizeChanged width cap without a window.
        layout(camera,width,height);layout(camera,width,height);
        check(camera.active==null&&!camera.isAttachedToWindow(),"Unattached production parent never starts a live game reader");
        screenBounds(camera.pickupList,width,height,density);
        check(camera.following&&camera.dragX==0&&camera.dragY==0,"Production map starts centered before list gesture");
        camera.pickupList.scrollTo(0,0);float x=camera.pickupList.getLeft()+camera.pickupList.getWidth()*.5f;
        float start=camera.pickupList.getTop()+camera.pickupList.getHeight()*.85f,end=camera.pickupList.getTop()+camera.pickupList.getHeight()*.15f;
        rootGesture(camera,x,start,x,end);int listScroll=camera.pickupList.getScrollY();
        check(listScroll>0,"Swipe through actual upper-right CameraView list scrolls rows: scrollY="+listScroll);
        check(camera.following&&camera.dragX==0&&camera.dragY==0,"List swipe does not pan or release map following");
        float mapX=width*.20f,mapY=height*.70f;int beforeOutside=camera.pickupList.getScrollY();
        check(mapX<camera.pickupList.getLeft()&&mapY>camera.pickupList.getBottom(),"Map pan starts outside list bounds");
        rootGesture(camera,mapX,mapY,mapX+120*density,mapY-70*density);
        check(!camera.following&&(camera.dragX!=0||camera.dragY!=0),"Outside-list gesture still pans actual production map");
        check(camera.pickupList.getScrollY()==beforeOutside,"Map pan does not scroll the item list");
        check(camera.active==null,"Touch routing never starts a native game session in private audit");
        return new JSONObject().put("passed",true).put("listScrollY",listScroll).put("mapDragXAfterOutsidePan",camera.dragX).put("mapDragYAfterOutsidePan",camera.dragY).put("mapFollowingAfterOutsidePan",camera.following);
    }
    public static void main(String[] args){try{audit(args);System.exit(0);}catch(Throwable error){error.printStackTrace(System.out);System.exit(1);}}
    static void audit(String[] args)throws Exception{
        Context shell=Dq4OffscreenAudit.shell();File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq4-pickup-list-audit"),"Private audit output folder only");
        byte[] unclaimed=bytes(new File(root,"ram/unclaimed-02.bin")),claimed=bytes(new File(root,"ram/claimed-02.bin"));
        byte[] claimedFirst=claimed.clone();claimedFirst[0x100a4]|=4;byte[] claimedAll=claimedFirst.clone();claimedAll[0x100a4]|=2;
        Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"),type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");JSONArray displays=new JSONArray();
        try(Dq4OffscreenAudit.Memory responder=new Dq4OffscreenAudit.Memory()){
            Object client=type.getConstructor(int.class,space).newInstance(responder.socket.getLocalPort(),space.getField("ACHIEVEMENT_RAM").get(null));
            try{
                for(int id:new int[]{0,4}){
                    Display display=((DisplayManager)shell.getSystemService(Context.DISPLAY_SERVICE)).getDisplay(id);check(display!=null,"Native display context "+id);android.util.DisplayMetrics metrics=new android.util.DisplayMetrics();display.getRealMetrics(metrics);
                    Context base=shell.createDisplayContext(display),context=new ContextWrapper(base){@Override public Object getSystemService(String name){return "autofill".equals(name)?null:super.getSystemService(name);}};
                    int width=metrics.widthPixels,height=metrics.heightPixels;float density=context.getResources().getDisplayMetrics().density;
                    DragonQuestIVPickupList list=new DragonQuestIVPickupList(context);FrameLayout parent=host(context,list,width,height,density);
                    DragonQuestIVState.Snapshot three=sample(client,responder,unclaimed);list.update(three);layout(parent,width,height);check(list.getVisibility()==View.VISIBLE,"Nonempty list visible");Map<Integer,TextView> originals=rows(list,1,3,6);compact(list,density);screenBounds(list,width,height,density);int originalTop=originals.get(1).getTop();
                    for(DragonQuestIVState.Pickup item:three.pickups){check(originals.get(item.slot).getText().toString().equals(item.label()),"Row label comes from its actual native pickup");}
                    list.update(three);layout(parent,width,height);Map<Integer,TextView> same=rows(list,1,3,6);for(int slot:new int[]{1,3,6})check(same.get(slot)==originals.get(slot),"Repeated unchanged samples reuse existing text rows");png(parent,width,height,new File(root,"three-items-"+id+".png"));
                    list.update(sample(client,responder,claimed));layout(parent,width,height);Map<Integer,TextView> two=rows(list,1,6);compact(list,density);check(two.get(1)==originals.get(1)&&two.get(6)==originals.get(6),"Removing middle item preserves remaining row identities");check(two.get(1).getTop()==originalTop,"First row retains its top edge after middle collection");check(two.get(6).getTop()==originals.get(3).getTop(),"Third item moves into the removed middle row");png(parent,width,height,new File(root,"middle-collected-"+id+".png"));
                    list.update(sample(client,responder,claimedFirst));layout(parent,width,height);Map<Integer,TextView> one=rows(list,6);compact(list,density);check(one.get(6)==originals.get(6)&&one.get(6).getTop()==originalTop,"Last item moves to top when first item is collected");png(parent,width,height,new File(root,"first-collected-"+id+".png"));
                    list.update(sample(client,responder,claimedAll));layout(parent,width,height);check(list.getVisibility()==View.GONE,"All collected hides the list");check(container(list).getChildCount()==0,"All collected leaves no blank row placeholders");
                    list.update(three);layout(parent,width,height);check(rows(list,1,3,6).size()==3,"User reset restores previously claimed items");list.update(null);layout(parent,width,height);check(list.getVisibility()==View.GONE&&container(list).getChildCount()==0,"Missing state hides and clears stale rows");
                    DragonQuestIVState.Snapshot invalid=new DragonQuestIVState.Snapshot(three.scriptId,three.fieldKey,three.player,three.actors,System.nanoTime());invalid.pickups=three.pickups;invalid.hasPickups=true;list.update(invalid);layout(parent,width,height);check(list.getVisibility()==View.GONE,"Missing native flags cannot advertise unclaimed rows");
                    DragonQuestIVState.Snapshot many=sample(client,responder,manyRows(unclaimed));check(many.pickups.size()==30,"Thirty private native table fixtures decoded");list.update(many);layout(parent,width,height);screenBounds(list,width,height,density);LinearLayout content=container(list);check(content.getChildCount()==30&&content.getHeight()>list.getHeight(),"Long list scrolls instead of growing over the map");
                    int target=content.getHeight()+list.getHeight();list.scrollTo(0,target);int maximum=Math.max(0,content.getHeight()-list.getHeight()+list.getPaddingTop()+list.getPaddingBottom());
                    check(list.getScrollY()>0&&list.getScrollY()<=maximum,"Programmatic scrolling clamps to the list extent: scrollY="+list.getScrollY()+", maximum="+maximum+", target="+target+", contentHeight="+content.getHeight()+", viewportHeight="+list.getHeight());
                    swipe(list);png(parent,width,height,new File(root,"scrolling-items-"+id+".png"));JSONObject routing=parentTouch(context,many,width,height,density);
                    displays.put(new JSONObject().put("displayContext",id).put("width",width).put("height",height).put("density",density).put("nativeCollapseOrder",new JSONArray().put("1,3,6").put("1,6").put("6").put("")).put("manyRows",30).put("scrollYAfterSwipe",list.getScrollY()).put("listHeight",list.getHeight()).put("productionParentTouchRouting",routing));
                }
                check(responder.writes==0&&responder.failure==null,"Only private fixture reads; no live emulator command or game write");
            }finally{type.getMethod("close").invoke(client);}
        }
        JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("displayContexts",displays).put("activityLaunches",0).put("liveEmulatorCommands",0).put("gameMemoryWrites",0).put("actualScreenNavigationTested",false);
        try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println("PASS "+checks+" native pickup-list collapse and layout checks");
    }
}
