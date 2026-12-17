package com.chimeragaming.pixelnavigator.audit;

import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.security.MessageDigest;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import org.json.JSONObject;

/** Uses the installed resolver and decryption code without opening an Activity or emulator. */
public final class Dq4DownloadAudit {
    static final String HASH="0b72a6419194ecadd9ed2f8533bf1a8eca85c60c7aaa1b8a15ac786b97e7f258";
    static final long SIZE=220960659L;
    static String digest(File file)throws Exception{
        MessageDigest hash=MessageDigest.getInstance("SHA-256");
        try(InputStream in=new FileInputStream(file)){byte[] b=new byte[262144];int n;while((n=in.read(b))!=-1)hash.update(b,0,n);}
        StringBuilder out=new StringBuilder();for(byte b:hash.digest())out.append(String.format("%02x",b&255));return out.toString();
    }
    public static void main(String[] args)throws Exception{
        File root=new File(args[0]).getCanonicalFile();
        if(!root.getPath().equals("/data/local/tmp/dq4-download-audit"))throw new IllegalArgumentException("Private audit folder required");
        if(!root.isDirectory()&&!root.mkdirs())throw new IOException("Cannot create audit folder");
        File output=new File(root,"verified.chd"),part=new File(root,"download.chd.part");
        boolean cached=output.isFile()&&output.length()==SIZE&&HASH.equals(digest(output));
        if(output.exists()&&!cached)throw new IOException("Preserve unexpected existing output");
        long start=System.nanoTime();
        if(!cached){
            if(part.exists())throw new IOException("Preserve existing partial download");
            Class<?> downloader=Class.forName("com.chimeragaming.pixelnavigator.library.GameRomDownloader");
            Object instance=downloader.getField("INSTANCE").get(null);
            Method resolver=downloader.getDeclaredMethod("resolveSource",String.class);resolver.setAccessible(true);
            Object source=resolver.invoke(instance,"https://mega.nz/file/A5wHUZKR#p1WH-utXIXsvL_v-O9NLIrYDSttmBb3VLL3GRsw2vZk");
            Class<?> type=source.getClass();
            long size=((Number)type.getMethod("getSize").invoke(source)).longValue();
            if(size!=SIZE)throw new IOException("Unexpected cloud file size");
            String url=(String)type.getMethod("getDownloadUrl").invoke(source);
            Cipher cipher=(Cipher)type.getMethod("getCipher").invoke(source);
            if(cipher==null||!url.startsWith("https://"))throw new IOException("Encrypted HTTPS source required");
            HttpURLConnection connection=(HttpURLConnection)new URL(url).openConnection();
            connection.setConnectTimeout(30000);connection.setReadTimeout(30000);
            try{
                if(connection.getResponseCode()!=200)throw new IOException("Cloud download HTTP "+connection.getResponseCode());
                try(InputStream in=new CipherInputStream(connection.getInputStream(),cipher);OutputStream out=new FileOutputStream(part)){
                    byte[] buffer=new byte[262144];long bytes=0;int n;
                    while((n=in.read(buffer))!=-1){bytes+=n;if(bytes>SIZE)throw new IOException("Cloud file exceeds expected size");out.write(buffer,0,n);}
                    if(bytes!=SIZE)throw new IOException("Incomplete cloud file");
                }
            }finally{connection.disconnect();}
            if(!HASH.equals(digest(part)))throw new IOException("Cloud CHD hash mismatch");
            if(!part.renameTo(output))throw new IOException("Cannot retain verified file");
        }
        JSONObject report=new JSONObject().put("passed",true).put("bytes",output.length()).put("sha256",digest(output))
            .put("productionResolverAndCipher",true).put("cachedVerifiedFile",cached)
            .put("seconds",(System.nanoTime()-start)/1e9).put("activitiesStarted",0).put("emulatorCommands",0)
            .put("scope","Resolver, HTTPS download and decryption; library UI and storage installation not exercised");
        try(Writer writer=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){writer.write(report.toString(2));}
        System.out.println(report.toString());
    }
}
