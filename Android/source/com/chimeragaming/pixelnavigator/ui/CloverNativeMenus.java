package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/** Clover's original GBA menu layers with live party and inventory values. */
public final class CloverNativeMenus extends View {
    private static final String BASE="games/pokemon_clover/hud/native/";
    private static final int WHITE=Color.WHITE, DARK=0xff6a6a83, PURPLE=0xffacace6;
    private static final int INK=0xff414141;
    private static final String[] NATURES={"Hardy","Lonely","Brave","Adamant","Naughty","Bold","Docile","Relaxed","Impish","Lax","Timid","Hasty","Serious","Jolly","Naive","Modest","Mild","Quiet","Bashful","Rash","Calm","Gentle","Sassy","Careful","Quirky"};
    private static final String[] TYPES={"NORMAL","FIGHT","FLYING","POISON","GROUND","ROCK","BUG","GHOST","STEEL","???","FIRE","WATER","GRASS","ELECTR","PSYCHIC","ICE","DRAGON","DARK"};
    private final Map<String,Bitmap> pictures=new HashMap<>();
    private final Map<String,Bitmap> glyphs=new HashMap<>();
    private final Paint paint=new Paint();
    private final Bitmap frame=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final RectF destination=new RectF();
    private final Runnable changed;
    private final byte[] font,widths,smallFont,smallWidths;
    private final JSONObject characters,moves,moveTypes,abilities;
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private List<PokemonRamReader.Mon> party=Collections.emptyList();
    private String mode="Bag";
    private int pocket,cursor,scroll,selected=-1,page=-1,moveCursor,moveFrom=-1,contextKind,contextRow,pendingItem,pendingUse,targetSlot=-1,switchFrom=-1,registeredItem,tossStage,tossQuantity,tossMaximum,tossRow;
    private String tossName="";
    private boolean moveDetail;
    private String message="";
    private float downX,downY;
    private long downAt;
    private boolean bagReady,partyReady;
    public interface Operations {void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second);}
    private Operations operations;

    public CloverNativeMenus(Context context,Runnable changed)throws Exception {
        super(context);this.changed=changed;
        for(String name:new String[]{"bag_background.png","bag_sprite_items.png","bag_sprite_balls.png","bag_sprite_key_open.png","bag_title_key.png","bag_title_balls.png","bag_arrow_left.png","bag_arrow_right.png","bag_back.png","bag_items_text.png","bag_cancel_text.png","bag_close_text.png","bag_key_action_frame.png","bag_key_action_prompt.png","berry_background.png","berry_title.png","berry_sprite.png","party_background.png","party_frames.png","party_icon_sample.png","party_cancel_ball.png","party_action_frame.png","party_action_prompt.png","summary_info_base.png","summary_skills_base.png","summary_moves_base.png","summary_ball.png","summary_shiny.png","summary_water_type.png"})picture(name);
        font=asset("font_normal.bin");widths=asset("width_normal.bin");smallFont=asset("font_small.bin");smallWidths=asset("width_small.bin");characters=new JSONObject(new String(asset("font_map.json"),"UTF-8"));
        moves=new JSONObject(new String(asset("moves.json"),"UTF-8"));moveTypes=new JSONObject(new String(asset("move_types.json"),"UTF-8"));abilities=new JSONObject(new String(asset("abilities.json"),"UTF-8"));
        if(font.length!=32768||widths.length!=512||smallFont.length!=16384||smallWidths.length!=512)throw new IllegalStateException("Clover native font is incomplete");
        paint.setFilterBitmap(false);paint.setAntiAlias(false);setContentDescription("Clover Bag and Party menus");
    }
    private byte[] asset(String name)throws Exception {
        try(InputStream input=PokemonBundleInput.open(getContext().getAssets(),BASE+name)){
            ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] bytes=new byte[4096];for(int n;(n=input.read(bytes))!=-1;)output.write(bytes,0,n);
            return output.toByteArray();
        }
    }
    private Bitmap picture(String name)throws Exception {
        Bitmap result=pictures.get(name);if(result!=null)return result;
        byte[] data=asset(name);result=BitmapFactory.decodeByteArray(data,0,data.length);
        if(result==null)throw new IllegalStateException("Clover menu asset unavailable: "+name);
        pictures.put(name,result);return result;
    }
    private void draw(Canvas canvas,String name,int x,int y){try{canvas.drawBitmap(picture(name),x,y,paint);}catch(Exception unavailable){}}
    public void operations(Operations value){operations=value;}
    public void result(String value){message=value;contextKind=0;tossStage=0;moveFrom=-1;moveDetail=false;if(pendingUse!=0){mode="Bag";selected=-1;page=-1;}pendingItem=pendingUse=0;targetSlot=-1;switchFrom=-1;update();}
    public void show(String value,int slot){mode=value;selected=slot;page=slot>=0?0:-1;moveDetail=false;contextKind=0;moveFrom=-1;message="";targetSlot=-1;pendingItem=pendingUse=0;switchFrom=-1;tossStage=0;cursor=slot>=0?slot:0;scroll=0;update();}
    public void registeredItem(int value){if(registeredItem!=value){registeredItem=value;update();}}
    public void bag(List<PokemonRamReader.Pocket> value){if(value==null)return;pockets=value;bagReady=true;if(pocket>=pockets.size())pocket=0;cursor=Math.min(cursor,items().size());scroll=Math.min(scroll,cursor);update();}
    public void party(List<PokemonRamReader.Mon> value){if(value==null)return;party=value;partyReady=true;if(selected>=party.size()){selected=-1;page=-1;moveDetail=false;}update();}
    public void waiting(){update();}
    private void update(){invalidate();if(changed!=null)changed.run();}
    private void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second){if(operations!=null)operations.perform(action,mon,item,first,second);else result("This action is unavailable.");}
    private List<PokemonRamReader.Item> items(){return pockets.isEmpty()?Collections.<PokemonRamReader.Item>emptyList():pockets.get(pocket).items;}
    private boolean containerItem(){return pocket==1&&cursor<items().size()&&(items().get(cursor).id==364||items().get(cursor).id==365);}
    private static boolean targetItem(int id){return id>=13&&id<=38||id>=133&&id<=142;}
    private static boolean moveItem(int id){return id==34||id==35||id==138;}
    private String[] contextOptions(){
        if(contextKind==1)return party.size()>1?new String[]{"Summary","Switch","Item","Cancel"}:new String[]{"Summary","Item","Cancel"};
        if(contextKind==2)return new String[]{"Give","Take","Cancel"};
        if(contextKind==4)return new String[]{containerItem()?"Open":"Use",cursor<items().size()&&items().get(cursor).id==registeredItem?"Deselect":"Register","Cancel"};
        if(pocket==2||pocket==4&&cursor<items().size()&&!targetItem(items().get(cursor).id))return new String[]{"Give","Toss","Cancel"};
        return new String[]{"Use","Give","Toss","Cancel"};
    }
    private void contextAction(){
        String chosen=contextOptions()[contextRow];contextKind=0;contextRow=0;
        if(chosen.equals("Cancel")){if(page<0)selected=-1;update();return;}
        if(chosen.equals("Summary")){page=0;update();return;}
        if(chosen.equals("Switch")){switchFrom=selected;selected=-1;page=-1;update();return;}
        if(chosen.equals("Item")){contextKind=2;update();return;}
        if(chosen.equals("Open")&&pocket==1&&cursor<items().size()){
            int id=items().get(cursor).id;
            if(id==364||id==365){pocket=id==364?3:4;cursor=scroll=0;update();return;}
        }
        if(chosen.equals("Register")||chosen.equals("Deselect")){if(cursor<items().size())perform("register",null,items().get(cursor).id,0,0);return;}
        if(chosen.equals("Toss")){
            if(cursor<items().size()){PokemonRamReader.Item item=items().get(cursor);tossName=item.name;tossQuantity=1;tossMaximum=item.quantity;tossStage=1;tossRow=0;update();}return;
        }
        if(chosen.equals("Use")){
            if(cursor>=items().size())return;int id=items().get(cursor).id;
            if(!targetItem(id)){result("Use this item in the game.");return;}
            pendingUse=id;mode="Party";selected=-1;page=-1;cursor=0;update();return;
        }
        if(chosen.equals("Take")){if(selected>=0&&selected<party.size())perform("take",party.get(selected),0,0,0);return;}
        if(chosen.equals("Give")){
            if(mode.equals("Bag")){if(cursor>=items().size())return;pendingItem=items().get(cursor).id;targetSlot=-1;mode="Party";selected=-1;page=-1;cursor=0;}
            else{targetSlot=selected;mode="Bag";selected=-1;page=-1;cursor=scroll=0;pocket=0;}
            update();
        }
    }
    public void button(int button){
        if(!message.isEmpty()){if(button==1||button==2)message="";update();return;}
        if(tossStage!=0){
            if(button==2)tossStage=0;
            else if(tossStage==1){
                if(button==64||button==128||button==16||button==32){int step=button==16?10:button==32?-10:button==64?1:-1;tossQuantity=Math.max(1,Math.min(tossMaximum,tossQuantity+step));}
                else if(button==1){tossStage=2;tossRow=0;}
            }else if(button==64||button==128)tossRow=1-tossRow;
            else if(button==1){tossStage=0;if(tossRow==0&&cursor<items().size())perform("toss",null,items().get(cursor).id,tossQuantity,tossMaximum);}
            update();return;
        }
        if(contextKind!=0){
            if(button==2){contextKind=0;if(page<0&&mode.equals("Party"))selected=-1;}
            else if(button==64||button==128)contextRow=(contextRow+(button==64?contextOptions().length-1:1))%contextOptions().length;
            else if(button==1)contextAction();update();return;
        }
        if(mode.equals("Bag")){
            if(button==16||button==32){if(pocket<3){pocket=Math.max(0,Math.min(Math.min(2,pockets.size()-1),pocket+(button==16?1:-1)));cursor=scroll=0;}}
            else if(button==64||button==128){cursor=Math.max(0,Math.min(items().size(),cursor+(button==64?-1:1)));if(cursor<scroll)scroll=cursor;if(cursor>=scroll+7)scroll=cursor-6;}
            else if(button==1&&cursor<items().size()){
                int id=items().get(cursor).id;
                if(pocket==1){contextKind=4;contextRow=0;}
                else if(targetSlot>=0&&targetSlot<party.size())perform("give",party.get(targetSlot),id,0,0);
                else{contextKind=3;contextRow=0;}
            }
            else if(button==1&&cursor==items().size()&&pocket>=3){pocket=1;cursor=scroll=0;}
            else if(button==2&&pocket>=3){pocket=1;cursor=scroll=0;}
            else if(button==2&&targetSlot>=0){mode="Party";selected=targetSlot;page=-1;contextKind=2;targetSlot=-1;}
        }else if(selected>=0){
            if(page<0){if(button==2)selected=-1;else if(button==1){contextKind=1;contextRow=0;}}
            else if(button==2){if(pendingUse!=0){selected=-1;page=-1;}else if(moveDetail)moveDetail=false;else{selected=-1;page=-1;moveFrom=-1;}}
            else if(button==16||button==32||button==256||button==512){if(moveDetail)moveDetail=false;else page=Math.max(0,Math.min(2,page+(button==16||button==512?1:-1)));}
            else if(button==64||button==128){if(moveDetail||pendingUse!=0)moveCursor=Math.max(0,Math.min(3,moveCursor+(button==64?-1:1)));else if(!party.isEmpty())selected=(selected+(button==64?party.size()-1:1))%party.size();}
            else if(button==1&&pendingUse!=0&&page==2)perform("use",party.get(selected),pendingUse,moveCursor,0);
            else if(button==4&&page==2){if(moveFrom<0)moveFrom=moveCursor;else if(moveFrom!=moveCursor)perform("move",party.get(selected),0,moveFrom,moveCursor);else moveFrom=-1;}
            else if(button==1&&page==2){if(moveFrom>=0&&moveFrom!=moveCursor)perform("move",party.get(selected),0,moveFrom,moveCursor);else{moveDetail=!moveDetail;moveCursor=0;}}
        }
        else if(button==2&&pendingUse!=0){pendingUse=0;mode="Bag";selected=-1;page=-1;}
        else if(button==2&&switchFrom>=0){switchFrom=-1;}
        else if(button==16||button==32||button==64||button==128){cursor=Math.max(0,Math.min(party.size(),cursor+(button==16||button==64?-1:1)));}
        else if(button==1&&cursor<party.size()){
            if(pendingUse>0){if(moveItem(pendingUse)){selected=cursor;page=2;moveCursor=0;}else perform("use",party.get(cursor),pendingUse,0,0);}
            else if(pendingItem>0)perform("give",party.get(cursor),pendingItem,0,0);
            else if(switchFrom>=0&&switchFrom<party.size())perform("switch",party.get(switchFrom),0,0,cursor);
            else{selected=cursor;page=-1;contextKind=1;contextRow=0;moveDetail=false;}
        }
        update();
    }
    private Bitmap glyph(int code,int foreground){
        String key=code+":"+foreground;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int[] pixels=new int[256];int shadow=foreground==INK?0xffacacac:foreground==DARK?0xffb8b8b8:DARK;
        for(int y=0;y<14;y++)for(int x=0;x<16;x++){
            int at=code*64+(y/8*2+x/8)*16+(y&7)*2;
            int row=(font[at]&255)|((font[at+1]&255)<<8);
            int value=(row>>((7-(x&7))*2))&3;
            pixels[y*16+x]=value==1?foreground:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);glyphs.put(key,result);return result;
    }
    private void label(Canvas canvas,String text,float x,float y,int color,int size){
        int left=Math.round(x),top=Math.round(y)-13;
        for(int n=0;n<text.length();n++){
            String letter=text.substring(n,n+1);int code=characters.optInt(letter,characters.optInt("?",0xac));
            canvas.drawBitmap(glyph(code,color),left,top,paint);left+=widths[code]&255;
        }
    }
    private Bitmap smallGlyph(int code,int foreground){
        String key="small:"+code+":"+foreground;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int[] pixels=new int[128];int shadow=foreground==INK?0xffacacac:DARK;
        for(int y=0;y<13;y++)for(int x=0;x<8;x++){
            int at=code*32+(y/8)*16+(y&7)*2;
            int row=(smallFont[at]&255)|((smallFont[at+1]&255)<<8);
            int value=(row>>((7-x)*2))&3;
            pixels[y*8+x]=value==1?foreground:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,8,16,Bitmap.Config.ARGB_8888);glyphs.put(key,result);return result;
    }
    private void smallLabel(Canvas canvas,String value,int x,int top,int color){
        int left=x;for(int n=0;n<value.length();n++){
            String letter=value.substring(n,n+1);int code=characters.optInt(letter,characters.optInt("?",0xac));
            canvas.drawBitmap(smallGlyph(code,color),left,top,paint);left+=smallWidths[code]&255;
        }
    }
    private int labelWidth(String value){int width=0;for(int n=0;n<value.length();n++){String letter=value.substring(n,n+1);width+=widths[characters.optInt(letter,characters.optInt("?",0xac))]&255;}return width;}
    private void right(Canvas canvas,String value,int right,int top,int color){label(canvas,value,right-labelWidth(value),top+13,color,8);}
    private void clipped(Canvas canvas,String value,int x,int top,int right){int save=canvas.save();canvas.clipRect(x,top,right,top+15);label(canvas,value,x,top+13,INK,8);canvas.restoreToCount(save);}
    private static String nature(PokemonRamReader.Mon mon){return mon.nature>=0&&mon.nature<NATURES.length?NATURES[mon.nature]:"Unknown";}
    private static String type(int value){return value>=0&&value<TYPES.length?TYPES[value]:"?";}
    private void typeBadge(Canvas canvas,int value,int x,int y){
        if(value==11){draw(canvas,"summary_water_type.png",x-1,y-1);return;}
        int[] colors={0xffb8b8a8,0xffc03028,0xffa890f0,0xffa040a0,0xffe0c068,0xffb8a038,0xffa8b820,0xff705898,0xffb8b8d0,0xff68a090,0xfff08030,0xff6890f0,0xff78c850,0xfff8d030,0xfff85888,0xff98d8d8,0xff7038f8,0xff705848};
        paint.setColor(value>=0&&value<colors.length?colors[value]:0xffa0a0a0);canvas.drawRect(x,y,x+29,y+9,paint);
        paint.setColor(WHITE);paint.setTextSize(7);paint.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);canvas.drawText(type(value),x+1,y+7,paint);paint.setTypeface(null);
    }
    private void summary(Canvas canvas){
        if(selected<0||selected>=party.size())return;
        PokemonRamReader.Mon mon=party.get(selected);
        draw(canvas,page==0?"summary_info_base.png":page==1?"summary_skills_base.png":"summary_moves_base.png",0,0);
        label(canvas,"Lv"+mon.level,1,29,WHITE,8);
        clipped(canvas,mon.name,40,17,101);
        if(mon.gender==254)label(canvas,"♀",106,29,0xffed5454,8);else if(mon.gender==0)label(canvas,"♂",106,29,0xff528fe8,8);
        if(mon.sprite!=null){Rect source=new Rect(0,0,mon.sprite.getWidth(),mon.sprite.getHeight());Rect target=new Rect(27,40,91,104);int saved=canvas.save();canvas.scale(-1,1,59,0);canvas.drawBitmap(mon.sprite,source,target,paint);canvas.restoreToCount(saved);}
        draw(canvas,"summary_ball.png",90,72);if(mon.shiny)draw(canvas,"summary_shiny.png",102,30);
        if(page==0){
            clipped(canvas,String.format(java.util.Locale.US,"%03d",mon.species),166,20,238);
            clipped(canvas,mon.name,166,33,238);
            if(mon.type1>=0){typeBadge(canvas,mon.type1,167,49);if(mon.type2>=0&&mon.type2!=mon.type1)typeBadge(canvas,mon.type2,198,49);}
            clipped(canvas,mon.ot,166,65,238);
            clipped(canvas,String.format(java.util.Locale.US,"%05d",mon.trainerId),166,79,238);
            clipped(canvas,mon.heldItem==0?"None":mon.held,166,95,238);
            clipped(canvas,nature(mon)+" nature.",8,118,235);
            clipped(canvas,"Met at Lv "+mon.metLevel+".",8,131,235);
        }else if(page==1){
            right(canvas,mon.hp+"/"+mon.maxHp,237,17,INK);
            int[] stats={mon.attack,mon.defense,mon.spAttack,mon.spDefense,mon.speed};
            for(int n=0;n<stats.length;n++)right(canvas,Integer.toString(stats[n]),237,43+n*13,INK);
            clipped(canvas,Integer.toString(mon.experience),74,114,149);
            clipped(canvas,mon.experienceNextLevel<0?"-":Integer.toString(Math.max(0,mon.experienceNextLevel-mon.experience)),162,114,235);
            clipped(canvas,abilities.optString(Integer.toString(mon.ability),""),74,130,235);
            if(mon.maxHp>0){paint.setColor(0xff58d896);canvas.drawRect(184,33,184+Math.round(52f*mon.hp/mon.maxHp),35,paint);}
        }else{
            for(int n=0;n<4;n++){
                int id=mon.moves[n],top=21+n*28;
                if(id<=0)continue;
                clipped(canvas,moves.optString(Integer.toString(id),"?"),162,top,235);
                typeBadge(canvas,moveType(id),123,top+1);
                right(canvas,"PP "+mon.pp[n]+"/"+mon.maxPp[n],236,top+13,INK);
            }
            if(pendingUse!=0)smallLabel(canvas,"Use on which move?",6,117,INK);
            else if(moveFrom>=0)smallLabel(canvas,"Select second move",6,117,INK);
            if(moveDetail){
                int id=mon.moves[moveCursor];
                label(canvas,"▶ "+moves.optString(Integer.toString(id),"Move"),6,120,INK,8);
                label(canvas,"PP "+mon.pp[moveCursor]+"/"+mon.maxPp[moveCursor],6,136,INK,8);
                label(canvas,"B Cancel",6,151,INK,8);
            }
        }
    }
    private int moveType(int id){return moveTypes.optInt(Integer.toString(id),-1);}
    private void bag(Canvas canvas){
        boolean berries=pocket==4;
        draw(canvas,berries?"berry_background.png":"bag_background.png",0,0);
        if(berries){draw(canvas,"berry_title.png",0,0);draw(canvas,"berry_sprite.png",10,35);}
        else{
            draw(canvas,pocket==2?"bag_sprite_balls.png":pocket==1&&cursor<items().size()?"bag_sprite_key_open.png":"bag_sprite_items.png",10,35);
            if(pocket>0&&pocket<3)draw(canvas,"bag_arrow_left.png",0,64);
            if(pocket<2)draw(canvas,"bag_arrow_right.png",70,64);
        }
        if(!bagReady){label(canvas,"Waiting for Clover gameplay",92,18,WHITE,8);return;}
        String name=pockets.isEmpty()?"Items":pockets.get(pocket).name;
        if(!berries){if(pocket==0)draw(canvas,"bag_items_text.png",29,6);else if(pocket==1)draw(canvas,"bag_title_key.png",0,0);else if(pocket==2)draw(canvas,"bag_title_balls.png",0,0);else label(canvas,name,29,18,WHITE,9);}
        List<PokemonRamReader.Item> items=items();int rows=Math.max(0,Math.min(7,items.size()-scroll));
        for(int n=0;n<rows;n++){
            PokemonRamReader.Item item=items.get(scroll+n);int y=17+n*16;
            if(cursor==scroll+n)label(canvas,"\u25b6",87,y,0xff6a6a83,9);
            label(canvas,berries?"No"+(item.id-131)+" "+item.name:item.name,98,y,WHITE,9);
            if(item.quantity>1)label(canvas,"x"+item.quantity,202,y,WHITE,9);
        }
        int cancelY=17+Math.min(Math.max(0,items.size()-scroll),7)*16;
        if(cancelY==17)draw(canvas,"bag_cancel_text.png",88,6);
        else{if(cursor==items.size())label(canvas,"\u25b6",87,cancelY,DARK,9);label(canvas,"Cancel",98,cancelY,WHITE,9);}
        if(cursor<items.size()){
            PokemonRamReader.Item item=items.get(cursor);
            draw(canvas,"icons/"+item.id+".png",8,berries?130:124);
            String[] lines=item.description.split("\n");
            for(int n=0;n<Math.min(berries?2:3,lines.length);n++)label(canvas,lines[n],39,(berries?143:129)+n*14,WHITE,8);
        }else if(pocket>=3)label(canvas,"Return to Key Items",39,138,WHITE,8);
        else{if(!berries)draw(canvas,"bag_back.png",8,124);if(berries)label(canvas,"Close Pouch",39,132,WHITE,8);else draw(canvas,"bag_close_text.png",39,132);}
    }
    private void party(Canvas canvas){
        draw(canvas,"party_background.png",0,0);draw(canvas,"party_frames.png",0,0);
        if(!partyReady){label(canvas,"Waiting for Clover gameplay",5,147,DARK,9);return;}
        for(int n=0;n<Math.min(6,party.size());n++){
            PokemonRamReader.Mon mon=party.get(n);
            if(n==0){
                paint.setColor(PURPLE);canvas.drawRect(12,31,83,71,paint);
                smallLabel(canvas,mon.egg?"EGG":mon.name,31,34,WHITE);
                if(!mon.egg){smallLabel(canvas,"Lv"+mon.level,40,45,WHITE);
                    if(mon.gender==254)smallLabel(canvas,"♀",72,45,0xffef6868);else if(mon.gender==0)smallLabel(canvas,"♂",72,45,0xff61c8ef);
                    smallLabel(canvas,"HP",18,54,0xffffcb42);
                    paint.setColor(0xff202020);canvas.drawRect(31,58,81,63,paint);
                    paint.setColor(mon.hp*4>mon.maxHp?0xff62eab4:mon.hp*2>mon.maxHp?0xffffd460:0xffef7070);canvas.drawRect(32,59,32+Math.round(47f*mon.hp/Math.max(1,mon.maxHp)),62,paint);
                    smallLabel(canvas,mon.hp+"/"+mon.maxHp,51,60,WHITE);}
                draw(canvas,"party_icon_sample.png",0,18);
            }else{
                int y=11+(n-1)*23;
                smallLabel(canvas,mon.egg?"EGG":mon.name,103,y,WHITE);
                if(!mon.egg){smallLabel(canvas,"Lv"+mon.level,175,y,WHITE);smallLabel(canvas,"HP "+mon.hp+"/"+mon.maxHp,103,y+10,WHITE);}
            }
        }
        draw(canvas,"party_cancel_ball.png",183,137);smallLabel(canvas,"Cancel",204,136,WHITE);
        paint.setColor(0xfff8f8f8);canvas.drawRect(2,132,181,157,paint);
        paint.setColor(0xff969696);paint.setStyle(Paint.Style.STROKE);canvas.drawRect(2,132,181,157,paint);paint.setStyle(Paint.Style.FILL);
        if(contextKind==1||contextKind==2)draw(canvas,"party_action_prompt.png",2,130);
        else if(pendingUse>0)smallLabel(canvas,"Use on which Pokemon?",6,137,INK);
        else if(pendingItem>0)smallLabel(canvas,"Give to which Pokemon?",6,137,INK);
        else if(switchFrom>=0)smallLabel(canvas,"Switch with which Pokemon?",6,137,INK);
        else smallLabel(canvas,"Choose Pokemon or Cancel.",6,137,INK);
    }
    private void overlay(Canvas canvas){
        if(tossStage!=0){
            draw(canvas,"bag_key_action_prompt.png",42,114);
            if(tossStage==1){smallLabel(canvas,"Toss how many?",47,119,INK);smallLabel(canvas,tossName,47,133,INK);}
            else{smallLabel(canvas,"Toss "+tossQuantity+" "+tossName+"?",47,119,INK);smallLabel(canvas,"Are you sure?",47,133,INK);}
            draw(canvas,"party_action_frame.png",145,80);
            if(tossStage==1){smallLabel(canvas,"x "+tossQuantity+" / "+tossMaximum,159,89,INK);smallLabel(canvas,"OK",159,107,INK);smallLabel(canvas,"Cancel",159,123,INK);}
            else{smallLabel(canvas,"Yes",159,89,INK);smallLabel(canvas,"No",159,105,INK);smallLabel(canvas,"▶",151,89+tossRow*16,INK);}
        }
        if(contextKind!=0){
            boolean key=contextKind==4;
            if(key){draw(canvas,"bag_key_action_prompt.png",42,114);smallLabel(canvas,pocket==1&&cursor<items().size()?items().get(cursor).name+" is":"Item is",47,119,INK);smallLabel(canvas,"selected.",47,133,INK);}
            draw(canvas,key?"bag_key_action_frame.png":"party_action_frame.png",key?170:145,key?98:80);
            String[] options=contextOptions();for(int n=0;n<options.length;n++)smallLabel(canvas,options[n],key?183:159,(key?104:88)+n*(key?16:13),INK);
            smallLabel(canvas,"▶",key?175:151,(key?104:88)+contextRow*(key?16:13),INK);
        }
        if(!message.isEmpty()){
            draw(canvas,"party_action_frame.png",145,96);
            int save=canvas.save();canvas.clipRect(151,100,233,154);
            String[] words=message.split(" ");String line="";int y=105;
            for(String word:words){if((line+word).length()>14){smallLabel(canvas,line,151,y,INK);y+=12;line="";}line+=word+" ";}
            smallLabel(canvas,line,151,y,INK);canvas.restoreToCount(save);
        }
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);frame.eraseColor(Color.TRANSPARENT);Canvas nativeCanvas=new Canvas(frame);
        if(mode.equals("Bag"))bag(nativeCanvas);else if(selected>=0&&page>=0)summary(nativeCanvas);else party(nativeCanvas);
        overlay(nativeCanvas);
        float scale=Math.min(getWidth()/240f,getHeight()/160f);float width=240*scale,height=160*scale;
        destination.set((getWidth()-width)/2,(getHeight()-height)/2,(getWidth()+width)/2,(getHeight()+height)/2);
        canvas.drawBitmap(frame,null,destination,paint);
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();downAt=event.getEventTime();return true;}
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return true;
        float x=(event.getX()-destination.left)*240/destination.width();float y=(event.getY()-destination.top)*160/destination.height();
        if(!message.isEmpty()){button(1);return true;}
        if(tossStage!=0){
            if(x<145||y<80){button(2);return true;}
            if(tossStage==1){if(y>=120){button(2);return true;}if(y>=104){button(1);return true;}int amount=Math.round(1+(x-159)*(tossMaximum-1)/72f);tossQuantity=Math.max(1,Math.min(tossMaximum,amount));update();return true;}
            tossRow=y>=104?1:0;button(1);return true;
        }
        if(contextKind!=0){
            boolean key=contextKind==4;int start=key?101:85;
            if(x>=(key?170:145)&&y>=(key?98:80)){contextRow=Math.max(0,Math.min(contextOptions().length-1,((int)y-start)/(key?16:13)));contextAction();return true;}
            button(2);return true;
        }
        if(!mode.equals("Bag")&&selected>=0&&page>=0){
            float dx=(event.getX()-downX)*240/destination.width();
            if(Math.abs(dx)>24){page=Math.max(0,Math.min(2,page+(dx<0?1:-1)));moveDetail=false;update();return true;}
            if(y<17){
                if(x>197){page=(page+1)%3;moveDetail=false;update();return true;}
                if(x>=103&&x<=156){page=Math.max(0,Math.min(2,Math.round((x-108)/17f)));moveDetail=false;update();return true;}
            }
            if(page==0&&x>=120&&y>=80&&y<103){contextKind=2;contextRow=0;update();return true;}
            if(page==2&&x>120&&y>=20&&y<132){
                moveCursor=Math.max(0,Math.min(3,((int)y-20)/28));
                if(pendingUse!=0){perform("use",party.get(selected),pendingUse,moveCursor,0);return true;}
                if(event.getEventTime()-downAt>=450){moveFrom=moveCursor;moveDetail=false;}
                else if(moveFrom>=0&&moveFrom!=moveCursor)perform("move",party.get(selected),0,moveFrom,moveCursor);
                else moveDetail=true;update();return true;
            }
            if(moveDetail){moveDetail=false;update();return true;}
            if(x<120&&y>=17&&y<33&&!party.isEmpty()){selected=(selected+1)%party.size();update();return true;}
            if(y>=130){button(2);return true;}
            if(x>=120){button(x<180?32:16);return true;}
            performClick();return true;
        }
        if(mode.equals("Bag")){
            if(x<40&&y>=120){button(2);return true;}
            if(x<83){if(y<35){button(16);return true;}if(y>=35&&y<118){button(x<42?32:16);return true;}}
            if(x>87&&y<132){int row=Math.max(0,Math.min(7,(int)(y/16)));cursor=Math.min(items().size(),scroll+row);button(1);return true;}
        }else{
            if(y>=132&&x>183){if(pendingUse!=0){pendingUse=0;mode="Bag";}selected=-1;page=-1;pendingItem=0;switchFrom=-1;update();return true;}
            int hit=x<90&&y>=25&&y<82?0:x>=96&&y>=10&&y<130?1+(int)((y-10)/23):-1;
            if(hit>=0&&hit<party.size()){
                cursor=hit;if(pendingUse>0){if(moveItem(pendingUse)){selected=hit;page=2;moveCursor=0;update();}else perform("use",party.get(hit),pendingUse,0,0);}
                else if(pendingItem>0)perform("give",party.get(hit),pendingItem,0,0);
                else if(switchFrom>=0&&switchFrom<party.size())perform("switch",party.get(switchFrom),0,0,hit);
                else{selected=hit;page=-1;contextKind=1;contextRow=0;moveDetail=false;update();}
                return true;
            }
        }
        performClick();return true;
    }
    @Override public boolean performClick(){super.performClick();return true;}
}
