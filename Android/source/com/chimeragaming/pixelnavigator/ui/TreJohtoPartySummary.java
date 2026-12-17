package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** The four GBA-sized Party summary pages used by Team Rocket Edition Johto. */
public final class TreJohtoPartySummary {
    public static final int INFO=0, SKILLS=1, BATTLE_MOVES=2, CONTEST_MOVES=3, PAGE_COUNT=4;
    private static final int INK=0xff40464a, WHITE=0xfff9fff8;
    private static final int DARK=0xff205454, MINT=0xff94cf9d, LAVENDER=0xffeab5ee;
    private static final String[] TITLES={"POKÉMON INFO","POKÉMON SKILLS","BATTLE MOVES","CONTEST MOVES"};
    private static final String[] NATURES={"Hardy","Lonely","Brave","Adamant","Naughty","Bold","Docile","Relaxed","Impish","Lax","Timid","Hasty","Serious","Jolly","Naive","Modest","Mild","Quiet","Bashful","Rash","Calm","Gentle","Sassy","Careful","Quirky"};
    private static final String[] TYPES={"NORMAL","FIGHT","FLYING","POISON","GROUND","ROCK","BUG","GHOST","STEEL","???","FIRE","WATER","GRASS","ELECTR","PSYCHIC","ICE","DRAGON","DARK"};

    /** Extra cartridge facts unavailable from the current party record decoder. */
    public static final class Details {
        public int regionalDex=-1,type1=-1,type2=-1,experienceNextLevel=-1;
        public String abilityName="",abilityDescription="",metPlace="",ribbon="NONE";
        public final String[] moveNames=new String[4],moveTypes=new String[4];
        public final String[] contestTypes=new String[4],moveDescriptions=new String[4];
        public final int[] maxPp=new int[4];
    }

    private final Context context;
    private final Paint paint=new Paint();
    private final Map<String,Bitmap> sprites=new HashMap<>();
    private final Map<Long,Bitmap> glyphs=new HashMap<>();
    private final byte[] font,widths;
    private final JSONObject characters;
    private JSONArray species;

