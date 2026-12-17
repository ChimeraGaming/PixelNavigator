package com.chimeragaming.pixelnavigator.games.dragonwarrior;

import android.content.Context;
import android.graphics.*;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import org.json.*;
import java.io.*;
import java.util.*;

/** Original cartridge art, selected with the engine's own map headers. */
final class DragonWarriorAtlas {
    static final String ROOT="games/dragon_warrior_i_ii/";
    final Context context;
    final byte[] header,spriteData;
    final Map<String,JSONObject> maps=new HashMap<>();
    final JSONObject[][] sprites=new JSONObject[73][4];
    final LinkedHashMap<String,Bitmap> glyphs=new LinkedHashMap<String,Bitmap>(128,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>192;}
    };
    MapImage current;
    DragonWarriorAtlas(Context context)throws Exception{
        this.context=context;
        JSONObject data=new JSONObject(new String(bytes("maps/catalog.json"),"UTF-8"));
        JSONArray raw=data.getJSONArray("romHeader");header=new byte[raw.length()];for(int i=0;i<header.length;i++)header[i]=(byte)raw.getInt(i);
        JSONArray list=data.getJSONArray("maps");for(int i=0;i<list.length();i++){JSONObject map=list.getJSONObject(i);maps.put(map.getString("key"),map);}
        list=data.getJSONArray("sprites");for(int i=0;i<list.length();i++){JSONObject sprite=list.getJSONObject(i);sprites[sprite.getInt("character")][sprite.getInt("direction")]=sprite;}
        spriteData=bytes("sprites/characters.2bpp");
    }
    byte[] bytes(String name)throws IOException{
        try(InputStream input=GameAssetOpener.open(context.getAssets(),ROOT+name);ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[16384];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    Bitmap image(String name)throws IOException{
        try(InputStream input=GameAssetOpener.open(context.getAssets(),ROOT+name)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
            Bitmap bitmap=BitmapFactory.decodeStream(input,null,options);if(bitmap==null)throw new IOException("Invalid native image");return bitmap;
        }
    }
    MapImage map(DragonWarriorState.Snapshot state)throws Exception{
        JSONObject data=maps.get(state.mapKey());if(data==null)return null;
        if(state.group!=0){byte[] ram=state.ram;
            if(DragonWarriorState.u(ram,0x1d3)*16!=data.getInt("width")||DragonWarriorState.u(ram,0x1d4)*16!=data.getInt("height")||
               DragonWarriorState.word(ram,0x1d5)!=data.getInt("metatiles")||DragonWarriorState.word(ram,0x1d7)!=data.getInt("attributes")||
               DragonWarriorState.u(ram,0x1db)!=data.getInt("bank")||DragonWarriorState.word(ram,0x1dd)!=data.getInt("graphicsPointer"))return null;
        }
        if(current!=null&&current.key.equals(state.mapKey()))return current;
        Bitmap bitmap=image(data.getString("image")),sheet=image(data.getString("tileSheet"));
        JSONArray dynamic=data.getJSONArray("dynamicQuads");
        if(dynamic.length()>0){
            Bitmap patched=bitmap.copy(Bitmap.Config.ARGB_8888,true);bitmap.recycle();bitmap=patched;
            for(int index=0;index<dynamic.length();index++){
                JSONObject q=dynamic.getJSONObject(index);int tile=q.getInt("tile"),attr=q.getInt("attributes");
                byte[] raw=tile==138?state.tile138:tile==255?state.tile255:null;
                if(raw==null)throw new IOException("Unresolved native background tile");
                int[] pixels=quad(raw,0,attr,Arrays.copyOfRange(state.ram,0x78,0xb8),false);
                int quadrant=q.getInt("quadrant");bitmap.setPixels(pixels,0,8,q.getInt("x")*16+(quadrant&1)*8,q.getInt("y")*16+(quadrant>>1)*8,8,8);
            }
        }
        String name=data.optString("name",state.group==8?"Lorasia Castle":state.group==49?"Moonbrooke Castle":state.group==1?"Castle":String.format(Locale.ROOT,"Area %02X - %d",state.group,state.variant+1));
        current=new MapImage(state.mapKey(),name,bitmap,sheet,data.optJSONArray("regions"));return current;
    }
    static ColorFilter brightness(int steps){
        if(steps==0)return null;
        float up=255f/248f,offset=steps*8*up;
        ColorMatrixColorFilter brighten=new ColorMatrixColorFilter(new float[]{up,0,0,0,offset,0,up,0,0,offset,0,0,up,0,offset,0,0,0,1,0});
        return brighten;
    }
    static ColorFilter brightnessClamp(){
        float down=248f/255f;
        return new ColorMatrixColorFilter(new float[]{down,0,0,0,0,0,down,0,0,0,0,0,down,0,0,0,0,0,1,0});
    }
    static int[] quad(byte[] raw,int offset,int attr,byte[] palette,boolean transparent){
        int[] pixels=new int[64];
        for(int y=0;y<8;y++)for(int x=0;x<8;x++){
            int yy=(attr&64)!=0?7-y:y,xx=(attr&32)!=0?x:7-x;
            int color=((raw[offset+yy*2]&255)>>xx&1)|(((raw[offset+yy*2+1]&255)>>xx&1)<<1);
            int at=((attr&7)*4+color)*2,word=(palette[at]&255)|((palette[at+1]&255)<<8);
            pixels[y*8+x]=transparent&&color==0?0:Color.rgb((word&31)*8,((word>>5)&31)*8,((word>>10)&31)*8);
        }
        return pixels;
    }
    Bitmap actor(DragonWarriorState.Snapshot state,DragonWarriorState.Actor actor)throws Exception{
        if(actor.character<0||actor.character>=sprites.length)return null;
        JSONObject source=sprites[actor.character][actor.direction];if(source==null||!source.optBoolean("normal"))return null;
        byte[] raw=null,palette=null;
        int slot=actor.tile*16;
        if(slot>=0&&slot+128<=state.sprites.length&&actor.palette>=0&&actor.palette<8){
            byte[] live=Arrays.copyOfRange(state.sprites,slot,slot+128);
            for(int direction=0;direction<4;direction++){
                JSONObject candidate=sprites[actor.character][direction];if(candidate==null||!candidate.optBoolean("normal"))continue;
                int offset=candidate.getInt("offset");boolean matches=true;
                for(int i=0;i<128;i++)if(live[i]!=spriteData[offset+i]){matches=false;break;}
                if(matches){raw=live;palette=Arrays.copyOfRange(state.ram,0xb8+actor.palette*8,0xc0+actor.palette*8);break;}
            }
        }
        if(raw==null){int offset=source.getInt("offset");raw=Arrays.copyOfRange(spriteData,offset,offset+128);
            JSONArray colors=source.getJSONArray("palette");palette=new byte[8];for(int i=0;i<8;i++)palette[i]=(byte)colors.getInt(i);}
        String key=Arrays.toString(raw)+Arrays.toString(palette)+actor.frame;
        Bitmap cached=glyphs.get(key);if(cached!=null)return cached;
        int[] pixels=new int[256];
        for(int q=0;q<4;q++){
            int[] tile=quad(raw,(actor.frame*4+q)*16,0,palette,true);
            for(int y=0;y<8;y++)System.arraycopy(tile,y*8,pixels,((q>>1)*8+y)*16+(q&1)*8,8);
        }
        Bitmap bitmap=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);glyphs.put(key,bitmap);return bitmap;
    }
    static final class MapImage{
        final String key,name;final Bitmap image,sheet;final JSONArray regions;
        MapImage(String key,String name,Bitmap image,Bitmap sheet,JSONArray regions){this.key=key;this.name=name;this.image=image;this.sheet=sheet;this.regions=regions;}
        RectF bounds(int x,int y){
            if(regions!=null)for(int i=0;i<regions.length();i++){
                JSONArray row=regions.optJSONArray(i);if(row==null)continue;
                RectF rect=new RectF(row.optInt(0),row.optInt(1),row.optInt(0)+row.optInt(2),row.optInt(1)+row.optInt(3));
                if(rect.contains(x,y))return rect;
            }
            return new RectF(0,0,image.getWidth(),image.getHeight());
        }
    }
}
