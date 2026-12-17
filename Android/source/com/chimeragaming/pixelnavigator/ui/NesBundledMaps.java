package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import com.chimeragaming.pixelnavigator.assets.GameAssetPack;
import com.chimeragaming.pixelnavigator.assets.GameAssetPackStore;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/** Install the small NES starter pack while its public download is being prepared. */
public final class NesBundledMaps {
    private static final String GAME="final_fantasy_iii_nes",VERSION="chaos-rush-1.3-r2";
    private static final String SHA256="f4aad97a2ec6a736745acdec1e9012cc0cb96a64be00085343e50d9e4d993759";
    private static final int ZIP_BYTES=869085,FILE_COUNT=466,INSTALLED_BYTES=2026645;
    private NesBundledMaps() {}
    public static synchronized boolean ensure(Context context,GameAssetPack pack){
        try{
            if(!GAME.equals(pack.getClass().getMethod("getGameId").invoke(pack))||!VERSION.equals(pack.getClass().getMethod("getInstallVersion").invoke(pack)))return false;
            File root=GameAssetPackStore.INSTANCE.installDirectory(context,pack),marker=new File(root,".complete");
            if(marker.isFile()&&new File(root,"maps/catalog.json").isFile()&&new File(root,"actors/actor-data.bin").isFile())try(FileInputStream in=new FileInputStream(marker)){byte[] value=new byte[128];int length=in.read(value);if(length>0&&VERSION.equals(new String(value,0,length,StandardCharsets.UTF_8).trim()))return true;}
            byte[] zip;
            try(InputStream in=context.getAssets().open("shared/final_fantasy_iii_nes/native.zip");ByteArrayOutputStream out=new ByteArrayOutputStream(ZIP_BYTES)){
                byte[] buffer=new byte[8192];int length;while((length=in.read(buffer))!=-1){if(out.size()+length>ZIP_BYTES)return false;out.write(buffer,0,length);}zip=out.toByteArray();
            }
            if(zip.length!=ZIP_BYTES)return false;
            byte[] hash=MessageDigest.getInstance("SHA-256").digest(zip);StringBuilder hex=new StringBuilder(64);for(byte b:hash)hex.append(String.format(java.util.Locale.ROOT,"%02x",b&255));if(!SHA256.equals(hex.toString()))return false;
            String allowed=new File(context.getFilesDir(),"game_asset_packs/"+GAME+"/"+VERSION).getCanonicalPath();if(!root.getCanonicalPath().equals(allowed))return false;
            if(!root.isDirectory()&&!root.mkdirs())return false;int count=0,total=0;
            try(ZipInputStream in=new ZipInputStream(new ByteArrayInputStream(zip))){ZipEntry entry;byte[] buffer=new byte[8192];String prefix="games/"+GAME+"/";while((entry=in.getNextEntry())!=null){if(entry.isDirectory())continue;String name=entry.getName();if(!name.startsWith(prefix))return false;name=name.substring(prefix.length());if(name.isEmpty()||name.startsWith("/")||name.contains("\\")||name.equals(".complete"))return false;File target=new File(root,name);if(!target.getCanonicalPath().startsWith(allowed+File.separator))return false;File parent=target.getParentFile();if(!parent.isDirectory()&&!parent.mkdirs())return false;try(FileOutputStream out=new FileOutputStream(target)){int length;while((length=in.read(buffer))!=-1){total+=length;if(total>INSTALLED_BYTES)return false;out.write(buffer,0,length);}}count++;}}
            if(count!=FILE_COUNT||total!=INSTALLED_BYTES)return false;
            try(FileOutputStream out=new FileOutputStream(marker)){out.write(VERSION.getBytes(StandardCharsets.UTF_8));}
            return true;
        }catch(Exception unavailable){return false;}
    }
}
