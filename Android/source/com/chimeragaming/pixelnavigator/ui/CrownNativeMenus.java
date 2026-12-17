package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/**
 * Crown's original Bag screen with live pockets and its own item menu. Actions are carried out
 * by CrownRamActions; the game's menus are never opened or moved from here.
 */
public final class CrownNativeMenus extends View {
    private static final String BASE="games/pokemon_crown/hud/native/";
    // Positions and colors measured against read-only captures of Crown's own Bag.
    private static final int[] POCKET_X={22,63,104,146,187};
    private static final int GRID_X=134,GRID_Y=42,CELL_W=34,CELL_H=40,COLUMNS=3,ROWS=3;
    private static final int WHITE=Color.WHITE,GRAY=0xff626262,SHADOW=0xffcdcdcd,CURSOR=0xef;
    // Crown's own Bag text, read from the cartridge.
    private static final String NO_HEALING="No one needs healing!",YES="Yes, toss items",NO="No, keep items",CHOOSE="Choose a Pokémon";
    private static final int[] MENU_HEIGHT={2,4,6,7};
    public interface Operations {void perform(String action,int item,int slot,int amount);}
    private final Map<String,Bitmap> pictures=new HashMap<>();
    private final Map<String,Bitmap> glyphs=new HashMap<>();
    private final Paint paint=new Paint();
    private final Bitmap frame=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final RectF destination=new RectF();
    private final Runnable changed;
    private final byte[] font,widths,smallFont,smallWidths;
    private final JSONObject characters,rules;
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private List<CrownRamActions.Member> party=Collections.emptyList();
    private Operations operations;
    private int pocket,cursor,scroll;
    private boolean bagReady,busy;
    // Pop-up state: item menu, party choice, toss quantity, toss confirmation and messages.
    private List<String> options=Collections.emptyList();
    private int menuRow=-1,chooseRow=-1,tossAmount,confirmRow=-1;
    private String choosing="",message="";
    private boolean partyMessage;
    private int giveTarget=-1;
    private float downX,downY;

