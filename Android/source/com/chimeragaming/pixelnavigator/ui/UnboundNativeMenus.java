package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.*;
import android.view.MotionEvent;
import android.view.View;
import java.io.*;
import java.util.*;
import org.json.*;

/** Independent menus using the audited cartridge's original graphics. */
public final class UnboundNativeMenus extends View {
    private static final String BASE="games/pokemon_unbound/hud/native/";
    private final Paint paint=new Paint();
    private final RectF screen=new RectF();
    private final Bitmap image=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final JSONObject data,characters,items,moves,abilities;
    private final byte[] normal,small,normalWidths,smallWidths,keypad;
    private final Map<String,Bitmap> pictures=new HashMap<>(),glyphs=new HashMap<>();
    private final Runnable changed;
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private List<PokemonRamReader.Mon> party=Collections.emptyList();
    private String mode="Bag",message="",unavailable="";
    private int pocket,cursor,scroll,selected=-1,page,optionRow;
    private String[] options;
    private String pendingAction="";
    private int pendingItem,targetFrom=-1,moveCursor,moveFrom=-1;
    private int bagDetail,choosingMove;
    private boolean choosingTarget,choosingItem,moving;
    private int tossStage,tossQuantity,tossMaximum,tossRow;
    private String tossName="";
    private boolean sortMenu,sortConfirm,resultParty;
    private int sortOrder,bagCursor,bagScroll;
    private String lastAction="";
    private float downX,downY;
    private boolean touching,ready,bagAvailable,partyAvailable;
    private long downTime;
    public interface Operations {void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second);}
    private Operations operations;

    public UnboundNativeMenus(Context context,Runnable changed)throws Exception{
        super(context);this.changed=changed;
        data=new JSONObject(new String(asset("native.json"),"UTF-8"));
        characters=data.getJSONObject("characters");items=data.getJSONObject("items");moves=data.getJSONObject("moves");abilities=data.getJSONObject("abilities");
        normal=asset("font_normal.bin");small=asset("font_small.bin");normalWidths=asset("width_normal.bin");smallWidths=asset("width_small.bin");keypad=asset("keypad_sheet.bin");
        if(normal.length!=32768||normalWidths.length!=512||small.length!=16384||smallWidths.length!=512||keypad.length!=2048)throw new IOException("Original native menu font or button graphics are incomplete");
        picture("bag_background.png");picture("window_frame.png");
        setContentDescription("Independent Unbound menu with live RAM values");
        setFocusable(false);paint.setFilterBitmap(false);paint.setAntiAlias(false);
    }
    public UnboundNativeMenus(Context context)throws Exception{this(context,null);}
    private byte[] asset(String name)throws Exception{
        try(InputStream in=PokemonBundleInput.open(getContext().getAssets(),BASE+name)){
            ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    private Bitmap picture(String name){
        if(pictures.containsKey(name))return pictures.get(name);
        Bitmap result=null;try{byte[] bytes=asset(name);result=BitmapFactory.decodeByteArray(bytes,0,bytes.length);}catch(Exception absent){}
        pictures.put(name,result);return result;
    }
    private void draw(Canvas canvas,String name,int x,int y){Bitmap bitmap=picture(name);if(bitmap!=null)canvas.drawBitmap(bitmap,x,y,paint);}
    public void operations(Operations value){operations=value;}
    public void result(String value){message=wrap(value,216);options=null;sortMenu=sortConfirm=false;choosingItem=moving=false;targetFrom=moveFrom=-1;choosingMove=0;tossStage=0;if(!resultParty)choosingTarget=false;update();}
    public void waiting(){ready=mode.equals("Bag")?bagAvailable:partyAvailable;update();}
    public void unsupported(){ready=bagAvailable=partyAvailable=false;unavailable="This Unbound version\nis unsupported.";update();}
    public void bag(List<PokemonRamReader.Pocket> value){
        if(value==null)return;pockets=value;bagAvailable=true;unavailable="";if(mode.equals("Bag")){ready=true;if(!choosingTarget&&!resultParty&&!moving){cursor=Math.min(cursor,currentItems().size());adjustScroll();}}update();
    }
    public void party(List<PokemonRamReader.Mon> value){
        if(value==null)return;party=value;partyAvailable=true;unavailable="";if(!mode.equals("Bag"))ready=true;if(selected>=party.size())selected=-1;if(!mode.equals("Bag"))cursor=Math.min(cursor,party.size());update();
    }
    public void show(String value,int slot){mode=value;selected=slot;page=0;cursor=selected>=0?selected:0;scroll=0;options=null;message="";sortMenu=sortConfirm=resultParty=false;choosingTarget=choosingItem=moving=false;targetFrom=moveFrom=-1;tossStage=bagDetail=choosingMove=0;ready=value.equals("Bag")?bagAvailable:partyAvailable;update();}
    public boolean supports(String romMd5){return data.optString("romMd5").equalsIgnoreCase(romMd5);}
    public boolean partyReady(){return data.optBoolean("partyReady");}
    public void pad(int value){button(value);}
    private void update(){invalidate();if(changed!=null)changed.run();}
    private PokemonRamReader.Pocket currentPocket(){
        String[] labels={"Items","Key Items","Poké Balls"};String wanted=bagDetail==1?"Berries":bagDetail==2?"TM / HM":labels[pocket];
        for(PokemonRamReader.Pocket value:pockets)if(value.name.equals(wanted))return value;
        return null;
    }
    private List<PokemonRamReader.Item> currentItems(){PokemonRamReader.Pocket value=currentPocket();return value==null?Collections.<PokemonRamReader.Item>emptyList():value.items;}
    private void adjustScroll(){int rows=bagDetail==0?7:6;scroll=Math.max(0,Math.min(scroll,Math.max(0,currentItems().size()-rows+1)));if(cursor<scroll)scroll=cursor;if(cursor>=scroll+rows)scroll=cursor-rows+1;}
    public void button(int button){
        if(!ready)return;
        if(!message.isEmpty()){if(button==1||button==2){message="";if(resultParty){resultParty=false;selected=-1;if(mode.equals("Bag")&&lastAction.equals("use")&&button==1)choosingTarget=true;else{choosingTarget=false;cursor=bagCursor;scroll=bagScroll;}}}update();return;}
        if(tossStage!=0){
            if(button==2)tossStage=0;
            else if(tossStage==1){if(button==64||button==128||button==16||button==32){int step=button==16?10:button==32?-10:button==64?1:-1;tossQuantity=Math.max(1,Math.min(tossMaximum,tossQuantity+step));}else if(button==1){tossStage=2;tossRow=0;}}
            else if(button==64||button==128)tossRow=1-tossRow;
            else if(button==1){tossStage=0;if(tossRow==0)perform("toss",null,pendingItem,tossQuantity,tossMaximum);}
            update();return;
        }
        if(choosingTarget){
            if(button==2){choosingTarget=false;targetFrom=-1;if(mode.equals("Bag")){cursor=bagCursor;scroll=bagScroll;}}
            else if(button==64||button==128)cursor=Math.max(0,Math.min(party.size(),cursor+(button==64?-1:1)));
            else if(button==16||button==32)cursor=Math.max(0,Math.min(party.size(),cursor+(button==16?1:-1)));
            else if(button==1&&cursor<party.size()){
                PokemonRamReader.Mon target=party.get(cursor);
                if(targetFrom>=0)perform("switch",party.get(targetFrom),target.species,(int)target.personality,cursor);
                else if(pendingAction.equals("teach")){
                    JSONObject item=items.optJSONObject(Integer.toString(pendingItem));int move=item.optInt("move");
                    if(!compatible(target,item)){result("It is not compatible.");return;}
                    for(int id:target.moves)if(id==move){result("It already knows this move.");return;}
                    int empty=-1;for(int n=0;n<4;n++)if(target.moves[n]==0){empty=n;break;}
                    if(empty>=0)perform("teach",target,pendingItem,empty,0);
                    else{selected=cursor;page=2;moving=true;choosingMove=1;moveCursor=0;}
                }
                else if(pendingAction.equals("use")&&(pendingItem==34||pendingItem==35||pendingItem==138||pendingItem==69||pendingItem==71)){selected=cursor;page=2;moving=true;choosingMove=2;moveCursor=0;}
                else perform(pendingAction,target,pendingItem,0,0);
                choosingTarget=false;targetFrom=-1;
            }update();return;
        }
        if(choosingMove==2){
            if(button==2){choosingMove=0;choosingTarget=true;cursor=selected;}
            else if(button==64||button==128)moveCursor=(moveCursor+(button==64?3:1))%4;
            else if(button==1&&party.get(selected).moves[moveCursor]!=0)perform("use",party.get(selected),pendingItem,moveCursor,party.get(selected).moves[moveCursor]);
            update();return;
        }
        if(moving){
            if(button==2){if(moveFrom>=0)moveFrom=-1;else{moving=false;choosingMove=0;}}
            else if(button==64||button==128){int count=0;for(int id:party.get(selected).moves)if(id!=0)count++;moveCursor=Math.max(0,Math.min(count,moveCursor+(button==64?-1:1)));}
            else if(button==1||button==4){if(moveCursor>=4||party.get(selected).moves[moveCursor]==0){moving=false;choosingMove=0;moveFrom=-1;}else if(choosingMove!=0){PokemonRamReader.Mon mon=party.get(selected);perform(choosingMove==1?"teach":"use",mon,pendingItem,moveCursor,mon.moves[moveCursor]);}else if(moveFrom<0)moveFrom=moveCursor;else{perform("move",party.get(selected),0,moveFrom,moveCursor);moveFrom=-1;}}
            update();return;
        }
        if(options!=null){
            if(button==2)options=null;
            else if(button==64||button==128)optionRow=(optionRow+(button==64?options.length-1:1))%options.length;
            else if(button==1){String chosen=options[optionRow];options=null;if(sortMenu){sortMenu=false;if(!chosen.equals("Cancel")){sortOrder=optionRow;sortConfirm=true;options=new String[]{"Yes","No"};optionRow=0;}}else if(sortConfirm){sortConfirm=false;if(chosen.equals("Yes")){cursor=scroll=0;perform("sort",null,0,pocket,sortOrder);}}else command(chosen);}
            update();return;
        }
        if(mode.equals("Bag")||choosingItem){
            if(button==8&&bagDetail==0&&!choosingItem){sortMenu=true;options=new String[]{"Name","Type","Amount","Cancel"};optionRow=0;}
            else if(button==2&&bagDetail!=0){bagDetail=0;cursor=scroll=0;}
            else if((button==16||button==32||button==256||button==512)&&bagDetail==0){pocket=(pocket+((button==16||button==512)?1:2))%3;cursor=scroll=0;}
            else if(button==64||button==128){cursor=Math.max(0,Math.min(currentItems().size(),cursor+(button==64?-1:1)));adjustScroll();}
            else if(button==2&&choosingItem)choosingItem=false;
            else if(button==1&&cursor==currentItems().size()&&bagDetail!=0){bagDetail=0;cursor=scroll=0;}
            else if(button==1&&cursor<currentItems().size()){
                if(choosingItem){perform("give",party.get(targetFrom),currentItems().get(cursor).id,0,0);choosingItem=false;targetFrom=-1;}
                else{options=bagDetail==2?new String[]{"Use","Cancel"}:pocket==1&&bagDetail==0?new String[]{"Use","Register","Cancel"}:new String[]{"Use","Give","Toss","Cancel"};optionRow=0;}
            }
        }else if(selected>=0){
            if(button==2)selected=-1;
            else if(button==16||button==32||button==256||button==512)page=Math.max(0,Math.min(2,page+((button==32||button==256)?-1:1)));
            else if(button==1){if(page==0)selected=-1;else if(page==2){moving=true;moveCursor=0;moveFrom=-1;}}
            else if((button==64||button==128)&&!party.isEmpty())selected=(selected+(button==64?party.size()-1:1))%party.size();
        }else{
            if(button==64||button==128)cursor=Math.max(0,Math.min(party.size(),cursor+(button==64?-1:1)));
            else if(button==16||button==32){int wanted=cursor+(button==16?1:-1);if(wanted>=0&&wanted<party.size())cursor=wanted;}
            else if(button==1&&cursor<party.size()){options=new String[]{"Summary","Switch","Item","Cancel"};optionRow=0;}
        }
        update();
    }
    private void command(String chosen){
        chosen=chosen.toUpperCase(Locale.US);
        if(chosen.equals("SUMMARY")){selected=cursor;page=0;return;}
        if(chosen.equals("QUIT")||chosen.equals("CANCEL"))return;
        if(chosen.equals("SWITCH")){targetFrom=cursor;choosingTarget=true;return;}
        if(chosen.equals("ITEM")){targetFrom=cursor;options=new String[]{"Give","Take","Cancel"};optionRow=0;return;}
        if(!mode.equals("Bag")){
            if(chosen.equals("GIVE")){choosingItem=true;pocket=cursor=scroll=0;}
            else if(chosen.equals("TAKE"))perform("take",party.get(targetFrom),0,0,0);
            return;
        }
        if(mode.equals("Bag")&&cursor<currentItems().size()){
            PokemonRamReader.Item item=currentItems().get(cursor);
            if(chosen.equals("USE")&&(item.id==364||item.id==365)){bagDetail=item.id==365?1:2;cursor=scroll=0;return;}
            pendingItem=item.id;pendingAction=chosen.toLowerCase(Locale.US);
            bagCursor=cursor;bagScroll=scroll;
            if(chosen.equals("USE")&&bagDetail==2){pendingAction="teach";choosingTarget=true;cursor=0;}
            else if(chosen.equals("GIVE")||(chosen.equals("USE")&&item.id!=83&&item.id!=84&&item.id!=86)){choosingTarget=true;cursor=0;}
            else if(chosen.equals("TOSS")){tossStage=1;tossQuantity=1;tossMaximum=item.quantity;tossName=item.name;}
            else perform(pendingAction,null,item.id,0,0);
        }else result("This action is not available in the current game state.");
    }
    private void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second){lastAction=action;resultParty=mon!=null&&!action.equals("move")&&!action.equals("switch");if(resultParty)cursor=mon.slot;if(operations!=null)operations.perform(action,mon,item,first,second);else result("This action is not available in the current game state.");}
    private static int color(JSONArray values,int index,int fallback){JSONArray value=values==null?null:values.optJSONArray(index);return value==null?fallback:Color.argb(value.optInt(3,255),value.optInt(0),value.optInt(1),value.optInt(2));}
    private int[] style(int style){
        if(style==0){JSONArray colors=data.optJSONArray("bagTextColors");return new int[]{Color.TRANSPARENT,color(colors,1,Color.WHITE),color(colors,2,Color.GRAY),Color.TRANSPARENT};}
        if(style==1)return new int[]{Color.TRANSPARENT,Color.WHITE,Color.rgb(98,98,98),Color.TRANSPARENT};
        if(style==3)return new int[]{Color.TRANSPARENT,Color.rgb(82,164,255),Color.rgb(198,198,198),Color.TRANSPARENT};
        if(style==4){JSONArray colors=data.optJSONArray("bagTextColors");return new int[]{Color.TRANSPARENT,color(colors,2,Color.GRAY),color(colors,3,Color.LTGRAY),Color.TRANSPARENT};}
        if(style==5)return new int[]{Color.TRANSPARENT,Color.WHITE,Color.rgb(115,115,115),Color.TRANSPARENT};
        if(style==6||style==7){JSONArray all=data.optJSONArray("genderColors");JSONArray colors=all==null?null:all.optJSONArray(style==6?1:0);return new int[]{Color.TRANSPARENT,color(colors,0,Color.WHITE),color(colors,1,Color.GRAY),Color.TRANSPARENT};}
        if(style==8){JSONArray colors=data.optJSONArray("bagTextColors");return new int[]{Color.TRANSPARENT,color(colors,2,Color.GRAY),color(colors,3,Color.LTGRAY),Color.TRANSPARENT};}
        if(style>=9&&style<=13){JSONArray all=data.optJSONArray("summaryTextColors");JSONArray colors=all==null?null:all.optJSONArray(style-9);return new int[]{Color.TRANSPARENT,color(colors,0,Color.WHITE),color(colors,1,Color.GRAY),Color.TRANSPARENT};}
        return new int[]{Color.TRANSPARENT,Color.rgb(49,49,49),Color.rgb(198,198,198),Color.TRANSPARENT};
    }
    private Bitmap glyph(int code,boolean narrow,int style){
        String key=code+":"+narrow+":"+style;Bitmap value=glyphs.get(key);if(value!=null)return value;
        if(code>=512){JSONObject icon=data.optJSONArray("keypadIcons").optJSONObject(code-512);int tile=icon.optInt("tile"),width=icon.optInt("width"),height=icon.optInt("height");int[] pixels=new int[width*height],colors=style(style);
            for(int y=0;y<height;y++)for(int x=0;x<width;x++){int at=(tile+y/8*16+x/8)*32+(y&7)*4+(x&7)/2;int raw=(keypad[at]>>((x&1)*4))&15;if(raw<3)pixels[y*width+x]=colors[raw];else if(raw==4)pixels[y*width+x]=colors[2];}
            value=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);glyphs.put(key,value);return value;
        }
        byte[] font=narrow?small:normal;int stride=narrow?32:64,width=Math.min(narrow?8:16,(narrow?smallWidths:normalWidths)[code]&255),height=narrow?13:14;int[] pixels=new int[256],colors=style(style);
        for(int y=0;y<height;y++)for(int x=0;x<width;x++){int tile=(y/8)*(narrow?1:2)+x/8,at=code*stride+tile*16+(y&7)*2;int row=(font[at]&255)|((font[at+1]&255)<<8);pixels[y*16+x]=colors[(row>>((7-(x&7))*2))&3];}
        value=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);glyphs.put(key,value);return value;
    }
    private int code(String value){if(value.startsWith("<KEY")&&value.endsWith(">")){try{int id=Integer.parseInt(value.substring(4,value.length()-1));if(id>=0&&id<13)return 512+id;}catch(NumberFormatException invalid){}}return Math.max(0,Math.min(511,characters.optInt(value,0xAC)));}
    private int advance(int code,boolean narrow){return code>=512?data.optJSONArray("keypadIcons").optJSONObject(code-512).optInt("width"):(narrow?smallWidths:normalWidths)[code]&255;}
    private int width(String value,boolean narrow){
        int length=0;for(int i=0;i<value.length();i++){String symbol=value.substring(i,i+1);if(value.charAt(i)=='<'){int end=value.indexOf('>',i);if(end>=0){symbol=value.substring(i,end+1);i=end;}}length+=advance(code(symbol),narrow);}return length;
    }
    private void text(Canvas canvas,String value,int x,int y,int style,boolean narrow){
        int column=0,row=0;for(int i=0;i<value.length();i++){char c=value.charAt(i);if(c=='\n'){column=0;row+=16;continue;}String symbol=value.substring(i,i+1);if(c=='<'){int end=value.indexOf('>',i);if(end>=0){symbol=value.substring(i,end+1);i=end;}}int code=code(symbol);canvas.drawBitmap(glyph(code,narrow,style),x+column,y+row,paint);column+=advance(code,narrow);}
    }
    private void right(Canvas canvas,String value,int x,int y,int style,boolean narrow){text(canvas,value,x-width(value,narrow),y,style,narrow);}
    private String wrap(String value,int maximum){
        StringBuilder out=new StringBuilder();String line="";for(String word:value.replace('\n',' ').split(" ")){String candidate=line.isEmpty()?word:line+" "+word;if(width(candidate,false)>maximum&&!line.isEmpty()){out.append(line).append('\n');line=word;}else line=candidate;}return out.append(line).toString();
    }
    private void frame(Canvas canvas,int x,int y,int width,int height){
        frame(canvas,x,y,width,height,"window_frame.png");
    }
    private void frame(Canvas canvas,int x,int y,int width,int height,String asset){
        Bitmap original=picture(asset);if(original==null)return;
        for(int yy=0;yy<height;yy+=8)for(int xx=0;xx<width;xx+=8){int sx=xx==0?0:xx+8>=width?16:8,sy=yy==0?0:yy+8>=height?16:8;canvas.drawBitmap(original,new Rect(sx,sy,sx+8,sy+8),new Rect(x+xx,y+yy,x+xx+8,y+yy+8),paint);}
    }
    private void bag(Canvas canvas){
        if(bagDetail!=0){detailBag(canvas);return;}
        draw(canvas,"bag_background.png",0,0);draw(canvas,"bag_"+new int[]{2,3,1}[pocket]+".png",8,36);
        String[] labels={"Items","Key Items","Poké Balls"};String name=labels[pocket];text(canvas,name,44-width(name,false)/2,9,4,false);
        draw(canvas,"bag_arrow.png",65,64);
        List<PokemonRamReader.Item> inventory=currentItems();
        for(int row=0;row<7;row++){
            int index=scroll+row;if(index>inventory.size())break;int y=10+row*16;
            if(index==cursor)text(canvas,"▶",89,y,0,false);
            if(index==inventory.size()){text(canvas,"Cancel",97,y,0,false);continue;}
            PokemonRamReader.Item item=inventory.get(index);JSONObject record=items.optJSONObject(Integer.toString(item.id));String itemName=record==null?item.name:record.optString("name",item.name);
            int clipped=canvas.save();canvas.clipRect(97,y,198,y+16);text(canvas,itemName,97,y,pocket==1&&(item.id==364||item.id==365)?3:0,false);canvas.restoreToCount(clipped);
            if(pocket!=1){text(canvas,"×",198,y,0,true);right(canvas,Integer.toString(item.quantity),221,y,0,true);}
        }
        if(cursor<inventory.size()){
            PokemonRamReader.Item item=inventory.get(cursor);JSONObject record=items.optJSONObject(Integer.toString(item.id));
            draw(canvas,"items/"+item.id+".png",8,124);
            if(record!=null&&options==null&&tossStage==0&&message.isEmpty()){int clipped=canvas.save();canvas.clipRect(40,112,232,160);String[] lines=record.optString("description").split("\n",-1);for(int line=0;line<lines.length;line++)text(canvas,lines[line],40,115+line*14,0,false);canvas.restoreToCount(clipped);}
        }else text(canvas,"Close the Bag.",40,115,0,false);
    }
    private boolean compatible(PokemonRamReader.Mon mon,JSONObject item){
        if(mon.egg||item==null)return false;int number=item.optInt("tmNumber")-1;JSONArray bytes=data.optJSONObject("tmCompatibility").optJSONArray(Integer.toString(mon.species));return number>=0&&number<128&&bytes!=null&&(bytes.optInt(number/8)&(1<<(number%8)))!=0;
    }
    private void detailBag(Canvas canvas){
        boolean tm=bagDetail==2;draw(canvas,tm?"tm_background.png":"berry_background.png",0,0);
        String title=tm?"TM Case":"Berry Pouch";text(canvas,title,(tm?55:44)-width(title,false)/2,9,4,false);
        if(tm){for(int n=0;n<party.size();n++)draw(canvas,"tm_icons/"+party.get(n).species+"-0.png",1+n%3*35,27+n/3*36);}else draw(canvas,"berry_pouch.png",8,44);
        List<PokemonRamReader.Item> inventory=currentItems();int left=tm?112:89,nameX=tm?120:97;
        for(int row=0;row<6;row++){
            int index=scroll+row;if(index>inventory.size())break;int y=10+row*16;
            if(index==cursor)text(canvas,"▶",left,y,0,false);
            if(index==inventory.size()){text(canvas,"Close",nameX,y,0,false);continue;}
            PokemonRamReader.Item item=inventory.get(index);JSONObject record=items.optJSONObject(Integer.toString(item.id));String label=record==null?item.name:record.optString("name");
            if(tm&&record!=null){JSONObject move=moves.optJSONObject(Integer.toString(record.optInt("move")));label=label.substring(2)+" "+(move==null?"?":move.optString("name"));}
            else label=String.format(Locale.US,"%02d ",item.id-132)+label;
            label="<NO>"+label;
            int clip=canvas.save();canvas.clipRect(nameX,y,tm?240:198,y+16);text(canvas,label,nameX,y,0,false);canvas.restoreToCount(clip);
            if(!tm){text(canvas,"×",198,y,0,true);right(canvas,Integer.toString(item.quantity),221,y,0,true);}
        }
        if(cursor<inventory.size()){
            PokemonRamReader.Item item=inventory.get(cursor);JSONObject record=items.optJSONObject(Integer.toString(item.id));
            if(!tm)draw(canvas,"items/"+item.id+".png",8,131);
            if(options==null&&tossStage==0&&message.isEmpty()&&record!=null){
                String desc=record.optString("description");int x=40,y=131,spacing=14;
                if(tm){JSONObject move=moves.optJSONObject(Integer.toString(record.optInt("move")));if(move!=null){draw(canvas,"types/"+move.optInt("type")+".png",11,104);draw(canvas,"category_"+move.optInt("category")+".png",57,104);right(canvas,move.optInt("power")==0?"---":Integer.toString(move.optInt("power")),81,116,2,false);right(canvas,move.optInt("accuracy")==0?"---":Integer.toString(move.optInt("accuracy")),81,128,2,false);right(canvas,Integer.toString(move.optInt("pp")),81,140,2,false);}text(canvas,"POWER",14,117,2,true);text(canvas,"ACCURACY",9,129,2,true);text(canvas,"PP",25,141,2,true);x=97;y=102;spacing=14;}
                String[] lines=desc.split("\n",-1);for(int n=0;n<lines.length;n++)text(canvas,lines[n],x,y+n*spacing,0,false);
            }
        }
    }
    private void party(Canvas canvas){
        draw(canvas,"party_background.png",0,0);
        for(int slot=0;slot<6;slot++){int x=(slot&1)==0?8:120,y=(slot/2)*40+((slot&1)==0?0:8);draw(canvas,"party_empty.png",x,y);}
        for(int slot=0;slot<party.size()&&slot<6;slot++){
            PokemonRamReader.Mon mon=party.get(slot);int x=(slot&1)==0?8:120,y=(slot/2)*40+((slot&1)==0?0:8);
            draw(canvas,slot==cursor?"party_selected.png":"party_unselected.png",x,y);draw(canvas,"party_ball_"+(slot==cursor?1:0)+".png",x,y);
            draw(canvas,"icons/"+(mon.egg?252:mon.species)+"-1.png",x+((slot&1)==0?10:6),y-((slot&1)==0?3:4));text(canvas,mon.egg?"Egg":mon.name,x+40,y+5,5,true);
            if(mon.heldItem!=0)draw(canvas,mon.heldItem>=121&&mon.heldItem<=132?"held_mail.png":"held_item.png",x+22,y+20);
            String condition=mon.hp==0?"faint":(mon.status&7)!=0?"sleep":(mon.status&0x88)!=0?"poison":(mon.status&16)!=0?"burn":(mon.status&32)!=0?"freeze":(mon.status&64)!=0?"paralysis":"";
            if(!mon.egg){if(condition.isEmpty())text(canvas,"<LV>"+mon.level,x+5,y+25,5,true);else draw(canvas,"status/"+condition+".png",x+2,y+29);
            if(mon.gender==0)text(canvas,"♂",x+98,y+5,7,true);else if(mon.gender==254)text(canvas,"♀",x+98,y+5,6,true);}
            if(choosingTarget&&pendingAction.equals("teach")){JSONObject tm=items.optJSONObject(Integer.toString(pendingItem));boolean known=false;for(int move:mon.moves)if(move==tm.optInt("move"))known=true;text(canvas,known?"LEARNED":compatible(mon,tm)?"ABLE!":"NOT ABLE!",x+40,y+25,5,true);}else if(!mon.egg){right(canvas,mon.hp+"/ "+mon.maxHp,x+94,y+25,5,true);hp(canvas,mon,x+56,y+22,48,3);}
        }
        frame(canvas,0,128,choosingMove==2?136:184,32,"plain_frame.png");text(canvas,choosingMove==2?"Restore which move?":choosingTarget?(targetFrom>=0?"Move to where?":pendingAction.equals("teach")?"Teach which Pokémon?":"Use on which Pokémon?"):options!=null?"Do what with this <PK><MN>?":"Choose a Pokémon.",8,138,8,false);draw(canvas,"party_ball_0.png",182,132);text(canvas,"Cancel",204,137,5,true);
    }
    private void hp(Canvas canvas,PokemonRamReader.Mon mon,int x,int y,int width,int height){
        if(mon.maxHp<=0)return;JSONArray all=data.optJSONArray("healthColors");int state=mon.hp*5<=mon.maxHp?2:mon.hp*2<=mon.maxHp?1:0;JSONArray colors=all==null?null:all.optJSONArray(state);int low=color(colors,0,Color.rgb(98,255,98)),top=color(colors,1,Color.rgb(24,197,32));
        paint.setColor(Color.rgb(115,115,115));canvas.drawRect(x,y,x+width,y+height,paint);paint.setColor(Color.rgb(32,32,32));canvas.drawRect(x,y,x+width,y+1,paint);int length=mon.hp<=0?0:Math.max(1,width*mon.hp/mon.maxHp);paint.setColor(low);canvas.drawRect(x,y+1,x+length,y+height,paint);paint.setColor(top);canvas.drawRect(x,y,x+length,y+1,paint);
    }
    private void summary(Canvas canvas){
        if(selected<0||selected>=party.size())return;PokemonRamReader.Mon mon=party.get(selected);String label=page==0?"info":page==1?"skills":"moves";
        if(moving){moveDetail(canvas,mon);return;}
        if(picture("summary_"+label+".png")==null){draw(canvas,"summary_info.png",0,0);frame(canvas,0,112,240,48);text(canvas,"This original page is still\nbeing verified.",8,120,2,false);return;}
        draw(canvas,"summary_"+label+".png",0,0);text(canvas,page==0?"Pokémon Info":page==1?"Pokémon Skills":"Known Moves",4,1,9,false);
        if(page==0){text(canvas,"<KEY9>",165,0,9,true);text(canvas,"Page",173,0,9,true);text(canvas,"<KEY0>Cancel",198,0,9,true);}
        else if(page==1){text(canvas,"<KEY11>",208,0,9,true);text(canvas,"Page",216,0,9,true);}
        else{text(canvas,"<KEY8>",166,0,9,true);text(canvas,"Page",174,0,9,true);text(canvas,"<KEY0>Detail",199,0,9,true);}
        text(canvas,mon.name,164,18,10,false);text(canvas,"<LV>"+mon.level,164,30,10,false);draw(canvas,(mon.shiny?"front_shiny/":"front/")+mon.species+".png",172,44);
        if(mon.ball>=0&&mon.ball<28)draw(canvas,"balls/"+mon.ball+"-0.png",225,30);
        if(mon.friendship>=80){int heart=mon.friendship>=255?0:mon.friendship>=220?1:mon.friendship>=180?2:mon.friendship>=130?3:4;draw(canvas,"friendship/"+heart+".png",151,22);}
        if(mon.gender==0)text(canvas,"♂",216,30,3,false);else if(mon.gender==254)text(canvas,"♀",216,30,2,false);
        if(page==0){
            // National numbering is supplied by the matching catalog only.
            // Use internal IDs for artwork lookups and RAM access.
            JSONObject numbers=data.optJSONObject("nationalNumbers");int national=numbers==null?0:numbers.optInt(Integer.toString(mon.species));
            if(national>0)text(canvas,String.format(Locale.US,"%03d",national),68,24,11,false);
            text(canvas,data.optJSONObject("speciesNames").optString(Integer.toString(mon.species),mon.name),68,36,11,false);
            if(mon.type1>=0)draw(canvas,"types/"+mon.type1+".png",67,49);if(mon.type2!=mon.type1&&mon.type2>=0)draw(canvas,"types/"+mon.type2+".png",101,49);
            text(canvas,mon.ot,68,60,mon.otGender==0?12:13,false);text(canvas,String.format(Locale.US,"%05d",mon.trainerId),68,72,11,false);JSONObject held=items.optJSONObject(Integer.toString(mon.heldItem));text(canvas,mon.heldItem==0?"None":held==null?mon.held:held.optString("name"),68,84,11,false);
            String[] natures={"Hardy","Lonely","Brave","Adamant","Naughty","Bold","Docile","Relaxed","Impish","Lax","Timid","Hasty","Serious","Jolly","Naive","Modest","Mild","Quiet","Bashful","Rash","Calm","Gentle","Sassy","Careful","Quirky"};
            if(mon.nature>=0&&mon.nature<natures.length)text(canvas,natures[mon.nature]+" nature.",20,108,11,false);
            JSONObject locations=data.optJSONObject("locations");String location=locations==null?"":locations.optString(Integer.toString(mon.metLocation));if(!location.isEmpty())text(canvas,"Met in "+location+" at <LV> "+mon.metLevel+".",20,120,11,false);
        }else if(page==1){
            right(canvas,mon.hp+"/"+mon.maxHp,123,16,11,false);summaryBars(canvas,mon);
            int[] values={mon.attack,mon.defense,mon.spAttack,mon.spDefense,mon.speed},indices={0,1,3,4,2};for(int i=0;i<5;i++){int style=11;if(mon.nature>=0&&mon.nature<25&&mon.nature/5!=mon.nature%5){if(indices[i]==mon.nature/5)style=13;else if(indices[i]==mon.nature%5)style=12;}right(canvas,Integer.toString(values[i]),111,36+i*12,style,false);}
            int clipped=canvas.save();canvas.clipRect(64,104,144,120);text(canvas,Integer.toString(mon.experience),65,108,11,false);right(canvas,Integer.toString(Math.max(0,mon.experienceNextLevel-mon.experience)),145,108,11,false);canvas.restoreToCount(clipped);
            JSONObject ability=abilities.optJSONObject(Integer.toString(mon.ability));if(ability!=null){text(canvas,ability.optString("name"),28,122,11,false);text(canvas,ability.optString("description"),28,136,11,false);}
        }else{
            for(int slot=0;slot<4;slot++){int id=mon.moves[slot],y=21+slot*28;JSONObject move=moves.optJSONObject(Integer.toString(id));text(canvas,id==0?"-":move==null?"?":move.optString("name"),43,y,9,false);text(canvas,"PP",66,y+11,9,true);if(id==0)text(canvas,"--",77,y+11,9,false);else{right(canvas,mon.pp[slot]+"/"+mon.maxPp[slot],108,y+11,9,false);if(move!=null)draw(canvas,"types/"+move.optInt("type")+".png",8,y-2);}}
            if(moving)text(canvas,"▶",34,21+moveCursor*28,9,false);
        }
    }
    private void moveDetail(Canvas canvas,PokemonRamReader.Mon mon){
        draw(canvas,"summary_detail.png",0,0);text(canvas,"Known Moves",4,1,9,false);
        text(canvas,"<KEY8>Pick",166,0,9,true);text(canvas,"<KEY0>"+(choosingMove==1?"Forget":choosingMove==2?"Use":"Switch"),199,0,9,true);
        draw(canvas,"icons/"+mon.species+"-1.png",132,20);text(canvas,mon.name,164,18,10,false);
        if(mon.type1>=0)draw(canvas,"types/"+mon.type1+".png",176,32);if(mon.type2!=mon.type1&&mon.type2>=0)draw(canvas,"types/"+mon.type2+".png",208,32);
        for(int slot=0;slot<4;slot++){
            int id=mon.moves[slot],y=21+slot*28;JSONObject move=moves.optJSONObject(Integer.toString(id));
            text(canvas,id==0?"-":move==null?"?":move.optString("name"),43,y,9,false);text(canvas,"PP",66,y+11,9,true);
            if(id==0)text(canvas,"--",77,y+11,9,false);else{right(canvas,mon.pp[slot]+"/"+mon.maxPp[slot],108,y+11,9,false);if(move!=null)draw(canvas,"types/"+move.optInt("type")+".png",8,y-2);}
        }
        text(canvas,"Cancel",43,137,9,false);
        int count=0;for(int id:mon.moves)if(id!=0)count++;int row=moveCursor<count?moveCursor:4;
        draw(canvas,"move_cursor_left_"+(moveFrom>=0?1:0)+".png",0,18+row*28);draw(canvas,"move_cursor_right_"+(moveFrom>=0?1:0)+".png",64,18+row*28);
        if(moveFrom>=0&&moveFrom!=moveCursor){draw(canvas,"move_cursor_left_1.png",0,18+moveFrom*28);draw(canvas,"move_cursor_right_1.png",64,18+moveFrom*28);}
        if(moveCursor<count){JSONObject move=moves.optJSONObject(Integer.toString(mon.moves[moveCursor]));if(move!=null){
            draw(canvas,"category_"+move.optInt("category")+".png",208,48);
            right(canvas,move.optInt("power")==0?"---":Integer.toString(move.optInt("power")),212,61,11,false);
            right(canvas,move.optInt("accuracy")==0?"---":Integer.toString(move.optInt("accuracy")),212,75,11,false);
            String[] lines=move.optString("description").split("\n",-1);int clip=canvas.save();canvas.clipRect(120,88,240,160);for(int n=0;n<lines.length;n++)text(canvas,lines[n],122,88+n*12,11,false);canvas.restoreToCount(clip);
        }}
    }
    private void summaryBars(Canvas canvas,PokemonRamReader.Mon mon){
        int state=mon.hp*5<=mon.maxHp?2:mon.hp*2<=mon.maxHp?1:0;
        String base="summary_hp/"+state+"-";draw(canvas,base+9+".png",66,29);draw(canvas,base+10+".png",74,29);
        int amount=nativeBar(mon.hp,mon.maxHp,6,6);
        for(int tile=0;tile<6;tile++)draw(canvas,base+Math.max(0,Math.min(8,amount-tile*8))+".png",82+tile*8,29);draw(canvas,base+11+".png",130,29);
        draw(canvas,"summary_exp/9.png",135,120);draw(canvas,"summary_exp/10.png",143,120);
        int span=mon.experienceNextLevel-mon.experienceAtLevel;amount=mon.level>99?0:nativeBar(mon.experience-mon.experienceAtLevel,span,8,8);
        for(int tile=0;tile<8;tile++)draw(canvas,"summary_exp/"+Math.max(0,Math.min(8,amount-tile*8))+".png",151+tile*8,120);draw(canvas,"summary_exp/11.png",215,120);
    }
    private static int nativeBar(int value,int maximum,int segments,int partialScale){
        if(value<=0||maximum<=0)return 0;if(value>=maximum)return segments*8;
        long step=maximum*4L/segments;if(step<=0)return 0;long scaled=value*4L,full=(scaled-1)/step,remainder=scaled-full*step;
        return (int)Math.min(segments*8,full*8+remainder*partialScale/step);
    }
    private void overlays(Canvas canvas){
        if(choosingMove==2){frame(canvas,136,80,104,80);PokemonRamReader.Mon mon=party.get(selected);for(int n=0;n<4;n++){JSONObject move=moves.optJSONObject(Integer.toString(mon.moves[n]));text(canvas,move==null?"-":move.optString("name"),152,88+n*16,2,false);}text(canvas,"▶",144,88+moveCursor*16,2,false);}
        if(tossStage!=0){
            int width=tossStage==1?136:128;
            bagMessage(canvas,44,112,width,40,tossStage==1?"Toss out how many\n"+tossName+"(s)?":"Throw away "+tossQuantity+" of\nthis item?");
            if(tossStage==1){frame(canvas,184,112,56,40);text(canvas,"×"+String.format(Locale.US,"%03d",tossQuantity),196,132,2,false);draw(canvas,"quantity_up.png",204,112);draw(canvas,"quantity_down.png",204,144);}
            else{frame(canvas,176,112,64,40);text(canvas,"Yes",192,120,2,false);text(canvas,"No",192,136,2,false);text(canvas,"▶",184,120+tossRow*16,2,false);}
        }
        if(options!=null){
            int width=mode.equals("Bag")?72:88,x=240-width,height=options.length*16+16,y=160-height;
            frame(canvas,x,y,width,height);
            for(int row=0;row<options.length;row++)text(canvas,options[row],x+16,y+8+row*16,2,false);
            text(canvas,"▶",x+8,y+8+optionRow*16,2,false);
            if(sortMenu||sortConfirm){String[] labels={"name","type","amount"};bagMessage(canvas,44,112,sortConfirm?136:120,40,sortConfirm?"Sort items by\n"+labels[sortOrder]+"?":"Sort this pocket's\nitems how?");}
            else if(mode.equals("Bag")&&cursor<currentItems().size()){
                PokemonRamReader.Item item=currentItems().get(cursor);JSONObject record=items.optJSONObject(Integer.toString(item.id));
                String name=record==null?item.name:record.optString("name",item.name);
                bagMessage(canvas,44,112,120,40,name+" is\nselected.");
            }
        }
        if(!message.isEmpty()){frame(canvas,0,112,240,48);text(canvas,message,8,120,2,false);}
    }
    private void bagMessage(Canvas canvas,int x,int y,int width,int height,String value){paint.setColor(Color.rgb(213,213,205));canvas.drawRect(x,y,x+width,y+height,paint);paint.setColor(Color.rgb(255,251,255));canvas.drawRect(x+1,y+1,x+width-1,y+height-1,paint);text(canvas,value,x+4,y+8,2,false);}
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);Canvas nativeCanvas=new Canvas(image);nativeCanvas.drawColor(Color.rgb(2,7,17));
        if(!ready){frame(nativeCanvas,0,56,240,48);text(nativeCanvas,unavailable.isEmpty()?"Waiting for game RAM...":unavailable,8,64,2,false);}
        else if(resultParty||choosingTarget||choosingMove==2)party(nativeCanvas);else if(moving)summary(nativeCanvas);else if(mode.equals("Bag")||choosingItem)bag(nativeCanvas);else if(selected>=0)summary(nativeCanvas);else party(nativeCanvas);
        overlays(nativeCanvas);float scale=Math.min(getWidth()/240f,getHeight()/160f);screen.set((getWidth()-240*scale)/2,(getHeight()-160*scale)/2,(getWidth()+240*scale)/2,(getHeight()+160*scale)/2);canvas.drawBitmap(image,null,screen,paint);
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();downTime=event.getEventTime();touching=screen.contains(downX,downY);return touching;}
        if(event.getActionMasked()==MotionEvent.ACTION_CANCEL){touching=false;return true;}
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return touching;
        if(!touching||screen.isEmpty())return false;touching=false;
        float x=(event.getX()-screen.left)*240/screen.width(),y=(event.getY()-screen.top)*160/screen.height(),dx=(event.getX()-downX)*240/screen.width(),dy=(event.getY()-downY)*160/screen.height();
        if(Math.abs(dx)>16&&Math.abs(dx)>Math.abs(dy)*1.25f){button(dx<0?16:32);return true;}
        if(Math.abs(dy)>16&&Math.abs(dy)>Math.abs(dx)*1.25f){button(dy<0?128:64);return true;}
        if(event.getEventTime()-downTime>=500){button(2);return true;}
        if(!message.isEmpty()){button(1);return true;}
        if(choosingMove==2){if(x>=136&&y>=80){moveCursor=Math.max(0,Math.min(3,(int)(y-88)/16));button(1);}else button(2);return true;}
        if(tossStage!=0){if(tossStage==1){if(x>=184&&y<128)button(64);else if(x>=184&&y>=144)button(128);else button(1);}else if(x>=176&&y>=112){tossRow=y<136?0:1;button(1);}return true;}
        if(options!=null){int left=mode.equals("Bag")?168:152,top=160-(options.length*16+16);if(x>=left&&y>=top&&y<160){optionRow=Math.max(0,Math.min(options.length-1,(int)(y-top-8)/16));button(1);}return true;}
        if(choosingTarget){if(y<128){int slot=(int)(y-((x<120)?0:8))/40*2+(x<120?0:1);if(slot>=0&&slot<party.size()){cursor=slot;button(1);}}else button(2);return true;}
        if(moving){if(y<16&&x>=199)button(1);else if(x<120&&y>=18&&y<130){moveCursor=Math.max(0,Math.min(3,(int)(y-18)/28));button(1);}else if(x<120&&y>=130)button(2);return true;}
        if(mode.equals("Bag")||choosingItem){
            if(bagDetail==0&&x<54&&y>=24&&y<36){button(8);return true;}
            if(x<80){button(x<40?32:16);return true;}
            if(y>=10&&y<(bagDetail==0?112:106)){cursor=Math.min(currentItems().size(),scroll+(int)(y-10)/16);button(1);}
        }else if(selected>=0){
            if(y<16){if(x>=100&&x<148)page=(int)(x-100)/16;else if(page==0&&x>=198)button(1);else if(page==0&&x>=165)button(16);else if(page==1&&x>=208)button(x<212?32:16);else if(page==2&&x>=199)button(1);else if(page==2&&x>=166)button(32);}
            else if(page==2&&x<120&&y>=18&&y<130)button(1);
        }
        else if(y<128){int slot=(int)(y-((x<120)?0:8))/40*2+(x<120?0:1);if(slot>=0&&slot<party.size()){cursor=slot;button(1);}}
        performClick();update();return true;
    }
    @Override public boolean performClick(){return super.performClick();}
}
