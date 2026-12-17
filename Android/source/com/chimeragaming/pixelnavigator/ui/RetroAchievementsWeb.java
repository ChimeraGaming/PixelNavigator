package com.chimeragaming.pixelnavigator.ui;

import android.content.*;import android.security.keystore.*;import android.util.Base64;
import java.io.*;import java.net.*;import java.nio.charset.StandardCharsets;import java.security.*;import java.util.*;
import javax.crypto.*;import javax.crypto.spec.GCMParameterSpec;import org.json.*;

/** Per-user, read-only Web API access. The personal key is encrypted with Android Keystore. */
public final class RetroAchievementsWeb {
    private static final String PREFS="pixelnavigator_ra_web",ALIAS="pixelnavigator_ra_web_key_v1";
    private RetroAchievementsWeb(){}
    private static SharedPreferences prefs(Context c){return c.getSharedPreferences(PREFS,0);}
    private static SecretKey encryptionKey()throws Exception{
        KeyStore store=KeyStore.getInstance("AndroidKeyStore");store.load(null);
        if(store.containsAlias(ALIAS))return ((KeyStore.SecretKeyEntry)store.getEntry(ALIAS,null)).getSecretKey();
        KeyGenerator generator=KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES,"AndroidKeyStore");
        generator.init(new KeyGenParameterSpec.Builder(ALIAS,KeyProperties.PURPOSE_ENCRYPT|KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM).setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE).build());return generator.generateKey();
    }
    public static boolean linked(Context c){return !prefs(c).getString("encrypted","").isEmpty();}
    public static String user(Context c)throws IOException{
        String user=prefs(c).getString("user","");if(user.isEmpty())throw new IOException("Link your Web API key in Settings to view achievements.");
        try{String nativeUser=RetroAchievementsPolicy.value(RetroAchievementsLink.accountConfig(c),"cheevos_username");
            if(!nativeUser.isEmpty()&&!nativeUser.equalsIgnoreCase(user))throw new IOException("Link the Web API key for the signed-in account.");
        }catch(SecurityException unavailable){throw new IOException("RetroArch folder access is unavailable.");}return user;
    }
    private static String personalKey(Context c)throws IOException{
        try{String user=user(c);byte[] iv=Base64.decode(prefs(c).getString("iv",""),Base64.NO_WRAP),encrypted=Base64.decode(prefs(c).getString("encrypted",""),Base64.NO_WRAP);
            Cipher cipher=Cipher.getInstance("AES/GCM/NoPadding");cipher.init(Cipher.DECRYPT_MODE,encryptionKey(),new GCMParameterSpec(128,iv));cipher.updateAAD(user.toLowerCase(Locale.ROOT).getBytes(StandardCharsets.UTF_8));
            byte[] plain=cipher.doFinal(encrypted);String result=new String(plain,StandardCharsets.UTF_8);Arrays.fill(plain,(byte)0);return result;
        }catch(IOException missing){throw missing;}catch(Exception unavailable){throw new IOException("Link your Web API key again in Settings.");}
    }
    public static void clear(Context c){prefs(c).edit().clear().apply();}
    public static void verifyAndSave(Context c,String username,String key)throws IOException{
        if(username==null||username.trim().isEmpty())throw new IOException("Enter your username first.");if(key==null||key.trim().isEmpty())throw new IOException("Paste your Web API key first.");
        String user=username.trim(),personal=key.trim();JSONObject profile;
        try{Object reply=fetch("API_GetUserProfile.php",personal,Collections.singletonMap("u",user));if(!(reply instanceof JSONObject))throw new IOException("Invalid profile response.");profile=(JSONObject)reply;
            if(profile.optString("User","").isEmpty()||!profile.has("ID"))throw new IOException("The Web API key could not be verified.");
            String canonical=profile.getString("User");Cipher cipher=Cipher.getInstance("AES/GCM/NoPadding");cipher.init(Cipher.ENCRYPT_MODE,encryptionKey());cipher.updateAAD(canonical.toLowerCase(Locale.ROOT).getBytes(StandardCharsets.UTF_8));byte[] plain=personal.getBytes(StandardCharsets.UTF_8),encrypted;
            try{encrypted=cipher.doFinal(plain);}finally{Arrays.fill(plain,(byte)0);}
            if(!prefs(c).edit().putString("user",canonical).putString("iv",Base64.encodeToString(cipher.getIV(),Base64.NO_WRAP)).putString("encrypted",Base64.encodeToString(encrypted,Base64.NO_WRAP)).commit())throw new IOException("The verified key could not be saved.");
        }catch(IOException failed){throw failed;}catch(Exception failed){throw new IOException("The Web API key could not be verified or saved.");}
    }
    public static Object request(Context c,String endpoint,Map<String,String> parameters)throws IOException{return fetch(endpoint,personalKey(c),parameters);}
    private static Object fetch(String endpoint,String key,Map<String,String> parameters)throws IOException{
        if(!Arrays.asList("API_GetUserProfile.php","API_GetGameInfoAndUserProgress.php","API_GetGameList.php","API_GetUserProgress.php").contains(endpoint))throw new IOException("Unsupported achievement request.");
        StringBuilder query=new StringBuilder("https://retroachievements.org/API/").append(endpoint).append("?y=").append(URLEncoder.encode(key,"UTF-8"));
        for(Map.Entry<String,String> p:parameters.entrySet()){if(!Arrays.asList("u","g","i","h","f","o","c").contains(p.getKey()))throw new IOException("Invalid achievement request.");query.append('&').append(p.getKey()).append('=').append(URLEncoder.encode(p.getValue(),"UTF-8"));}
        HttpURLConnection connection=null;
        try{connection=(HttpURLConnection)new URL(query.toString()).openConnection();connection.setConnectTimeout(6000);connection.setReadTimeout(10000);connection.setInstanceFollowRedirects(false);connection.setRequestProperty("User-Agent","PixelNavigator/0.5.3 (achievement viewer)");connection.setRequestProperty("Accept","application/json");
            int status=connection.getResponseCode();if(status==401||status==403)throw new IOException("The Web API key was rejected. Verify it in Settings.");if(status==429)throw new IOException("RetroAchievements is busy. Try again shortly.");if(status!=200)throw new IOException("RetroAchievements is unavailable. Try again later.");
            try(InputStream in=connection.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[16384];int n;while((n=in.read(b))!=-1){if(out.size()+n>16*1024*1024)throw new IOException("Achievement response too large.");out.write(b,0,n);}Object result=new JSONTokener(out.toString("UTF-8")).nextValue();if(result instanceof JSONObject&&((JSONObject)result).has("Error"))throw new IOException("The achievement request could not be completed.");if(!(result instanceof JSONObject)&&!(result instanceof JSONArray))throw new IOException("Invalid achievement response.");return result;}
        }catch(IOException failed){if(failed.getMessage()!=null&&Arrays.asList("The Web API key was rejected. Verify it in Settings.","RetroAchievements is busy. Try again shortly.","RetroAchievements is unavailable. Try again later.","Achievement response too large.","The achievement request could not be completed.","Invalid achievement response.").contains(failed.getMessage()))throw failed;throw new IOException("Could not connect to RetroAchievements. Check your connection.");}
        catch(Exception failed){throw new IOException("Invalid achievement response.");}finally{if(connection!=null)connection.disconnect();}
    }
}