    public CrownNativeMenus(Context context,Runnable changed)throws Exception {
        super(context);this.changed=changed;
        picture("bag_background.png");picture("bag_item_card.png");
        for(int n=0;n<6;n++)picture("bag_sprite_"+n+".png");
        for(int n=0;n<5;n++)picture("bag_pocket_"+n+".png");
        for(String piece:new String[]{"tl","t","tr","l","c","r","bl","b","br"})picture("bag_menu_"+piece+".png");
        for(String name:new String[]{"bag_message.png","party_message.png","bag_quantity.png","bag_quantity_arrows.png","bag_confirm.png","bag_select_button.png"})picture(name);
        font=asset("font_normal.bin");widths=asset("width_normal.bin");smallFont=asset("font_small.bin");smallWidths=asset("width_small.bin");
        characters=new JSONObject(new String(asset("font_map.json"),"UTF-8"));rules=new JSONObject(new String(asset("items.json"),"UTF-8"));
        if(font.length!=32768||widths.length!=512||smallFont.length!=16384||smallWidths.length!=512)throw new IllegalStateException("Crown native font is incomplete");
        paint.setFilterBitmap(false);paint.setAntiAlias(false);setContentDescription("Crown Bag");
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
        if(result==null)throw new IllegalStateException("Crown menu asset unavailable: "+name);
        pictures.put(name,result);return result;
    }
    private void draw(Canvas canvas,String name,int x,int y){try{canvas.drawBitmap(picture(name),x,y,paint);}catch(Exception unavailable){}}
    public void operations(Operations value){operations=value;}
    public void show(){cursor=scroll=0;giveTarget=-1;closePopups();update();}
    public void giveTo(int slot){giveTarget=slot;update();}
    public void bag(List<PokemonRamReader.Pocket> value){if(value==null)return;pockets=value;bagReady=true;if(pocket>=pockets.size())pocket=0;clamp();update();}
    public void party(List<CrownRamActions.Member> value){if(value!=null){party=value;update();}}
    public void waiting(){update();}
    /** An action finished; an empty result returns straight to the Bag, as Toss does in the game. */
    public void result(String value,boolean fromParty){busy=false;closePopups();message=value==null?"":value;partyMessage=fromParty;update();}
    private void update(){invalidate();if(changed!=null)changed.run();}
    private void closePopups(){options=Collections.emptyList();menuRow=chooseRow=confirmRow=-1;tossAmount=0;choosing="";message="";}
    private List<PokemonRamReader.Item> items(){return pocket<pockets.size()?pockets.get(pocket).items:Collections.<PokemonRamReader.Item>emptyList();}
    private PokemonRamReader.Item selected(){List<PokemonRamReader.Item> items=items();return cursor<items.size()?items.get(cursor):null;}
    private JSONObject rule(int item){return rules.optJSONObject(Integer.toString(item));}
    private void clamp(){
        int count=items().size();cursor=Math.max(0,Math.min(Math.max(0,count-1),cursor));
        int row=cursor/COLUMNS;if(row<scroll)scroll=row;if(row>=scroll+ROWS)scroll=row-ROWS+1;
    }
    private void selectPocket(int value){if(pockets.isEmpty())return;int next=Math.max(0,Math.min(pockets.size()-1,value));if(next!=pocket){pocket=next;cursor=scroll=0;}update();}
    /** Menu builder 0x09202AE0: Key Items offer Use; others Use, Give and Toss; Register when the item allows it. */
    private void openMenu(){
        PokemonRamReader.Item item=selected();if(item==null)return;JSONObject rule=rule(item.id);
        List<String> list=new ArrayList<>();list.add("Use");
        if(rule==null||rule.optInt("pocket")!=3){list.add("Give");list.add("Toss");}
        if(rule!=null&&rule.optBoolean("register"))list.add("Register");
        options=list;menuRow=0;
    }
    private void perform(String action,int item,int slot,int amount){
        if(operations==null){result("This action is unavailable.",false);return;}
        busy=true;operations.perform(action,item,slot,amount);update();
    }
    private void choose(String option){
        PokemonRamReader.Item item=selected();options=Collections.emptyList();menuRow=-1;if(item==null)return;
        if(option.equals("Toss")){tossAmount=1;return;}
        if(option.equals("Register")){perform("register",item.id,0,0);return;}
        if(option.equals("Give")){if(giveTarget>=0){int target=giveTarget;giveTarget=-1;perform("give",item.id,target,0);}else{choosing="give";chooseRow=0;}return;}
        JSONObject rule=rule(item.id);String use=rule==null?"game":rule.optString("use","game");
        if(use.equals("game")){message="Use this item in the game.";partyMessage=false;return;}
        // Use handler 0x092389A8 opens the party only when someone is hurt but still standing.
        boolean needed=false;for(CrownRamActions.Member member:party)if(member.hp!=0&&member.hp!=member.maxHp)needed=true;
        if(!needed){message=NO_HEALING;partyMessage=false;return;}
        choosing="use";chooseRow=0;
    }
    /** Controller input: 256 and 512 are L and R, 16 to 128 are the directions, 1 is A and 2 is B. */
    public void button(int button){
        if(busy)return;
        if(!message.isEmpty()){if(button==1||button==2)message="";update();return;}
        if(confirmRow>=0){
            if(button==64||button==128)confirmRow=1-confirmRow;
            else if(button==2)closePopups();
            else if(button==1){PokemonRamReader.Item item=selected();int amount=tossAmount;boolean yes=confirmRow==0;closePopups();if(yes&&item!=null)perform("toss",item.id,0,amount);}
            update();return;
        }
        if(tossAmount>0){
            PokemonRamReader.Item item=selected();int most=item==null?1:item.quantity;
            if(button==64)tossAmount=Math.min(most,tossAmount+1);else if(button==128)tossAmount=Math.max(1,tossAmount-1);
            else if(button==2)tossAmount=0;else if(button==1)confirmRow=0;
            update();return;
        }
        if(chooseRow>=0){
            if(button==64||button==128){if(!party.isEmpty())chooseRow=(chooseRow+(button==64?party.size()-1:1))%party.size();}
            else if(button==2){chooseRow=-1;choosing="";}
            else if(button==1&&chooseRow<party.size()){PokemonRamReader.Item item=selected();String action=choosing;int slot=party.get(chooseRow).slot;chooseRow=-1;choosing="";if(item!=null)perform(action,item.id,slot,0);}
            update();return;
        }
        if(menuRow>=0){
            if(button==64&&menuRow>0)menuRow--;else if(button==128&&menuRow<options.size()-1)menuRow++;
            else if(button==2){options=Collections.emptyList();menuRow=-1;}
            else if(button==1)choose(options.get(menuRow));
            update();return;
        }
        if(button==256||button==512){selectPocket(pocket+(button==512?1:-1));return;}
        int count=items().size();if(count==0)return;
        if(button==1){openMenu();update();return;}
        if(button==16&&cursor+1<count)cursor++;
        else if(button==32&&cursor>0)cursor--;
        else if(button==64&&cursor>=COLUMNS)cursor-=COLUMNS;
        else if(button==128&&cursor+COLUMNS<count)cursor+=COLUMNS;
        else if(button==128&&cursor/COLUMNS<(count-1)/COLUMNS)cursor=count-1;
        clamp();update();
    }
    private Bitmap glyph(byte[] source,int code,int color,int shadow,boolean small){
        String key=(small?"s":"n")+code+":"+color+":"+shadow;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int width=small?8:16;int[] pixels=new int[width*16];
        for(int y=0;y<16;y++)for(int x=0;x<width;x++){
            int at=small?code*32+(y/8)*16+(y&7)*2:code*64+(y/8*2+x/8)*16+(y&7)*2;
            int row=(source[at]&255)|((source[at+1]&255)<<8),value=(row>>((7-(x&7))*2))&3;
            pixels[y*width+x]=value==1?color:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,width,16,Bitmap.Config.ARGB_8888);glyphs.put(key,result);return result;
    }
    private int code(String letter){return letter.equals(" ")?0:letter.equals("▶")?CURSOR:characters.optInt(letter,-1);}
    /** Draws text with its glyph cells' top-left corner at x, top; returns the right edge. */
    private int text(Canvas canvas,String value,int x,int top,int color,int shadow,boolean small){
        byte[] source=small?smallFont:font,advance=small?smallWidths:widths;int left=x;
        for(int n=0;n<value.length();n++){
            int code=code(value.substring(n,n+1));if(code<0||code>255)continue;
            canvas.drawBitmap(glyph(source,code,color,shadow,small),left,top,paint);left+=advance[code]&255;
        }
        return left;
    }
    private int text(Canvas canvas,String value,int x,int top,int color,boolean small){return text(canvas,value,x,top,color,Color.TRANSPARENT,small);}
    private int width(String value){int total=0;for(int n=0;n<value.length();n++){int code=code(value.substring(n,n+1));if(code>=0&&code<256)total+=widths[code]&255;}return total;}
    /** Crown's framed pop-up window built from its own corner, edge and fill tiles. */
    private void window(Canvas canvas,int tileX,int tileY,int tilesWide,int tilesHigh){
        for(int ty=0;ty<tilesHigh;ty++)for(int tx=0;tx<tilesWide;tx++){
            String row=ty==0?"t":ty==tilesHigh-1?"b":"",column=tx==0?"l":tx==tilesWide-1?"r":"";
            String piece=row+column;draw(canvas,"bag_menu_"+(piece.isEmpty()?"c":piece)+".png",(tileX+tx)*8,(tileY+ty)*8);
        }
    }
    private void bag(Canvas canvas){
        draw(canvas,"bag_background.png",0,0);
        draw(canvas,"bag_pocket_"+pocket+".png",POCKET_X[Math.min(4,pocket)],13);
        draw(canvas,"bag_sprite_"+(Math.min(4,pocket)+1)+".png",33,39);
        if(!bagReady){text(canvas,"Waiting for",2,119,GRAY,false);text(canvas,"Crown gameplay",2,133,GRAY,false);return;}
        if(pocket<pockets.size())text(canvas,pockets.get(pocket).name,4,2,WHITE,false);
        List<PokemonRamReader.Item> items=items();
        for(int slot=0;slot<COLUMNS*ROWS;slot++){
            int index=scroll*COLUMNS+slot;if(index>=items.size())break;
            PokemonRamReader.Item item=items.get(index);int x=GRID_X+slot%COLUMNS*CELL_W,y=GRID_Y+slot/COLUMNS*CELL_H;
            if(index==cursor)draw(canvas,"bag_item_card.png",x,y);
            draw(canvas,"icons/"+item.id+".png",x,y);
            text(canvas,"x"+item.quantity,x+6,y+26,GRAY,true);
        }
        PokemonRamReader.Item item=selected();
        if(item!=null){
            text(canvas,item.name,3,104,WHITE,false);
            String[] lines=item.description.split("\n");
            for(int n=0;n<Math.min(3,lines.length);n++)text(canvas,lines[n],2,119+n*14,GRAY,false);
        }
    }
    private void popups(Canvas canvas){
        if(menuRow>=0&&!options.isEmpty()){
            // Window placement 0x09258ED0: width from the widest option, height from Crown's table.
            int widest=0;for(String option:options)widest=Math.max(widest,width(option));
            int inner=((widest+9)>>3)+1,count=options.size(),high=MENU_HEIGHT[Math.min(4,count)-1]+(count>3?1:0),top=count>3?8:10;
            window(canvas,18,top,inner+2,high+2);
            for(int n=0;n<count;n++)text(canvas,options.get(n),160,top*8+10+n*14,GRAY,SHADOW,false);
            text(canvas,"▶",152,top*8+10+menuRow*14,GRAY,SHADOW,false);
        }
        if(chooseRow>=0){
            int rows=Math.max(1,party.size()),high=(rows*14+21+7)/8;
            window(canvas,1,Math.max(0,(20-high)/2),27,high);int top=Math.max(0,(20-high)/2)*8;
            text(canvas,CHOOSE,16,top+6,GRAY,SHADOW,false);
            for(int n=0;n<party.size();n++){
                CrownRamActions.Member member=party.get(n);int y=top+20+n*14;
                text(canvas,member.name+"  Lv"+member.level,24,y,GRAY,SHADOW,false);
                String health=member.hp+"/"+member.maxHp;text(canvas,health,208-width(health),y,GRAY,SHADOW,false);
            }
            if(chooseRow<party.size())text(canvas,"▶",16,top+20+chooseRow*14,GRAY,SHADOW,false);
        }
        if(tossAmount>0){
            draw(canvas,"bag_quantity.png",72,48);
            text(canvas,"x"+tossAmount,82,58,GRAY,false);
            draw(canvas,"bag_quantity_arrows.png",110,56);
        }
        if(confirmRow>=0){
            draw(canvas,"bag_confirm.png",16,40);
            text(canvas,YES,32,50,GRAY,SHADOW,false);text(canvas,NO,32,64,GRAY,SHADOW,false);
            text(canvas,"▶",24,50+confirmRow*14,GRAY,SHADOW,false);
        }
        if(!message.isEmpty()){
            draw(canvas,partyMessage?"party_message.png":"bag_message.png",0,96);
            String[] lines=message.split("\n");int shadow=partyMessage?SHADOW:Color.TRANSPARENT;
            for(int n=0;n<Math.min(2,lines.length);n++){
                int end=text(canvas,lines[n],8,106+n*14,GRAY,shadow,false);
                // "was registered to" is followed by Crown's SELECT button sign.
                if(lines[n].endsWith("registered to "))draw(canvas,"bag_select_button.png",end+1,106+n*14+4);
            }
        }
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);frame.eraseColor(Color.TRANSPARENT);Canvas nativeCanvas=new Canvas(frame);bag(nativeCanvas);popups(nativeCanvas);
        float scale=Math.min(getWidth()/240f,getHeight()/160f);float width=240*scale,height=160*scale;
        destination.set((getWidth()-width)/2,(getHeight()-height)/2,(getWidth()+width)/2,(getHeight()+height)/2);
        canvas.drawBitmap(frame,null,destination,paint);
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();return true;}
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return true;
        float x=(event.getX()-destination.left)*240/destination.width(),y=(event.getY()-destination.top)*160/destination.height();
        if(busy)return true;
        if(!message.isEmpty()){button(1);return true;}
        if(confirmRow>=0){if(x>=16&&x<128&&y>=48&&y<62){confirmRow=0;button(1);}else if(x>=16&&x<128&&y>=62&&y<80){confirmRow=1;button(1);}else button(2);return true;}
        if(tossAmount>0){if(x>=72&&x<128&&y>=48&&y<80){if(x>=106)button(y<64?64:128);else button(1);}else button(2);return true;}
        if(chooseRow>=0){
            int rows=Math.max(1,party.size()),high=(rows*14+21+7)/8,top=Math.max(0,(20-high)/2)*8,row=(int)((y-top-20)/14);
            if(x>=8&&x<224&&row>=0&&row<party.size()&&y>=top+20){chooseRow=row;button(1);}else button(2);return true;
        }
        if(menuRow>=0){
            int count=options.size(),top=(count>3?8:10)*8+10,row=(int)((y-top)/14);
            if(x>=144&&row>=0&&row<count&&y>=top){menuRow=row;button(1);}else button(2);return true;
        }
        float dx=(event.getX()-downX)*240/destination.width(),dy=(event.getY()-downY)*160/destination.height();
        if(Math.abs(dx)>24&&Math.abs(dx)>Math.abs(dy)){selectPocket(pocket+(dx<0?1:-1));return true;}
        if(Math.abs(dy)>20){
            int rows=(items().size()+COLUMNS-1)/COLUMNS;scroll=Math.max(0,Math.min(Math.max(0,rows-ROWS),scroll+(dy<0?1:-1)));
            int first=scroll*COLUMNS,last=Math.min(items().size(),first+COLUMNS*ROWS)-1;if(cursor<first||cursor>last)cursor=Math.max(0,first);update();return true;
        }
        if(y>=13&&y<39){for(int n=0;n<POCKET_X.length;n++)if(x>=POCKET_X[n]-4&&x<POCKET_X[n]+36){selectPocket(n);return true;}}
        if(x>=GRID_X&&y>=GRID_Y&&y<GRID_Y+ROWS*CELL_H){
            int column=Math.min(COLUMNS-1,(int)((x-GRID_X)/CELL_W)),row=(int)((y-GRID_Y)/CELL_H),index=(scroll+row)*COLUMNS+column;
            if(index<items().size()){if(index==cursor)openMenu();else cursor=index;update();}
            return true;
        }
        performClick();return true;
    }
    @Override public boolean performClick(){super.performClick();return true;}
}
