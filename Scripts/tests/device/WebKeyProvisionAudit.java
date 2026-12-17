package com.chimeragaming.pixelnavigator.webkeyprovision;
import android.app.*;import android.content.*;import android.os.*;import java.io.*;import java.net.*;import java.lang.reflect.*;
/** One-time USB-forwarded input. Never includes a credential in arguments, logs, or files. */
public final class WebKeyProvisionAudit extends Instrumentation{
 Bundle args;public void onCreate(Bundle b){super.onCreate(b);args=b;start();}
 static String line(InputStream in)throws IOException{ByteArrayOutputStream out=new ByteArrayOutputStream();int b;while((b=in.read())!=-1&&b!='\n'){if(out.size()>=256)throw new IOException();if(b!='\r')out.write(b);}return out.toString("UTF-8");}
 public void onStart(){Bundle result=new Bundle();int code=Activity.RESULT_CANCELED;String nonce=args.getString("nonce","");if(!nonce.matches("[a-f0-9]{32}")){result.putString("stream","Invalid provisioning nonce");finish(code,result);return;}
  try(ServerSocket listener=new ServerSocket(Integer.parseInt(args.getString("port")),1,InetAddress.getByName("127.0.0.1"))){listener.setSoTimeout(120000);try(Socket client=listener.accept()){
   client.setSoTimeout(15000);if(!nonce.equals(line(client.getInputStream())))throw new IOException();String key=line(client.getInputStream());if(key.isEmpty())throw new IOException();Context context=getTargetContext();ClassLoader loader=context.getClassLoader();Class<?> link=loader.loadClass("com.chimeragaming.pixelnavigator.ui.RetroAchievementsLink"),policy=loader.loadClass("com.chimeragaming.pixelnavigator.ui.RetroAchievementsPolicy"),web=loader.loadClass("com.chimeragaming.pixelnavigator.ui.RetroAchievementsWeb");Method config=link.getDeclaredMethod("accountConfig",Context.class);config.setAccessible(true);String nativeProfile=(String)config.invoke(null,context);String user=(String)policy.getMethod("value",String.class,String.class).invoke(null,nativeProfile,"cheevos_username");if(user.isEmpty())throw new IOException();
   web.getMethod("verifyAndSave",Context.class,String.class,String.class).invoke(null,context,user,key);
   android.content.SharedPreferences saved=context.getSharedPreferences("pixelnavigator_ra_web",0);String encrypted=saved.getString("encrypted","");if(encrypted.isEmpty()||encrypted.contains(key))throw new IOException();for(Object value:saved.getAll().values())if(value instanceof String&&((String)value).contains(key))throw new IOException();
   client.getOutputStream().write("VERIFIED\n".getBytes("UTF-8"));client.getOutputStream().flush();result.putString("stream","PASS Web API verified and stored encrypted only on Thor. Credential values not logged.\n");code=Activity.RESULT_OK;
  }}catch(Throwable failed){result.putString("stream","Device Web API provisioning failed. Credential values withheld.\n");}finish(code,result);
 }
}
