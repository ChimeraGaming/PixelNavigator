package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.*;
import java.util.*;
import org.json.JSONObject;

/** Resolve the selected field actor from the loaded original sprite bank. */
public final class Bof4FieldParty {
    private static volatile String palette="";
    private static final Map<String,String> names=new HashMap<>();
    private static final Map<String,Bitmap> sprites=new HashMap<>();
    private static boolean loaded;
    private static long word(byte[] b,int at){return (b[at]&255L)|((b[at+1]&255L)<<8)|((b[at+2]&255L)<<16)|((b[at+3]&255L)<<24);}
    private static String hex(byte[] b){StringBuilder s=new StringBuilder();for(byte value:b)s.append(String.format(Locale.US,"%02x",value&255));return s.toString();}
    public static void update(Object client) {
        try {
            Map<Long,byte[]> a=Bof4BattleSupport.batch(client,new long[]{0x83800,0x1172af},new int[]{12,1});
            byte[] directory=a.get(0x83800L),selector=a.get(0x1172afL);
            if(directory==null||selector==null)return;
            int index=selector[0]&255;int count=(int)word(directory,0)/4;
            if(index>=count||index>=3){palette="";return;}
            long bank=0x83800+word(directory,index*4);
            if(bank<0x83800||bank>0xf8000){palette="";return;}
            byte[] header=Bof4BattleSupport.batch(client,new long[]{bank},new int[]{16}).get(bank);
            if(header==null)return;
            long colors=bank+word(header,4)+4;
            if(colors<bank||colors>0x100000){palette="";return;}
            byte[] bytes=Bof4BattleSupport.batch(client,new long[]{colors},new int[]{32}).get(colors);
            if(bytes!=null)palette=hex(bytes);
        }catch(Exception ignored){}
    }
    public static synchronized Bitmap sprite(Context context,int facing) {
        if(!loaded) {
            loaded=true;
            try(InputStream in=context.getAssets().open("games/breath_of_fire_iv/actors/party-palettes.json")) {
                ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] block=new byte[2048];int n;
                while((n=in.read(block))>0)bytes.write(block,0,n);
                JSONObject all=new JSONObject(bytes.toString("UTF-8"));Iterator<String> keys=all.keys();
                while(keys.hasNext()){String name=keys.next();names.put(all.getString(name),name);}
            }catch(Exception ignored){}
        }
        String name=names.get(palette);if(name==null)return null;
        String path="player_"+name+"_"+(facing&7)+".png";
        if(!sprites.containsKey(path))try(InputStream in=context.getAssets().open("games/breath_of_fire_iv/actors/"+path)){sprites.put(path,BitmapFactory.decodeStream(in));}catch(Exception e){sprites.put(path,null);}
        return sprites.get(path);
    }
}
