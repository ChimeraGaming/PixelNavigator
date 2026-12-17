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

/** Odyssey's original menu artwork with live inventory and party values. */
public final class OdysseyNativeMenus extends View {
    private static final String BASE="odyssey_native/";
    private static final int WHITE=Color.WHITE, INK=0xff646464;
    private static final String[] NATURES={"Hardy","Lonely","Brave","Adamant","Naughty","Bold","Docile","Relaxed","Impish","Lax","Timid","Hasty","Serious","Jolly","Naive","Modest","Mild","Quiet","Bashful","Rash","Calm","Gentle","Sassy","Careful","Quirky"};
    private static final String[] TYPES={"NORMAL","FIGHT","FLYING","POISON","GROUND","ROCK","BUG","GHOST","STEEL","???","FIRE","WATER","GRASS","ELECTR","PSYCHIC","ICE","DRAGON","DARK"};
    private final Paint paint=new Paint();
    private final Paint scaledPaint=new Paint(Paint.FILTER_BITMAP_FLAG);
    private final Bitmap frame=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final RectF destination=new RectF();
    private final Map<String,Bitmap> pictures=new HashMap<>(),glyphs=new HashMap<>();
    private final byte[] font,widths,smallFont,smallWidths;
    private final JSONObject characters,moves,abilities;
    private final Runnable changed;
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private List<PokemonRamReader.Mon> party=Collections.emptyList();
    private String mode="Bag",message="";
    private int pocket,bagCursor,bagScroll,partyCursor,selected=-1,summaryPage,moveCursor,moveFrom=-1;
    private String[] options;
    private int optionRow,pendingItem,targetFrom=-1,tossStage,tossAmount,tossMaximum;
    private String pendingAction="";
    private boolean choosingTarget,choosingItem,moveDetail;
    private boolean bagReady,partyReady;
    private float downX,downY;
    public interface Operations {void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second);}
    private Operations operations;

    public OdysseyNativeMenus(Context context,Runnable changed)throws Exception {
        super(context);this.changed=changed;
        font=asset("font_normal.bin");widths=asset("width_normal.bin");smallFont=asset("font_small.bin");smallWidths=asset("width_small.bin");
        characters=new JSONObject(new String(asset("font_map.json"),"UTF-8"));
        moves=new JSONObject(new String(asset("moves.json"),"UTF-8"));abilities=new JSONObject(new String(asset("abilities.json"),"UTF-8"));
        if(font.length!=32768||widths.length!=512||smallFont.length!=16384||smallWidths.length!=512)throw new IllegalStateException("Odyssey native font unavailable");
        for(String name:new String[]{"bag_background.png","bag_sprite.png","bag_sprite_balls.png","bag_sprite_key_open.png","bag_arrow.png","bag_arrow_left.png",
            "party_background.png","party_empty_slots.png","party_slot_selected.png","party_slot_idle.png",
            "icon_plusle.png","icon_minun.png","icon_medica.png","summary_background.png","summary_stats_base.png","summary_moves_base.png","summary_detail_base.png","summary_plusle.png","summary_minun.png","summary_shiny_star.png","summary_ball.png",
            "party_action_frame.png","party_action_prompt.png"})picture(name);
        paint.setFilterBitmap(false);paint.setAntiAlias(false);
        scaledPaint.setDither(true);
        setContentDescription("Odyssey Bag and Party menus");
    }
    private byte[] asset(String name)throws Exception {
        try(InputStream in=PokemonBundleInput.open(getContext().getAssets(),BASE+name)){
            ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];
            for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);
            return out.toByteArray();
        }
    }
    private Bitmap picture(String name)throws Exception {
        Bitmap found=pictures.get(name);if(found!=null)return found;
        byte[] data=asset(name);Bitmap decoded=BitmapFactory.decodeByteArray(data,0,data.length);
        if(decoded==null)throw new IllegalStateException("Odyssey native image unavailable: "+name);
        pictures.put(name,decoded);return decoded;
    }
    private void draw(Canvas canvas,String name,int x,int y){Bitmap bitmap=pictures.get(name);if(bitmap!=null)canvas.drawBitmap(bitmap,x,y,paint);}
    private Bitmap glyph(int code,int color){
        String key=code+":"+color;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int[] pixels=new int[16*16];int shadow=color==INK?0xffb8b8b8:0xff313131;
        for(int y=0;y<14;y++)for(int x=0;x<16;x++){
            int at=code*64+(y/8*2+x/8)*16+(y&7)*2;
            int row=(font[at]&255)|((font[at+1]&255)<<8);
            int value=(row>>((7-(x&7))*2))&3;
            pixels[y*16+x]=value==1?color:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);glyphs.put(key,result);return result;
    }
    private void label(Canvas canvas,String value,int x,int top,int color){
        int left=x;for(int i=0;i<value.length();i++){
            String letter=value.substring(i,i+1);int code=characters.optInt(letter,characters.optInt("?",0xac));
            canvas.drawBitmap(glyph(code,color),left,top,paint);left+=widths[code]&255;
        }
    }
    private int labelWidth(String value){int result=0;for(int i=0;i<value.length();i++)result+=widths[characters.optInt(value.substring(i,i+1),0xac)]&255;return result;}
    private void right(Canvas canvas,String value,int edge,int top,int color){label(canvas,value,edge-labelWidth(value),top,color);}
    private Bitmap smallGlyph(int code,int color){
        String key="small:"+code+":"+color;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int[] pixels=new int[8*16];int shadow=color==INK?0xffb8b8b8:0xff313131;
        for(int y=0;y<13;y++)for(int x=0;x<8;x++){
            int at=code*32+(y/8)*16+(y&7)*2;
            int row=(smallFont[at]&255)|((smallFont[at+1]&255)<<8);
            int value=(row>>((7-x)*2))&3;
            pixels[y*8+x]=value==1?color:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,8,16,Bitmap.Config.ARGB_8888);glyphs.put(key,result);return result;
    }
    private void small(Canvas canvas,String value,int x,int top,int color){
        int left=x;for(int i=0;i<value.length();i++){
            int code=characters.optInt(value.substring(i,i+1),characters.optInt("?",0xac));
            canvas.drawBitmap(smallGlyph(code,color),left,top,paint);left+=smallWidths[code]&255;
        }
    }
    private static String crop(String value,int limit){if(value==null)return "";return value.length()<=limit?value:value.substring(0,limit);}
    private void update(){invalidate();if(changed!=null)changed.run();}
    public void operations(Operations value){operations=value;}
    public void result(String value){message=value;options=null;pendingAction="";pendingItem=0;targetFrom=-1;choosingTarget=choosingItem=false;tossStage=0;moveFrom=-1;moveDetail=false;update();}
    public void show(String value,int slot){mode=value;selected=slot;summaryPage=0;moveCursor=0;moveFrom=-1;moveDetail=false;message="";options=null;pendingAction="";pendingItem=0;targetFrom=-1;choosingTarget=choosingItem=false;tossStage=0;bagCursor=bagScroll=0;partyCursor=Math.max(0,slot);bagReady=partyReady=false;update();}
    public void bag(List<PokemonRamReader.Pocket> value){if(value==null)return;pockets=value;bagReady=true;if(pocket>=value.size())pocket=0;bagCursor=Math.min(bagCursor,items().size());adjustScroll();update();}
    public void party(List<PokemonRamReader.Mon> value){if(value==null)return;party=value;partyReady=true;if(selected>=value.size())selected=-1;partyCursor=Math.min(partyCursor,Math.max(0,value.size()-1));update();}
    public void waiting(){if(mode.equals("Bag"))bagReady=false;else partyReady=false;update();}
    private List<PokemonRamReader.Item> items(){return pockets.isEmpty()?Collections.<PokemonRamReader.Item>emptyList():pockets.get(pocket).items;}
    private int adjacentPocket(int direction){
        for(int next=pocket+direction;next>=0&&next<pockets.size();next+=direction){
            if(!pockets.get(next).items.isEmpty())return next;
        }
        return -1;
    }
    private Bitmap itemIcon(int id){
        try{return picture("icons/"+id+".png");}catch(Exception missing){return null;}
    }
    private void adjustScroll(){if(bagCursor<bagScroll)bagScroll=bagCursor;if(bagCursor>=bagScroll+6)bagScroll=bagCursor-5;}
    private void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second){
        if(operations!=null)operations.perform(action,mon,item,first,second);
        else result("This action is unavailable.");
    }
    private void chooseOption(){
        String chosen=options[optionRow];options=null;optionRow=0;
        if(chosen.equals("Cancel")){update();return;}
        if(chosen.equals("Summary")){selected=partyCursor;summaryPage=0;moveCursor=0;moveFrom=-1;moveDetail=false;update();return;}
        if(chosen.equals("Switch")){targetFrom=partyCursor;pendingAction="switch";choosingTarget=true;update();return;}
        if(chosen.equals("Item")){options=party.get(partyCursor).heldItem==0?new String[]{"Give","Cancel"}:new String[]{"Give","Take","Cancel"};update();return;}
        if(chosen.equals("Take")){perform("take",party.get(partyCursor),0,0,0);return;}
        if(chosen.equals("Give")&&mode.equals("Party")){
            targetFrom=partyCursor;choosingItem=true;pocket=bagCursor=bagScroll=0;update();return;
        }
        if(bagCursor>=items().size()){update();return;}
        PokemonRamReader.Item item=items().get(bagCursor);pendingItem=item.id;
        if(chosen.equals("Toss")){tossStage=1;tossAmount=1;tossMaximum=item.quantity;update();return;}
        if(chosen.equals("Give")){pendingAction="give";choosingTarget=true;partyCursor=0;update();return;}
        if(chosen.equals("Use")){
            if(item.id>=34&&item.id<=37||item.id==138)message="Choose a move in the game.";
            else if(item.id>=13&&item.id<=33||item.id==38||item.id>=133&&item.id<=142){pendingAction="use";choosingTarget=true;partyCursor=0;}
            else if(item.id==83||item.id==84||item.id==86){perform("use",null,item.id,0,0);return;}
            else message="Use this item in the game.";
            update();return;
        }
        update();
    }
    public void button(int button){
        if(!message.isEmpty()){if(button==1||button==2)message="";update();return;}
        if(tossStage!=0){
            if(button==2)tossStage=0;
            else if(tossStage==1){
                if(button==64||button==128||button==16||button==32){int step=button==16?10:button==32?-10:button==128?1:-1;tossAmount=Math.max(1,Math.min(tossMaximum,tossAmount+step));}
                else if(button==1)tossStage=2;
            }else if(button==1){tossStage=0;perform("toss",null,pendingItem,tossAmount,tossMaximum);return;}
            update();return;
        }
        if(options!=null){
            if(button==2)options=null;
            else if(button==64||button==128)optionRow=(optionRow+(button==64?options.length-1:1))%options.length;
            else if(button==1){chooseOption();return;}
            update();return;
        }
        if(choosingTarget){
            if(button==2){choosingTarget=false;pendingAction="";targetFrom=-1;}
            else if(button==64||button==128||button==16||button==32)partyCursor=Math.max(0,Math.min(Math.max(0,party.size()-1),partyCursor+(button==64||button==16?-1:1)));
            else if(button==1&&partyCursor<party.size()){
                PokemonRamReader.Mon target=party.get(partyCursor);
                if(pendingAction.equals("switch")&&targetFrom>=0)perform("switch",party.get(targetFrom),0,0,partyCursor);
                else perform(pendingAction,target,pendingItem,0,0);
                return;
            }
            update();return;
        }
        if(mode.equals("Bag")||choosingItem){
            if(!bagReady)return;
            if((button==16||button==32)&&!pockets.isEmpty()){
                int next=adjacentPocket(button==16?1:-1);
                if(next>=0){pocket=next;bagCursor=bagScroll=0;}
            }
            else if(button==64||button==128){bagCursor=Math.max(0,Math.min(items().size(),bagCursor+(button==64?-1:1)));adjustScroll();}
            else if(button==1&&bagCursor<items().size()){
                if(choosingItem){int item=items().get(bagCursor).id;choosingItem=false;perform("give",party.get(targetFrom),item,0,0);return;}
                options=pocket==1?new String[]{"Use","Cancel"}:pocket==2?new String[]{"Give","Toss","Cancel"}:new String[]{"Use","Give","Toss","Cancel"};optionRow=0;
            }
            else if(button==2&&choosingItem){choosingItem=false;targetFrom=-1;}
        }else{
            if(!partyReady)return;
            if(selected>=0){
                if(moveDetail){
                    if(button==2){moveDetail=false;moveFrom=-1;}
                    else if(button==64||button==128){moveCursor=Math.max(0,Math.min(3,moveCursor+(button==64?-1:1)));}
                    else if(button==1&&party.get(selected).moves[moveCursor]!=0){
                        if(moveFrom<0)moveFrom=moveCursor;
                        else if(moveFrom==moveCursor)moveFrom=-1;
                        else{int first=moveFrom;moveFrom=-1;perform("move",party.get(selected),0,first,moveCursor);return;}
                    }
                }else if(button==2)selected=-1;
                else if(button==16||button==32){summaryPage=(summaryPage+(button==16?1:2))%3;moveCursor=0;}
                else if((button==64||button==128)&&!party.isEmpty()){selected=(selected+(button==64?party.size()-1:1))%party.size();moveCursor=0;}
                else if(button==1&&summaryPage==2){moveDetail=true;moveCursor=0;}
            }else if(button==64||button==128||button==16||button==32){
                int move=button==64||button==16?-1:1;partyCursor=Math.max(0,Math.min(Math.max(0,party.size()-1),partyCursor+move));
            }else if(button==1&&partyCursor<party.size()){options=party.size()>1?new String[]{"Summary","Switch","Item","Cancel"}:new String[]{"Summary","Item","Cancel"};optionRow=0;}
        }
        update();
    }
    private void bag(Canvas canvas){
        draw(canvas,"bag_background.png",0,0);
        draw(canvas,pocket==1?"bag_sprite_key_open.png":pocket==2?"bag_sprite_balls.png":"bag_sprite.png",15,32);
        if(adjacentPocket(-1)>=0)draw(canvas,"bag_arrow_left.png",0,64);
        if(adjacentPocket(1)>=0)draw(canvas,"bag_arrow.png",70,65);
        String title=pockets.isEmpty()?"Items":pocket==2?"Poké Ball":pockets.get(pocket).name;
        label(canvas,crop(title,15),29,5,WHITE);
        if(!bagReady){label(canvas,"Waiting for game RAM...",45,130,WHITE);return;}
        List<PokemonRamReader.Item> items=items();
        for(int row=0;row<6;row++){
            int index=bagScroll+row,y=8+row*16;
            if(index<items.size()){
                PokemonRamReader.Item item=items.get(index);
                label(canvas,crop(item.name,17),96,y,INK);right(canvas,"× "+item.quantity,222,y,INK);
            }else if(index==items.size())label(canvas,"Cancel",96,y,INK);
            if(index==bagCursor)label(canvas,"▶",86,y,INK);
        }
        String description=message.isEmpty()&&bagCursor<items.size()?items.get(bagCursor).description:message;
        if(description.isEmpty())description=bagCursor>=items.size()?"Close Bag":"";
        if(bagCursor<items.size()){
            Bitmap icon=itemIcon(items.get(bagCursor).id);
            if(icon!=null)canvas.drawBitmap(icon,8,124,paint);
        }
        int y=114;for(String line:description.split("\\n")){label(canvas,crop(line,34),46,y,WHITE);y+=14;if(y>142)break;}
    }
    private Bitmap partyIcon(PokemonRamReader.Mon mon){
        if(mon.species==353&&mon.shiny)return pictures.get("icon_plusle.png");
        if(mon.species==354&&mon.shiny)return pictures.get("icon_minun.png");
        return mon.sprite;
    }
    private void slot(Canvas canvas,PokemonRamReader.Mon mon,int index,int x,int y){
        boolean active=index==partyCursor&&selected<0;
        draw(canvas,active?"party_slot_selected.png":"party_slot_idle.png",x,y);
        Bitmap icon=partyIcon(mon);
        if(icon!=null){
            int left=x+(active?17:13),top=y+(active?11:10);
            if(icon==pictures.get("icon_plusle.png")||icon==pictures.get("icon_minun.png"))canvas.drawBitmap(icon,x+(active?19:15),y+(active?3:4),paint);
            else{
                float scale=Math.min(22f/icon.getWidth(),23f/icon.getHeight());
                int width=Math.max(1,Math.round(icon.getWidth()*scale)),height=Math.max(1,Math.round(icon.getHeight()*scale));
                canvas.drawBitmap(icon,null,new Rect(left+(22-width)/2,top+(23-height)/2,left+(22+width)/2,top+(23+height)/2),paint);
            }
        }
        if(mon.shiny){
            Bitmap star=pictures.get("summary_shiny_star.png");
            if(star!=null)canvas.drawBitmap(star,null,new Rect(x+4,y+15,x+11,y+22),paint);
        }
        int clip=canvas.save();canvas.clipRect(x+40,y+4,x+98,y+20);
        label(canvas,crop(mon.egg?"Egg":mon.name,10),x+40,y+6,WHITE);canvas.restoreToCount(clip);
        if(mon.gender==0)label(canvas,"♂",x+98,y+7,0xff519eea);
        if(mon.gender==254)label(canvas,"♀",x+98,y+7,0xffed5454);
        small(canvas,"Lv"+mon.level,x+1,y+26,WHITE);
        if(!mon.egg){
            small(canvas,"HP",x+40,y+17,0xff00ed7c);
            paint.setColor(0xff313131);canvas.drawRect(x+55,y+20,x+106,y+24,paint);
            float amount=mon.maxHp<=0?0:Math.max(0,Math.min(1f,mon.hp/(float)mon.maxHp));
            paint.setColor(amount>.5f?0xff00ff4a:amount>.2f?0xffffc539:0xfff04d4d);
            canvas.drawRect(x+56,y+21,x+56+49*amount,y+23,paint);
            right(canvas,mon.hp+"/"+mon.maxHp,x+104,y+25,WHITE);
        }
    }
    private void party(Canvas canvas){
        draw(canvas,"party_background.png",0,0);
        draw(canvas,"party_empty_slots.png",0,0);
        if(!partyReady){label(canvas,"Waiting for game RAM...",4,137,INK);return;}
        for(int index=0;index<party.size()&&index<6;index++){
            int x=index%2==0?8:120,y=(index/2)*43+(index%2==0?0:10);
            slot(canvas,party.get(index),index,x,y);
        }
        paint.setColor(0xff6d7477);canvas.drawRect(0,129,183,159,paint);
        paint.setColor(0xfffafafa);canvas.drawRect(2,131,181,157,paint);
        label(canvas,"Choose a POKéMON.",4,136,INK);
        paint.setColor(0xff1159db);canvas.drawRect(201,132,239,157,paint);
        label(canvas,"Cancel",203,136,WHITE);
    }
    private static String type(int value){return value>=0&&value<TYPES.length?TYPES[value]:"???";}
    private static String nature(PokemonRamReader.Mon mon){return mon.nature>=0&&mon.nature<NATURES.length?NATURES[mon.nature]:"Unknown";}
    private void clipped(Canvas canvas,String value,int x,int y,int right){int save=canvas.save();canvas.clipRect(x,y,right,y+16);label(canvas,value,x,y,INK);canvas.restoreToCount(save);}
    private void typeBadge(Canvas canvas,int value,int x,int y){
        int[] colors={0xffacac7b,0xffc03028,0xffa890f0,0xffa040a0,0xffe0c068,0xffb8a038,0xffa8b820,0xff705898,0xffb8b8d0,0xff68a090,0xfff08030,0xff6890f0,0xff78c850,0xffffb410,0xfff85888,0xff98d8d8,0xff7038f8,0xff705848};
        paint.setColor(value>=0&&value<colors.length?colors[value]:0xffacac7b);canvas.drawRect(x,y,x+31,y+9,paint);
        small(canvas,type(value),x+1,y-3,0xff414141);
    }
    private JSONObject move(int id){return moves.optJSONObject(Integer.toString(id));}
    private void summary(Canvas canvas){
        if(selected<0||selected>=party.size())return;
        PokemonRamReader.Mon mon=party.get(selected);
        draw(canvas,summaryPage==0?"summary_background.png":summaryPage==1?"summary_stats_base.png":moveDetail?"summary_detail_base.png":"summary_moves_base.png",0,0);
        clipped(canvas,crop(mon.name,12),163,18,233);
        if(!moveDetail)label(canvas,"Lv"+mon.level,163,30,INK);
        if(mon.gender==254)label(canvas,"♀",230,18,0xffed3a3a);else if(mon.gender==0)label(canvas,"♂",230,18,0xff4596e8);
        draw(canvas,"summary_ball.png",225,17);
        if(!moveDetail){
            if(mon.shiny)draw(canvas,"summary_shiny_star.png",160,45);
            if(mon.species==353&&mon.shiny)draw(canvas,"summary_plusle.png",183,52);
            else if(mon.species==354&&mon.shiny)draw(canvas,"summary_minun.png",183,52);
            else if(mon.sprite!=null){
                float scale=Math.min(42f/mon.sprite.getWidth(),52f/mon.sprite.getHeight());
                int width=Math.max(1,Math.round(mon.sprite.getWidth()*scale)),height=Math.max(1,Math.round(mon.sprite.getHeight()*scale));
                canvas.drawBitmap(mon.sprite,null,new Rect(204-width/2,78-height/2,204+(width+1)/2,78+(height+1)/2),paint);
            }
        }else{
            Bitmap icon=partyIcon(mon);if(icon!=null)canvas.drawBitmap(icon,null,new Rect(124,19,145,40),paint);
        }
        if(summaryPage==0){
            label(canvas,Integer.toString(mon.species),68,26,INK);
            clipped(canvas,mon.name,68,38,163);
            label(canvas,type(mon.type1),68,50,INK);
            clipped(canvas,mon.ot,68,62,163);
            label(canvas,Integer.toString(mon.trainerId),68,74,INK);
            clipped(canvas,mon.heldItem==0?"NONE":mon.held,68,86,163);
            label(canvas,"Nature: "+nature(mon)+".",20,111,INK);
            label(canvas,"Obtained at Lv"+mon.metLevel+".",20,137,INK);
        }else if(summaryPage==1){
            right(canvas,mon.hp+"/"+mon.maxHp,123,18,INK);
            int[] stats={mon.attack,mon.defense,mon.spAttack,mon.spDefense,mon.speed};
            for(int i=0;i<stats.length;i++)right(canvas,Integer.toString(stats[i]),109,37+i*12,i==3?0xff93a8e9:i==4?0xffea6341:INK);
            if(mon.maxHp>0){paint.setColor(0xff21de63);canvas.drawRect(84,28,84+Math.round(46f*mon.hp/mon.maxHp),30,paint);}
            right(canvas,Integer.toString(mon.experience),86,110,INK);
            right(canvas,mon.experienceNextLevel<0?"-":Integer.toString(Math.max(0,mon.experienceNextLevel-mon.experience)),126,110,INK);
            small(canvas,"EXP",134,118,WHITE);
            paint.setColor(0xffa4a4ac);canvas.drawRect(150,121,216,125,paint);
            paint.setColor(0xffeeeeee);canvas.drawRect(152,122,215,125,paint);
            if(mon.experienceAtLevel>=0&&mon.experienceNextLevel>mon.experienceAtLevel){
                float progress=Math.max(0f,Math.min(1f,(mon.experience-mon.experienceAtLevel)/(float)(mon.experienceNextLevel-mon.experienceAtLevel)));
                paint.setColor(0xff0000d5);canvas.drawRect(152,122,152+Math.round(63*progress),125,paint);
            }
            JSONObject ability=abilities.optJSONObject(Integer.toString(mon.ability));
            if(ability!=null){clipped(canvas,ability.optString("name"),28,124,132);String[] lines=ability.optString("description").split("\\n");for(int i=0;i<lines.length&&i<2;i++)small(canvas,crop(lines[i],37),28,139+i*10,INK);}
        }else{
            for(int i=0;i<4;i++){
                int id=mon.moves[i];JSONObject data=move(id);if(id==0||data==null)continue;
                int y=21+i*28;typeBadge(canvas,data.optInt("type",-1),8,y);
                int saved=canvas.save();canvas.clipRect(43,y,115,y+17);label(canvas,data.optString("name"),43,y,WHITE);canvas.restoreToCount(saved);
                right(canvas,"PP "+mon.pp[i]+"/"+mon.maxPp[i],108,y+12,WHITE);
            }
            if(moveDetail){
                small(canvas,"Cancel",42,130,WHITE);
                JSONObject chosen=move(mon.moves[moveCursor]);
                if(chosen!=null){
                    typeBadge(canvas,chosen.optInt("type",-1),176,32);
                    label(canvas,Integer.toString(chosen.optInt("power")),182,44,INK);
                    label(canvas,Integer.toString(chosen.optInt("accuracy")),182,56,INK);
                    String[] lines=chosen.optString("description").split("\\n");
                    for(int i=0;i<lines.length&&i<6;i++)small(canvas,crop(lines[i],23),121,84+i*10,INK);
                }
                paint.setColor(0xff3bd9cf);canvas.drawRect(1,18+moveCursor*28,3,45+moveCursor*28,paint);
                if(moveFrom>=0)small(canvas,"Switch",43,130,WHITE);
            }
        }
    }
    private void overlay(Canvas canvas){
        if(!message.isEmpty()&&!mode.equals("Bag")){
            draw(canvas,"party_action_prompt.png",0,130);
            small(canvas,crop(message,38),4,131,INK);
            if(message.length()>38)small(canvas,crop(message.substring(38),38),4,142,INK);
        }
        if(options!=null){
            draw(canvas,"party_action_frame.png",145,80);
            for(int i=0;i<options.length;i++)label(canvas,(i==optionRow?"▶":" ")+options[i],151,88+i*15,INK);
            if(!mode.equals("Bag")){
                draw(canvas,"party_action_prompt.png",0,130);
                label(canvas,"Do what with this",4,130,INK);
                label(canvas,"POKéMON?",4,144,INK);
            }
        }
        if(tossStage!=0){
            draw(canvas,"party_action_frame.png",145,80);
            label(canvas,"Toss ×"+tossAmount,151,91,INK);
            label(canvas,tossStage==1?"A OK  B Back":"A Yes  B No",151,109,INK);
        }
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);frame.eraseColor(Color.TRANSPARENT);Canvas nativeCanvas=new Canvas(frame);
        if(choosingItem||mode.equals("Bag")&&!choosingTarget)bag(nativeCanvas);
        else if(selected>=0)summary(nativeCanvas);else party(nativeCanvas);
        overlay(nativeCanvas);
        float scale=Math.min(getWidth()/240f,getHeight()/160f),width=240*scale,height=160*scale;
        destination.set((getWidth()-width)/2,(getHeight()-height)/2,(getWidth()+width)/2,(getHeight()+height)/2);
        canvas.drawBitmap(frame,null,destination,scaledPaint);
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();return true;}
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return true;
        float x=(event.getX()-destination.left)*240/destination.width(),y=(event.getY()-destination.top)*160/destination.height();
        if(x<0||x>=240||y<0||y>=160)return true;
        if(!message.isEmpty()){button(1);return true;}
        if(options!=null){if(x>=145&&y>=80){optionRow=Math.max(0,Math.min(options.length-1,((int)y-88)/15));button(1);}else button(2);return true;}
        if(tossStage!=0){if(x>=145&&y>=80)button(1);else button(2);return true;}
        if(choosingItem||mode.equals("Bag")&&!choosingTarget){
            if(x<82){button(x<41?32:16);return true;}
            if(y>=8&&y<104){bagCursor=Math.max(0,Math.min(items().size(),bagScroll+(int)((y-8)/16)));button(1);return true;}
            if(y>=120){button(2);return true;}
        }else if(selected>=0){
            float swipe=event.getX()-downX;
            if(!moveDetail&&Math.abs(swipe)>destination.width()/10f){button(swipe<0?16:32);return true;}
            if(moveDetail&&x<118&&y>=20&&y<130){moveCursor=Math.max(0,Math.min(3,((int)y-20)/28));button(1);return true;}
            if(y<20&&x>=195&&summaryPage==0){button(2);return true;}
            if(y<20&&x>=145){button(16);return true;}
            if(y<20&&x>=95){button(32);return true;}
            if(summaryPage==2&&!moveDetail&&x<118&&y>=20&&y<130){moveCursor=Math.max(0,Math.min(3,((int)y-20)/28));button(1);return true;}
            if(y>=120){button(2);return true;}
        }else{
            if(x>195&&y>130){button(2);return true;}
            int column=x<120?0:1,row=y<43?0:y<86?1:2;
            partyCursor=Math.min(Math.max(0,party.size()-1),row*2+column);button(1);return true;
        }
        performClick();return true;
    }
    @Override public boolean performClick(){super.performClick();return true;}
}
