package com.chimeragaming.pixelnavigator.games.breathoffireiii;
import android.content.Context;
import java.io.*;
import java.util.*;
import org.json.*;

/** Original field party-bank frames also used by scripted NPC actors. */
final class Bof3FieldPartySprites {
    private static JSONObject catalog;
    static final class Sprite {
        final String file;final float originX,originY;final boolean flip;
        Sprite(JSONObject row,boolean flip)throws JSONException{file=row.getString("file");originX=(float)row.getDouble("originX");originY=(float)row.getDouble("originY");this.flip=flip;}
    }
    private Bof3FieldPartySprites() {}
    private static String key(byte[] header){StringBuilder s=new StringBuilder(128);for(byte v:header)s.append(String.format(Locale.ROOT,"%02x",v&255));return s.toString();}
    static synchronized Sprite find(Context context,Bof3FieldState.Frame field,byte[] actors,int at)throws IOException,JSONException {
        if(field==null||actors==null||at<0||at+96>actors.length)return null;
        long base=Bof3FieldState.word(actors,at+76)&0xffffffffL,frame=((Bof3FieldState.word(actors,at+84)&0xffffffffL)+Bof3FieldState.half(actors,at+90))&0xffffffffL;
        if(base<0x8003b800L||base>=0x800d3800L||frame<base)return null;
        byte[] header=field.bankHeaders.get((int)(base&0x1fffff));if(header==null||header.length!=64)return null;
        if(catalog==null)try(InputStream input=Bof3MapPack.open(context,"games/breath_of_fire_iii/maps/rendering/sprites/field-party/catalog.json");ByteArrayOutputStream data=new ByteArrayOutputStream()){byte[] buffer=new byte[8192];int n;while((n=input.read(buffer))!=-1)data.write(buffer,0,n);catalog=new JSONObject(new String(data.toByteArray(),"UTF-8"));}
        JSONObject bank=catalog.optJSONObject(key(header));if(bank==null||frame-base>=bank.getInt("bytes"))return null;
        JSONObject sprite=bank.getJSONObject("frames").optJSONObject(Long.toString(frame-base));
        if(sprite==null){JSONArray fallback=bank.getJSONArray("fallbackFrames");boolean known=false;for(int i=0;i<fallback.length();i++)if(fallback.getInt(i)==frame-base){known=true;break;}if(!known)return null;sprite=bank.getJSONObject("standing").getJSONObject(Integer.toString(actors[at+8]&7));return new Sprite(sprite,sprite.getBoolean("flip"));}
        if(sprite.optBoolean("empty",false))return null;return new Sprite(sprite,actors[at+42]!=0);
    }
}
