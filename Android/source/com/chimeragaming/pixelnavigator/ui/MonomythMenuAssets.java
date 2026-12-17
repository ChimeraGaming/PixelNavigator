package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;

/** Original Monomyth menu artwork and cartridge glyphs, with native spacing. */
public final class MonomythMenuAssets {
    public static final String ROOT="games/pokemon_monomyth/hud/native/";
    public static final int INK=0xff000000,SHADOW=0xffd5d2cd;
    private final Context context;private final JSONObject characters;
    private final Paint paint=new Paint();
    private final Map<Integer,byte[]> fonts=new HashMap<>(),widths=new HashMap<>();
    private final Map<String,Bitmap> pictures=new HashMap<>();
    private final LinkedHashMap<String,Bitmap> glyphs=new LinkedHashMap<String,Bitmap>(128,.75f,true){protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>512;}};
    public MonomythMenuAssets(Context context)throws Exception {
        this.context=context.getApplicationContext();paint.setFilterBitmap(false);paint.setAntiAlias(false);
        for(int id:new int[]{0,1,2,7}){byte[] f=bytes("fonts/"+id+".bin",32768),w=bytes("fonts/"+id+".widths",512);if(f.length!=32768||w.length!=512)throw new IllegalStateException("Native menu font unavailable");fonts.put(id,f);widths.put(id,w);}
        characters=new JSONObject(new String(bytes("fonts/characters.json",65536),StandardCharsets.UTF_8));
    }
    private byte[] bytes(String path,int limit)throws Exception {
        if(path.startsWith("/")||path.contains(".."))throw new IllegalArgumentException("Invalid native menu asset path");
        try(InputStream in=GameAssetOpener.open(context.getAssets(),ROOT+path);ByteArrayOutputStream out=new ByteArrayOutputStream()) {byte[] buffer=new byte[8192];int n;while((n=in.read(buffer))!=-1){if(out.size()+n>limit)throw new IllegalStateException("Native menu asset exceeds bound");out.write(buffer,0,n);}return out.toByteArray();}
    }
    public JSONObject json(String path)throws Exception{return new JSONObject(new String(bytes(path,1048576),StandardCharsets.UTF_8));}
    public Bitmap picture(String path)throws Exception {
        Bitmap cached=pictures.get(path);if(cached!=null)return cached;byte[] raw=bytes(path,2097152);Bitmap result=BitmapFactory.decodeByteArray(raw,0,raw.length);if(result==null)throw new IllegalStateException("Native menu image unavailable");result.setDensity(Bitmap.DENSITY_NONE);pictures.put(path,result);return result;
    }
    private static int font(int id){return id==3?2:id==8?0:id;}
    private int code(String text,int at){char value=text.charAt(at);return value>=0xe000&&value<0xe200?value-0xe000:characters.optInt(text.substring(at,at+1),0xac);}
    public int advance(int code,int fontId){byte[] w=widths.get(font(fontId));return w!=null&&code>=0&&code<w.length?w[code]&255:0;}
    public int height(int fontId){fontId=font(fontId);return fontId==0?13:fontId==2?14:15;}
    public int width(String value,int fontId){if(value==null)return 0;int width=0,line=0;for(int n=0;n<value.length();n++){if(value.charAt(n)=='\n'){width=Math.max(width,line);line=0;}else line+=advance(code(value,n),fontId);}return Math.max(width,line);}
    public Bitmap glyph(int code,int fontId,int foreground,int shadow) {
        fontId=font(fontId);byte[] source=fonts.get(fontId);if(source==null||code<0||code>=512)return null;String key=fontId+":"+code+":"+foreground+":"+shadow;Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int[] pixels=new int[256];for(int y=0;y<16;y++)for(int x=0;x<16;x++){int at=code*64+((y>>>3)*2+(x>>>3))*16+(y&7)*2,row=(source[at]&255)|((source[at+1]&255)<<8),v=(row>>>((7-(x&7))*2))&3;pixels[y*16+x]=v==1?foreground:v==2?shadow:0;}
        Bitmap result=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);result.setDensity(Bitmap.DENSITY_NONE);glyphs.put(key,result);return result;
    }
    public void text(Canvas canvas,String value,int x,int top,int fontId,int foreground,int shadow) {
        if(value==null)return;int left=x,y=top;for(int n=0;n<value.length();n++){if(value.charAt(n)=='\n'){left=x;y+=height(fontId)+1;continue;}int code=code(value,n);Bitmap image=glyph(code,fontId,foreground,shadow);if(image!=null)canvas.drawBitmap(image,left,y,paint);left+=advance(code,fontId);}
    }
    public void text(Canvas canvas,String value,int x,int top,int fontId){text(canvas,value,x,top,fontId,INK,SHADOW);}
    public void right(Canvas canvas,String value,int edge,int top,int fontId,int foreground,int shadow){text(canvas,value,edge-width(value,fontId),top,fontId,foreground,shadow);}
    public String wrap(String value,int maximumWidth,int fontId){if(value==null)return"";StringBuilder result=new StringBuilder();for(String paragraph:value.split("\\n",-1)){if(result.length()>0)result.append('\n');String line="";for(String word:paragraph.split(" +")){String next=line.isEmpty()?word:line+" "+word;if(!line.isEmpty()&&width(next,fontId)>maximumWidth){result.append(line).append('\n');line=word;}else line=next;}result.append(line);}return result.toString();}
}
