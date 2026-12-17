package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;

/** Monomyth's original Party and five Summary pages, browsing live party data. */
public final class MonomythPartyMenu extends View {
    public interface Operations { void perform(String action,PokemonRamReader.Mon expected,int item,int first,int second); }
    private static final int WHITE=0xfffffaff,GRAY=0xff737173,INK=0xff393041,SHADOW=0xffc5dad5;
    private static final LinkedHashMap<String,Bitmap> ICONS=new LinkedHashMap<String,Bitmap>(32,.75f,true){protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>64;}};
    private final MonomythMenuAssets art;
    private final JSONObject metadata;
    private final Paint paint=new Paint();
    private final Runnable changed;
    private final LinkedHashMap<Bitmap,Bitmap> portraits=new LinkedHashMap<Bitmap,Bitmap>(8,.75f,true){protected boolean removeEldestEntry(Map.Entry<Bitmap,Bitmap> entry){return size()>16;}};
    // Original Summary OBJ tiles 284..307 and palette 08AC554C.
    private static final String[] BAR_TILES={
        "444444444444444433333333ffffffffffffffff444444444444444400000000",
        "444444444444444432333333f1fffffff1ffffff444444444444444400000000",
        "44444444444444442233333311ffffff11ffffff444444444444444400000000",
        "44444444444444442232333311f1ffff11f1ffff444444444444444400000000",
        "4444444444444444222233331111ffff1111ffff444444444444444400000000",
        "4444444444444444222232331111f1ff1111f1ff444444444444444400000000",
        "444444444444444422222233111111ff111111ff444444444444444400000000",
        "444444444444444422222232111111f1111111f1444444444444444400000000",
        "4444444444444444222222221111111111111111444444444444444400000000",
        "0044444440544555405445554054555540544555405445550044444400000000",
        "4444444454555544544554445455554454454444544544444444444400000000",
        "0400000044000000440000004400000044000000440000000400000000000000",
        "44444444ffffffffddddddddcbcbcbcbcbcbcbcbffffffff4444444400000000",
        "44444444ffffffffd8ddddddc7cbcbcbc7cbcbcbffffffff4444444400000000",
        "44444444ffffffff88dddddd87cbcbcb87cbcbcbffffffff4444444400000000",
        "44444444ffffffff88d8dddd87c7cbcb87c7cbcbffffffff4444444400000000",
        "44444444ffffffff8888dddd8787cbcb8787cbcbffffffff4444444400000000",
        "44444444ffffffff8888d8dd8787c7cb8787c7cbffffffff4444444400000000",
        "44444444ffffffff888888dd878787cb878787cbffffffff4444444400000000",
        "44444444ffffffff888888d8878787c7878787c7ffffffff4444444400000000",
        "44444444ffffffff888888888787878787878787ffffffff4444444400000000",
        "4044444444554545444544454455455444454445445545454044444400000000",
        "44444444455545f4454545ff445545ff454544ff454544f44444444400000000",
        "440000004f040000ff040000ff040000ff0400004f0400004400000000000000"};
    private static final int[] BAR_COLORS={0x00000000,0xff18d220,0xff00a100,0xff9499ac,0xff414041,0xffffd252,0xffffb241,0xff8bcaff,0xff52a1ee,0xff000000,0xff000000,0xffb4aa8b,0xff9c9173,0xff83899c,0xff62697b,0xfffffaff};
    private final Bitmap[][] barTiles=new Bitmap[3][24];
    private final List<PokemonRamReader.Mon> party=new ArrayList<>();
    private Operations operations;
    private Runnable back;
    private Consumer<PokemonRamReader.Mon> give;
    private PokemonRamReader.Mon switchSource;
    private int selected,page,action,move,swapMove=-1,switchFrom=-1,mode,pendingSlot=-1,ribbon;
    private String targetAction,message="";
    private int targetItem;
    private boolean waiting;
    private float scale=1,left,top;
    private static final int LIST=0,ACTIONS=1,ITEM=2,SUMMARY=3,MOVE_DETAIL=4,SWITCH=5,TARGET=6,MESSAGE=7,TARGET_MOVE=8,RIBBON_DETAIL=9;

    public MonomythPartyMenu(Context context,Runnable changed)throws Exception {
        super(context);this.changed=changed;art=new MonomythMenuAssets(context);metadata=art.json("party/metadata.json");paint.setFilterBitmap(false);paint.setAntiAlias(false);setFocusable(true);
    }
    /** Bounded independent icon cache, also used by the live HUD's Egg display. */
    public static Bitmap icon(Context context,int species,int frame,boolean egg) {
        int id=egg?405:species;if(id<0||id>405)return null;String key=id+"-"+(frame&1);
        synchronized(ICONS){Bitmap value=ICONS.get(key);if(value!=null)return value;try(InputStream in=GameAssetOpener.open(context.getAssets(),MonomythMenuAssets.ROOT+"party/icons/"+key+".png")){value=BitmapFactory.decodeStream(in);if(value!=null){value.setDensity(Bitmap.DENSITY_NONE);ICONS.put(key,value);}return value;}catch(Exception unavailable){return null;}}
    }
    public void party(List<PokemonRamReader.Mon> value){party.clear();if(value!=null)for(PokemonRamReader.Mon mon:value)if(mon!=null&&party.size()<6)party.add(mon);if(pendingSlot>=0&&!party.isEmpty()){selected=Math.min(pendingSlot,party.size()-1);pendingSlot=-1;if(current().egg)page=0;}else if(selected>=party.size()&&selected<6)selected=Math.max(0,party.size()-1);invalidate();}
    public void operations(Operations value){operations=value;}
    public void onBack(Runnable value){back=value;}
    public void onGive(Consumer<PokemonRamReader.Mon> value){give=value;}
    public void show(int slot){pendingSlot=slot>=0?Math.min(5,slot):-1;selected=pendingSlot>=0?pendingSlot:0;mode=slot>=0?SUMMARY:LIST;page=0;move=0;swapMove=-1;switchFrom=-1;switchSource=null;targetAction=null;message="";waiting=false;invalidate();}
    public void chooseTarget(String action,int item){targetAction=action;targetItem=item;selected=Math.min(selected,Math.max(0,party.size()-1));mode=TARGET;message="";waiting=false;invalidate();}
    public void waiting(){if(party.isEmpty())invalidate();}
    public void result(String value){waiting=false;message=value==null?"":value;mode=MESSAGE;swapMove=-1;switchFrom=-1;switchSource=null;invalidate();if(changed!=null)changed.run();}
    private PokemonRamReader.Mon current(){return selected>=0&&selected<party.size()?party.get(selected):null;}
    private JSONObject species(PokemonRamReader.Mon mon){JSONObject all=metadata.optJSONObject("species");JSONObject row=all==null||mon==null?null:all.optJSONObject(String.valueOf(mon.species));return row==null?new JSONObject():row;}
    private JSONObject move(int index){JSONArray all=metadata.optJSONArray("moves");return all!=null&&index>=0&&index<all.length()?all.optJSONObject(index):null;}
    private String speciesName(PokemonRamReader.Mon mon){return species(mon).optString("name",mon==null?"":mon.name);}
    private String name(PokemonRamReader.Mon mon){return mon.egg?"Egg":mon.name==null||mon.name.isEmpty()?speciesName(mon):mon.name;}
    private String nature(PokemonRamReader.Mon mon){JSONArray all=metadata.optJSONArray("natures");return all!=null&&mon.nature>=0&&mon.nature<all.length()?all.optString(mon.nature):"";}
    private void picture(Canvas canvas,String path,int x,int y){try{canvas.drawBitmap(art.picture("party/"+path),x,y,paint);}catch(Exception unavailable){}}
    private void text(Canvas c,String s,int x,int y,int font){art.text(c,s,x,y,font,INK,SHADOW);}
    private void partyText(Canvas c,String s,int x,int y){art.text(c,s,x,y,0,WHITE,GRAY);}
    private void fill(Canvas c,int color,int x,int y,int width,int height){paint.setColor(color);c.drawRect(x,y,x+width,y+height,paint);}
    private String clipped(String value,int width,int font){if(value==null)return"";while(!value.isEmpty()&&art.width(value,font)>width)value=value.substring(0,value.length()-1);return value;}
    private int slotX(int index){return(index&1)==0?8:120;}
    private int slotY(int index){return(index/2)*40+((index&1)==0?0:8);}
    @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);canvas.drawColor(Color.BLACK);scale=Math.min(getWidth()/240f,getHeight()/160f);if(scale<=0)return;left=(getWidth()-240*scale)/2;top=(getHeight()-160*scale)/2;canvas.save();canvas.translate(left,top);canvas.scale(scale,scale);if(mode==SUMMARY||mode==MOVE_DETAIL||mode==TARGET_MOVE||mode==RIBBON_DETAIL)drawSummary(canvas);else drawParty(canvas);canvas.restore();}
    private void drawParty(Canvas c){
        picture(c,"list-background.png",0,0);
        for(int n=0;n<6;n++){int x=slotX(n),y=slotY(n);if(n>=party.size()){picture(c,"panel-empty.png",x,y);continue;}PokemonRamReader.Mon mon=party.get(n);boolean chosen=n==selected;
            picture(c,mon.egg?(chosen?"panel-egg-selected.png":"panel-egg.png"):mon.hp==0?(chosen?"panel-fainted-selected.png":"panel-fainted.png"):(chosen?"panel-selected.png":"panel-idle.png"),x,y);
            picture(c,chosen?"ball-selected.png":"ball-idle.png",x,y+2);
            Bitmap mini=icon(getContext(),mon.species,(int)(System.currentTimeMillis()/280)&1,mon.egg);if(mini!=null)c.drawBitmap(mini,x+(chosen?0:-4),y+(chosen?-1:-2),paint);
            partyText(c,clipped(name(mon),66,0),x+33,y+2);
            if(!mon.egg){String gender=mon.gender==0?"♂":mon.gender==254?"♀":"";art.text(c,gender,x+100,y+2,0,mon.gender==0?0xff18b2ff:0xffff7141,GRAY);partyText(c,String.valueOf(mon.level),x+11,y+25);
                partyText(c,String.format(Locale.ROOT,"%3d/%3d",mon.hp,mon.maxHp),x+50,y+23);
                int width=mon.maxHp>0?Math.max(mon.hp>0?1:0,Math.min(56,mon.hp*56/mon.maxHp)):0;int dark,light;if(mon.hp*4<=mon.maxHp){dark=0xffc53800;light=0xffff7131;}else if(mon.hp*2<=mon.maxHp){dark=0xffcdaa08;light=0xffffe239;}else{dark=0xff5ad283;light=0xff73faac;}fill(c,dark,x+48,y+18,width,1);fill(c,light,x+48,y+19,width,2);
                String status=status(mon);if(!status.isEmpty())picture(c,"status-"+status+".png",x+80,y+27);
            }
            if(mon.heldItem>0)picture(c,"held.png",x+26,y+29);
        }
        picture(c,"cancel-ball.png",182,132);art.text(c,"Cancel",203,139,0,WHITE,GRAY);
        boolean menu=mode==ACTIONS||mode==ITEM;
        picture(c,menu?"action-prompt.png":"prompt.png",0,130);
        String prompt=party.isEmpty()?"Waiting for party data...":waiting?message:mode==TARGET?"Choose a Pokémon.":mode==SWITCH?"Move to where?":mode==MESSAGE?message:menu?"Do what with this Pokémon?":"Choose a Pokémon.";
        art.text(c,clipped(prompt,menu?132:170,7),6,137,7);
        if(menu){String[] labels=actions();int height=labels.length*16+16,y=160-height;drawWindow(c,144,y,96,height);for(int n=0;n<labels.length;n++)art.text(c,labels[n],160,y+7+n*16,7);drawArrow(c,151,y+9+action*16);}
        if(mode==SWITCH&&switchFrom>=0)picture(c,"ball-selected.png",slotX(switchFrom),slotY(switchFrom)+2);
    }
    private Bitmap portrait(Bitmap source){Bitmap cached=portraits.get(source);if(cached!=null)return cached;int width=source.getWidth(),height=source.getHeight();int[] pixels=new int[width*height];source.getPixels(pixels,0,width,0,0,width,height);for(int n=0;n<pixels.length;n++){int color=pixels[n],green=((Color.green(color)*31+127)/255)*2*255/63;pixels[n]=(color&0xffff00ff)|(green<<8);}Bitmap nativeColor=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);nativeColor.setDensity(Bitmap.DENSITY_NONE);portraits.put(source,nativeColor);return nativeColor;}
    private String status(PokemonRamReader.Mon mon){if(mon.hp==0)return"fainted";if((mon.status&7)!=0)return"sleep";if((mon.status&0x88)!=0)return"poison";if((mon.status&16)!=0)return"burn";if((mon.status&32)!=0)return"freeze";if((mon.status&64)!=0)return"paralysis";return"";}
    private void drawWindow(Canvas c,int x,int y,int w,int h){try{Bitmap frame=art.picture("party/actions.png");int sw=frame.getWidth(),sh=frame.getHeight();int[] sx={0,5,sw-5,sw},sy={0,5,sh-5,sh},dx={x,x+5,x+w-5,x+w},dy={y,y+5,y+h-5,y+h};for(int row=0;row<3;row++)for(int col=0;col<3;col++)c.drawBitmap(frame,new Rect(sx[col],sy[row],sx[col+1],sy[row+1]),new Rect(dx[col],dy[row],dx[col+1],dy[row+1]),paint);}catch(Exception unavailable){}}
    private void drawArrow(Canvas c,int x,int y){try{c.drawBitmap(art.glyph(0xef,7,INK,SHADOW),x,y-3,paint);}catch(Exception unavailable){}}
    private String[] actions(){if(mode==ITEM)return new String[]{"Give","Take","Cancel"};return party.size()>1?new String[]{"Summary","Switch","Item","Cancel"}:new String[]{"Summary","Item","Cancel"};}
    private void header(Canvas c,PokemonRamReader.Mon mon){if(mon.egg)return;text(c,"Lv"+mon.level,4,0,1);text(c,clipped(name(mon),62,1),40,0,1);if(mon.gender==0||mon.gender==254)art.text(c,mon.gender==0?"♂":"♀",104,0,1,mon.gender==0?0xff1861cd:0xfff13841,SHADOW);}
    private void drawSummary(Canvas c){
        PokemonRamReader.Mon mon=current();picture(c,"summary-pattern.png",0,0);if(mon==null)return;picture(c,mon.egg?"summary-egg.png":mode==RIBBON_DETAIL?"summary-ribbon-detail.png":mode==MOVE_DETAIL?(page==3?"detail-contest.png":"detail-battle.png"):"summary-"+page+".png",0,0);header(c,mon);
        if(mon.egg){drawEgg(c,mon);return;}
        if(mode==MOVE_DETAIL||mode==TARGET_MOVE){Bitmap mini=icon(getContext(),mon.species,0,false);if(mini!=null)c.drawBitmap(mini,192,24,paint);}else if(mon.sprite!=null)c.drawBitmap(portrait(mon.sprite),null,new Rect(175,42,239,106),paint);
        if(page<=1)picture(c,"ball-"+Math.max(0,Math.min(31,mon.ball))+".png",132,30);
        if(page==0)drawInfo(c,mon);else if(page==1)drawStats(c,mon);else if(page==2||page==3)drawMoves(c,mon);else drawRibbons(c,mon);
    }
    private void drawInfo(Canvas c,PokemonRamReader.Mon mon){JSONObject row=species(mon);art.text(c,String.format(Locale.ROOT,"%03d",row.optInt("number")),58,29,1,WHITE,INK);art.text(c,speciesName(mon),58,46,1,WHITE,INK);int t1=mon.type1>=0?mon.type1:row.optInt("type1"),t2=mon.type2>=0?mon.type2:row.optInt("type2");picture(c,"types/"+t1+".png",58,64);if(t2!=t1)picture(c,"types/"+t2+".png",94,64);art.text(c,mon.ot==null?"":mon.ot,58,81,1,WHITE,INK);art.text(c,String.format(Locale.ROOT,"%05d",mon.trainerId&65535),58,97,1,WHITE,INK);text(c,mon.heldItem>0?mon.held:"None",139,111,1);
        String place=mon.metPlace;if(place==null||place.isEmpty()){JSONArray names=metadata.optJSONArray("regions");place=names!=null?names.optString(mon.metLocation,""):"";}
        String prefix=nature(mon)+" nature",value;byte[] nativeData=secure(mon);int origin=nativeData==null?0:(((nativeData[38]&255)|((nativeData[39]&255)<<8))>>>7)&15;
        if(mon.nativeOwnTrainer){if(mon.metLevel==0)value=prefix+",\nhatched "+(mon.metLocation>0xd4?"somewhere ":"")+"at Lv5.";else if(mon.metLocation>0xd4)value=prefix+",\nmet somewhere at Lv"+mon.metLevel+".";else value=prefix+", met at Lv"+mon.metLevel+",\n"+place+".";}
        else if(mon.metLocation==255)value=prefix+", obtained in a fateful\nencounter at Lv"+mon.metLevel+".";
        else if(mon.metLocation==254||origin<1||origin>5||mon.metLocation>0xd4)value=prefix+",\nobtained in a trade.";
        else value=prefix+". Apparently met\nat Lv"+mon.metLevel+", "+place+".";
        text(c,art.wrap(value,228,1),6,129,1);
    }
    private void drawStats(Canvas c,PokemonRamReader.Mon mon){
        int[] values={mon.attack,mon.defense,mon.spAttack,mon.spDefense,mon.speed};for(int n=0;n<5;n++)art.right(c,String.valueOf(values[n]),82,30+n*17,1,WHITE,INK);
        drawBar(c,mon.hp,mon.maxHp,true,mon.level,172,18);
        drawBar(c,Math.max(0,mon.experience-mon.experienceAtLevel),Math.max(0,mon.experienceNextLevel-mon.experienceAtLevel),false,mon.level,156,111);
        art.right(c,String.valueOf(mon.hp),191,23,1,INK,SHADOW);text(c,"/",191,23,1);text(c,String.valueOf(mon.maxHp),200,23,1);
        picture(c,"experience-labels.png",96,116);art.right(c,String.valueOf(mon.experience),236,118,1,INK,SHADOW);art.right(c,String.valueOf(Math.max(0,mon.experienceNextLevel-mon.experience)),236,130,1,INK,SHADOW);
        String ability=mon.abilityName,description=mon.abilityDescription;JSONArray all=metadata.optJSONArray("abilities");if(all!=null&&mon.ability>=0&&mon.ability<all.length()){JSONObject row=all.optJSONObject(mon.ability);if(row!=null){ability=row.optString("name",ability);description=row.optString("description",description);}}
        art.text(c,ability==null?"":ability,15,133,1,INK,0xff31e2bd);text(c,clipped(description,228,1),6,145,1);
    }
    private static int[] barFrames(int current,int maximum,boolean health,int level){
        int count=health?6:8;int[] frames=new int[count];if(maximum<=0||(!health&&level>=100))return frames;current=Math.max(0,Math.min(maximum,current));if(health&&current==maximum){java.util.Arrays.fill(frames,8);return frames;}
        long step=(maximum*4L)/(health?6:8),remaining=current*4L;if(step<=0)return frames;int full=0;while(remaining>step&&full<count){frames[full++]=8;remaining-=step;}if(full<count)frames[full]=(int)Math.min(8,remaining*(health?6:8)/step);return frames;
    }
    private Bitmap barTile(int tile,int palette){
        Bitmap cached=barTiles[palette][tile];if(cached!=null)return cached;String raw=BAR_TILES[tile];int[] pixels=new int[64];for(int n=0;n<64;n++){int packed=Integer.parseInt(raw.substring((n/2)*2,(n/2)*2+2),16),index=(packed>>>((n&1)*4))&15,color=BAR_COLORS[index];if(palette!=0&&index==1)color=palette==1?0xffffda00:0xffff5929;else if(palette!=0&&index==2)color=palette==1?0xffeeaa08:0xffac3039;pixels[n]=color;}Bitmap value=Bitmap.createBitmap(pixels,8,8,Bitmap.Config.ARGB_8888);value.setDensity(Bitmap.DENSITY_NONE);barTiles[palette][tile]=value;return value;
    }
    private void drawBar(Canvas c,int current,int maximum,boolean health,int level,int x,int y){
        int palette=!health||current<=0||maximum<=0?0:current<=maximum/5?2:current<=maximum/2?1:0;int start=health?9:21,fill=health?0:12,end=health?11:23;int[] frames=barFrames(current,maximum,health,level);c.drawBitmap(barTile(start,palette),x,y,paint);c.drawBitmap(barTile(start+1,palette),x+8,y,paint);for(int n=0;n<frames.length;n++)c.drawBitmap(barTile(fill+frames[n],palette),x+16+n*8,y,paint);c.drawBitmap(barTile(end,palette),x+16+frames.length*8,y,paint);
    }
    private void drawMoves(Canvas c,PokemonRamReader.Mon mon){
        for(int n=0;n<4;n++){int id=mon.moves!=null&&n<mon.moves.length?mon.moves[n]:0;JSONObject row=move(id);String value=row==null||id==0?"-":row.optString("name");text(c,value,8,20+n*20,1);if(id>0){int type=page==3?19+row.optInt("contest"):row.optInt("type");picture(c,"types/"+type+".png",83,20+n*20);int pp=mon.pp!=null&&n<mon.pp.length?mon.pp[n]:0,max=mon.maxPp!=null&&n<mon.maxPp.length?mon.maxPp[n]:row.optInt("pp");picture(c,"pp-label.png",124,20+n*20);art.text(c,pp+"/"+max,136,21+n*20,1,WHITE,0xff08aa9c);}}
        if(mode==MOVE_DETAIL||mode==TARGET_MOVE){text(c,"Cancel",8,100,1);if(move<4)picture(c,"move-cursor.png",0,20+move*20);if(mode==TARGET_MOVE){text(c,"Restore which move's PP?",6,133,1);}else drawMoveDetail(c,mon);}
    }
    private void drawMoveDetail(Canvas c,PokemonRamReader.Mon mon){if(move>=4)return;int id=mon.moves!=null&&move<mon.moves.length?mon.moves[move]:0;JSONObject row=move(id);if(row==null||id==0)return;
        if(page==2){art.right(c,row.optInt("power")==0?"---":String.valueOf(row.optInt("power")),218,68,1,WHITE,INK);art.right(c,row.optInt("accuracy")==0?"---":String.valueOf(row.optInt("accuracy")),218,90,1,WHITE,INK);picture(c,"category-"+row.optInt("category")+".png",191,113);text(c,art.wrap(row.optString("description"),228,1),6,131,1);}else{int appeal=row.optInt("appeal"),jam=row.optInt("jam");for(int n=0;n<5;n++){picture(c,n<appeal?"appeal-heart.png":"heart-empty.png",191+n*8,80);picture(c,n<jam?"jam-heart.png":"heart-empty.png",191+n*8,104);}text(c,art.wrap(row.optString("contestDescription"),228,1),6,131,1);}
    }
    private byte[] secure(PokemonRamReader.Mon mon){try{return mon.nativeRecord==null?null:MonomythPokemonCodec.decode(mon.nativeRecord).secure;}catch(Exception invalid){return null;}}
    private void drawEgg(Canvas c,PokemonRamReader.Mon mon){
        picture(c,"egg.png",175,42);picture(c,"ball-"+Math.max(1,Math.min(31,mon.ball))+".png",132,30);art.text(c,"Egg",58,48,1,WHITE,INK);byte[] data=secure(mon);int cycles=data==null?255:data[9]&255;JSONArray states=metadata.optJSONArray("eggStates"),origins=metadata.optJSONArray("eggOrigins");int state=cycles<=5?3:cycles<=10?2:cycles<=40?1:0;String value=states==null?"":states.optString(state);text(c,value,14,82,1);
        int location=data==null?mon.metLocation:data[37]&255,origin=data==null?0:(((data[38]&255)|((data[39]&255)<<8))>>>7)&15;int kind=location==255?1:!mon.nativeOwnTrainer||origin<1||origin>5?2:location==127?3:location==83?4:0;
        text(c,origins==null?"":origins.optString(kind),6,129,1);
    }
    private List<Integer> ribbons(PokemonRamReader.Mon mon){
        List<Integer> values=new ArrayList<>();byte[] raw=secure(mon);if(raw==null)return values;long word=(raw[44]&255L)|((raw[45]&255L)<<8)|((raw[46]&255L)<<16)|((raw[47]&255L)<<24);long bits=((raw[43]&128)>>>7)|(word<<1);
        for(int category=0;category<5;category++){int count=Math.min(4,(int)((bits>>>(category*3))&7));for(int rank=0;rank<count;rank++)values.add(category*4+rank);}for(int n=0;n<12;n++)if((bits&(1L<<(15+n)))!=0)values.add(20+n);return values;
    }
    private void drawRibbons(Canvas c,PokemonRamReader.Mon mon){
        List<Integer> values=ribbons(mon);if(values.isEmpty())return;ribbon=Math.max(0,Math.min(values.size()-1,ribbon));int first=mode==RIBBON_DETAIL?Math.max(0,ribbon/5-3)*5:0;
        for(int n=first;n<Math.min(values.size(),first+20);n++){int cell=n-first;picture(c,"ribbons/"+values.get(n)+".png",6+(cell%5)*32,18+(cell/5)*32);}
        if(mode==RIBBON_DETAIL){int cell=ribbon-first;picture(c,"ribbon-cursor.png",6+(cell%5)*32,18+(cell/5)*32);picture(c,"summary-ribbon-detail.png",0,0);JSONArray rows=metadata.optJSONArray("ribbons");JSONObject row=rows==null?null:rows.optJSONObject(values.get(ribbon));if(row!=null){art.text(c,clipped(row.optString("name"),150,1),14,115,1,WHITE,INK);text(c,row.optString("description"),6,129,1);}}
    }
    private boolean singleMoveItem(int item){JSONArray values=metadata.optJSONArray("singleMoveItems");if(values!=null)for(int n=0;n<values.length();n++)if(values.optInt(n)==item)return true;return item==53||item==54;}
    private void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second){if(waiting||operations==null||mon==null)return;waiting=true;message="Working...";operations.perform(action,mon,item,first,second);invalidate();}
    private void activate(){if(waiting)return;PokemonRamReader.Mon mon=current();if(mode==MESSAGE){if(targetAction!=null){targetAction=null;if(back!=null)back.run();}else mode=LIST;return;}if(mode==LIST||mode==TARGET){if(mon==null){if(back!=null)back.run();return;}if(mode==TARGET){if("use".equals(targetAction)&&singleMoveItem(targetItem)){mode=TARGET_MOVE;page=2;move=0;return;}perform(targetAction,mon,targetItem,0,0);return;}mode=ACTIONS;action=0;return;}if(mode==SWITCH){if(mon!=null&&switchSource!=null&&switchFrom>=0&&selected!=switchFrom){perform("switch",switchSource,mon.species,(int)mon.personality,mon.slot);}else{mode=LIST;switchSource=null;}return;}if(mode==ACTIONS){String label=actions()[action];if(label.equals("Summary")){mode=SUMMARY;page=0;}else if(label.equals("Switch")){switchFrom=selected;switchSource=mon;mode=SWITCH;}else if(label.equals("Item")){mode=ITEM;action=0;}else mode=LIST;return;}if(mode==ITEM){if(action==0){if(mon!=null&&give!=null)give.accept(mon);}else if(action==1)perform("take",mon,mon==null?0:mon.heldItem,0,0);else{mode=ACTIONS;action=0;}return;}if(mode==SUMMARY){if(page==4&&!ribbons(mon).isEmpty()){mode=RIBBON_DETAIL;ribbon=0;}else if(page==0){mode=ACTIONS;action=0;}else if((page==2||page==3)&&!mon.egg){mode=MOVE_DETAIL;move=0;swapMove=-1;}return;}if(mode==TARGET_MOVE){if(move>=4){mode=TARGET;return;}if(mon!=null&&mon.moves!=null&&move<mon.moves.length&&mon.moves[move]>0)perform("use",mon,targetItem,move,0);return;}if(mode==MOVE_DETAIL){if(move>=4){mode=SUMMARY;return;}if(swapMove<0)swapMove=move;else if(swapMove!=move){perform("move",mon,0,swapMove,move);swapMove=-1;}else swapMove=-1;}}
    public void button(int mask){if(waiting)return;if((mask&2)!=0){cancel();invalidate();return;}if((mask&1)!=0){activate();invalidate();return;}if(mode==MESSAGE)return;
        int direction=(mask&64)!=0?-1:(mask&128)!=0?1:0;if(mode==RIBBON_DETAIL){List<Integer> values=ribbons(current());int delta=(mask&64)!=0?-5:(mask&128)!=0?5:(mask&16)!=0?1:(mask&32)!=0?-1:0;ribbon=Math.max(0,Math.min(values.size()-1,ribbon+delta));invalidate();return;}if(mode==TARGET_MOVE){if(direction!=0)move=Math.floorMod(move+direction,5);invalidate();return;}
        if(mode==ACTIONS||mode==ITEM){if(direction!=0)action=Math.floorMod(action+direction,actions().length);}else if(mode==SUMMARY||mode==MOVE_DETAIL||mode==TARGET_MOVE||mode==RIBBON_DETAIL){PokemonRamReader.Mon mon=current();if((mask&16)!=0||(mask&512)!=0){if(mon!=null&&!mon.egg)page=Math.min(4,page+1);mode=SUMMARY;swapMove=-1;}else if((mask&32)!=0||(mask&256)!=0){page=Math.max(0,page-1);mode=SUMMARY;swapMove=-1;}else if(direction!=0){if(mode==MOVE_DETAIL||mode==TARGET_MOVE){move=Math.floorMod(move+direction,5);}else if(!party.isEmpty()){selected=Math.floorMod(selected+direction,party.size());if(current().egg)page=0;}}}else if(direction!=0||(mask&48)!=0){if(selected>=6){selected=direction<0?Math.max(0,party.size()-1):0;}else{int next=selected;if((mask&16)!=0)next=(selected&1)==0?selected+1:selected-1;else if((mask&32)!=0)next=(selected&1)!=0?selected-1:selected+1;else next=selected+direction*2;if(next<0)next=6;if(next>=party.size())next=6;selected=next;}}
        invalidate();
    }
    private void cancel(){if(mode==LIST||mode==TARGET){targetAction=null;if(back!=null)back.run();}else if(mode==RIBBON_DETAIL){mode=SUMMARY;}else if(mode==TARGET_MOVE){mode=TARGET;}else if(mode==MOVE_DETAIL){mode=SUMMARY;swapMove=-1;}else if(mode==SUMMARY){mode=ACTIONS;action=0;}else if(mode==ITEM){mode=ACTIONS;action=0;}else if(mode==MESSAGE&&targetAction!=null){targetAction=null;if(back!=null)back.run();}else{mode=LIST;switchFrom=-1;switchSource=null;message="";}}
    @Override public boolean onTouchEvent(MotionEvent event){if(event.getAction()!=MotionEvent.ACTION_UP)return true;float x=(event.getX()-left)/scale,y=(event.getY()-top)/scale;if(x<0||y<0||x>=240||y>=160)return true;if(mode==SUMMARY||mode==MOVE_DETAIL||mode==TARGET_MOVE||mode==RIBBON_DETAIL){if(y<20){if(x<120)button(x<60?32:16);else if(x<185)button(64);else button(128);}else if(page==4&&x>=6&&x<166&&y>=18&&y<(mode==RIBBON_DETAIL?116:146)){List<Integer> values=ribbons(current());int first=mode==RIBBON_DETAIL?Math.max(0,ribbon/5-3)*5:0;int hit=first+(int)((y-18)/32)*5+(int)((x-6)/32);if(hit>=0&&hit<values.size()){ribbon=hit;mode=RIBBON_DETAIL;invalidate();}}else if((page==2||page==3)&&y<(mode==SUMMARY?100:120)){move=Math.max(0,Math.min(mode==SUMMARY?3:4,(int)((y-20)/20)));if(mode==SUMMARY){mode=MOVE_DETAIL;invalidate();}else button(1);}else if(y>=128)button(2);return true;}if(mode==ACTIONS||mode==ITEM){int height=actions().length*16+16,start=160-height;if(x>=144&&y>=start){action=Math.max(0,Math.min(actions().length-1,(int)((y-start-7)/16)));button(1);}else button(2);return true;}if(mode==MESSAGE){button(1);return true;}if(y>=130){if(x>=182)button(2);else button(1);return true;}int column=x>=120?1:0,row=(int)((y-(column==1?8:0))/40);if(row>=0&&row<3){int slot=row*2+column;if(slot<party.size()){selected=slot;button(1);}}return true;}
}