    public TreJohtoPartySummary(Context context){
        this.context=context;
        paint.setAntiAlias(false);
        paint.setFilterBitmap(false);
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));
        byte[] f=null,w=null;JSONObject c=null;
        try{
            f=read("games/pokemon_team_rocket_edition_dragonsden/hud/native/font_normal.bin");
            w=read("games/pokemon_team_rocket_edition_dragonsden/hud/native/width_normal.bin");
            c=new JSONObject(new String(read("games/pokemon_team_rocket_edition_dragonsden/hud/native/font_map.json"),"UTF-8"));
            if(f.length!=32768||w.length!=512)throw new IllegalStateException("Incomplete native font");
        }catch(Exception unavailable){f=null;w=null;c=null;}
        font=f;widths=w;characters=c;
    }

    public static int page(int value){return (value%PAGE_COUNT+PAGE_COUNT)%PAGE_COUNT;}
    public static int next(int value){return page(value+1);}
    public static int previous(int value){return page(value-1);}
    /** Header dots select a page; the two controls beside them move one page. */
    public static int pageFromTap(float x,float y,int current){
        if(y>=0&&y<17&&x>=86&&x<150)return Math.min(3,Math.max(0,((int)x-86)/16));
        if(y>=0&&y<17&&x>=156&&x<171)return previous(current);
        if(y>=0&&y<17&&x>=171&&x<187)return next(current);
        return page(current);
    }

    /** Fills details from the current party record and bundled dex data. Overrides may replace any field. */
    public Details details(PokemonRamReader.Mon mon){
        Details result=new Details();
        result.type1=mon.type1;result.type2=mon.type2;
        result.abilityName=mon.abilityName;
        result.abilityDescription=mon.abilityDescription;
        result.metPlace=mon.metPlace;
        result.experienceNextLevel=mon.experienceNextLevel;
        System.arraycopy(mon.maxPp,0,result.maxPp,0,4);
        System.arraycopy(mon.moveNames,0,result.moveNames,0,4);
        System.arraycopy(mon.moveTypes,0,result.moveTypes,0,4);
        System.arraycopy(mon.contestTypes,0,result.contestTypes,0,4);
        try{
            if(species==null)species=new JSONArray(new String(read("games/pokemon_team_rocket_edition_dragonsden/battle_dex/species.json"),"UTF-8"));
            if(mon.species>0&&mon.species<=species.length()){
                JSONObject entry=species.optJSONObject(mon.species-1);
                if(entry!=null&&entry.optInt("id")==mon.species){
                    if(result.type1<0)result.type1=entry.optInt("type1",-1);
                    if(result.type2<0)result.type2=entry.optInt("type2",-1);
                }
            }
        }catch(Exception unavailable){}
        return result;
    }

    public void draw(Canvas canvas,PokemonRamReader.Mon mon,int currentPage){draw(canvas,mon,currentPage,details(mon));}
    public void draw(Canvas canvas,PokemonRamReader.Mon mon,int currentPage,Details details){
        if(mon==null)return;
        if(details==null)details=details(mon);
        int page=page(currentPage);
        if(nativeBackground(canvas,page)){
            nativeCommon(canvas,mon,details);
            switch(page){
                case INFO: nativeInfo(canvas,mon,details);break;
                case SKILLS: nativeSkills(canvas,mon,details);break;
                case BATTLE_MOVES: nativeMoves(canvas,mon,details,false);break;
                default: nativeMoves(canvas,mon,details,true);break;
            }
            pageControls(canvas);
            return;
        }
        background(canvas,page);
        common(canvas,mon,details,page);
        switch(page){
            case INFO: info(canvas,mon,details);break;
            case SKILLS: skills(canvas,mon,details);break;
            case BATTLE_MOVES: moves(canvas,mon,details,false);break;
            default: moves(canvas,mon,details,true);break;
        }
        pageControls(canvas);
    }

    private void pageControls(Canvas canvas){
        final int ink=0xff9343a5;
        for(int row=0;row<9;row++){
            int width=5-Math.abs(4-row);
            rect(canvas,ink,166-width,3+row,166,4+row);
            rect(canvas,ink,174,3+row,174+width,4+row);
        }
    }

    private boolean nativeBackground(Canvas canvas,int page){
        Bitmap image=sprite("hud/native/summary_page_"+page+".png");
        if(image==null||image.getWidth()!=240||image.getHeight()!=160)return false;
        paint.setColor(Color.WHITE);
        canvas.drawBitmap(image,0,0,paint);
        return true;
    }

    private void nativeCommon(Canvas c,PokemonRamReader.Mon mon,Details details){
        final int field=0xff9cdea4, stripeA=0xffdee6f6, stripeB=0xfff6f6de;
        rect(c,field,4,18,43,31);
        int dex=details.regionalDex>=0?details.regionalDex:mon.species==41?65:mon.species;
        text(c,"No"+String.format(java.util.Locale.ROOT,"%03d",dex),5,31,stripeB,9);
        for(int y=32;y<96;y++){
            rect(c,(y&1)==0?stripeA:stripeB,9,y,72,y+1);
            if((y&1)==0){
                rect(c,stripeB,9,y,10,y+1);
                rect(c,stripeB,71,y,72,y+1);
            }
        }
        Bitmap portrait=sprite("battle_dex/"+(mon.shiny?"shiny/":"")+mon.species+".png");
        if(portrait==null)portrait=mon.sprite;
        if(portrait!=null){paint.setColor(Color.WHITE);c.drawBitmap(portrait,9,32,paint);}
        rect(c,field,4,99,77,142);
        rect(c,0xff62b48b,4,142,77,144);
        rect(c,0xff006a62,4,144,77,160);
        text(c,fit(mon.name,12),5,114,Color.WHITE,10);
        text(c,"/"+fit(mon.name,11),5,130,Color.WHITE,10);
        Bitmap ball=sprite("hud/native/summary_ball.png");
        if(ball!=null){paint.setColor(Color.WHITE);c.drawBitmap(ball,0,120,paint);}
        text(c,"Lv"+mon.level,31,144,Color.WHITE,10);
        if(mon.gender==254)text(c,"♀",66,144,0xffbd5a52,10);
        else if(mon.gender==0)text(c,"♂",66,144,0xff629cde,10);
    }

    private void nativeInfo(Canvas c,PokemonRamReader.Mon mon,Details d){
        final int field=0xff9cdea4, white=0xfff6ffff;
        rect(c,field,85,33,238,48);
        rect(c,white,85,48,238,64);
        text(c,"OT/"+fit(mon.ot,11),86,48,Color.WHITE,9);
        text(c,"IDNo"+mon.trainerId,173,48,Color.WHITE,9);
        text(c,"TYPE/",86,63,Color.WHITE,9);
        nativeBadge(c,typeName(d.type1),119,49);
        if(d.type2>=0&&d.type2!=d.type1)nativeBadge(c,typeName(d.type2),163,49);
        rect(c,field,85,74,238,88);
        rect(c,white,85,88,238,103);
        text(c,fit(d.abilityName,24),87,89,0xff4a4139,10);
        wrapped(c,d.abilityDescription,87,104,147,9,1);
        rect(c,white,85,113,238,159);
        String nature=mon.nature>=0&&mon.nature<NATURES.length?NATURES[mon.nature]:"";
        if(!nature.isEmpty())text(c,nature+" Nature,",87,128,0xffe60808,9);
        if(mon.metLevel>0)text(c,"met at Lv"+mon.metLevel+",",87,143,0xff4a4139,9);
        if(!d.metPlace.isEmpty())text(c,fit(d.metPlace,23),87,158,0xffe60808,9);
    }

    private void nativeSkills(Canvas c,PokemonRamReader.Mon mon,Details d){
        final int field=0xffcdde7b, white=0xfff6ffee, ink=0xff4a4139;
        rect(c,white,84,33,159,44);
        rect(c,white,164,33,238,44);
        String item=mon.held==null||mon.held.isEmpty()?"NONE":mon.held.toUpperCase(java.util.Locale.ROOT);
        text(c,fit(item,12),105,47,ink,9);
        text(c,fit(d.ribbon,12),185,47,ink,9);
        rect(c,field,84,59,130,103);rect(c,white,130,59,176,103);
        rect(c,field,176,59,216,103);rect(c,white,216,59,238,103);
        String[] left={"HP","ATTACK","DEFENSE"};
        String[] right={"SP.ATK","SP.DEF","SPEED"};
        String[] leftValue={mon.hp+"/"+mon.maxHp,Integer.toString(mon.attack),Integer.toString(mon.defense)};
        String[] rightValue={Integer.toString(mon.spAttack),Integer.toString(mon.spDefense),Integer.toString(mon.speed)};
        for(int row=0;row<3;row++){
            int y=72+row*15;
            text(c,left[row],87,y,Color.WHITE,9);
            text(c,leftValue[row],133,y,ink,9);
            text(c,right[row],177,y,Color.WHITE,9);
            text(c,rightValue[row],220,y,ink,9);
        }
        rect(c,field,84,114,168,150);rect(c,white,168,114,238,150);
        text(c,"EXP.POINTS",86,132,Color.WHITE,9);
        text(c,Integer.toString(mon.experience),215,132,ink,9);
        text(c,"NEXT LV.",86,148,Color.WHITE,9);
        if(d.experienceNextLevel>mon.experience)
            text(c,Integer.toString(d.experienceNextLevel-mon.experience),221,148,ink,9);
        int progress=mon.experienceAtLevel>=0&&d.experienceNextLevel>mon.experienceAtLevel
                ?Math.max(0,Math.min(100,(mon.experience-mon.experienceAtLevel)*100/(d.experienceNextLevel-mon.experienceAtLevel))):0;
        rect(c,0xff735ad5,165,152,239,157);
        rect(c,0xffeede18,170,153,170+progress*67/100,155);
    }

    private void nativeMoves(Canvas c,PokemonRamReader.Mon mon,Details d,boolean contest){
        int panel=contest?0xffeea4ff:0xffacdedE;
        int ink=0xff4a4139;
        rect(c,panel,84,34,238,95);
        for(int row=0;row<4;row++){
            int y=34+row*15,id=mon.moves[row];
            String name=id==0?"-":d.moveNames[row]!=null&&!d.moveNames[row].isEmpty()?d.moveNames[row]:"MOVE "+id;
            if(id>0)nativeBadge(c,contest?empty(d.contestTypes[row],"SMART"):empty(d.moveTypes[row],"???"),84,y);
            text(c,fit(name,13),119,y+14,ink,9);
            if(id>0){
                int maximum=d.maxPp[row]>0?d.maxPp[row]:mon.maxPp[row];
                text(c,"PP"+mon.pp[row]+"/"+(maximum>0?Integer.toString(maximum):"--"),194,y+14,ink,9);
            }else text(c,"--",217,y+14,ink,9);
        }
        String description=d.moveDescriptions[0]==null?"":d.moveDescriptions[0];
        if(!description.isEmpty()){
            rect(c,contest?0xfffff6cd:0xfff6fff6,84,121,238,153);
            wrapped(c,description,86,135,148,9,2);
        }
    }

    private void nativeBadge(Canvas c,String value,int x,int y){
        int color=value.equals("POISON")?0xffa441a4:value.equals("FLYING")?0xffac94f6:
                value.equals("GRASS")?0xff5a9431:value.equals("DARK")?0xff735a4a:
                value.equals("NORMAL")?0xff837b73:value.equals("SMART")?0xff739c39:
                value.equals("TOUGH")?0xffd5b452:0xff626262;
        rect(c,color,x,y,x+33,y+14);
        text(c,fit(value,7),x+2,y+14,Color.WHITE,8);
    }

    private void background(Canvas c,int page){
        int right=page==INFO?0xff428f90:page==SKILLS?0xff5344b6:page==BATTLE_MOVES?0xff392acc:0xff5f8800;
        rect(c,DARK,0,0,240,160);
        rect(c,right,80,16,240,160);
        rect(c,MINT,1,17,79,158);
        rect(c,0xffefb3f1,0,0,240,16);
        rect(c,LAVENDER,0,13,240,16);
        for(int i=0;i<4;i++){
            int x=94+i*16;
            paint.setColor(page==i?0xfff8f3ff:0xff9343a5);
            c.drawCircle(x,7,3,paint);
        }
        text(c,TITLES[page],2,12,WHITE,10);
        paint.setColor(0xffed2924);
        c.drawCircle(193,7,5,paint);
        text(c,"A",190,12,WHITE,9);
        text(c,page<2?"CANCEL":"INFO",200,12,INK,9);
    }

    private void common(Canvas c,PokemonRamReader.Mon mon,Details details,int page){
        if(page==INFO||page==SKILLS){
            String number=details.regionalDex>=0?String.format(java.util.Locale.ROOT,"%03d",details.regionalDex):"---";
            text(c,"No."+number,3,27,0xffc8904e,9);
        }
        for(int i=0;i<3;i++)rect(c,i%2==0?0xffd3e9d4:0xfff4fbeb,6,29+i*13,77,30+i*13);
        Bitmap portrait=sprite("battle_dex/"+(mon.shiny?"shiny/":"")+mon.species+".png");
        if(portrait==null)portrait=mon.sprite;
        if(portrait!=null){paint.setColor(Color.WHITE);c.drawBitmap(portrait,9,31,paint);}
        text(c,fit(mon.name,12),4,116,WHITE,10);
        text(c,"/"+fit(mon.name,11),4,128,WHITE,9);
        text(c,"Lv"+mon.level,29,146,WHITE,10);
        if(mon.shiny)text(c,"*",65,141,0xffffe154,12);
        if(mon.gender==254)text(c,"♀",68,148,0xffe36c6e,10);
        else if(mon.gender==0)text(c,"♂",68,148,0xff589bdd,10);
        rect(c,0xffefecf1,4,137,18,152);
        rect(c,0xffdd5151,4,137,18,144);
        paint.setColor(0xff424b4c);c.drawCircle(11,144,3,paint);
        paint.setColor(WHITE);c.drawCircle(11,144,1,paint);
    }

    private void info(Canvas c,PokemonRamReader.Mon mon,Details d){
        section(c,81,18,239,31,"PROFILE",0xff72c6e3);
        panel(c,82,32,238,53,0xffeefbf9);
        text(c,"OT/"+fit(mon.ot,10),86,42,INK,9);
        text(c,"IDNo."+mon.trainerId,166,42,INK,9);
        text(c,"TYPE/",86,51,INK,9);
        type(c,typeName(d.type1),119,44);
        if(d.type2>=0&&d.type2!=d.type1)type(c,typeName(d.type2),164,44);
        section(c,81,55,239,68,"ABILITY",0xff77c2dc);
        panel(c,82,69,238,93,0xffedf7ee);
        text(c,fit(d.abilityName,22),86,79,INK,10);
        wrapped(c,d.abilityDescription,86,89,148,9,2);
        section(c,81,96,239,109,"TRAINER MEMO",0xff71bed8);
        panel(c,82,110,238,158,0xfff0fbf9);
        String nature=mon.nature>=0&&mon.nature<NATURES.length?NATURES[mon.nature]:"";
        if(!nature.isEmpty())text(c,nature+" Nature,",86,122,0xffa14b24,9);
        if(mon.metLevel>0)text(c,"met at Lv."+mon.metLevel+",",86,136,INK,9);
        if(!d.metPlace.isEmpty())text(c,fit(d.metPlace,22),86,151,0xffaa4e24,9);
    }

    private void skills(Canvas c,PokemonRamReader.Mon mon,Details d){
        section(c,81,18,157,30,"ITEM",0xffe8d52a);
        section(c,161,18,239,30,"RIBBON",0xffe8d52a);
        panel(c,82,31,158,43,0xfff7f9eb);panel(c,162,31,238,43,0xfff7f9eb);
        text(c,fit(mon.held==null||mon.held.isEmpty()?"NONE":mon.held.toUpperCase(java.util.Locale.ROOT),12),88,40,INK,9);
        text(c,fit(d.ribbon,12),169,40,INK,9);
        section(c,81,46,239,59,"STATS",0xffdfb73a);
        panel(c,82,60,238,114,0xfff3f9e8);
        stat(c,"HP",mon.hp+"/"+mon.maxHp,85,71);stat(c,"SP.ATK",Integer.toString(mon.spAttack),171,71);
        stat(c,"ATTACK",Integer.toString(mon.attack),85,82);stat(c,"SP.DEF",Integer.toString(mon.spDefense),171,82);
        stat(c,"DEFENSE",Integer.toString(mon.defense),85,93);stat(c,"SPEED",Integer.toString(mon.speed),171,93);
        section(c,81,117,239,130,"EXP.",0xffe4c33a);
        panel(c,82,131,238,158,0xfff3f9e8);
        stat(c,"EXP.POINTS",Integer.toString(mon.experience),86,142);
        if(d.experienceNextLevel>mon.experience)stat(c,"NEXT LV.",Integer.toString(d.experienceNextLevel-mon.experience),86,154);
        int left=Math.max(0,Math.min(100,mon.experienceAtLevel>=0&&d.experienceNextLevel>mon.experienceAtLevel
                ?(mon.experience-mon.experienceAtLevel)*100/(d.experienceNextLevel-mon.experienceAtLevel):0));
        rect(c,0xff878999,174,153,235,156);rect(c,0xffffd82a,175,154,175+left*59/100,155);
    }

    private void moves(Canvas c,PokemonRamReader.Mon mon,Details d,boolean contest){
        int strip=contest?0xff50b887:0xffd13bed;
        section(c,81,18,239,31,"MOVES",strip);
        panel(c,82,32,238,102,contest?0xfff6c4f9:0xffade0e7);
        for(int i=0;i<4;i++){
            int y=44+i*15;
            int id=mon.moves[i];
            String name=id==0?"-":d.moveNames[i]!=null&&!d.moveNames[i].isEmpty()?d.moveNames[i]:"MOVE "+id;
            type(c,contest?empty(d.contestTypes[i],"SMART"):empty(d.moveTypes[i],"???"),84,y-9);
            text(c,fit(name,13),115,y,INK,9);
            if(id>0){
                int maximum=d.maxPp[i]>0?d.maxPp[i]:mon.maxPp[i];
                text(c,"PP"+mon.pp[i]+"/"+(maximum>0?Integer.toString(maximum):"--"),195,y,INK,8);
            }
        }
        section(c,81,106,239,119,"DESCRIPTION",strip);
        panel(c,82,120,238,158,contest?0xfffff4d1:WHITE);
        String description=d.moveDescriptions[0]==null?"":d.moveDescriptions[0];
        wrapped(c,description,87,136,144,9,2);
    }

    private void stat(Canvas c,String label,String value,int x,int y){text(c,label,x,y,INK,8);text(c,value,x+Math.max(27,70-label.length()*5),y,INK,8);}
    private void section(Canvas c,int x1,int y1,int x2,int y2,String title,int color){
        rect(c,0xff4386a3,x1,y1,x2,y2);rect(c,color,x1+2,y1+2,x2-2,y2-2);
        text(c,title,x1+12,y2-2,WHITE,9);
    }
    private void panel(Canvas c,int x1,int y1,int x2,int y2,int color){rect(c,0xff4b8993,x1,y1,x2,y2);rect(c,color,x1+2,y1+2,x2-2,y2-2);}
    private void type(Canvas c,String type,int x,int y){
        int color=type.equals("POISON")?0xffa9619c:type.equals("FLYING")?0xff9b92c7:type.equals("GRASS")?0xff5ca944:type.equals("DARK")?0xff70594a:type.equals("NORMAL")?0xffa8a088:0xff78878b;
        rect(c,color,x,y,x+39,y+10);text(c,fit(type,7),x+2,y+8,WHITE,8);
    }
    private static String typeName(int id){return id>=0&&id<TYPES.length?TYPES[id]:"???";}
    private static String empty(String value,String fallback){return value==null||value.isEmpty()?fallback:value;}
    private static String fit(String value,int max){if(value==null)return "";return value.length()<=max?value:value.substring(0,Math.max(1,max-1))+".";}
    private void wrapped(Canvas c,String value,int x,int y,int width,int size,int lines){
        if(value==null)return;
        String remaining=value.trim();
        for(int line=0;line<lines&&!remaining.isEmpty();line++){
            String part=remaining;
            while(part.length()>1&&measure(part,size)>width)part=part.substring(0,part.length()-1);
            if(part.length()<remaining.length()){
                int space=part.lastIndexOf(' ');if(space>0)part=part.substring(0,space);
            }
            text(c,part,x,y+line*10,INK,size);
            remaining=remaining.substring(part.length()).trim();
        }
    }
    private int measure(String value,int size){
        if(font!=null&&size<=12){int width=0;for(int i=0;i<value.length();i++){int code=characters.optInt(value.substring(i,i+1),-1);if(code<0)return value.length()*size/2;width+=widths[code]&255;}return width;}
        paint.setTextSize(size);return (int)paint.measureText(value);
    }
    private void rect(Canvas c,int color,int x1,int y1,int x2,int y2){paint.setColor(color);c.drawRect(x1,y1,x2,y2,paint);}
    private void text(Canvas c,String value,int x,int baseline,int color,int size){
        if(value==null)return;
        if(font!=null&&size<=12){
            boolean nativeText=true;for(int i=0;i<value.length();i++)if(characters.optInt(value.substring(i,i+1),-1)<0){nativeText=false;break;}
            if(nativeText){
                paint.setColor(WHITE);
                int at=x;for(int i=0;i<value.length();i++){
                    int code=characters.optInt(value.substring(i,i+1),-1);
                    c.drawBitmap(glyph(code,color),at,baseline-14,paint);at+=widths[code]&255;
                }return;
            }
        }
        paint.setColor(color);paint.setTextSize(size);c.drawText(value,x,baseline,paint);
    }
    private Bitmap glyph(int code,int color){
        long key=((long)code<<32)|(color&0xffffffffL);Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int shadow=color==INK?0xffb8b8b8:0xff56545a;int[] pixels=new int[256];
        for(int y=0;y<16;y++)for(int x=0;x<16;x++){
            int at=code*64+(y/8*2+x/8)*16+(y&7)*2;
            int row=(font[at]&255)|((font[at+1]&255)<<8);
            int value=(row>>((7-(x&7))*2))&3;
            pixels[y*16+x]=value==1?color:value==2?shadow:Color.TRANSPARENT;
        }
        Bitmap result=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);glyphs.put(key,result);return result;
    }
    private Bitmap sprite(String path){
        if(sprites.containsKey(path))return sprites.get(path);
        Bitmap result=null;
        try(InputStream input=PokemonBundleInput.open(context.getAssets(),"games/pokemon_team_rocket_edition_dragonsden/"+path)){
            result=BitmapFactory.decodeStream(input);
        }catch(Exception unavailable){}
        sprites.put(path,result);return result;
    }
    private byte[] read(String path)throws Exception{
        try(InputStream input=PokemonBundleInput.open(context.getAssets(),path)){
            ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[4096];
            for(int count;(count=input.read(buffer))!=-1;)output.write(buffer,0,count);
            return output.toByteArray();
        }
    }
}
