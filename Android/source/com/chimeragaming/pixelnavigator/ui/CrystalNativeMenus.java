package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.*;
import android.view.MotionEvent;
import android.view.View;
import java.io.*;
import java.util.*;
import org.json.*;

/** Original 160 by 144 menu frames and cartridge menu controls. */
public final class CrystalNativeMenus extends View {
    private final Paint paint=new Paint();
    private final RectF screen=new RectF();
    private final byte[] font,fontExtra,expBar,pack,packMenu,femalePack,packLabels,statsTiles,frames,heldIcons;
    private final JSONObject metadata;
    private final Map<Integer,Bitmap> icons=new HashMap<>(),fronts=new HashMap<>();
    private final Bitmap image=Bitmap.createBitmap(160,144,Bitmap.Config.ARGB_8888);
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private List<PokemonRamReader.Mon> party=Collections.emptyList();
    private String mode="Bag";
    private int pocket,cursor,selected=-1,statPage,frameStyle;
    private float downX,downY;
    private long downTime;
    private boolean touching;
    private boolean female;
    private boolean ready;
    private final Runnable changed;
    public interface Actions {void tap(int x,int y);void swipe(int button);}
    private Actions actions;
    public interface Operations {void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second);}
    private Operations operations;
    private String[] options;
    private boolean heldOptions;
    private int optionRow,moveCursor,moveFrom=-1,switchFrom=-1,giveTarget=-1,heldTarget=-1;
    private boolean management,choosingTarget,choosingItem;
    private String pendingAction="",message="";
    private int pendingItem;
    private int tossStage,tossQuantity,tossMaximum,tossRow;
    private String tossName="";
    private boolean tossPending,tossComplete;
    private Bitmap tossBackdrop;
    private long animationStarted=android.os.SystemClock.uptimeMillis();
    private Bitmap live;
    private CrystalNativeInput.Frame lastFrame;
    private final Map<Integer,Integer> measuredColors=new HashMap<>();
    public CrystalNativeMenus(Context context,Runnable changed)throws Exception{
        super(context);this.changed=changed;font=asset("font.bin");fontExtra=asset("font_extra.bin");expBar=asset("exp_bar.bin");pack=asset("pack.bin");femalePack=asset("pack_f.bin");packMenu=asset("pack_menu.bin");packLabels=asset("pack_labels.bin");statsTiles=asset("stats_tiles.bin");frames=asset("frames.bin");heldIcons=asset("held_icons.bin");metadata=new JSONObject(new String(asset("native.json"),"UTF-8"));setContentDescription("Independent game menu with live RAM values");
        ColorSpace.Connector display=metadata.optString("displayColorSpace").equals("DISPLAY_P3")?ColorSpace.connect(ColorSpace.get(ColorSpace.Named.DISPLAY_P3),ColorSpace.get(ColorSpace.Named.SRGB)):null;
        JSONArray measured=metadata.optJSONArray("displayColors");if(measured!=null)for(int i=0;i<measured.length();i++){JSONArray entry=measured.getJSONArray(i);float[] rgb={entry.getInt(1)/255f,entry.getInt(2)/255f,entry.getInt(3)/255f};if(display!=null)display.transform(rgb);measuredColors.put(entry.getInt(0),Color.rgb(Math.round(rgb[0]*255),Math.round(rgb[1]*255),Math.round(rgb[2]*255)));}
    }
    private byte[] asset(String path)throws Exception{try(InputStream in=getContext().getAssets().open("games/pokemon_crystal_awakening/menus/"+path)){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[4096];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();}}
    public void actions(Actions value){actions=value;}
    public void operations(Operations value){operations=value;}
    public void result(String value){tossComplete=tossPending&&value.equals("Tossed the items.");message=tossComplete?"Threw away\n"+tossName+"(S).":wrap(value);tossPending=false;invalidate();}
    private static String wrap(String value){StringBuilder out=new StringBuilder();int length=0;for(String word:value.split(" ")){if(length>0&&length+word.length()+1>18){out.append('\n');length=0;}else if(length>0){out.append(' ');length++;}out.append(word);length+=word.length();}return out.toString();}
    public void button(int button){if(actions!=null){actions.swipe(button);return;}if(!ready)return;
        if(!message.isEmpty()){if(button==1||button==2){message="";tossBackdrop=null;tossComplete=false;}invalidate();return;}
        if(tossStage!=0){tossButton(button);invalidate();return;}
        if(button==2){if(options!=null)options=null;else if(moveFrom>=0)moveFrom=-1;else if(management)management=false;else if(choosingTarget||choosingItem){choosingTarget=false;choosingItem=false;switchFrom=-1;giveTarget=-1;}else if(selected>=0)selected=-1;invalidate();return;}
        if(options!=null){if(button==64||button==128)optionRow=(optionRow+(button==64?options.length-1:1))%options.length;else if(button==1){String option=options[optionRow];options=null;command(option);}invalidate();return;}
        if(management){int count=0;for(int id:party.get(selected).moves)if(id!=0)count++;if(button==64||button==128)moveCursor=Math.max(0,Math.min(count-1,moveCursor+(button==64?-1:1)));else if(button==1||button==4){if(moveFrom<0)moveFrom=moveCursor;else{perform("move",party.get(selected),0,moveFrom,moveCursor);moveFrom=-1;}}invalidate();return;}
        if(choosingTarget){if(button==64||button==128)cursor=Math.max(0,Math.min(party.size(),cursor+(button==64?-1:1)));else if(button==1){if(cursor<party.size()){if(switchFrom>=0){PokemonRamReader.Mon target=party.get(cursor);perform("switch",party.get(switchFrom),target.species,target.trainerId,cursor);}else perform(pendingAction,party.get(cursor),pendingItem,0,0);}choosingTarget=false;switchFrom=-1;}invalidate();return;}
        if(mode.equals("Bag")||choosingItem){if(pockets.isEmpty())return;if(button==16||button==32){pocket=(pocket+(button==16?1:3))%4;cursor=0;}else if(button==64||button==128)cursor=Math.max(0,Math.min(pockets.get(pocket).items.size(),cursor+(button==64?-1:1)));else if(button==1){List<PokemonRamReader.Item> items=pockets.get(pocket).items;if(cursor<items.size()){PokemonRamReader.Item item=items.get(cursor);pendingItem=item.id;if(choosingItem){if(pocket==0&&!item.name.toUpperCase(Locale.US).contains("MAIL")){perform("give",party.get(giveTarget),item.id,0,0);choosingItem=false;}else result("Cannot give that item.");}else{JSONArray attributes=metadata.optJSONArray("itemAttributes");JSONArray row=attributes==null?null:attributes.optJSONArray(item.id-1);if(row==null)result("Item menu unavailable.");else popup(CrystalBagRules.options(pocket,row.optInt(0),row.optInt(2)));}}}}
        else if(selected>=0){if(button==16||button==32||button==1){if(!party.get(selected).egg)statPage=(statPage+(button==32?2:1))%3;}else if((button==64||button==128)&&!party.isEmpty())selected=(selected+(button==64?party.size()-1:1))%party.size();}
        else{if(button==64||button==128)cursor=Math.max(0,Math.min(party.size(),cursor+(button==64?-1:1)));else if(button==1&&cursor<party.size())popup(CrystalPartyRules.options(party.get(cursor),metadata.optJSONArray("fieldMoves"),metadata.optJSONArray("moveNames")));}
        invalidate();changed.run();
    }
    private void popup(String[] values){options=values;optionRow=0;heldOptions=false;}
    private void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second){if(operations!=null)operations.perform(action,mon,item,first,second);else result("Action is unavailable.");}
    private void command(String option){
        if(option.equals("STATS")){selected=cursor;statPage=0;}
        else if(option.equals("MOVE")){selected=selected>=0?selected:cursor;management=true;moveCursor=0;moveFrom=-1;}
        else if(option.equals("SWITCH")){switchFrom=cursor;choosingTarget=true;pendingAction="switch";}
        else if(option.equals("ITEM")){heldTarget=selected>=0?selected:cursor;popup(new String[]{"GIVE","TAKE"});heldOptions=true;}
        else if(option.equals("TAKE")){perform("take",party.get(heldTarget),0,0,0);}
        else if(option.equals("GIVE")){if(mode.equals("Party")&&!choosingItem){giveTarget=selected>=0?selected:cursor;choosingItem=true;pocket=0;cursor=0;}else{pendingAction="give";choosingTarget=true;cursor=0;}}
        else if(option.equals("USE")){if(pendingItem==0x14||pendingItem==0x2a||pendingItem==0x2b)perform("use",null,pendingItem,0,0);else{pendingAction="use";choosingTarget=true;cursor=0;}}
        else if(option.equals("TOSS")){if(pocket!=0&&pocket!=1){result("Cannot toss that item.");return;}for(PokemonRamReader.Item item:pockets.get(pocket).items)if(item.id==pendingItem){tossMaximum=item.quantity;tossQuantity=1;tossName=item.name.toUpperCase(Locale.US);tossStage=1;tossRow=0;break;}}
        else if(option.equals("SEL"))result("Use the game to register items.");
        else if(!option.equals("CANCEL")&&!option.equals("QUIT"))result("Use the game for "+option+".");
    }
    public void frame(CrystalNativeInput.Frame value){if(value==null)return;if(lastFrame!=null&&value.lcdc==lastFrame.lcdc&&Arrays.equals(value.tiles,lastFrame.tiles)&&Arrays.equals(value.attributes,lastFrame.attributes)&&Arrays.equals(value.palettes,lastFrame.palettes)&&Arrays.equals(value.vram,lastFrame.vram)&&Arrays.equals(value.vram1,lastFrame.vram1)&&Arrays.equals(value.objects,lastFrame.objects))return;live=CrystalMenuFrameRenderer.render(value,measuredColors);lastFrame=value;ready=true;invalidate();}
    public void show(String mode,int slot){this.mode=mode;selected=slot;statPage=0;cursor=0;live=null;lastFrame=null;ready=!pockets.isEmpty()||!party.isEmpty();options=null;management=false;choosingTarget=false;choosingItem=false;switchFrom=-1;giveTarget=-1;moveFrom=-1;tossStage=0;tossPending=false;tossComplete=false;tossBackdrop=null;message="";animationStarted=android.os.SystemClock.uptimeMillis();invalidate();}
    private void tossButton(int button){
        if(button==2){tossStage=0;return;}
        if(tossStage==1){if(button==64)tossQuantity=tossQuantity==tossMaximum?1:tossQuantity+1;else if(button==128)tossQuantity=tossQuantity==1?tossMaximum:tossQuantity-1;else if(button==32)tossQuantity=Math.max(1,tossQuantity-10);else if(button==16)tossQuantity=Math.min(tossMaximum,tossQuantity+10);else if(button==1){tossStage=2;tossRow=0;}}
        else if(button==64||button==128)tossRow=1-tossRow;
        else if(button==1){tossStage=0;if(tossRow==0){tossBackdrop=Bitmap.createBitmap(160,144,Bitmap.Config.ARGB_8888);drawBag(new Canvas(tossBackdrop));tossPending=true;perform("toss",null,pendingItem,tossQuantity,tossMaximum);}}
    }
    public void waiting(){if(live==null)ready=false;invalidate();}
    public void gender(boolean value){female=value;}
    public void frameStyle(int value){frameStyle=Math.max(0,Math.min(8,value&15));}
    public void bag(List<PokemonRamReader.Pocket> value){pockets=value;ready=true;if(pocket>=value.size())pocket=0;cursor=Math.min(cursor,pockets.isEmpty()?0:pockets.get(pocket).items.size());invalidate();}
    public void party(List<PokemonRamReader.Mon> value){party=value;ready=true;if(selected>=party.size()){selected=-1;management=false;moveFrom=-1;}if(choosingTarget||!mode.equals("Bag"))cursor=Math.min(cursor,party.size());invalidate();}
    private int corrected(int rgb){int word=Math.round(Color.red(rgb)*31/255f)|(Math.round(Color.green(rgb)*31/255f)<<5)|(Math.round(Color.blue(rgb)*31/255f)<<10);return CrystalMenuFrameRenderer.color(word,measuredColors);}
    private int white(){return CrystalMenuFrameRenderer.color(32767,measuredColors);}
    private int pageColor(int page){JSONArray rgb=metadata.optJSONArray("statsColors").optJSONArray(page);return corrected(Color.rgb(rgb.optInt(0),rgb.optInt(1),rgb.optInt(2)));}
    private int tabColor(int page,int color){JSONArray rgb=metadata.optJSONArray("pageColors").optJSONArray(page*4+color);return corrected(Color.rgb(rgb.optInt(0),rgb.optInt(1),rgb.optInt(2)));}
    private Bitmap corrected(Bitmap source){int[] pixels=new int[source.getWidth()*source.getHeight()];source.getPixels(pixels,0,source.getWidth(),0,0,source.getWidth(),source.getHeight());for(int i=0;i<pixels.length;i++)if(Color.alpha(pixels[i])!=0)pixels[i]=corrected(pixels[i]);return Bitmap.createBitmap(pixels,source.getWidth(),source.getHeight(),Bitmap.Config.ARGB_8888);}
    private int[] colors(){try{JSONArray values=metadata.getJSONArray(female?"femalePackColors":"packColors");int[] result=new int[values.length()];for(int i=0;i<result.length;i++){JSONArray rgb=values.getJSONArray(i);result[i]=corrected(Color.rgb(rgb.getInt(0),rgb.getInt(1),rgb.getInt(2)));}return result;}catch(Exception invalid){throw new IllegalStateException(invalid);}}
    private void tile(Canvas canvas,byte[] bytes,int index,int x,int y,int[] colors,int palette){int[] pixels=new int[64];for(int row=0;row<8;row++){int low=bytes[index*16+row*2]&255,high=bytes[index*16+row*2+1]&255;for(int col=0;col<8;col++)pixels[row*8+col]=colors[palette*4+((low>>(7-col))&1)+(((high>>(7-col))&1)<<1)];}canvas.drawBitmap(pixels,0,8,x,y,8,8,true,paint);}
    private void glyph(Canvas canvas,int code,int x,int y,int color){
        if(code>=0x31&&code<=0x41){tile(canvas,statsTiles,code-0x31,x,y,new int[]{Color.TRANSPARENT,color,color,color},0);return;}
        if(code>=0x60&&code<0x7f){tile(canvas,fontExtra,code-0x60,x,y,new int[]{Color.TRANSPARENT,color,color,color},0);return;}
        if(code<128||code>255)return;
        byte[] source=code>=0xba&&code<=0xbf?frames:font;
        int offset=source==frames?(frameStyle*6+code-0xba)*8:(code-128)*8;
        paint.setColor(color);for(int row=0;row<8;row++){int bits=source[offset+row]&255;for(int col=0;col<8;col++)if((bits&(128>>col))!=0)canvas.drawRect(x+col,y+row,x+col+1,y+row+1,paint);}
    }
    private void text(Canvas canvas,String value,int x,int y,int color){try{JSONObject chars=metadata.getJSONObject("characters");int column=0,row=0;for(int i=0;i<value.length();i++){char c=value.charAt(i);if(c=='\n'){column=0;row+=16;continue;}String symbol=String.valueOf(c);if(c=='<'){int end=value.indexOf('>',i);if(end>=0){symbol=value.substring(i,end+1);i=end;}}int code=chars.optInt(symbol,127);glyph(canvas,code,x+column*8,y+row,color);column++;}}catch(Exception error){throw new IllegalStateException(error);}}
    private void box(Canvas canvas,int x,int y,int width,int height){paint.setColor(white());canvas.drawRect(x,y,x+width,y+height,paint);glyph(canvas,0xba,x,y,Color.BLACK);glyph(canvas,0xbc,x+width-8,y,Color.BLACK);glyph(canvas,0xbe,x,y+height-8,Color.BLACK);glyph(canvas,0xbf,x+width-8,y+height-8,Color.BLACK);for(int px=x+8;px<x+width-8;px+=8){glyph(canvas,0xbb,px,y,Color.BLACK);glyph(canvas,0xbb,px,y+height-8,Color.BLACK);}for(int py=y+8;py<y+height-8;py+=8){glyph(canvas,0xbd,x,py,Color.BLACK);glyph(canvas,0xbd,x+width-8,py,Color.BLACK);}}
    private void arrow(Canvas canvas,int x,int y,int color){glyph(canvas,0xed,x,y,color);}
    private void drawBag(Canvas canvas){int[] colors=colors();canvas.drawColor(colors[0]);for(int y=8;y<96;y+=8)for(int x=0;x<40;x+=8)tile(canvas,packMenu,0x24,x,y,colors,0);
        for(int x=0;x<20;x++)tile(canvas,packMenu,0x28+x,x*8,0,colors,x<10?1:2);
        int art=new int[]{1,3,0,2}[pocket]*15;byte[] bag=female?femalePack:pack;
        for(int y=0;y<3;y++)for(int x=0;x<5;x++)tile(canvas,bag,art+y*5+x,x*8,24+y*8,colors,5);
        int label=pocket*15;
        for(int y=0;y<3;y++)for(int x=0;x<5;x++)tile(canvas,packMenu,packLabels[label+y*5+x]&255,x*8,56+y*8,colors,4);
        box(canvas,0,96,160,48);if(pockets.isEmpty())return;
        List<PokemonRamReader.Item> items=pockets.get(pocket).items;int first=Math.max(0,cursor-4);
        for(int row=0;row<5;row++){int index=first+row;if(index>items.size())break;int y=16+row*16;if(index==cursor)arrow(canvas,56,y,colors[15]);
            if(index==items.size()){text(canvas,"CANCEL",64,y,Color.BLACK);continue;}PokemonRamReader.Item item=items.get(index);int tm=-1;
            if(pocket==3){tm=item.id-0xbf-(item.id>0xc3?1:0)-(item.id>0xdc?1:0);int move=metadata.optJSONArray("tmMoves").optInt(tm);String number=tm<50?String.format(Locale.US,"%02d",tm+1):"H"+(tm-49);text(canvas,number,40,y,Color.BLACK);text(canvas,metadata.optJSONArray("moveNames").optString(move-1,"?"),64,y,Color.BLACK);}
            else text(canvas,item.name.toUpperCase(Locale.US),64,y,Color.BLACK);
            if(pocket!=2&&(pocket!=3||tm<50)){String quantity="× "+item.quantity;text(canvas,quantity,160-quantity.length()*8,y+8,Color.BLACK);}}
        if(cursor<items.size()){String desc=metadata.optJSONObject("descriptions").optString(Integer.toString(items.get(cursor).id),"");text(canvas,desc,8,112,Color.BLACK);}
    }
    private Bitmap icon(PokemonRamReader.Mon mon){return icon(mon,false);}
    private Bitmap icon(PokemonRamReader.Mon mon,boolean second){int key=(mon.egg?253:mon.species+(mon.shiny?256:0))+(second?512:0);Bitmap result=icons.get(key);if(result==null)try{byte[] raw=asset("icons/"+(second?"frame2/":"")+(mon.egg?"egg":(mon.shiny?"shiny/":"")+mon.species)+".png");result=corrected(BitmapFactory.decodeByteArray(raw,0,raw.length));icons.put(key,result);}catch(Exception absent){}return result;}
    private void hp(Canvas canvas,PokemonRamReader.Mon mon,int x,int y,int width){paint.setColor(Color.BLACK);canvas.drawRect(x,y,x+width,y+5,paint);paint.setColor(Color.rgb(90,95,80));canvas.drawRect(x+1,y+1,x+width-1,y+4,paint);paint.setColor(mon.hp*4<mon.maxHp?Color.rgb(222,66,66):mon.hp*2<mon.maxHp?Color.rgb(222,173,49):Color.rgb(107,165,66));canvas.drawRect(x+1,y+1,x+1+(width-2)*mon.hp/(float)mon.maxHp,y+4,paint);}
    private static int hpPixels(PokemonRamReader.Mon mon){return mon.hp==0||mon.maxHp<=0?0:Math.max(1,48*mon.hp/mon.maxHp);}
    private static int hpPalette(PokemonRamReader.Mon mon){int filled=hpPixels(mon);return filled<10?2:filled<24?1:0;}
    private void partyIcon(Canvas canvas,PokemonRamReader.Mon mon,int slot){long frame=Math.max(0,android.os.SystemClock.uptimeMillis()-animationStarted)*60/1000;int speed=mon.egg?0:hpPalette(mon);int x=slot==cursor?8:0,y=4+slot*16;if(slot==cursor&&(frame&16)!=0)y-=2-speed;Bitmap icon=icon(mon,(frame/(9+speed*64)&1)!=0);if(icon!=null)canvas.drawBitmap(icon,x,y,paint);if(!mon.egg&&mon.held!=null&&!mon.held.isEmpty()&&!mon.held.equals("None")){paint.setColor(white());canvas.drawRect(x,y+8,x+8,y+16,paint);JSONArray palette=metadata.optJSONArray("partyObjectColors");int[] colors=new int[4];colors[0]=Color.TRANSPARENT;for(int i=1;i<4;i++){JSONArray rgb=palette.optJSONArray(i);colors[i]=corrected(Color.rgb(rgb.optInt(0),rgb.optInt(1),rgb.optInt(2)));}tile(canvas,heldIcons,mon.held.toUpperCase(Locale.US).contains("MAIL")?0:1,x,y+8,colors,0);}}
    private void drawParty(Canvas canvas){canvas.drawColor(white());for(int slot=0;slot<party.size();slot++){PokemonRamReader.Mon mon=party.get(slot);int y=8+slot*16;partyIcon(canvas,mon,slot);text(canvas,mon.name.toUpperCase(Locale.US),24,y,Color.BLACK);if(mon.egg)continue;text(canvas,(mon.level<100?"<LV>":"")+mon.level,64,y+8,Color.BLACK);String status=CrystalPartyRules.status(mon);if(!status.equals("OK"))text(canvas,status,40,y+8,Color.BLACK);text(canvas,String.format(Locale.US,"%3d/%3d",mon.hp,mon.maxHp),104,y,Color.BLACK);nativeHp(canvas,mon,88,y+8);}
        text(canvas,"CANCEL",8,8+party.size()*16,Color.BLACK);arrow(canvas,0,8+Math.min(cursor,party.size())*16,Color.BLACK);box(canvas,0,112,160,32);if(options==null)text(canvas,"Choose a POKéMON.",8,128,Color.BLACK);}
    private Bitmap front(PokemonRamReader.Mon mon){int key=mon.egg?253:mon.species+(mon.shiny?256:0);Bitmap result=fronts.get(key);if(result==null)try{byte[] raw=asset("front/"+(mon.egg?"egg":(mon.shiny?"shiny/":"")+mon.species)+".png");result=corrected(BitmapFactory.decodeByteArray(raw,0,raw.length));fronts.put(key,result);}catch(Exception absent){}return result;}
    private void nativeHp(Canvas canvas,PokemonRamReader.Mon mon,int x,int y){int color=CrystalMenuFrameRenderer.color(new int[]{736,703,31}[hpPalette(mon)],measuredColors);int[] colors={Color.TRANSPARENT,CrystalMenuFrameRenderer.color(16222,measuredColors),color,Color.BLACK};tile(canvas,fontExtra,0,x,y,colors,0);tile(canvas,fontExtra,1,x+8,y,colors,0);int filled=hpPixels(mon);for(int index=0;index<6;index++)tile(canvas,fontExtra,2+Math.max(0,Math.min(8,filled-index*8)),x+16+index*8,y,colors,0);glyph(canvas,0x41,x+64,y,Color.BLACK);}
    private void number(Canvas canvas,int value,int digits,int x,int y){text(canvas,String.format(Locale.US,"%"+digits+"d",value),x,y,Color.BLACK);}
    private static int experienceAt(int level,int growth){if(level<=1)return 0;int square=level*level,cube=square*level;switch(growth){case 1:return cube*3/4+10*square-30;case 2:return cube*3/4+20*square-70;case 3:return cube*6/5-15*square+100*level-140;case 4:return cube*4/5;case 5:return cube*5/4;default:return cube;}}
    static int experiencePixels(int current,int next,int experience){
        int span=next-current;if(span<=0||experience<=current)return 0;if(experience>=next)return 64;
        long remaining=64L*(next-experience);
        while(span>255){span>>=1;remaining>>=1;}
        return Math.max(0,Math.min(64,64-(int)(remaining/span)));
    }
    static int trainerGenderGlyph(int caughtGender){if(caughtGender==0||caughtGender==127)return -1;return (caughtGender&128)==0?239:245;}
    private static String typeName(int type){String[] names={"NORMAL","FIGHTING","FLYING","POISON","GROUND","ROCK","BIRD","BUG","GHOST","STEEL"};if(type<names.length)return names[type];String[] special={"FIRE","WATER","GRASS","ELECTRIC","PSYCHIC","ICE","DRAGON","DARK"};return type>=20&&type<28?special[type-20]:"?";}
    private void drawStats(Canvas canvas){canvas.drawColor(white());if(selected<0||selected>=party.size())return;PokemonRamReader.Mon mon=party.get(selected);if(mon.egg){drawEgg(canvas,mon);return;}JSONObject base=metadata.optJSONArray("baseData").optJSONObject(mon.species-1);Bitmap front=front(mon);if(front!=null)canvas.drawBitmap(front,0,0,paint);
        text(canvas,"№."+String.format(Locale.US,"%03d",mon.species),64,0,Color.BLACK);text(canvas,"<LV>"+mon.level,112,0,Color.BLACK);text(canvas,mon.name.toUpperCase(Locale.US),64,16,Color.BLACK);text(canvas,"/"+metadata.optJSONArray("speciesNames").optString(mon.species-1,"?"),72,32,Color.BLACK);
        int ratio=base.optInt("gender",255);if(ratio!=255)text(canvas,ratio==254||(ratio!=0&&(mon.dvs>>12)<=(ratio>>4))?"♀":"♂",144,0,Color.BLACK);if(mon.shiny)text(canvas,"⁂",152,0,Color.BLACK);
        int[] pageColors={pageColor(0),pageColor(1),pageColor(2)};for(int page=0;page<3;page++){int[] tab={Color.TRANSPARENT,tabColor(page,1),tabColor(page,2),Color.BLACK};int index=page==statPage?9:5;for(int ty=0;ty<2;ty++)for(int tx=0;tx<2;tx++)tile(canvas,statsTiles,index+ty*2+tx,104+page*16+tx*8,40+ty*8,tab,0);}
        text(canvas,"◀",96,48,Color.BLACK);text(canvas,"▶",152,48,Color.BLACK);for(int x=0;x<160;x+=8)glyph(canvas,0x62,x,56,Color.BLACK);paint.setColor(pageColors[statPage]);canvas.drawRect(0,64,160,144,paint);
        if(statPage==0){nativeHp(canvas,mon,0,72);number(canvas,mon.hp,3,8,80);text(canvas,"/",32,80,Color.BLACK);number(canvas,mon.maxHp,3,40,80);text(canvas,"STATUS/",0,96,Color.BLACK);text(canvas,"TYPE/",0,112,Color.BLACK);text(canvas,CrystalPartyRules.status(mon),48,104,Color.BLACK);JSONArray types=base.optJSONArray("types");text(canvas,typeName(types.optInt(0)),8,120,Color.BLACK);if(types.optInt(0)!=types.optInt(1))text(canvas,typeName(types.optInt(1)),8,136,Color.BLACK);
            for(int y=64;y<144;y+=8)glyph(canvas,0x31,72,y,Color.BLACK);text(canvas,"EXP POINTS",80,72,Color.BLACK);number(canvas,mon.experience,7,104,80);text(canvas,"LEVEL UP",80,96,Color.BLACK);int current=experienceAt(mon.level,base.optInt("growth")),next=experienceAt(Math.min(100,mon.level+1),base.optInt("growth"));number(canvas,mon.level==100?0:Math.max(0,next-mon.experience),7,104,104);text(canvas,"TO",112,112,Color.BLACK);text(canvas,"<LV>"+Math.min(100,mon.level+1),136,112,Color.BLACK);int length=mon.level==100?0:experiencePixels(current,next,mon.experience);glyph(canvas,0x40,80,128,Color.BLACK);glyph(canvas,0x41,152,128,Color.BLACK);int[] expColors={Color.TRANSPARENT,CrystalMenuFrameRenderer.color(16222,measuredColors),CrystalMenuFrameRenderer.color(32292,measuredColors),Color.BLACK};for(int i=0;i<8;i++){int filled=Math.max(0,Math.min(8,length-(7-i)*8));tile(canvas,filled>0&&filled<8?expBar:fontExtra,filled>0&&filled<8?filled-1:2+filled,88+i*8,128,expColors,0);}
        }else if(statPage==1){text(canvas,"ITEM",0,64,Color.BLACK);text(canvas,mon.held.equals("None")?"---":mon.held.toUpperCase(Locale.US),64,64,Color.BLACK);text(canvas,"MOVE",0,80,Color.BLACK);JSONArray pp=metadata.optJSONArray("movePP");for(int move=0;move<4;move++){int id=mon.moves[move];text(canvas,id==0?"-":metadata.optJSONArray("moveNames").optString(id-1,"?"),64,80+move*16,Color.BLACK);if(id>0){tile(canvas,statsTiles,13,96,88+move*16,new int[]{Color.TRANSPARENT,Color.BLACK,Color.BLACK,Color.BLACK},0);tile(canvas,statsTiles,13,104,88+move*16,new int[]{Color.TRANSPARENT,Color.BLACK,Color.BLACK,Color.BLACK},0);int maximum=pp.optInt(id-1);maximum+=Math.min(7,maximum/5)*mon.ppUps[move];text(canvas,String.format(Locale.US,"%2d/%2d",mon.pp[move],maximum),120,88+move*16,Color.BLACK);}else text(canvas,"--",96,88+move*16,Color.BLACK);}
        }else{for(int y=64;y<144;y+=8)tile(canvas,statsTiles,0,80,y,new int[]{Color.TRANSPARENT,Color.BLACK,Color.BLACK,Color.BLACK},0);text(canvas,"<ID>№.",0,72,Color.BLACK);text(canvas,String.format(Locale.US,"%05d",mon.trainerId),16,80,Color.BLACK);text(canvas,"OT/",0,96,Color.BLACK);text(canvas,mon.ot.toUpperCase(Locale.US),16,104,Color.BLACK);int trainerGender=trainerGenderGlyph(mon.caughtGender);if(trainerGender>=0)glyph(canvas,trainerGender,72,104,Color.BLACK);String[] labels={"ATTACK","DEFENSE","SPCL.ATK","SPCL.DEF","SPEED"};int[] values={mon.attack,mon.defense,mon.spAttack,mon.spDefense,mon.speed};for(int stat=0;stat<5;stat++){text(canvas,labels[stat],88,64+stat*16,Color.BLACK);number(canvas,values[stat],3,136,72+stat*16);}}
    }
    private void drawEgg(Canvas canvas,PokemonRamReader.Mon mon){Bitmap picture=front(mon);if(picture!=null)canvas.drawBitmap(picture,0,0,paint);text(canvas,"EGG",64,8,Color.BLACK);text(canvas,"<ID>№.?????",64,24,Color.BLACK);text(canvas,"OT/?????",64,40,Color.BLACK);for(int x=0;x<160;x+=8)glyph(canvas,0x62,x,56,Color.BLACK);paint.setColor(pageColor(0));canvas.drawRect(0,64,160,144,paint);String value=mon.friendship<6?"It's making sounds\ninside. It's going\nto hatch soon!":mon.friendship<11?"It moves around\ninside sometimes.\nIt must be close\nto hatching.":mon.friendship<41?"Wonder what's\ninside? It needs\nmore time, though.":"This EGG needs a\nlot more time to\nhatch.";text(canvas,value,8,72,Color.BLACK);}
    private void drawMoves(Canvas canvas){canvas.drawColor(white());if(selected<0||selected>=party.size())return;PokemonRamReader.Mon mon=party.get(selected);box(canvas,0,8,160,88);box(canvas,0,88,160,56);paint.setColor(white());canvas.drawRect(16,0,40,16,paint);Bitmap icon=icon(mon);if(icon!=null)canvas.drawBitmap(icon,24,0,paint);String name=mon.name.toUpperCase(Locale.US);int titleEnd=Math.min(152,40+(name.length()+1+Integer.toString(mon.level).length())*8);canvas.drawRect(40,8,titleEnd,16,paint);text(canvas,name+"<LV>"+mon.level,40,8,Color.BLACK);
        for(int i=0;i<4;i++){int id=mon.moves[i],y=24+i*16;text(canvas,id==0?"-":metadata.optJSONArray("moveNames").optString(id-1,"?"),16,y,Color.BLACK);if(id!=0){int maximum=metadata.optJSONArray("movePP").optInt(id-1);maximum+=Math.min(7,maximum/5)*mon.ppUps[i];text(canvas,String.format(Locale.US,"PP %2d/%2d",mon.pp[i],maximum),80,y+8,Color.BLACK);}else text(canvas,"--",80,y+8,Color.BLACK);}
        arrow(canvas,8,24+moveCursor*16,Color.BLACK);int id=mon.moves[moveCursor];if(moveFrom>=0){text(canvas,"Move to where?",8,96,Color.BLACK);return;}if(id<1)return;JSONObject data=metadata.optJSONArray("moveData").optJSONObject(id-1);paint.setColor(white());canvas.drawRect(0,80,56,96,paint);text(canvas,"┌─────┐",0,80,Color.BLACK);text(canvas,"│TYPE/└",0,88,Color.BLACK);text(canvas,typeName(data.optInt("type")),16,96,Color.BLACK);text(canvas,"ATK/",96,96,Color.BLACK);text(canvas,data.optInt("power")<2?"---":String.format(Locale.US,"%3d",data.optInt("power")),128,96,Color.BLACK);text(canvas,metadata.optJSONObject("moveDescriptions").optString(Integer.toString(id),""),8,112,Color.BLACK);
    }
    private boolean bagOptions(){return mode.equals("Bag")&&!choosingItem;}
    private int optionWidth(){if(heldOptions)return 64;int width=bagOptions()?56:112;if(options!=null)for(String value:options)width=Math.max(width,value.length()*8+24);return Math.min(160,width);}
    private int optionTop(){return heldOptions?96:bagOptions()?CrystalBagRules.bagTop(options.length):CrystalBagRules.partyTop(options.length);}
    private int optionInset(){return bagOptions()?8:16;}
    private void drawOverlay(Canvas canvas){if(options!=null){int width=optionWidth(),height=options.length*16+(bagOptions()?8:16),x=160-width,y=optionTop(),inset=optionInset();box(canvas,x,y,width,height);for(int i=0;i<options.length;i++)text(canvas,options[i],x+16,y+inset+i*16,Color.BLACK);arrow(canvas,x+8,y+inset+optionRow*16,Color.BLACK);}if(tossStage!=0){box(canvas,0,96,160,48);if(tossStage==1){text(canvas,"Throw away how\nmany?",8,112,Color.BLACK);box(canvas,120,72,40,24);text(canvas,String.format(Locale.US,"×%02d",tossQuantity),128,80,Color.BLACK);}else{text(canvas,"Throw away "+tossQuantity+"\n"+tossName+"(S)?",8,112,Color.BLACK);box(canvas,112,56,48,40);text(canvas,"YES\nNO",128,64,Color.BLACK);arrow(canvas,120,64+tossRow*16,Color.BLACK);}}if(!message.isEmpty()){box(canvas,0,96,160,48);text(canvas,message,8,112,Color.BLACK);if(tossComplete){paint.setColor(white());canvas.drawRect(144,136,152,144,paint);glyph(canvas,0xee,144,136,Color.BLACK);}}}
    @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);Canvas nativeCanvas=new Canvas(image);if(live!=null){}else if(!ready){nativeCanvas.drawColor(white());box(nativeCanvas,0,56,160,40);text(nativeCanvas,"Waiting for\ngame RAM...",8,64,Color.BLACK);}else{if(management)drawMoves(nativeCanvas);else if(choosingTarget)drawParty(nativeCanvas);else if(mode.equals("Bag")||choosingItem){if(tossComplete&&tossBackdrop!=null)nativeCanvas.drawBitmap(tossBackdrop,0,0,paint);else drawBag(nativeCanvas);}else if(selected>=0&&options==null)drawStats(nativeCanvas);else drawParty(nativeCanvas);drawOverlay(nativeCanvas);}float scale=Math.min(getWidth()/160f,getHeight()/144f);screen.set((getWidth()-160*scale)/2,(getHeight()-144*scale)/2,(getWidth()+160*scale)/2,(getHeight()+144*scale)/2);paint.setFilterBitmap(false);canvas.drawBitmap(live!=null?live:image,null,screen,paint);if(live==null&&ready&&!party.isEmpty()&&!management&&!choosingItem&&(choosingTarget||(mode.equals("Party")&&(selected<0||options!=null))))postInvalidateOnAnimation();}
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downTime=event.getEventTime();downX=event.getX();downY=event.getY();touching=screen.contains(downX,downY);return touching;}
        if(event.getActionMasked()==MotionEvent.ACTION_CANCEL){touching=false;return true;}
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return true;
        if(!touching)return false;
        touching=false;
        if(!ready||screen.isEmpty())return true;
        float x=(event.getX()-screen.left)*160/screen.width(),y=(event.getY()-screen.top)*144/screen.height();
        float dx=(event.getX()-downX)*160/screen.width(),dy=(event.getY()-downY)*144/screen.height();
        boolean horizontal=Math.abs(dx)>16&&Math.abs(dx)>Math.abs(dy)*1.25f;
        boolean vertical=Math.abs(dy)>16&&Math.abs(dy)>Math.abs(dx)*1.25f;
        if(actions!=null){if(horizontal)actions.swipe(dx<0?16:32);else if(vertical)actions.swipe(dy<0?128:64);else if(Math.abs(dx)<=16&&Math.abs(dy)<=16){if(event.getEventTime()-downTime>=500)actions.swipe(2);else{actions.tap((int)x,(int)y);performClick();}}return true;}
        if(Math.abs(dx)<=16&&Math.abs(dy)<=16&&event.getEventTime()-downTime>=500){button(2);return true;}
        if(!message.isEmpty()){if(Math.abs(dx)<=16&&Math.abs(dy)<=16)button(1);return true;}
        if(tossStage!=0){if(vertical)button(dy<0?64:128);else if(horizontal)button(dx<0?32:16);else if(tossStage==2&&x>=112&&y>=64&&y<96){tossRow=(int)(y-64)/16;button(1);}else if(tossStage==1&&x>=120&&y>=72&&y<96)button(1);return true;}
        if(options!=null){if(vertical)button(dy<0?128:64);else if(!horizontal&&x>=160-optionWidth()&&y>=optionTop()+optionInset()&&y<optionTop()+optionInset()+options.length*16){optionRow=(int)(y-optionTop()-optionInset())/16;button(1);}return true;}
        if(management){if(vertical)button(dy<0?128:64);else if(!horizontal&&y>=24&&y<88){moveCursor=Math.max(0,Math.min(3,(int)(y-24)/16));button(1);}return true;}
        if(choosingTarget){if(vertical)button(dy<0?128:64);else if(!horizontal&&y>=8&&y<112){cursor=Math.max(0,Math.min(party.size(),(int)(y-8)/16));button(1);}return true;}
        if(horizontal){
            int direction=dx<0?1:-1;
            if(mode.equals("Bag")||choosingItem){pocket=(pocket+direction+4)%4;cursor=0;}
            else if(selected>=0){if(!party.get(selected).egg)statPage=(statPage+direction+3)%3;}
            else if(!party.isEmpty()){selected=Math.min(cursor,party.size()-1);statPage=0;}
        }else if(vertical){
            int direction=dy<0?1:-1;
            if((mode.equals("Bag")||choosingItem)&&!pockets.isEmpty())cursor=Math.max(0,Math.min(pockets.get(pocket).items.size(),cursor+direction*4));
            else if(selected>=0&&!party.isEmpty())selected=(selected+direction+party.size())%party.size();
            else cursor=Math.max(0,Math.min(party.size(),cursor+direction));
        }else if(Math.abs(dx)<=16&&Math.abs(dy)<=16&&x>=0&&x<160&&y>=0&&y<144){
            if(mode.equals("Bag")||choosingItem){if(y<8){pocket=(pocket+(x<80?3:1))%4;cursor=0;}else if(!pockets.isEmpty()&&y>=16&&y<96){cursor=Math.min(pockets.get(pocket).items.size(),Math.max(0,cursor-4)+(int)((y-16)/16));button(1);}}
            else if(selected>=0){if(y<56&&x<56)selected=-1;else if(party.get(selected).egg){}else if(statPage==1&&y>=64&&y<72)command("ITEM");else if(statPage==1&&y>=80)command("MOVE");else if(y>=40&&y<56&&x>=104&&x<152)statPage=Math.max(0,Math.min(2,(int)(x-104)/16));else statPage=(statPage+1)%3;}
            else{int slot=(int)(y-8)/16;if(slot>=0&&slot<party.size()){cursor=slot;button(1);}}
            performClick();
        }
        invalidate();changed.run();return true;
    }
    @Override public boolean performClick(){return super.performClick();}
}
