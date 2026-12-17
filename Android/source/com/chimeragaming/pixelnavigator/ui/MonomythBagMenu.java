package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;

/** Monomyth's original Bag screens with live inventory and verified game actions. */
public final class MonomythBagMenu extends View {
    private static final int INK=MonomythMenuAssets.INK,SHADOW=MonomythMenuAssets.SHADOW,MENU_INK=0xff626162;
    private static final int[] NORMAL_ACTIONS={0,2,1,3,14,4};
    private final MonomythMenuAssets assets;
    private final JSONObject itemData;
    private final Paint paint=new Paint();
    private final Bitmap frame=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final RectF destination=new RectF();
    private final Runnable changed;
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private int pocket,cursor,scroll,context=-1,moveFrom=-1,tossStage,tossQuantity=1,tossMaximum,confirmRow,berry=-1,messagePage;
    private int[] registered=new int[8];
    private int arrowOffset;
    private int armedItem,armedQuantity,armedPocket,armedRow,moveItem,moveQuantity;private long moveSignature;
    private boolean ready,busy;
    private String message="";
    private long bagSignature=Long.MIN_VALUE;
    private PokemonRamReader.Mon giveTarget;
    private Runnable onBack;
    private Operations operations;
    private float downX,downY;private long downAt;
    public interface Operations {void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second);}

    public MonomythBagMenu(Context context,Runnable changed)throws Exception {
        super(context);this.changed=changed;assets=new MonomythMenuAssets(context);itemData=assets.json("bag/items.json");
        for(int n=0;n<8;n++)for(String part:new String[]{"background-","title-","bag-"})assets.picture("bag/"+part+n+".png");
        for(String name:new String[]{"arrow-left","arrow-right","return","cursor","cursor-inactive","cursor-selected","context-cursor","context","context-4","registered","quantity","confirm"})assets.picture("bag/"+name+".png");
        paint.setAntiAlias(false);paint.setFilterBitmap(false);setFocusable(true);setContentDescription("Monomyth Bag");
    }
    public void operations(Operations value){operations=value;}
    public void onBack(Runnable value){onBack=value;}
    public void show(){context=-1;moveFrom=-1;tossStage=0;berry=-1;busy=false;message="";messagePage=0;clamp();update();}
    public void giveTo(PokemonRamReader.Mon mon){giveTarget=mon;show();}
    public boolean isGiving(){return giveTarget!=null;}
    public void cancelGive(){giveTarget=null;context=-1;tossStage=0;moveFrom=-1;update();}
    public void registeredItem(int value){int[] values=new int[8];values[0]=value;registeredItems(values);}
    public void registeredItems(int[] value){
        if(value==null)return;int[] next=new int[8];System.arraycopy(value,0,next,0,Math.min(8,value.length));
        if(java.util.Arrays.equals(next,registered))return;registered=next;update();
    }
    public void bag(List<PokemonRamReader.Pocket> value){
        if(value==null)return;long signature=1469598103934665603L;
        for(PokemonRamReader.Pocket p:value){signature=(signature^p.items.size())*1099511628211L;for(PokemonRamReader.Item item:p.items){signature=(signature^item.id)*1099511628211L;signature=(signature^item.quantity)*1099511628211L;}}
        signature=(signature^value.size())*1099511628211L;
        if(ready&&signature==bagSignature){pockets=value;return;}
        pockets=value;bagSignature=signature;ready=true;clamp();if((context>=0||tossStage!=0)&&!sameArmed()||moveFrom>=0&&moveSignature!=bagSignature){stale();return;}update();
    }
    public void waiting(){if(!ready)invalidate();}
    public void result(String value){busy=false;context=-1;tossStage=0;moveFrom=-1;message=value==null?"":value;messagePage=0;clamp();update();}
    private void update(){invalidate();if(changed!=null)changed.run();}
    private List<PokemonRamReader.Item> items(){return pocket<pockets.size()?pockets.get(pocket).items:Collections.<PokemonRamReader.Item>emptyList();}
    private PokemonRamReader.Item selected(){return cursor>=0&&cursor<items().size()?items().get(cursor):null;}
    private JSONObject data(int item){JSONObject value=itemData.optJSONObject(Integer.toString(item));return value==null?new JSONObject():value;}
    private String name(PokemonRamReader.Item item){return data(item.id).optString("name",item.name==null?"":item.name);}
    private String nativeName(PokemonRamReader.Item item){return data(item.id).optString("nativeName",name(item));}
    private void clamp(){pocket=Math.max(0,Math.min(7,pocket));cursor=Math.max(0,Math.min(cursor,items().size()));scroll=Math.max(0,Math.min(scroll,Math.max(0,items().size()-7)));if(cursor<scroll)scroll=cursor;if(cursor>scroll+7)scroll=cursor-7;if(moveFrom>=items().size())moveFrom=-1;}
    private void arm(PokemonRamReader.Item item){armedItem=item.id;armedQuantity=item.quantity;armedPocket=pocket;armedRow=cursor;}
    private boolean sameArmed(){PokemonRamReader.Item item=selected();return item!=null&&item.id==armedItem&&item.quantity==armedQuantity&&pocket==armedPocket&&cursor==armedRow;}
    private void stale(){result("The Bag changed.\nSelect the item\nagain.");}
    private boolean registered(int item){for(int value:registered)if(value==item)return true;return false;}
    private int[] options(){return pocket==4?new int[]{0,2,3,4}:pocket==5?new int[]{9,2,0,3,1,4}:pocket==6?new int[]{0,2,15,4}:NORMAL_ACTIONS;}
    private String option(int action){switch(action){case 0:return"Use";case 1:return"Toss";case 2:return selected()!=null&&registered(selected().id)?"Deselect":"Register";case 3:return"Give";case 4:return"Cancel";case 9:return"Check Tag";case 14:return"Free Space";default:return"";}}
    private void perform(String action,PokemonRamReader.Mon expected,int item,int first,int second){
        context=-1;tossStage=0;moveFrom=-1;busy=true;
        if(operations!=null)operations.perform(action,expected,item,first,second);else result("This action is unavailable.");
        update();
    }
    private void back(){context=-1;tossStage=0;moveFrom=-1;berry=-1;if(onBack!=null)onBack.run();else update();}
    private String optionArt(int action){switch(action){case 0:return"use";case 1:return"toss";case 2:return selected()!=null&&registered(selected().id)?"deselect":"register";case 3:return"give";case 4:return"cancel";case 9:return"check";case 14:return"free";default:return null;}}
    private void act(){
        PokemonRamReader.Item item=selected();if(item==null||!sameArmed()){stale();return;}
        int action=options()[context];context=-1;
        if(action==4){update();return;}
        if(action==9){if(item.id>=133&&item.id<=193){berry=item.id;update();}return;}
        if(action==0){perform("use",null,item.id,0,0);return;}
        if(action==3){perform("give",null,item.id,0,0);return;}
        if(action==2){perform("register",null,item.id,0,0);return;}
        if(action==14){perform(pocket==7?"move_back":"move_free",null,item.id,0,0);return;}
        if(action==1){
            if(!data(item.id).optBoolean("canToss",false)){perform("toss",null,item.id,1,((cursor+1)<<16)|(item.quantity&65535));return;}
            tossStage=1;tossQuantity=1;tossMaximum=item.quantity;confirmRow=0;update();
        }
    }
    public void button(int button){
        if(busy)return;
        if(!message.isEmpty()){
            if(button==1){List<String> lines=messageLines();if((messagePage+1)*3<lines.size())messagePage++;else message="";}
            else if(button==2)message="";update();return;
        }
        if(berry>=0){
            if(button==1||button==2){berry=-1;update();return;}
            if(button==64||button==128){List<PokemonRamReader.Item> values=items();int at=-1;for(int n=0;n<values.size();n++)if(values.get(n).id==berry){at=n;break;}int direction=button==64?-1:1;for(int n=at+direction;n>=0&&n<values.size();n+=direction)if(values.get(n).id>=133&&values.get(n).id<=193){berry=values.get(n).id;cursor=n;clamp();break;}update();}return;
        }
        if(tossStage!=0){
            if(!sameArmed()){stale();return;}
            if(button==2){tossStage=0;update();return;}
            if(tossStage==1){
                if(button==64||button==128||button==16||button==32){int step=button==64?1:button==128?-1:button==16?10:-10;tossQuantity=Math.max(1,Math.min(tossMaximum,tossQuantity+step));}
                else if(button==1){tossStage=2;confirmRow=0;}
            }else if(button==64||button==128)confirmRow=1-confirmRow;
            else if(button==1){PokemonRamReader.Item item=selected();tossStage=0;if(confirmRow==0&&item!=null)perform("toss",null,item.id,tossQuantity,((armedRow+1)<<16)|(tossMaximum&65535));}
            update();return;
        }
        if(context>=0){
            if(button==2)context=-1;
            else if(button==1){act();return;}
            else if(button==64||button==128||button==16||button==32){int next=context+(button==64?-2:button==128?2:button==16?1:-1);int[] values=options();if(next>=0&&next<values.length&&values[next]!=15)context=next;}
            update();return;
        }
        if(button==2){if(moveFrom>=0){moveFrom=-1;update();}else back();return;}
        if(button==64||button==128){cursor=Math.max(0,Math.min(items().size(),cursor+(button==64?-1:1)));clamp();update();return;}
        if(moveFrom>=0){
            if(button==1||button==4){if(moveSignature!=bagSignature||moveFrom>=items().size()||items().get(moveFrom).id!=moveItem||items().get(moveFrom).quantity!=moveQuantity){stale();return;}PokemonRamReader.Item item=items().get(moveFrom);int from=moveFrom;moveFrom=-1;perform("bag_move",null,item.id,((moveQuantity&65535)<<16)|from,cursor);}return;
        }
        if(button==16||button==32||button==256||button==512){pocket=(pocket+(button==16||button==512?1:7))%8;cursor=scroll=0;update();return;}
        if(button==4&&selected()!=null){moveFrom=cursor;moveItem=selected().id;moveQuantity=selected().quantity;moveSignature=bagSignature;update();return;}
        if(button==1){
            PokemonRamReader.Item item=selected();if(item==null){back();return;}
            if(giveTarget!=null){perform("give",giveTarget,item.id,0,0);return;}
            arm(item);context=pocket==5?2:0;update();
        }
    }
    private void picture(Canvas canvas,String name,int x,int y){try{canvas.drawBitmap(assets.picture("bag/"+name+".png"),x,y,paint);}catch(Exception unavailable){}}
    private void actionLabel(Canvas canvas,String name,int x,int y){try{Bitmap image=assets.picture("bag/options/"+name+".png");canvas.drawBitmap(image,new Rect(0,0,55,16),new Rect(x,y,x+55,y+16),paint);}catch(Exception unavailable){}}
    private void selectionLine(Canvas canvas,int x,int y){
        try{Bitmap line=assets.picture("bag/cursor-selected.png");canvas.drawBitmap(line,x,y,paint);
            // Recover the native pointer's lower three rows from its original red/gray tiles.
            canvas.drawBitmap(line,new Rect(2,4,5,5),new Rect(x+2,y+8,x+5,y+9),paint);
            canvas.drawBitmap(line,new Rect(6,6,7,7),new Rect(x+5,y+8,x+6,y+9),paint);
            canvas.drawBitmap(line,new Rect(2,3,4,4),new Rect(x+2,y+9,x+4,y+10),paint);
            canvas.drawBitmap(line,new Rect(6,6,7,7),new Rect(x+4,y+9,x+5,y+10),paint);
            canvas.drawBitmap(line,new Rect(6,6,8,7),new Rect(x+2,y+10,x+4,y+11),paint);
        }catch(Exception unavailable){}
    }
    private void words(Canvas canvas,String value,int x,int top,int font){assets.text(canvas,value,x,top,font,INK,SHADOW);}
    private List<String> messageLines(){String wrapped=assets.wrap(message,99,1);List<String> lines=new ArrayList<>();Collections.addAll(lines,wrapped.split("\\n",-1));return lines;}
    private void description(Canvas canvas,String text){int saved=canvas.save();canvas.clipRect(0,104,105,156);words(canvas,text,3,105,1);canvas.restoreToCount(saved);}
    private void panel(Canvas canvas,int count){picture(canvas,count==6?"context":"context-4",112,160-(count/2*16+16));}
    private String amount(PokemonRamReader.Item item){String value=Integer.toString(item.quantity);int places=pocket==5?3:2;StringBuilder text=new StringBuilder("\u00d7");for(int n=value.length();n<places;n++)text.append(' ');return text.append(value).toString();}
    private void listItem(Canvas canvas,PokemonRamReader.Item item,int y){
        boolean quantity=data(item.id).optBoolean("canGive",false)&&pocket!=6;
        if(pocket==4&&item.id>=332&&item.id<=390)picture(canvas,"list/"+item.id,120,y-1);
        else if(pocket==5&&item.id>=133&&item.id<=193){if(registered(item.id))words(canvas,name(item),144,y,7);else picture(canvas,"list/"+item.id,120,y-1);}
        else words(canvas,nativeName(item),120,y,7);
        int qtyLeft=231-assets.width(amount(item),7);
        if(registered(item.id))picture(canvas,"registered",pocket==5?119:quantity?qtyLeft-26:208,y-1);
        if(quantity)words(canvas,amount(item),qtyLeft,y,7);
    }
    private void render(Canvas canvas){
        canvas.drawColor(Color.BLACK);
        if(berry>=0){picture(canvas,"berries/"+berry,0,0);return;}
        picture(canvas,"background-"+pocket,0,0);picture(canvas,"title-"+pocket,28,8);picture(canvas,"bag-"+pocket,36,34);
        boolean modal=context>=0||tossStage!=0||!message.isEmpty();
        if(!modal&&moveFrom<0){picture(canvas,"arrow-left",21+arrowOffset,8);picture(canvas,"arrow-right",91-arrowOffset,8);}
        PokemonRamReader.Item item=moveFrom>=0&&moveFrom<items().size()?items().get(moveFrom):selected();
        picture(canvas,item==null?"return":"icons/"+item.id,8,72);
        int clip=canvas.save();canvas.clipRect(111,9,233,151);
        for(int row=scroll;row<=items().size()&&row<scroll+8;row++){
            int y=17+(row-scroll)*16;
            if(row==items().size())words(canvas,"Close Bag",120,y,7);
            else{
                listItem(canvas,items().get(row),y);
            }
        }
        int highlighted=moveFrom>=0?moveFrom:cursor;
        if(highlighted>=scroll&&highlighted<scroll+8)picture(canvas,modal||moveFrom>=0?"cursor-inactive":"cursor",112,17+(highlighted-scroll)*16);
        if(moveFrom>=0)selectionLine(canvas,112,9+(cursor-scroll)*16);
        canvas.restoreToCount(clip);
        if(!ready)description(canvas,"Loading Bag...");
        else if(!message.isEmpty()){
            List<String> lines=messageLines();StringBuilder value=new StringBuilder();for(int n=messagePage*3;n<Math.min(lines.size(),messagePage*3+3);n++){if(value.length()>0)value.append('\n');value.append(lines.get(n));}description(canvas,value.toString());
        }else if(moveFrom>=0){PokemonRamReader.Item source=items().get(moveFrom);description(canvas,"Move the\n"+name(source)+"\nwhere?");}
        else if(context>=0&&item!=null){if(pocket==4&&item.id>=332&&item.id<=390)picture(canvas,"tm-details/"+item.id,0,104);else description(canvas,assets.wrap(name(item)+" is\nselected.",99,1));}
        else if(tossStage==1&&item!=null)description(canvas,"Toss out how many\n"+name(item)+"(s)?");
        else if(tossStage==2&&item!=null)description(canvas,assets.wrap("Is it okay to\nthrow away "+tossQuantity+"\n"+name(item)+"(s)?",99,1));
        else description(canvas,item==null?"Return to\nthe field.":data(item.id).optString("description",item.description));
        if(context>=0){
            int[] values=options();int top=160-(values.length/2*16+16);panel(canvas,values.length);
            for(int n=0;n<values.length;n++){String art=optionArt(values[n]);if(art!=null)actionLabel(canvas,art,128+(n%2)*56,top+9+(n/2)*16);}
            picture(canvas,"context-cursor",120+(context%2)*56,top+9+(context/2)*16);
        }else if(tossStage==1){picture(canvas,"quantity",184,128);assets.text(canvas,"\u00d7"+String.format(java.util.Locale.US,"%02d",tossQuantity),201,138,1,MENU_INK,SHADOW);}
        else if(tossStage==2){picture(canvas,"confirm",184,112);assets.text(canvas,"Yes",200,120,1,MENU_INK,SHADOW);assets.text(canvas,"No",200,134,1,MENU_INK,SHADOW);picture(canvas,"context-cursor",192,121+confirmRow*14);}
    }
    @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);Canvas nativeCanvas=new Canvas(frame);render(nativeCanvas);canvas.drawColor(Color.BLACK);float scale=Math.min(getWidth()/240f,getHeight()/160f);float width=scale*240,height=scale*160;destination.set((getWidth()-width)/2f,(getHeight()-height)/2f,(getWidth()+width)/2f,(getHeight()+height)/2f);canvas.drawBitmap(frame,null,destination,paint);}
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getAction()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();downAt=event.getEventTime();return true;}
        if(event.getAction()!=MotionEvent.ACTION_UP)return true;
        if(!destination.contains(event.getX(),event.getY()))return true;
        float x=(event.getX()-destination.left)*240/destination.width(),y=(event.getY()-destination.top)*160/destination.height();float dx=(event.getX()-downX)*240/destination.width(),dy=(event.getY()-downY)*160/destination.height();
        if(busy)return true;
        if(!message.isEmpty()||berry>=0){if(Math.abs(dy)>20&&berry>=0)button(dy<0?128:64);else button(1);return true;}
        if(tossStage==1){if(x>=184&&y>=128)button(y<144?64:128);else button(1);return true;}
        if(tossStage==2){if(x>=184&&y>=112){confirmRow=y<135?0:1;button(1);}else button(2);return true;}
        if(context>=0){int top=160-(options().length/2*16+16);if(x>=112&&y>=top+8){int col=x>=176?1:0,row=Math.max(0,Math.min(options().length/2-1,(int)(y-top-8)/16));int next=row*2+col;if(options()[next]!=15){context=next;button(1);}}else button(2);return true;}
        if(Math.abs(dx)>35&&Math.abs(dx)>Math.abs(dy)){button(dx<0?16:32);return true;}
        if(Math.abs(dy)>18){button(dy<0?128:64);return true;}
        if(y<35&&x<106){button(x<64?32:16);return true;}
        if(x>=110&&y>=9&&y<152){int row=scroll+Math.max(0,Math.min(7,((int)y-9)/16));if(row<=items().size()){cursor=row;clamp();button(event.getEventTime()-downAt>=400&&moveFrom<0&&selected()!=null?4:1);}return true;}
        if(x<106&&y>=104)button(2);
        return true;
    }
}
