package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.app.Activity;
import android.util.Log;
import java.io.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.zip.*;
import org.json.*;

/** Install locally staged packs only when they match the signed app registry. */
public final class Bof4LocalPack {
    private static volatile boolean running;
    public static synchronized void start(final Activity activity) {
        if(running)return;
        final File staging=new File(activity.getExternalFilesDir(null),"bof4-map-update");
        if(!new File(staging,"ready").isFile())return;
        running=true;
        new Thread(new Runnable(){public void run(){
            try {install(activity,staging);activity.runOnUiThread(new Runnable(){public void run(){if(!activity.isFinishing())activity.recreate();}});}
            catch(Exception e){Log.e("Bof4MapPack","Local map install failed",e);}
            finally{running=false;}
        }},"Bof4MapPack").start();
    }
    private static void install(Activity activity,File staging)throws Exception {
        JSONObject root;
        try(InputStream in=activity.getAssets().open("game_asset_packs.json")){
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] block=new byte[8192];int n;while((n=in.read(block))>0)bytes.write(block,0,n);
            root=new JSONObject(bytes.toString("UTF-8"));
        }
        JSONObject pack=null;JSONArray packs=root.getJSONArray("packs");
        for(int i=0;i<packs.length();i++)if("breath_of_fire_iv".equals(packs.getJSONObject(i).getString("gameId")))pack=packs.getJSONObject(i);
        if(pack==null)throw new IOException("Pack missing");
        String version=pack.optString("installVersion",pack.getString("version"));
        File destination=new File(activity.getFilesDir(),"game_asset_packs/breath_of_fire_iv/"+version);
        File marker=new File(destination,".complete");
        if(marker.isFile()){new File(staging,"ready").delete();return;}
        JSONArray shards=pack.getJSONArray("shards");byte[] block=new byte[65536];
        // Verify every shard before touching the new install directory.
        for(int i=0;i<shards.length();i++){
            JSONObject shard=shards.getJSONObject(i);File zip=new File(staging,shard.getString("name"));
            if(zip.length()!=shard.getLong("bytes"))throw new IOException("ZIP size mismatch");
            MessageDigest digest=MessageDigest.getInstance("SHA-256");try(InputStream in=new FileInputStream(zip)){int n;while((n=in.read(block))>0)digest.update(block,0,n);}
            StringBuilder hash=new StringBuilder();for(byte b:digest.digest())hash.append(String.format(Locale.US,"%02x",b&255));
            if(!hash.toString().equals(shard.getString("sha256")))throw new IOException("ZIP hash mismatch");
        }
        if(!destination.isDirectory()&&!destination.mkdirs())throw new IOException("Map directory unavailable");
        String prefix=destination.getCanonicalPath()+File.separator;Set<String> names=new HashSet<>();long total=0;
        for(int i=0;i<shards.length();i++)try(ZipFile zip=new ZipFile(new File(staging,shards.getJSONObject(i).getString("name")))){
            Enumeration<? extends ZipEntry> entries=zip.entries();while(entries.hasMoreElements()){
                ZipEntry e=entries.nextElement();if(e.isDirectory())continue;
                File output=new File(destination,e.getName());
                if(!output.getCanonicalPath().startsWith(prefix)||!names.add(e.getName()))throw new IOException("Invalid ZIP entry");
                if(!output.getParentFile().isDirectory()&&!output.getParentFile().mkdirs())throw new IOException("Map subdirectory unavailable");
                try(InputStream in=zip.getInputStream(e);OutputStream out=new FileOutputStream(output)){int n;while((n=in.read(block))>0){total+=n;if(total>pack.getLong("installedBytes"))throw new IOException("Unexpected expanded size");out.write(block,0,n);}}
            }
        }
        if(total!=pack.getLong("installedBytes"))throw new IOException("Incomplete map package");
        try(OutputStream out=new FileOutputStream(marker)){out.write(version.getBytes("UTF-8"));}
        new File(staging,"ready").delete();Log.i("Bof4MapPack","Installed "+version+" ("+total+" bytes)");
    }
}
