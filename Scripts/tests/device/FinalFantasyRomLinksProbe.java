package com.chimeragaming.pixelnavigator.tests;

import android.os.Looper;
import java.io.File;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.List;
import javax.crypto.Cipher;
import org.json.JSONArray;
import org.json.JSONObject;

/** Verify production catalog routing and MEGA decryption without importing or launching games. */
public final class FinalFantasyRomLinksProbe {
    private static final String[][] EXPECTED={
        {"final_fantasy_iv_advance","https://mega.nz/file/0toChaqA#u0LtJ3h_2_-ODSOL3aslehJy8qDOpO0gQuCBX7_IiVw","Final Fantasy IV Advance (USA) - Bit Improvement v1.0a.gba","2319fde2cfb612f926ae3516a9a090dea8339af683607df48e6381202bdcf1c2","9f5913c0b6cd4f7bb243fe2e1f0cae77","FF4ADVANCE","BZ4E"},
        {"final_fantasy_v_advance","https://mega.nz/file/MphTHI7C#pDT3r6fS9zRgB69Oh2RF0FziOv2M8G13U5wY6PaLPiM","Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba","9395195c3b4dc171b23e73647b09a9912c7bc29f582c08076a3cc95046004a63","ccce0f1e0f6de7f7b4ac043a2afc241e","FF5ADVANCE","BZ5E"}
    };
    private static final long ROM_BYTES=8388608;
    private static int checks;
    private static void check(boolean condition,String text){checks++;if(!condition)throw new AssertionError(text);}
    private static Object instance(String name)throws Exception{return Class.forName(name).getField("INSTANCE").get(null);}
    private static Object call(Object target,String name,Class<?>[] parameters,Object... arguments)throws Exception{
        Method method=target.getClass().getDeclaredMethod(name,parameters);method.setAccessible(true);
        try{return method.invoke(target,arguments);}catch(InvocationTargetException error){Throwable cause=error.getCause();if(cause instanceof Exception)throw (Exception)cause;if(cause instanceof Error)throw (Error)cause;throw error;}
    }
    private static Object call(Object target,String name)throws Exception{return call(target,name,new Class<?>[0]);}
    private static String hex(byte[] bytes){StringBuilder out=new StringBuilder(bytes.length*2);for(byte value:bytes)out.append(String.format(java.util.Locale.ROOT,"%02x",value&255));return out.toString();}
    private static final class Plaintext {
        final MessageDigest sha256,md5;final byte[] header=new byte[192];long bytes;
        Plaintext()throws Exception{sha256=MessageDigest.getInstance("SHA-256");md5=MessageDigest.getInstance("MD5");}
        void add(byte[] block){if(block==null||block.length==0)return;int available=(int)Math.max(0,Math.min(block.length,header.length-bytes));if(available>0)System.arraycopy(block,0,header,(int)bytes,available);sha256.update(block);md5.update(block);bytes+=block.length;check(bytes<=ROM_BYTES,"Decrypted stream exceeds expected cartridge size");}
    }
    private static JSONObject verify(String[] expected,boolean catalogOnly)throws Exception{
        Object catalog=instance("com.chimeragaming.pixelnavigator.GameRomDownloadCatalog");
        Object entry=call(catalog,"entry",new Class<?>[]{String.class},expected[0]);check(entry!=null,"Catalog entry missing: "+expected[0]);
        check(expected[1].equals(call(entry,"getUrl")),"Wrong MEGA link: "+expected[0]);
        check(expected[2].equals(call(entry,"getFileName")),"Wrong download filename: "+expected[0]);
        Object registry=instance("com.chimeragaming.pixelnavigator.GameRegistry"),profile=null;
        for(Object game:(List<?>)call(registry,"getGames"))if(expected[0].equals(call(game,"getId"))){check(profile==null,"Repeated game profile");profile=game;}
        check(profile!=null,"Game profile missing: "+expected[0]);
        check(expected[1].equals(call(profile,"getRomDownloadUrl")),"Profile resolves a different MEGA link");
        check(expected[2].equals(call(profile,"getRomDownloadFileName")),"Profile resolves a different download filename");
        check(((String)call(profile,"getRomPath")).endsWith("/"+expected[2]),"Default ROM path changes the save-file basename");
        JSONObject result=new JSONObject().put("gameId",expected[0]).put("url",expected[1]).put("fileName",expected[2]).put("catalogVerified",true).put("networkAttempted",!catalogOnly);
        if(catalogOnly)return result;
        long started=System.nanoTime();Object downloader=instance("com.chimeragaming.pixelnavigator.library.GameRomDownloader");
        Object source=call(downloader,"resolveSource",new Class<?>[]{String.class},expected[1]);
        long size=((Number)call(source,"getSize")).longValue();check(size==ROM_BYTES,"MEGA metadata has wrong cartridge size");
        Cipher cipher=(Cipher)call(source,"getCipher");check(cipher!=null,"MEGA resolver did not provide a decryption cipher");
        String remote=(String)call(source,"getDownloadUrl");check(remote.startsWith("https://"),"Resolved payload transport must be HTTPS");
        HttpURLConnection connection=(HttpURLConnection)new URL(remote).openConnection();
        Plaintext plaintext=new Plaintext();long encryptedBytes=0;
        try{
            connection.setInstanceFollowRedirects(true);connection.setConnectTimeout(20000);connection.setReadTimeout(90000);
            connection.setRequestProperty("Accept","application/octet-stream");connection.setRequestProperty("User-Agent","PixelNavigator-Android");
            int status=connection.getResponseCode();check(status>=200&&status<300,"Encrypted file HTTP status "+status);result.put("httpStatus",status);
            try(InputStream input=connection.getInputStream()){
                byte[] block=new byte[65536];for(int count;(count=input.read(block))!=-1;){if(count==0)continue;encryptedBytes+=count;check(encryptedBytes<=size,"Encrypted stream exceeds MEGA metadata size");plaintext.add(cipher.update(block,0,count));}
                plaintext.add(cipher.doFinal());
            }
        }finally{connection.disconnect();}
        check(encryptedBytes==size,"Encrypted stream size differs from metadata");check(plaintext.bytes==ROM_BYTES,"Decrypted cartridge size differs");
        String sha256=hex(plaintext.sha256.digest()),md5=hex(plaintext.md5.digest());
        check(expected[3].equals(sha256),"Downloaded SHA256 differs from prepared modified ROM: "+expected[0]);
        check(expected[4].equals(md5),"Downloaded MD5 differs from prepared modified ROM");
        String title=new String(Arrays.copyOfRange(plaintext.header,0xa0,0xac),StandardCharsets.US_ASCII).replace("\u0000","");
        String gameCode=new String(Arrays.copyOfRange(plaintext.header,0xac,0xb0),StandardCharsets.US_ASCII);
        check(expected[5].equals(title),"Wrong GBA cartridge title");check(expected[6].equals(gameCode),"Wrong GBA game code");check(plaintext.header[0xbc]==0,"Wrong GBA cartridge revision");
        result.put("encryptedBytes",encryptedBytes).put("bytes",plaintext.bytes).put("sha256",sha256).put("md5",md5).put("title",title).put("gameCode",gameCode).put("revision",0).put("cipherAlgorithm",cipher.getAlgorithm()).put("elapsedMs",(System.nanoTime()-started)/1000000);
        return result;
    }
    public static void main(String[] args){
        try{
            if(Looper.getMainLooper()==null)Looper.prepareMainLooper();
            File root=new File(args.length==0?"/data/local/tmp/pn-ff-rom-links":args[0]).getCanonicalFile();
            check(root.getPath().equals("/data/local/tmp/pn-ff-rom-links"),"Unexpected private probe output root");
            if(!root.isDirectory()&&!root.mkdirs())throw new java.io.IOException("Cannot create private probe output directory");
            boolean catalogOnly=args.length>1&&"catalog-only".equals(args[1]);
            JSONArray results=new JSONArray();for(String[] expected:EXPECTED){JSONObject result=verify(expected,catalogOnly);results.put(result);System.out.println("PASS "+expected[0]+" "+(catalogOnly?"catalog routing":result.getString("sha256")));}
            JSONObject record=new JSONObject().put("passed",true).put("checks",checks).put("catalogOnly",catalogOnly).put("productionClassesShadowed",false).put("romsImported",false).put("preferencesWritten",false).put("gameLaunched",false).put("results",results);
            Files.write(new File(root,catalogOnly?"catalog-proof.json":"download-proof.json").toPath(),record.toString(2).getBytes(StandardCharsets.UTF_8));
            System.out.println("PASS "+checks+" production ROM-link checks; no imports, game launches, or preference writes");System.exit(0);
        }catch(Throwable failure){failure.printStackTrace();System.exit(1);}
    }
}
