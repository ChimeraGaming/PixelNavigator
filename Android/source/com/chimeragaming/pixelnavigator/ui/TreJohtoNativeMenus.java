package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/** Team Rocket Edition's GBA-sized Party and Bag, backed by live cartridge data. */
public final class TreJohtoNativeMenus extends View {
    public interface Operations {
        void perform(String action, PokemonRamReader.Mon mon, int item, int first, int second);
    }
    public interface NativeButtons { void send(TreJohtoNativeMenuDetector.Kind kind,int[] buttons); }
    public interface NativeTarget { void select(TreJohtoNativeMenuDetector.Kind kind,int target,int partyCount,int[] sourcePixels); }

    private static final int INK=0xff56545a, WHITE=0xfffaf8f8, BORDER=0xff626078;
    private static final int TEAL=0xff22675f, STRIPE=0xff3f9a99, BLUE=0xff90d0eb;
    private static final int ORANGE=0xffa84922, GREEN=0xff44bd82;
    private final Paint paint=new Paint();
    private final Bitmap frame=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);
    private final RectF destination=new RectF();
    private final Map<String,Bitmap> sprites=new HashMap<>(),glyphs=new HashMap<>();
    private final byte[] nativeFont,nativeWidths;
    private final JSONObject nativeCharacters;
    private final TreJohtoPartySummary partySummary;
    private Bitmap liveFrame;
    private int[] livePixels;
    private TreJohtoNativeMenuDetector.Kind liveKind=TreJohtoNativeMenuDetector.Kind.OTHER;
    private long liveFrameAt;
    private final Runnable changed;
    private Runnable closeRequested;
    private Operations operations;
    private NativeButtons nativeButtons;
    private NativeTarget nativeTarget;
    private List<PokemonRamReader.Mon> party=Collections.emptyList();
    private List<PokemonRamReader.Pocket> pockets=Collections.emptyList();
    private String mode="Bag",rootMode="Bag",message="",prompt="";
    private String nativeHint="Opening game menu...";
    private int selected=-1,pocket,itemRow,scroll,summary=-1,summaryPage,context=-1,contextRow,target=-1,pendingItem,giveTo=-1;
    private int tossItem,tossOwned,tossQuantity;
    private String tossName="";
    private String pendingAction="";
    private String[] choices;
    private boolean partyReady,bagReady;
    private float downX,downY;

    public TreJohtoNativeMenus(Context context,Runnable changed) {
        super(context);this.changed=changed;
        paint.setAntiAlias(false);paint.setFilterBitmap(false);
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));
        byte[] font=null,widths=null;JSONObject characters=null;
        try {
            font=asset("hud/native/font_normal.bin");
            widths=asset("hud/native/width_normal.bin");
            characters=new JSONObject(new String(asset("hud/native/font_map.json"),"UTF-8"));
            if(font.length!=32768||widths.length!=512)throw new IllegalStateException("Incomplete TRE font");
        }catch(Exception unavailable){font=null;widths=null;characters=null;}
        nativeFont=font;nativeWidths=widths;nativeCharacters=characters;
        partySummary=new TreJohtoPartySummary(context);
        setContentDescription("Team Rocket Edition Party and Bag with live game data");
    }

    public void operations(Operations value){operations=value;}
    public void nativeButtons(NativeButtons value){nativeButtons=value;}
    public void nativeTarget(NativeTarget value){nativeTarget=value;}
    public void onClose(Runnable value){closeRequested=value;}
    public void show(String value,int slot){mode=rootMode=value;nativeHint="Opening game menu...";selected=slot;summary=-1;summaryPage=0;context=-1;target=-1;giveTo=-1;pendingItem=0;pendingAction="";choices=null;message=prompt="";tossItem=tossOwned=tossQuantity=0;tossName="";itemRow=scroll=0;partyReady=bagReady=false;update();}
    public void nativeHint(String value){nativeHint=value==null?"Opening game menu...":value;invalidate();}
    public void party(List<PokemonRamReader.Mon> value){if(value==null)return;party=value;partyReady=true;if(selected>=party.size())selected=-1;if(summary>=party.size())summary=-1;update();}
    public void bag(List<PokemonRamReader.Pocket> value){if(value==null)return;pockets=value;bagReady=true;if(pocket>=pockets.size())pocket=0;itemRow=Math.min(itemRow,items().size());update();}
    public void waiting(){availability(false,false);}
    public void availability(boolean hasParty,boolean hasBag){partyReady=hasParty;bagReady=hasBag;update();}
    public void live(Bitmap bitmap,TreJohtoNativeMenuDetector.Kind kind,int[] pixels){
        if(kind==null)kind=TreJohtoNativeMenuDetector.Kind.OTHER;
        if(bitmap==null||kind==TreJohtoNativeMenuDetector.Kind.OTHER){
            if(bitmap!=null)bitmap.recycle();
            if(liveFrame!=null)liveFrame.recycle();
            liveFrame=null;livePixels=null;liveKind=TreJohtoNativeMenuDetector.Kind.OTHER;liveFrameAt=0;invalidate();
            return;
        }
        if(liveFrame!=null&&liveFrame!=bitmap)liveFrame.recycle();
        liveFrame=bitmap;livePixels=pixels;liveKind=kind;liveFrameAt=SystemClock.uptimeMillis();invalidate();
    }
    public void live(Bitmap bitmap,TreJohtoNativeMenuDetector.Kind kind){live(bitmap,kind,null);}
    public TreJohtoNativeMenuDetector.Kind liveKind(){return liveKind;}
    public int partyCount(){return party.size();}
    private boolean liveShown(){
        if(liveFrame==null||livePixels==null||SystemClock.uptimeMillis()-liveFrameAt>350)return false;
        return mode.equals("Bag")?liveKind==TreJohtoNativeMenuDetector.Kind.BAG:
                liveKind==TreJohtoNativeMenuDetector.Kind.PARTY||liveKind==TreJohtoNativeMenuDetector.Kind.SUMMARY;
    }
    public void result(String value){message=value==null?"":value;mode=rootMode;prompt="";choices=null;context=-1;target=-1;giveTo=-1;pendingItem=0;pendingAction="";tossItem=tossOwned=tossQuantity=0;tossName="";update();}
    private void update(){invalidate();if(changed!=null)changed.run();}
    private List<PokemonRamReader.Item> items(){return pockets.isEmpty()?Collections.<PokemonRamReader.Item>emptyList():pockets.get(pocket).items;}
    private void action(String name,PokemonRamReader.Mon mon,int item,int first,int second){
        if(operations==null){result("This action is unavailable.");return;}
        message="Updating game...";update();operations.perform(name,mon,item,first,second);
    }
    private void fill(Canvas canvas,int color,float left,float top,float right,float bottom){paint.setColor(color);canvas.drawRect(left,top,right,bottom,paint);}
    private byte[] asset(String path)throws Exception {
        try(InputStream input=PokemonBundleInput.open(getContext().getAssets(),
                "games/pokemon_team_rocket_edition_dragonsden/"+path)){
            ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[4096];
            for(int count;(count=input.read(buffer))!=-1;)output.write(buffer,0,count);
            return output.toByteArray();
        }
    }
    private Bitmap glyph(int code,int color){
        String key=code+":"+color;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int shadow=color==0xff626262?0xffd5d5cd:
                color==INK||color==0xff171518||color==0xff171314?0xffb8b8b8:0xff56545a;
        int[] pixels=new int[16*16];
        for(int y=0;y<16;y++)for(int x=0;x<16;x++){
            int at=code*64+(y/8*2+x/8)*16+(y&7)*2;
            int row=(nativeFont[at]&255)|((nativeFont[at+1]&255)<<8);
            int value=(row>>((7-(x&7))*2))&3;
            pixels[y*16+x]=value==1?color:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);
        glyphs.put(key,result);return result;
    }
    private float nativeTextWidth(String value){
        if(value==null||nativeCharacters==null)return 0;
        int width=0;for(int i=0;i<value.length();i++){
            int code=nativeCharacters.optInt(value.substring(i,i+1),-1);
            if(code>=0&&code<256)width+=nativeWidths[code]&255;
        }
        return width;
    }
    private void text(Canvas canvas,String value,float x,float baseline,int color,int size){
        if(nativeFont!=null&&size<=12){
            float left=x;String label=value==null?"":value;
            boolean nativeLabel=true;
            for(int i=0;i<label.length();i++){
                int code=nativeCharacters.optInt(label.substring(i,i+1),-1);
                if(code<0||code>=256){nativeLabel=false;break;}
            }
            if(nativeLabel){
                paint.setColor(Color.WHITE);paint.setFilterBitmap(false);
                for(int i=0;i<label.length();i++){
                    int code=nativeCharacters.optInt(label.substring(i,i+1),-1);
                    canvas.drawBitmap(glyph(code,color),left,baseline-14,paint);
                    left+=nativeWidths[code]&255;
                }
                return;
            }
        }
        paint.setColor(color);paint.setTextSize(size);paint.setStyle(Paint.Style.FILL);
        canvas.drawText(value==null?"":value,x,baseline,paint);
    }
    private void box(Canvas canvas,int x,int y,int width,int height){
        fill(canvas,BORDER,x,y,x+width,y+height);
        fill(canvas,0xff9993b0,x+2,y+2,x+width-2,y+height-2);
        fill(canvas,WHITE,x+4,y+4,x+width-4,y+height-4);
    }
    private Bitmap sprite(String path){
        if(sprites.containsKey(path))return sprites.get(path);
        Bitmap bitmap=null;
        try(InputStream input=PokemonBundleInput.open(getContext().getAssets(),"games/pokemon_team_rocket_edition_dragonsden/"+path)){
            bitmap=BitmapFactory.decodeStream(input);
        }catch(Exception unavailable){}
        sprites.put(path,bitmap);return bitmap;
    }
    private void sprite(Canvas canvas,String path,Rect target){Bitmap image=sprite(path);if(image!=null){paint.setColor(Color.WHITE);canvas.drawBitmap(image,null,target,paint);}}
    private static String shortName(String name,int limit){return name.length()<=limit?name:name.substring(0,limit-1)+".";}
    private float labelWidth(String value){
        if(nativeFont!=null)return nativeTextWidth(value);
        paint.setTextSize(10);return paint.measureText(value);
    }
    private String fitName(String name,int width){
        if(labelWidth(name)<=width)return name;
        String result=name;
        while(result.length()>1&&labelWidth(result+".")>width)result=result.substring(0,result.length()-1);
        return result+".";
    }
    private void bagDescription(Canvas canvas,String description){
        String remaining=description.replace('\n',' ').replace('\r',' ').trim().replaceAll("\\s+"," ");
        canvas.save();
        canvas.clipRect(3,101,105,158);
        paint.setTextSize(10);
        for(int line=0;line<3&&!remaining.isEmpty();line++){
            int end=remaining.length();
            while(end>1&&labelWidth(remaining.substring(0,end))>99)end--;
            if(end<remaining.length()){
                int space=remaining.lastIndexOf(' ',end);
                if(space>0)end=space;
            }
            String part=remaining.substring(0,end).trim();
            remaining=remaining.substring(end).trim();
            if(line==2&&!remaining.isEmpty()){
                while(!part.isEmpty()&&labelWidth(part+"...")>99)
                    part=part.substring(0,part.length()-1).trim();
                part+="...";
            }
            text(canvas,part,3,117+line*16,0xff171518,10);
        }
        canvas.restore();
    }
    private void stripes(Canvas canvas){fill(canvas,TEAL,0,0,240,160);for(int y=6;y<135;y+=3)fill(canvas,STRIPE,16,y,240,y+1);}
    private void member(Canvas canvas,PokemonRamReader.Mon mon,int slot,boolean focus){
        int x=slot==0?8:97,y=slot==0?26:9+(slot-1)*25,w=slot==0?77:140,h=slot==0?48:23;
        fill(canvas,0xff0b3435,x-1,y-1,x+w+2,y+h+2);
        fill(canvas,focus?0xffed7943:0xff184d51,x,y,x+w,y+h);
        fill(canvas,focus?BLUE:0xff4aa8a4,x+2,y+2,x+w-2,y+h-2);
        if(slot==0){
            sprite(canvas,"hud/native/party_lead_ball.png",new Rect(0,18,32,50));
            sprite(canvas,"icons/"+mon.species+(mon.shiny?"-1.png":"-0.png"),new Rect(0,21,32,53));
            text(canvas,fitName(mon.name,46),31,39,WHITE,10);
            text(canvas,"Lv"+mon.level,38,50,WHITE,9);
            if(mon.shiny)text(canvas,"*",73,39,0xffffe97c,12);
            if(mon.gender==254)text(canvas,"♀",73,50,0xffec6466,10);
            else if(mon.gender==0)text(canvas,"♂",73,50,0xff5c9edb,10);
            text(canvas,"HP",20,64,0xffffe190,10);
            int width=51,amount=mon.maxHp<1?0:Math.max(0,Math.min(width,width*mon.hp/mon.maxHp));
            fill(canvas,0xff56545a,32,56,83,62);
            fill(canvas,mon.hp*4<=mon.maxHp?0xffd76b5e:mon.hp*2<=mon.maxHp?0xffd9ba46:0xff98f8b3,32,57,32+amount,61);
            text(canvas,mon.hp+"/"+mon.maxHp,50,72,WHITE,9);
        }else{
            sprite(canvas,"hud/native/party_lead_ball.png",new Rect(x-10,y-1,x+22,y+31));
            sprite(canvas,"icons/"+mon.species+(mon.shiny?"-1.png":"-0.png"),
                    new Rect(x-10,y-9,x+22,y+23));
            text(canvas,fitName(mon.name,50),x+21,y+12,WHITE,9);
            text(canvas,"Lv"+mon.level,x+30,y+22,WHITE,9);
            if(mon.shiny)text(canvas,"*",x+64,y+12,0xffffe97c,11);
            if(mon.gender==254)text(canvas,"♀",x+64,y+22,0xffec6466,9);
            else if(mon.gender==0)text(canvas,"♂",x+64,y+22,0xff5c9edb,9);
            text(canvas,"HP",x+72,y+12,0xffffe190,9);
            int width=51,amount=mon.maxHp<1?0:Math.max(0,Math.min(width,width*mon.hp/mon.maxHp));
            fill(canvas,0xff56545a,x+89,y+6,x+140,y+12);
            fill(canvas,mon.hp*4<=mon.maxHp?0xffd76b5e:mon.hp*2<=mon.maxHp?0xffd9ba46:GREEN,
                    x+89,y+7,x+89+amount,y+11);
            text(canvas,mon.hp+"/"+mon.maxHp,x+107,y+22,WHITE,9);
        }
    }
    private void party(Canvas canvas){
        if(sprite("hud/native/party_background.png")!=null){
            sprite(canvas,"hud/native/party_background.png",new Rect(0,0,240,160));
            sprite(canvas,"hud/native/party_empty_slots.png",new Rect(0,0,240,160));
        }else stripes(canvas);
        for(int slot=0;slot<6;slot++)if(slot<party.size())member(canvas,party.get(slot),slot,slot==selected||selected<0&&slot==0);
        else if(sprite("hud/native/party_empty_slots.png")==null){int x=slot==0?9:97,y=slot==0?25:9+(slot-1)*25,w=slot==0?77:140,h=slot==0?52:23;
            fill(canvas,0xff0a3437,x,y,x+w,y+h);fill(canvas,0xff205b5c,x+2,y+2,x+w-2,y+h-2);}
        if(choices!=null){
            box(canvas,1,130,143,28);
            text(canvas,"Do what with this PkMn?",5,147,INK,10);
        }else{
            box(canvas,1,135,181,24);
            text(canvas,!prompt.isEmpty()?shortName(prompt,27):party.isEmpty()?"No Pokémon in Party.":"Choose POKÉMON or CANCEL.",8,151,INK,10);
        }
        if(sprite("hud/native/party_cancel_ball.png")!=null)
            sprite(canvas,"hud/native/party_cancel_ball.png",new Rect(183,137,204,158));
        else fill(canvas,0xff3e2f62,185,137,239,158);
        text(canvas,"CANCEL",202,151,WHITE,10);
    }
    private void summary(Canvas canvas){
        PokemonRamReader.Mon mon=party.get(summary);
        partySummary.draw(canvas,mon,summaryPage);
    }
    private void bag(Canvas canvas){
        if(sprite("hud/native/bag_background.png")!=null)
            sprite(canvas,"hud/native/bag_background.png",new Rect(0,0,240,160));
        else{
            fill(canvas,0xff8846dc,0,0,240,160);
            for(int y=1;y<160;y+=4)fill(canvas,y%8==1?0xff37a6f0:0xffa550ed,0,y,240,y+2);
            fill(canvas,0xff3e4b56,107,2,238,158);
            fill(canvas,0xfffff6c8,112,6,234,155);
        }
        sprite(canvas,"hud/native/bag_header_chevrons.png",new Rect(0,0,240,160));
        String label=pocket<pockets.size()?pockets.get(pocket).name:"Items";
        String title=fitName(TreJohtoBagLayer.title(pocket,label),66);
        text(canvas,title,32,21,0xff171314,11);
        // The captured native background includes its original Medicine marker.
        // Restore the strip before drawing the live pocket selection at the GBA spacing.
        fill(canvas,0xffd56aff,34,27,96,29);
        fill(canvas,0xff4a83ff,34,29,96,31);
        for(int p=0;p<8;p++){
            int x=34+p*8;
            if(p==pocket)fill(canvas,0xffff0000,x,27,x+4,31);
            else fill(canvas,0xffffffcd,x+1,28,x+3,30);
        }
        List<PokemonRamReader.Item> list=items();
        if(itemRow>=list.size()){
            // The native bag layer has an icon tile for a selected item. When
            // CLOSE BAG is selected, continue its stripe pattern instead.
            Bitmap background=sprite("hud/native/bag_background.png");
            if(background!=null){
                paint.setColor(Color.WHITE);
                canvas.drawBitmap(background,new Rect(36,70,68,98),new Rect(4,70,36,98),paint);
            }
            TreJohtoBagLayer.drawBackArrow(canvas,paint,sprite("hud/native/bag_back_arrow.png"),true);
        }
        drawBackpack(canvas);
        if(itemRow<list.size())
            sprite(canvas,"hud/native/items/"+list.get(itemRow).id+".png",new Rect(8,72,32,96));
        for(int row=0;row<7;row++){
            int index=scroll+row;if(index>list.size())break;
            int y=29+row*16;if(index==itemRow)text(canvas,">",114,y,0xff161518,11);
            if(index==list.size()){text(canvas,"CLOSE BAG",121,y,0xff171518,12);continue;}
            PokemonRamReader.Item item=list.get(index);
            text(canvas,fitName(item.name,83),121,y,0xff171518,11);
            text(canvas,"x"+item.quantity,210,y,0xff171518,10);
        }
        if(itemRow<list.size()){
            PokemonRamReader.Item item=list.get(itemRow);
            String desc=choices!=null&&context==itemRow
                    ?TreJohtoBagLayer.selectedDescription(item.name)
                    :item.description==null||item.description.isEmpty()?item.name:item.description;
            bagDescription(canvas,desc);
        }else{text(canvas,"Return to",3,117,0xff171518,11);text(canvas,"the field.",3,133,0xff171518,11);}
        if(!prompt.isEmpty())text(canvas,shortName(prompt,18),4,153,0xff171518,8);
    }
    private void drawBackpack(Canvas canvas){
        TreJohtoBagLayer.drawBackpack(canvas,paint,sprite("hud/native/bag_sprite.png"),
                sprite("hud/native/bag_sprite_key_open.png"),pocket);
    }
    private void overlay(Canvas canvas){
        if(choices!=null){
            if(mode.equals("Bag"))TreJohtoBagLayer.drawContext(canvas,choices,contextRow,
                    new TreJohtoBagLayer.MenuPainter(){
                        public void box(Canvas target,int x,int y,int width,int height){TreJohtoNativeMenus.this.box(target,x,y,width,height);}
                        public void text(Canvas target,String value,float x,float baseline,int color,int size){TreJohtoNativeMenus.this.text(target,value,x,baseline,color,size);}
                    });
            else{
                int height=choices.length*18+8,top=159-height;
                box(canvas,146,top,92,height);
                for(int i=0;i<choices.length;i++){
                    if(contextRow==i)contextCursor(canvas,153,top+5+i*18);
                    text(canvas,choices[i].toUpperCase(java.util.Locale.ROOT),160,top+16+i*18,INK,10);
                }
            }
        }
        if(tossItem>0){
            box(canvas,44,55,192,103);
            text(canvas,"Toss "+shortName(tossName,15)+"?",51,71,INK,10);
            text(canvas,"How many?",51,86,INK,10);
            text(canvas,"-",57,109,ORANGE,18);
            text(canvas,"-10",76,107,ORANGE,9);
            text(canvas,Integer.toString(tossQuantity),111,109,INK,16);
            text(canvas,"+10",170,107,ORANGE,9);
            text(canvas,"+",211,109,ORANGE,18);
            fill(canvas,0xff3e2f62,51,124,138,152);
            text(canvas,"TOSS",77,143,WHITE,11);
            fill(canvas,0xff3e2f62,143,124,230,152);
            text(canvas,"CANCEL",162,143,WHITE,11);
        }
        if(!message.isEmpty()){box(canvas,2,117,235,41);text(canvas,shortName(message,36),10,140,INK,10);text(canvas,"Tap to close",10,152,INK,8);}
    }
    private void contextCursor(Canvas canvas,int x,int y){
        for(int row=0;row<9;row++)fill(canvas,INK,x,y+row,x+5-Math.abs(4-row),y+row+1);
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);
        if(liveShown()){
            float scale=Math.min(getWidth()/240f,getHeight()/160f);
            destination.set((getWidth()-240*scale)/2,(getHeight()-160*scale)/2,(getWidth()+240*scale)/2,(getHeight()+160*scale)/2);
            paint.setColor(Color.WHITE);canvas.drawBitmap(liveFrame,null,destination,paint);
            return;
        }
        if(nativeButtons!=null){
            Canvas nativeCanvas=new Canvas(frame);
            fill(nativeCanvas,0xff020711,0,0,240,160);
            box(nativeCanvas,12,56,216,48);
            text(nativeCanvas,nativeHint,28,84,INK,11);
            float scale=Math.min(getWidth()/240f,getHeight()/160f);
            destination.set((getWidth()-240*scale)/2,(getHeight()-160*scale)/2,(getWidth()+240*scale)/2,(getHeight()+160*scale)/2);
            paint.setColor(Color.WHITE);canvas.drawBitmap(frame,null,destination,paint);
            return;
        }
        Canvas nativeCanvas=new Canvas(frame);
        if(!(mode.equals("Bag")?bagReady:partyReady)){
            fill(nativeCanvas,0xff020711,0,0,240,160);
            box(nativeCanvas,12,56,216,48);
            text(nativeCanvas,"Waiting for game RAM...",20,84,INK,11);
        }else if(mode.equals("Bag"))bag(nativeCanvas);
        else if(summary>=0&&summary<party.size())summary(nativeCanvas);
        else party(nativeCanvas);
        overlay(nativeCanvas);
        float scale=Math.min(getWidth()/240f,getHeight()/160f);
        destination.set((getWidth()-240*scale)/2,(getHeight()-160*scale)/2,(getWidth()+240*scale)/2,(getHeight()+160*scale)/2);
        paint.setColor(Color.WHITE);canvas.drawBitmap(frame,null,destination,paint);
    }
    private void choose(String value){
        if(value.equals("Back")||value.equals("Cancel")){choices=null;context=-1;return;}
        if(mode.equals("Party")){
            if(context<0||context>=party.size())return;
            PokemonRamReader.Mon mon=party.get(context);
            if(value.equals("Summary")){summary=context;summaryPage=0;selected=context;}
            else if(value.equals("Item")){
                choices=mon.heldItem==0?new String[]{"Give","Cancel"}:new String[]{"Give","Take","Cancel"};
                contextRow=0;update();return;
            }
            else if(value.equals("Switch")){target=context;selected=context;prompt="Choose another Pokémon.";}
            else if(value.equals("Give")){giveTo=context;mode="Bag";itemRow=scroll=0;prompt="Choose item to give.";}
            else if(value.equals("Take"))action("take",mon,0,0,0);
            else{
                int move=TreJohtoFieldMoves.moveId(mon,value);
                if(move>0)action("fieldMove",mon,0,move,0);
            }
        }else if(context>=0&&context<items().size()){
            PokemonRamReader.Item item=items().get(context);
            if(giveTo>=0&&value.equals("Give")){action("give",party.get(giveTo),item.id,0,0);mode="Party";selected=giveTo;giveTo=-1;}
            else if(value.equals("Use")||value.equals("Give")){
                pendingItem=item.id;pendingAction=value.equals("Use")?"use":"give";
                mode="Party";selected=-1;
                prompt=value.equals("Use")?"Use "+shortName(item.name,12)+" on whom?":"Choose a Pokémon.";
            }
            else if(value.equals("Toss")){tossItem=item.id;tossOwned=item.quantity;tossQuantity=1;tossName=item.name;}
        }
        choices=null;context=-1;
    }
    public void button(int button){
        if(liveShown()&&nativeButtons!=null){nativeButtons.send(liveKind,new int[]{button});return;}
        if(nativeButtons!=null){if(button==2)close();return;}
        if(!(mode.equals("Bag")?bagReady:partyReady))return;
        if(!message.isEmpty()){if(button==1||button==2){message="";update();}return;}
        if(tossItem>0){
            if(button==2)cancelToss();
            else if(button==64||button==128)changeTossQuantity(button==64?1:-1);
            else if(button==16||button==32)changeTossQuantity(button==16?10:-10);
            else if(button==1)confirmToss();
            update();return;
        }
        if(choices!=null){if(button==2){choices=null;context=-1;}
            else if(button==64||button==128||button==16||button==32)
                contextRow=mode.equals("Bag")?TreJohtoBagLayer.nextContext(contextRow,button,choices):
                        (contextRow+(button==64?choices.length-1:1))%choices.length;
            else if(button==1)choose(choices[contextRow]);update();return;}
        if(button==2){back();return;}
        if(mode.equals("Bag")){
            if(button==16||button==32){pocket=(pocket+(button==16?1:7))%8;itemRow=scroll=0;}
            else if(button==64||button==128){itemRow=Math.max(0,Math.min(items().size(),itemRow+(button==64?-1:1)));scroll=Math.max(0,Math.min(itemRow,Math.max(0,itemRow-6)));}
            else if(button==1&&itemRow<items().size()){context=itemRow;contextRow=0;choices=bagChoices(items().get(itemRow));}
            else if(button==1&&itemRow==items().size()){close();return;}
        }else if(summary>=0){
            if(button==2)summary=-1;
            else if(button==16)summaryPage=TreJohtoPartySummary.previous(summaryPage);
            else if(button==32)summaryPage=TreJohtoPartySummary.next(summaryPage);
        }
        else if(button==64||button==128){selected=Math.max(0,Math.min(party.size()-1,selected+(button==64?-1:1)));}
        else if(button==1&&selected>=0&&selected<party.size()){
            if(target>=0&&target!=selected){action("switch",party.get(target),0,selected,0);target=-1;}
            else if(pendingItem>0){action(pendingAction,party.get(selected),pendingItem,0,0);pendingItem=0;pendingAction="";}
            else{context=selected;contextRow=0;choices=partyChoices(party.get(selected));}
        }
        update();
    }
    private void changeTossQuantity(int amount){tossQuantity=Math.max(1,Math.min(tossOwned,tossQuantity+amount));}
    private void cancelToss(){tossItem=tossOwned=tossQuantity=0;tossName="";}
    private void confirmToss(){int item=tossItem,owned=tossOwned,quantity=tossQuantity;cancelToss();action("toss",null,item,quantity,owned);}
    private void close(){if(closeRequested!=null)closeRequested.run();}
    private void back(){
        if(summary>=0){summary=-1;update();return;}
        if(pendingItem>0||target>=0){pendingItem=0;pendingAction="";target=-1;mode=rootMode;selected=-1;prompt="";update();return;}
        if(giveTo>=0){mode="Party";selected=giveTo;giveTo=-1;prompt="";update();return;}
        close();
    }
    private String[] bagChoices(PokemonRamReader.Item item){
        if(giveTo>=0)return pocket==2||pocket>=6
                ?new String[]{"Cancel"}:new String[]{"Give","Cancel"};
        if(TreJohtoRamActions.canUseOnParty(item.id))
            return new String[]{"Use","Give","Toss","Cancel"};
        if(pocket==6||pocket==7)return new String[]{"Cancel"};
        if(pocket==2)return new String[]{"Toss","Cancel"};
        return new String[]{"Give","Toss","Cancel"};
    }
    private String[] partyChoices(PokemonRamReader.Mon mon){
        return TreJohtoFieldMoves.partyChoices(mon,party.size());
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();return destination.contains(downX,downY);}
        if(event.getActionMasked()!=MotionEvent.ACTION_UP)return true;
        if(!destination.contains(event.getX(),event.getY()))return true;
        if(Math.hypot(event.getX()-downX,event.getY()-downY)>40){
            if(!liveShown()&&nativeButtons==null&&summary>=0&&partyReady&&
                    Math.abs(event.getX()-downX)>Math.abs(event.getY()-downY)){
                summaryPage=event.getX()<downX?TreJohtoPartySummary.next(summaryPage):
                        TreJohtoPartySummary.previous(summaryPage);
                update();
                return true;
            }
            if(!liveShown()&&nativeButtons==null&&mode.equals("Bag")&&bagReady&&choices==null&&tossItem==0){
                float startX=(downX-destination.left)*240/destination.width();
                float startY=(downY-destination.top)*160/destination.height();
                float endY=(event.getY()-destination.top)*160/destination.height();
                if(startX>=108&&startY>=16&&startY<128){
                    int rows=Math.round((startY-endY)/16);
                    if(rows==0)rows=startY>endY?1:-1;
                    scroll=Math.max(0,Math.min(Math.max(0,items().size()-6),scroll+rows));
                    itemRow=Math.max(scroll,Math.min(scroll+6,itemRow));
                    update();
                }
            }
            return true;
        }
        float x=(event.getX()-destination.left)*240/destination.width(),y=(event.getY()-destination.top)*160/destination.height();
        if(liveShown()){
            if(nativeTarget!=null){
                int popup=TreJohtoTouchMapper.popupTargetIndex(liveKind,livePixels,x,y,party.size());
                if(popup>=0){
                    nativeTarget.select(liveKind,popup,party.size(),livePixels);
                    performClick();return true;
                }
            }
            if(liveKind==TreJohtoNativeMenuDetector.Kind.SUMMARY&&nativeTarget!=null){
                int target=TreJohtoTouchMapper.pageTargetIndex(livePixels,x,y);
                int current=TreJohtoTouchMapper.pageCurrentIndex(livePixels);
                if(target>=0&&current>=0&&target!=current){
                    nativeTarget.select(liveKind,target,party.size(),livePixels);
                    performClick();return true;
                }
            }
            if(nativeTarget!=null&&liveKind!=TreJohtoNativeMenuDetector.Kind.SUMMARY){
                int target=TreJohtoTouchMapper.targetIndex(liveKind,livePixels,x,y,party.size());
                if(target>=0){
                    nativeTarget.select(liveKind,target,party.size(),livePixels);
                    performClick();return true;
                }
            }
            int[] buttons=TreJohtoTouchMapper.buttons(liveKind,livePixels,x,y,party.size());
            if(buttons.length>0&&nativeButtons!=null)nativeButtons.send(liveKind,buttons);
            performClick();return true;
        }
        if(nativeButtons!=null){performClick();return true;}
        if(!(mode.equals("Bag")?bagReady:partyReady)){performClick();return true;}
        if(!message.isEmpty()){message="";update();return true;}
        if(tossItem>0){
            if(y>=124&&y<152){if(x>=51&&x<138)confirmToss();else if(x>=143&&x<230)cancelToss();}
            else if(y>=91&&y<116){
                if(x>=51&&x<74)changeTossQuantity(-1);
                else if(x>=74&&x<106)changeTossQuantity(-10);
                else if(x>=168&&x<202)changeTossQuantity(10);
                else if(x>=202&&x<230)changeTossQuantity(1);
            }
            update();performClick();return true;
        }
        if(choices!=null){
            int hit=mode.equals("Bag")?TreJohtoBagLayer.contextHit(x,y,choices):
                    x>=146&&y>=159-(choices.length*18+8)?
                    Math.min(choices.length-1,Math.max(0,(int)(y-(159-(choices.length*18+8))-4)/18)):-1;
            if(hit>=0){contextRow=hit;choose(choices[contextRow]);}
            else{choices=null;context=-1;}
            update();return true;
        }
        if(mode.equals("Bag")){
            if(x<108&&y<27){pocket=(pocket+(x<55?7:1))%8;itemRow=scroll=0;}
            else if(x>=35&&x<83&&y>=29&&y<35){pocket=Math.min(7,Math.max(0,((int)x-35)/6));itemRow=scroll=0;}
            else if(x>=108&&y>=16&&y<128){int tapped=scroll+((int)y-16)/16;if(tapped<items().size()){if(itemRow==tapped){context=tapped;contextRow=0;choices=bagChoices(items().get(tapped));}else itemRow=tapped;}else if(tapped==items().size()){close();return true;}}
        }else if(summary>=0){
            int page=TreJohtoPartySummary.pageFromTap(x,y,summaryPage);
            if(page!=summaryPage)summaryPage=page;
            else if(y>125&&x>185)summary=-1;
        }
        else if(y>=135){if(x>=185){back();return true;}selected=-1;}
        else{int slot=x<95?0:1+Math.max(0,((int)y-9)/25);if(slot<party.size()){if(target>=0&&target!=slot){action("switch",party.get(target),0,slot,0);target=-1;}else if(pendingItem>0){action(pendingAction,party.get(slot),pendingItem,0,0);pendingItem=0;pendingAction="";}else if(selected==slot){context=slot;contextRow=0;choices=partyChoices(party.get(slot));}else selected=slot;}}
        update();performClick();return true;
    }
    @Override public boolean performClick(){return super.performClick();}
    @Override protected void onDetachedFromWindow(){live(null,TreJohtoNativeMenuDetector.Kind.OTHER);super.onDetachedFromWindow();}
}
