package com.chimeragaming.pixelnavigator.ui;
import java.io.*;import java.nio.charset.StandardCharsets;import java.util.*;
public final class RetroAchievementsPolicyTest{
 static int checks;static void check(boolean value){checks++;if(!value)throw new AssertionError("Account policy check "+checks);}
 static byte[] b(String s){return s.getBytes(StandardCharsets.UTF_8);}
 static final class Store implements Dq4RendererPolicy.Store{
  Map<String,byte[]> files=new LinkedHashMap<>();int writes;int fail;boolean used,corrupt;
  public byte[] read(String n){byte[] data=files.get(n);if(corrupt&&writes>0&&!used){used=true;return b("invalid readback");}return data==null?null:data.clone();}
  public void write(String n,byte[] v)throws IOException{files.put(n,v.clone());if(++writes==fail&&!used){used=true;throw new IOException("Interrupted write");}}
  public void remove(String n){throw new AssertionError("No files may be deleted");}
 }
 static final List<String> N=Arrays.asList("pixelnavigator.cfg","pixelnavigator-wizardry.cfg","pixelnavigator-dragon-quest-iv.cfg");
 static Store store(){Store s=new Store();for(int i=0;i<3;i++)s.files.put(N.get(i),b("# Native profile "+i+"\r\nvideo_driver = \"gl\"\r\nconfig_save_on_exit = \""+(i==0)+"\"\r\nsavefile_directory = \"/Saves/User\"\r\nnetwork_cmd_enable = \"true\"\r\ncheevos_enable = \"false\"\r\ncheevos_hardcore_mode_enable = \"false\"\r\n"));return s;}
 static String unrelated(String s){return s.replaceAll("(?m)^\\s*cheevos_[a-z_]+\\s*=.*(?:\\r?\\n|$)","");}
 public static void main(String[] args)throws Exception{
  String account="cheevos_enable = true\ncheevos_username = \"fixture user\"\ncheevos_token = \"fixture-token-only\"\ncheevos_password = \"\"\ncheevos_hardcore_mode_enable = \"false\"\n";
  check(RetroAchievementsPolicy.enabled(account));check(RetroAchievementsPolicy.account(account));check(RetroAchievementsPolicy.token(account));
  check(!RetroAchievementsPolicy.account("cheevos_username = \"name only\"\n"));check(!RetroAchievementsPolicy.enabled("cheevos_enable = false\n"));
  String hash=RetroAchievementsPolicy.fingerprint(account);check(hash.matches("[0-9a-f]{64}"));check(!hash.contains("fixture"));
  Store success=store();Map<String,byte[]> before=new LinkedHashMap<>(success.files);RetroAchievementsPolicy.synchronize(success,N,account);
  for(String n:N){String got=Dq4RendererPolicy.text(success.read(n));check(RetroAchievementsPolicy.account(got));check(RetroAchievementsPolicy.enabled(got));check(!RetroAchievementsPolicy.value(got,"cheevos_hardcore_mode_enable").equals("true"));check(unrelated(got).equals(unrelated(Dq4RendererPolicy.text(before.get(n)))));check(RetroAchievementsPolicy.value(got,"cheevos_password").isEmpty());}
  int writes=success.writes;RetroAchievementsPolicy.synchronize(success,N,account);check(writes==success.writes);
  for(int f=1;f<=3;f++){Store failing=store();Map<String,byte[]> originals=new LinkedHashMap<>(failing.files);failing.fail=f;try{RetroAchievementsPolicy.synchronize(failing,N,account);throw new AssertionError();}catch(IOException expected){checks++;}for(String n:N)check(Arrays.equals(originals.get(n),failing.read(n)));}
  Store corrupt=store();before=new LinkedHashMap<>(corrupt.files);corrupt.corrupt=true;try{RetroAchievementsPolicy.synchronize(corrupt,N,account);throw new AssertionError();}catch(IOException expected){checks++;}for(String n:N)check(Arrays.equals(before.get(n),corrupt.read(n)));
  Store absent=store();absent.files.remove(N.get(2));RetroAchievementsPolicy.synchronize(absent,N,account);check(!absent.files.containsKey(N.get(2)));
  String off=account.replace("cheevos_enable = true","cheevos_enable = false");RetroAchievementsPolicy.synchronize(success,N,off);for(String n:N){check(!RetroAchievementsPolicy.enabled(Dq4RendererPolicy.text(success.read(n))));check(RetroAchievementsPolicy.account(Dq4RendererPolicy.text(success.read(n))));}
  String out=account;for(String key:new String[]{"cheevos_username","cheevos_token","cheevos_password"})out=Dq4RendererPolicy.set(out,key,"");RetroAchievementsPolicy.synchronize(success,N,out);for(String n:N)check(!RetroAchievementsPolicy.account(Dq4RendererPolicy.text(success.read(n))));
  check(RetroAchievementsPolicy.value("cheevos_enable = false\ncheevos_enable = \"true\" # last value\n","cheevos_enable").equals("true"));
  System.out.println("PASS "+checks+" account preservation and rollback checks; no real credentials or network");
 }
}
