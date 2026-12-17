package com.chimeragaming.pixelnavigator.ui;

import android.content.res.AssetManager;
import java.io.*;
import java.util.*;
import java.util.zip.*;

/** Read original portraits from a bounded per-game archive cache. */
public final class PokemonBundleInput {
    private static final Map<String,Map<String,byte[]>> cache=new LinkedHashMap<String,Map<String,byte[]>>(4,.75f,true){protected boolean removeEldestEntry(Map.Entry<String,Map<String,byte[]>> value){return size()>2;}};
    public static InputStream open(AssetManager assets,String path)throws IOException {
        try{return assets.open(path);}catch(FileNotFoundException missing){
            if(!path.startsWith("games/"))throw missing;
            int split=path.indexOf('/',6);if(split<0)throw missing;
            String game=path.substring(6,split),entry=path.substring(split+1);
            if(!entry.startsWith("battle_dex/")&&!entry.startsWith("hud/")
                    &&!entry.startsWith("overworld_sprites/")&&!entry.startsWith("objects/sprites/")
                    &&!(game.equals("pokemon_team_rocket_edition_dragonsden")&&entry.startsWith("icons/")))throw missing;
            Map<String,byte[]> files;
            synchronized(cache){
                files=cache.get(game);
                if(files==null){
                    files=new HashMap<>();
                    try(ZipInputStream zip=new ZipInputStream(assets.open("games/"+game+"/pokemon_assets.zip"))){
                        byte[] buffer=new byte[4096];
                        for(ZipEntry item;(item=zip.getNextEntry())!=null;){
                            if(item.isDirectory())continue;ByteArrayOutputStream bytes=new ByteArrayOutputStream();
                            for(int n;(n=zip.read(buffer))!=-1;)bytes.write(buffer,0,n);
                            files.put(item.getName(),bytes.toByteArray());
                        }
                    }
                    cache.put(game,files);
                }
            }
            byte[] data=files.get(entry);if(data==null)throw missing;return new ByteArrayInputStream(data);
        }
    }
}
