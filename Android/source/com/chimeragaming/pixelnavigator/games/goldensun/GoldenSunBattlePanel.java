package com.chimeragaming.pixelnavigator.games.goldensun;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.MotionEvent;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import org.json.JSONObject;

/** BattleDex with original enemy artwork and the current battle's unit stats. */
public final class GoldenSunBattlePanel {
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Map<Integer,byte[]> frames=new HashMap<>();
    private final Map<Integer,Bitmap> pictures=new HashMap<>();
    private final Map<String,Bitmap> partyArt=new HashMap<>();
    private final List<RectF> targets=new ArrayList<>();
    private JSONObject enemies,sprites,items;
    private byte[] swaps,lastPalette;
    private Bitmap background;
    private int backgroundSignature;
    private long identity;
    private int selected;
    private float scale=1,left,top,downX,downY;
    public GoldenSunBattlePanel(Context context)throws Exception {
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));paint.setFilterBitmap(false);
        for(String name:new String[]{"isaac","garet","jenna"})try(InputStream input=context.getAssets().open("games/golden_sun/party_"+name+".png")){
            Bitmap image=BitmapFactory.decodeStream(input);if(image!=null)partyArt.put(name,image);
        }catch(Exception unavailable){}
        try(ZipInputStream zip=new ZipInputStream(context.getAssets().open("games/golden_sun/battle.zip"))) {
            for(ZipEntry entry;(entry=zip.getNextEntry())!=null;) {
                String name=entry.getName();
                if(!name.equals("catalog.json") && !name.equals("colorswaps.bin") && !name.endsWith("/0.bin"))continue;
                ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];for(int n;(n=zip.read(buffer))!=-1;)out.write(buffer,0,n);
                byte[] data=out.toByteArray();
                if(name.equals("catalog.json")){JSONObject catalog=new JSONObject(new String(data,"UTF-8"));enemies=catalog.getJSONObject("enemies");sprites=catalog.getJSONObject("sprites");items=catalog.getJSONObject("items");}
                else if(name.equals("colorswaps.bin"))swaps=data;
                else frames.put(Integer.parseInt(name.split("/")[1]),data);
            }
        }
    }
    public String itemName(GoldenSunItems.Marker marker){return marker.coins?marker.id+(marker.id==1?" coin":" coins"):items.optString(Integer.toString(marker.id&511),"Item #"+(marker.id&511));}
    public void enter(){identity=0;selected=0;}
    private Bitmap picture(GoldenSunBattleState.Unit unit,byte[] palette) {
        if(!Arrays.equals(lastPalette,palette)){pictures.clear();lastPalette=palette.clone();}
        Bitmap cached=pictures.get(unit.id);if(cached!=null)return cached;
        try {
            JSONObject enemy=enemies.getJSONObject(Integer.toString(unit.id));int sprite=enemy.getInt("sprite"),swap=enemy.getInt("swap");
            JSONObject size=sprites.getJSONObject(Integer.toString(sprite));int w=size.getInt("width"),h=size.getInt("height");byte[] frame=frames.get(sprite);
            if(frame==null || frame.length!=w*h)return null;
            int[] pixels=new int[w*h];
            for(int p=0;p<pixels.length;p++) {
                int index=frame[p]&255;if(index==0)continue;
                // PreloadSpriteGFX remaps cached graphics before the sprite is
                // drawn. Battle variants use its first five remapping tables.
                if(swap>0 && index<=223){int table=(swap>=1 && swap<=5?swap:1)*256;if(table+index<swaps.length)index=swaps[table+index]&255;}
                if(index!=0)pixels[p]=GoldenSunBlend.argb(GoldenSunState.half(palette,index*2));
            }
            Bitmap image=upscale(pixels,w,h);pictures.put(unit.id,image);return image;
        }catch(Exception unavailable){return null;}
    }
    private void text(Canvas c,String value,float x,float y,float size,int color,float width) {
        paint.setStyle(Paint.Style.FILL);paint.setColor(color);paint.setTextSize(size);paint.setTextAlign(Paint.Align.LEFT);
        float measured=paint.measureText(value);if(measured>width)paint.setTextSize(size*width/measured);
        c.drawText(value,x,y,paint);
    }
    private void frame(Canvas c,RectF rect,boolean selected) {
        paint.setStyle(Paint.Style.FILL);paint.setColor(0xda181d1f);c.drawRoundRect(rect,14,14,paint);
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(selected?3:2);paint.setColor(selected?0xffffd572:0xffb4c2c7);c.drawRoundRect(rect,14,14,paint);paint.setStyle(Paint.Style.FILL);
    }
    private void art(Canvas c,Bitmap image,RectF rect) {
        if(image==null)return;float s=Math.max(1,Math.min(rect.width()/image.getWidth(),rect.height()/image.getHeight()));
        float w=image.getWidth()*s,h=image.getHeight()*s;
        paint.setColor(Color.WHITE);paint.setAlpha(255);paint.setFilterBitmap(true);c.drawBitmap(image,null,new RectF(rect.centerX()-w/2,rect.bottom-h,rect.centerX()+w/2,rect.bottom),paint);paint.setFilterBitmap(false);
    }
    private static Bitmap upscale(int[] source,int width,int height) {
        int doubled=width*2;int[] result=new int[doubled*height*2];
        for(int y=0;y<height;y++)for(int x=0;x<width;x++) {
            int e=source[y*width+x],b=source[Math.max(0,y-1)*width+x],d=source[y*width+Math.max(0,x-1)];
            int f=source[y*width+Math.min(width-1,x+1)],h=source[Math.min(height-1,y+1)*width+x];
            int at=(y*2)*doubled+x*2;
            result[at]=b!=h && d!=f && d==b?d:e;
            result[at+1]=b!=h && d!=f && b==f?f:e;
            result[at+doubled]=b!=h && d!=f && d==h?d:e;
            result[at+doubled+1]=b!=h && d!=f && h==f?f:e;
        }
        return Bitmap.createBitmap(result,doubled,height*2,Bitmap.Config.ARGB_8888);
    }
    private Bitmap arena(GoldenSunBattleState.Snapshot battle) {
        if(battle.arena==null || battle.backgroundPalette==null)return null;
        int signature=31*Arrays.hashCode(battle.arena)+Arrays.hashCode(battle.backgroundPalette);
        if(background!=null && backgroundSignature==signature)return background;
        int[] pixels=GoldenSunArena.pixels(battle.arena,battle.backgroundPalette);
        if(pixels==null)return null;
        background=upscale(pixels,GoldenSunArena.WIDTH,GoldenSunArena.HEIGHT);
        backgroundSignature=signature;return background;
    }
    public void draw(Canvas c,int width,int height,GoldenSunBattleState.Snapshot battle) {
        if(identity!=battle.identity){identity=battle.identity;selected=0;}
        selected=Math.max(0,Math.min(selected,battle.enemies.size()-1));targets.clear();
        scale=Math.min(width/960f,height/540f);left=(width-960*scale)/2;top=(height-540*scale)/2;
        c.save();c.translate(left,top);c.scale(scale,scale);
        Bitmap scene=arena(battle);
        if(scene!=null){paint.setColor(Color.WHITE);paint.setAlpha(255);paint.setFilterBitmap(true);c.drawBitmap(scene,null,new RectF(0,46,960,494),paint);paint.setFilterBitmap(false);}
        else{paint.setColor(0xff102431);c.drawRect(0,0,960,540,paint);}
        int n=battle.enemies.size();int columns=Math.min(4,Math.max(1,n));boolean crowded=n>4;
        for(int i=0;i<n;i++) {
            GoldenSunBattleState.Unit unit=battle.enemies.get(i);
            int col=i%columns,row=i/columns;
            float widthPer=crowded?145f:Math.min(155f,590f/columns);
            float x=20+col*widthPer,y=crowded?190+row*135:302;
            float size=crowded?105:Math.min(142,widthPer-12);
            RectF spriteBox=new RectF(x,y,x+size,y+size);targets.add(new RectF(x-8,y-34,x+size+8,y+size+8));
            if(i==selected){paint.setColor(0xffffd572);paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(3);c.drawOval(x+size*.2f,y+size-9,x+size*.8f,y+size+1,paint);paint.setStyle(Paint.Style.FILL);}
            art(c,picture(unit,battle.palette),spriteBox);
            text(c,"Lv "+unit.level,x+5,y-8,18,Color.WHITE,size-10);
        }
        if(n==0){text(c,"Waiting for enemies",26,110,22,Color.WHITE,560);c.restore();return;}
        GoldenSunBattleState.Unit unit=battle.enemies.get(selected);
        RectF details=new RectF(628,12,948,528);frame(c,details,false);
        text(c,unit.name.toUpperCase(java.util.Locale.ROOT)+"  |  LVL "+unit.level,650,51,23,Color.WHITE,280);
        text(c,"HP  "+unit.hp+" / "+unit.maxHP,650,93,18,Color.WHITE,138);
        text(c,"PP  "+unit.pp+" / "+unit.maxPP,798,93,18,Color.WHITE,132);
        paint.setColor(0xffe8efe5);c.drawRect(650,108,930,111,paint);
        String[] stats={"ATK","DEF","AGI","LCK"};int[] values={unit.attack,unit.defense,unit.agility,unit.luck};
        for(int stat=0;stat<4;stat++){float x=650+stat*70;text(c,stats[stat],x,145,16,Color.WHITE,66);text(c,Integer.toString(values[stat]),x,175,19,Color.WHITE,66);}
        text(c,"RESISTANCE",650,226,17,Color.WHITE,280);
        String[] elements={"Earth","Water","Fire","Wind"};int[] colors={0xffe2bd75,0xff7fbdff,0xffffa171,0xffd5a7fb};
        for(int element=0;element<4;element++){float x=650+(element%2)*142,y=265+(element/2)*72;text(c,elements[element].toUpperCase(java.util.Locale.ROOT),x,y,16,colors[element],132);text(c,Integer.toString(unit.resistance[element]),x,y+28,19,Color.WHITE,132);}
        text(c,"STATUS",650,408,17,Color.WHITE,280);
        text(c,unit.status.isEmpty()?"Normal":join(unit.status),650,445,18,Color.WHITE,280);
        int count=Math.min(4,battle.party.size());float partyStart=count>=4?398:440,partyStep=count>=4?55:62;
        for(int i=0;i<count;i++) {
            GoldenSunBattleState.Unit member=battle.party.get(i);Bitmap image=partyArt.get(member.name.toLowerCase(java.util.Locale.ROOT));
            if(image!=null){float x=partyStart+i*partyStep;art(c,image,new RectF(x,352,x+60,470));}
        }
        c.restore();
    }
    private static String join(List<String> strings){StringBuilder b=new StringBuilder();for(String s:strings){if(b.length()>0)b.append(", ");b.append(s);}return b.toString();}
    public boolean touch(MotionEvent event) {
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){downX=event.getX();downY=event.getY();return true;}
        if(event.getActionMasked()==MotionEvent.ACTION_UP && Math.hypot(event.getX()-downX,event.getY()-downY)<20*scale){float x=(event.getX()-left)/scale,y=(event.getY()-top)/scale;for(int i=0;i<targets.size();i++)if(targets.get(i).contains(x,y)){selected=i;return true;}}
        return true;
    }
}
