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

/** Crown's own Party artwork, font and sprites with live party data. */
public final class CrownNativeParty extends View {
    public interface Actions {void perform(String action,int slot);}
    private static final String BASE="crown_party/";
    private static final int GRAY=0xff626262,SHADOW=0xffcdcdcd,CYAN=0xff20cdee;
    private final Paint paint=new Paint();
    private final Bitmap frame=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final RectF destination=new RectF();
    private final Map<String,Bitmap> pictures=new HashMap<>(),glyphs=new HashMap<>();
    private final byte[] font,widths,smallFont,smallWidths;
    private final JSONObject characters;
    private List<PokemonRamReader.Mon> members=Collections.emptyList();
    private int selected;
    private int menuRow;
    private boolean menuOpen,summaryOpen;
    private Actions actions;
    private String message="";
    private boolean ready;

    public CrownNativeParty(Context context)throws Exception {
        super(context);
        for(String name:new String[]{"party_background.png","party_selection_border.png","party_selection_fill.png",
                "party_portrait_4.png","party_icon_4.png","party_hp_fill.png","party_exp_fill.png",
                "party_slot_hp_fill.png","party_level_label.png","party_slot_level_label.png",
                "party_summary_background.png","party_summary_sprites.png","party_summary_overlay.png",
                "party_summary_sprites_97.png","party_summary_sprites_99.png",
                "party_icon_97.png","party_icon_99.png","party_hp_fill_yellow.png",
                "party_slot_hp_fill_yellow.png","party_action_0.png","party_action_1.png",
                "party_action_2.png"})picture(name);
        for(String piece:new String[]{"tl","t","tr","l","c","r","bl","b","br"})picture("bag_menu_"+piece+".png");
        font=asset("font_normal.bin");widths=asset("width_normal.bin");
        smallFont=asset("font_small.bin");smallWidths=asset("width_small.bin");
        characters=new JSONObject(new String(asset("font_map.json"),"UTF-8"));
        if(font.length!=32768||widths.length!=512||smallFont.length!=16384||smallWidths.length!=512)
            throw new IllegalStateException("Crown Party font is incomplete");
        paint.setFilterBitmap(false);paint.setAntiAlias(false);
        setContentDescription("Crown Party");
    }
    private byte[] asset(String name)throws Exception {
        try(InputStream input=getContext().getAssets().open(BASE+name)){
            ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[4096];
            for(int count;(count=input.read(buffer))!=-1;)output.write(buffer,0,count);
            return output.toByteArray();
        }
    }
    private Bitmap picture(String name)throws Exception {
        Bitmap image=pictures.get(name);if(image!=null)return image;
        byte[] data=asset(name);image=BitmapFactory.decodeByteArray(data,0,data.length);
        if(image==null)throw new IllegalStateException("Missing Crown Party artwork: "+name);
        pictures.put(name,image);return image;
    }
    private void draw(Canvas canvas,String name,int x,int y){canvas.drawBitmap(pictures.get(name),x,y,paint);}
    private Bitmap glyph(int code,int color,int shadow,boolean small){
        String key=(small?"s":"n")+code+":"+color+":"+shadow;
        Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        byte[] source=small?smallFont:font;int width=small?8:16;int[] pixels=new int[width*16];
        for(int y=0;y<16;y++)for(int x=0;x<width;x++){
            int offset=small?code*32+(y/8)*16+(y&7)*2:code*64+(y/8*2+x/8)*16+(y&7)*2;
            int row=(source[offset]&255)|((source[offset+1]&255)<<8),value=(row>>((7-(x&7))*2))&3;
            pixels[y*width+x]=value==1?color:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap image=Bitmap.createBitmap(pixels,width,16,Bitmap.Config.ARGB_8888);
        glyphs.put(key,image);return image;
    }
    private int text(Canvas canvas,String value,int x,int y,int color,int shadow,boolean small){
        byte[] advance=small?smallWidths:widths;int at=x;
        for(int index=0;index<value.length();index++){
            String letter=value.substring(index,index+1);
            int code=letter.equals("▶")?0xef:characters.optInt(letter,-1);
            if(code<0||code>255)continue;
            canvas.drawBitmap(glyph(code,color,shadow,small),at,y,paint);at+=advance[code]&255;
        }
        return at;
    }
    private void fill(Canvas canvas,String name,int x,int y,int hp,int max,int full){
        if(hp<=0||max<=0)return;
        Bitmap source=pictures.get(name);int width=Math.max(1,Math.min(full,(int)Math.ceil(full*hp/(double)max)));
        canvas.drawBitmap(source,new Rect(0,0,width,source.getHeight()),new Rect(x,y,x+width,y+source.getHeight()),paint);
    }
    private void portrait(Canvas canvas,PokemonRamReader.Mon member,boolean small,int x,int y){
        if(member.species==4){draw(canvas,small?"party_icon_4.png":"party_portrait_4.png",x,y);return;}
        if(small&&(member.species==97||member.species==99)){draw(canvas,"party_icon_"+member.species+".png",x,y);return;}
        if(member.sprite==null)return;
        if(small){
            canvas.save();canvas.clipRect(x,y,x+32,y+27);
            canvas.drawBitmap(member.sprite,null,new Rect(x+7,y+8,x+23,y+24),paint);canvas.restore();
        }else canvas.drawBitmap(member.sprite,null,new Rect(x,y,x+64,y+64),paint);
    }
    public void actions(Actions value){actions=value;}
    public String name(int slot){for(PokemonRamReader.Mon mon:members)if(mon.slot==slot)return mon.name;return "";}
    public void show(int slot){selected=Math.max(0,Math.min(8,slot));menuOpen=summaryOpen=false;message="";invalidate();}
    public void party(List<PokemonRamReader.Mon> value){
        if(value==null)return;members=value;ready=true;
        if(selected>=members.size())selected=Math.max(0,members.size()-1);
        invalidate();
    }
    public void waiting(){ready=false;invalidate();}
    public void result(String value){message=value==null?"":value;menuOpen=false;summaryOpen=false;invalidate();}
    public boolean back(){
        if(!message.isEmpty())message="";
        else if(summaryOpen)summaryOpen=false;
        else if(menuOpen)menuOpen=false;
        else return false;
        invalidate();return true;
    }
    private void choose(){
        menuOpen=false;
        if(menuRow==0)summaryOpen=true;
        else if(actions!=null&&selected<members.size())actions.perform(menuRow==1?"nickname":"give",members.get(selected).slot);
        invalidate();
    }
    public void button(int button){
        if(members.isEmpty())return;
        if(!message.isEmpty()){if(button==1||button==2)message="";invalidate();return;}
        if(summaryOpen){if(button==1||button==2)summaryOpen=false;invalidate();return;}
        if(menuOpen){
            if(button==64)menuRow=Math.max(0,menuRow-1);
            else if(button==128)menuRow=Math.min(2,menuRow+1);
            else if(button==1)choose();
            else if(button==2)menuOpen=false;
            invalidate();return;
        }
        if(button==1){menuRow=0;menuOpen=true;invalidate();return;}
        int next=selected;
        if(button==16&&selected%3<2)next++;
        else if(button==32&&selected%3>0)next--;
        else if(button==64&&selected>=3)next-=3;
        else if(button==128&&selected+3<9)next+=3;
        if(next<members.size())selected=next;
        invalidate();
    }
    private void partyFrame(Canvas canvas){
        if(summaryOpen){summaryFrame(canvas);return;}
        draw(canvas,"party_background.png",0,0);
        if(!ready){text(canvas,"Waiting for Crown gameplay",3,3,Color.WHITE,GRAY,false);return;}
        if(members.isEmpty()){text(canvas,"Your party is empty",3,3,Color.WHITE,GRAY,false);return;}
        PokemonRamReader.Mon mon=members.get(selected);
        int column=selected%3,row=selected/3,shiftX=60*column,shiftY=23*row;
        for(int slot=0;slot<members.size();slot++){
            int x=60*(slot%3),y=23*(slot/3);
            draw(canvas,"party_selection_fill.png",-2+x,70+y);
        }
        portrait(canvas,mon,false,175,6);
        for(int slot=0;slot<members.size();slot++){
            int x=60*(slot%3),y=23*(slot/3);
            portrait(canvas,members.get(slot),true,-2+x,66+y);
        }
        draw(canvas,"party_selection_border.png",-2+shiftX,69+shiftY);
        String hpColor=mon.maxHp>0&&mon.hp*2<=mon.maxHp?"party_hp_fill_yellow.png":"party_hp_fill.png";
        fill(canvas,hpColor,17,18,mon.hp,mon.maxHp,50);
        draw(canvas,"party_exp_fill.png",17,37);
        for(int slot=0;slot<members.size();slot++){
            PokemonRamReader.Mon member=members.get(slot);
            int x=60*(slot%3),y=23*(slot/3);
            String color=member.maxHp>0&&member.hp*2<=member.maxHp?"party_slot_hp_fill_yellow.png":"party_slot_hp_fill.png";
            fill(canvas,color,22+x,87+y,member.hp,member.maxHp,32);
        }

        text(canvas,mon.name,3,3,Color.WHITE,GRAY,false);
        if(mon.gender==0)text(canvas,"♂",53,3,CYAN,GRAY,false);
        else if(mon.gender==254)text(canvas,"♀",53,3,0xffee5a69,GRAY,false);
        draw(canvas,"party_level_label.png",65,0);
        text(canvas,Integer.toString(mon.level),73,3,Color.WHITE,GRAY,false);
        text(canvas,mon.hp+"/"+mon.maxHp,40,23,Color.WHITE,GRAY,true);
        text(canvas,Integer.toString(mon.attack),148,14,GRAY,SHADOW,false);
        text(canvas,Integer.toString(mon.defense),148,30,GRAY,SHADOW,false);
        text(canvas,Integer.toString(mon.speed),148,46,GRAY,SHADOW,false);
        for(int slot=0;slot<members.size();slot++){
            PokemonRamReader.Mon member=members.get(slot);
            int x=60*(slot%3),y=23*(slot/3);
            draw(canvas,"party_slot_level_label.png",22+x,74+y);
            text(canvas,Integer.toString(member.level),30+x,74+y,Color.WHITE,GRAY,true);
            if(member.gender==0)text(canvas,"♂",40+x,74+y,CYAN,GRAY,true);
            else if(member.gender==254)text(canvas,"♀",40+x,74+y,0xffee5a69,GRAY,true);
        }
        if(!mon.held.isEmpty())text(canvas,mon.held,18,50,Color.WHITE,GRAY,true);
        if(menuOpen)menu(canvas);
        if(!message.isEmpty()){
            canvas.drawColor(0x99000000);
            window(canvas,2,7,26,6);
            text(canvas,message,22,69,GRAY,SHADOW,false);
        }
    }
    private void window(Canvas canvas,int x,int y,int wide,int high){
        for(int row=0;row<high;row++)for(int col=0;col<wide;col++){
            String vertical=row==0?"t":row==high-1?"b":"";
            String horizontal=col==0?"l":col==wide-1?"r":"";
            String part=vertical+horizontal;
            draw(canvas,"bag_menu_"+(part.isEmpty()?"c":part)+".png",(x+col)*8,(y+row)*8);
        }
    }
    private void menu(Canvas canvas){
        draw(canvas,"party_action_"+menuRow+".png",0,0);
    }
    private static final String[] TYPES={"","Normal","Fire","Fighting","Water","Flying","Grass",
            "Poison","Electric","Ground","Psychic","Rock","Ice","Bug","Dragon","Ghost",
            "Dark","Steel","Fairy"};
    private String type(int value){return value>0&&value<TYPES.length?TYPES[value]:"";}
    private void description(Canvas canvas,String value){
        if(value==null||value.isEmpty())return;
        String[] lines=value.replace('\n',' ').split(" ");
        StringBuilder line=new StringBuilder();int row=0;
        for(String word:lines){
            if(word.isEmpty())continue;
            String proposed=line.length()==0?word:line+" "+word;
            if(proposed.length()>27&&line.length()>0){
                text(canvas,line.toString(),85,114+14*row,GRAY,SHADOW,true);
                if(++row>=3)return;
                line.setLength(0);
            }
            if(line.length()>0)line.append(' ');
            line.append(word);
        }
        if(line.length()>0&&row<3)text(canvas,line.toString(),85,114+14*row,GRAY,SHADOW,true);
    }
    private void summaryFrame(Canvas canvas){
        draw(canvas,"party_summary_background.png",0,0);
        draw(canvas,"party_summary_overlay.png",0,0);
        if(members.isEmpty())return;
        PokemonRamReader.Mon mon=members.get(selected);
        if(mon.species==4)draw(canvas,"party_summary_sprites.png",0,0);
        else if(mon.species==97||mon.species==99)draw(canvas,"party_summary_sprites_"+mon.species+".png",0,0);
        else portrait(canvas,mon,false,144,32);
        text(canvas,mon.name,3,18,Color.WHITE,GRAY,false);
        text(canvas,"Lv"+mon.level,66,18,Color.WHITE,GRAY,false);
        text(canvas,Integer.toString(mon.maxHp>0?mon.maxHp:mon.hp),24,33,Color.WHITE,GRAY,false);
        text(canvas,Integer.toString(mon.attack),24,49,Color.WHITE,GRAY,false);
        text(canvas,Integer.toString(mon.defense),24,65,Color.WHITE,GRAY,false);
        text(canvas,Integer.toString(mon.speed),24,81,Color.WHITE,GRAY,false);
        // The other labels and layout come from Crown's own summary screen.
        text(canvas,type(mon.type1),67,33,Color.WHITE,GRAY,false);
        if(mon.type2>0&&mon.type2!=mon.type1)text(canvas,type(mon.type2),67,49,Color.WHITE,GRAY,false);
        text(canvas,mon.crownRole,155,18,Color.WHITE,GRAY,false);
        if(mon.crownMove!=null)text(canvas,mon.crownMove,85,99,Color.WHITE,GRAY,false);
        description(canvas,mon.crownMoveDescription);
        text(canvas,mon.crownRange,2,114,GRAY,SHADOW,true);
        text(canvas,mon.crownEnergy,2,145,GRAY,SHADOW,true);
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);frame.eraseColor(Color.TRANSPARENT);
        partyFrame(new Canvas(frame));
        canvas.drawColor(Color.rgb(2,7,17));
        float limit=Math.min(getWidth()/240f,getHeight()/160f);
        int integer=(int)Math.floor(limit);float scale=integer>=1?integer:limit;
        float width=240*scale,height=160*scale;
        destination.set((getWidth()-width)/2,(getHeight()-height)/2,(getWidth()+width)/2,(getHeight()+height)/2);
        canvas.drawBitmap(frame,null,destination,paint);
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return true;
        float x=(event.getX()-destination.left)*240/destination.width();
        float y=(event.getY()-destination.top)*160/destination.height();
        if(!message.isEmpty()){message="";invalidate();performClick();return true;}
        if(summaryOpen){summaryOpen=false;invalidate();performClick();return true;}
        if(menuOpen){
            int row=(int)((y-95)/14);
            if(x>=160&&y>=95&&row>=0&&row<3){menuRow=row;choose();}
            else menuOpen=false;
            invalidate();performClick();return true;
        }
        if(x>=0&&x<180&&y>=72&&y<142){
            int slot=Math.min(2,(int)((y-72)/23))*3+Math.min(2,(int)(x/60));
            if(slot<members.size()){if(selected==slot){menuRow=0;menuOpen=true;}else selected=slot;invalidate();}
        }
        performClick();return true;
    }
    @Override public boolean performClick(){super.performClick();return true;}
}
