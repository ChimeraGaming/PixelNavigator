package com.chimeragaming.pixelnavigator.ui;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.*;

public final class Dq4RendererPolicyTest {
    static int checks;
    static void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
    static byte[] bytes(String s){return s.getBytes(StandardCharsets.UTF_8);}
    static final String ROOT="/data/user/0/com.retroarch/",MAIN="pixelnavigator.cfg";
    static final String CONFIG="# Existing settings\r\nvideo_driver = \"gl\"\r\nsavefile_directory = \"/storage/emulated/0/My Saves\"\r\ninput_player1_a_btn = \"2\"\r\ncore_options_path = \""+ROOT+"retroarch-core-options.cfg\"\r\nglobal_core_options = \"false\"\r\ngame_specific_options = \"true\"\r\n";
    static final class Store implements Dq4RendererPolicy.Store {
        final Map<String,byte[]> files=new HashMap<>();int writes,removes;String failWrite,corruptRead;boolean failureUsed,corruptionUsed,runtime;
        Store(){files.put(MAIN,bytes(CONFIG));files.put("retroarch-core-options.cfg",bytes("# User core options\nswanstation_CPU_Overclock = \"120\"\nswanstation_GPU_Renderer = \"Vulkan\"\nmgba_color_correction = \"GBA\"\n"));files.put("SwanStation.opt",bytes("unchanged user options"));}
        public byte[] read(String name){byte[] value=files.get(name);if(name.equals(corruptRead)&&writes>0&&!corruptionUsed){corruptionUsed=true;return bytes("bad readback");}return value==null?null:value.clone();}
        public void write(String name,byte[] value)throws IOException{
            check(name.equals(Dq4RendererPolicy.OPTIONS)||name.equals(Dq4RendererPolicy.PROFILE),"Only DQ4 files writable");writes++;files.put(name,value.clone());
            if(name.equals(failWrite)&&!failureUsed){failureUsed=true;if(runtime)throw new SecurityException("Revoked permission");throw new IOException("Disk full");}
        }
        public void remove(String name){check(name.equals(Dq4RendererPolicy.OPTIONS)||name.equals(Dq4RendererPolicy.PROFILE),"Only DQ4 files removable");files.remove(name);removes++;}
    }
    interface Action {void run()throws Exception;}
    static void fails(Action call)throws Exception{try{call.run();throw new AssertionError("Expected safe setup failure");}catch(IOException expected){checks++;}}
    static void unchanged(Store s){check(Arrays.equals(s.files.get(MAIN),bytes(CONFIG)),"Shared config byte-identical");check(Arrays.equals(s.files.get("SwanStation.opt"),bytes("unchanged user options")),"Other games' per-core settings unchanged");}
    public static void main(String[] args)throws Exception{
        Store fresh=new Store();String path=Dq4RendererPolicy.prepare(fresh,ROOT+MAIN);check(path.equals(ROOT+Dq4RendererPolicy.PROFILE),"Separate DQ4 profile selected");unchanged(fresh);
        String profile=Dq4RendererPolicy.text(fresh.files.get(Dq4RendererPolicy.PROFILE)),options=Dq4RendererPolicy.text(fresh.files.get(Dq4RendererPolicy.OPTIONS));
        for(String key:new String[]{"video_driver","savefile_directory","input_player1_a_btn"})check(Dq4RendererPolicy.value(profile,key).equals(Dq4RendererPolicy.value(CONFIG,key)),"Preserve user launch setting "+key);
        check(Dq4RendererPolicy.value(profile,"core_options_path").equals(ROOT+Dq4RendererPolicy.OPTIONS),"Only DQ4 options selected");
        check(Dq4RendererPolicy.value(profile,"global_core_options").equals("true"),"Custom path takes precedence over per-core options");
        check(Dq4RendererPolicy.value(profile,"game_specific_options").equals("false"),"Old content options cannot undo the fix");
        check(Dq4RendererPolicy.value(profile,"config_save_on_exit").equals("false"),"Generated launch profile is not saved over user settings");
        check(Dq4RendererPolicy.value(options,"swanstation_GPU_Renderer").equals("Software"),"Verified renderer enforced");
        check(Dq4RendererPolicy.value(options,"swanstation_CPU_Overclock").equals("120"),"Other available SwanStation options preserved");
        check(Dq4RendererPolicy.value(options,"mgba_color_correction").equals("GBA"),"Unrelated option lines preserved in private copy");
        int count=fresh.writes;Dq4RendererPolicy.prepare(fresh,ROOT+MAIN);check(count==fresh.writes,"Repeated launch is idempotent");
        for(boolean existing:new boolean[]{false,true})for(String failed:new String[]{Dq4RendererPolicy.OPTIONS,Dq4RendererPolicy.PROFILE})for(boolean runtime:new boolean[]{false,true}){
            Store store=new Store();byte[] oldOpt=bytes("swanstation_GPU_Renderer = \"OpenGL\"\ncustom = \"keep\"\n"),oldCfg=bytes("old DQ4 profile");
            if(existing){store.files.put(Dq4RendererPolicy.OPTIONS,oldOpt);store.files.put(Dq4RendererPolicy.PROFILE,oldCfg);}
            store.failWrite=failed;store.runtime=runtime;fails(()->Dq4RendererPolicy.prepare(store,ROOT+MAIN));
            check(Arrays.equals(store.files.get(Dq4RendererPolicy.OPTIONS),existing?oldOpt:null),"Options rollback after partial write");
            check(Arrays.equals(store.files.get(Dq4RendererPolicy.PROFILE),existing?oldCfg:null),"Profile rollback after partial write");unchanged(store);
        }
        for(String name:new String[]{Dq4RendererPolicy.OPTIONS,Dq4RendererPolicy.PROFILE}){
            Store broken=new Store();broken.corruptRead=name;fails(()->Dq4RendererPolicy.prepare(broken,ROOT+MAIN));
            check(!broken.files.containsKey(Dq4RendererPolicy.OPTIONS)&&!broken.files.containsKey(Dq4RendererPolicy.PROFILE),"Readback failure removes only new DQ4 files");unchanged(broken);
        }
        for(String invalid:new String[]{null,"relative.cfg",ROOT+"../retroarch.cfg",ROOT+"a/./retroarch.cfg",ROOT+"evil\n.cfg",ROOT+"bad\".cfg",ROOT+Dq4RendererPolicy.PROFILE}){
            Store store=new Store();fails(()->Dq4RendererPolicy.prepare(store,invalid));check(store.writes==0,"Invalid path cannot write");
        }
        Store malformed=new Store();malformed.files.put(MAIN,new byte[]{(byte)0xff});fails(()->Dq4RendererPolicy.prepare(malformed,ROOT+MAIN));check(malformed.writes==0,"Invalid text cannot replace user files");
        String duplicate="# swanstation_GPU_Renderer = \"Vulkan\"\nswanstation_GPU_Renderer = \"Auto\"\nswanstation_GPU_Renderer = \"OpenGL\"\nother = \"keep\"";
        String patched=Dq4RendererPolicy.set(duplicate,"swanstation_GPU_Renderer","Software");check(patched.contains("# swanstation_GPU_Renderer")&&patched.contains("other = \"keep\""),"Comments and other options retained");check(patched.split("(?m)^swanstation_GPU_Renderer = ",-1).length==2,"Duplicate effective renderer settings removed");
        Store defaultOptions=new Store();defaultOptions.files.remove("retroarch-core-options.cfg");Dq4RendererPolicy.prepare(defaultOptions,ROOT+MAIN);check(Dq4RendererPolicy.value(Dq4RendererPolicy.text(defaultOptions.files.get(Dq4RendererPolicy.OPTIONS)),"swanstation_GPU_Renderer").equals("Software"),"Fresh setup without prior options works");
        Store bom=new Store();bom.files.put(Dq4RendererPolicy.OPTIONS,bytes("\ufeffswanstation_GPU_Renderer = \"Auto\"\n"));Dq4RendererPolicy.prepare(bom,ROOT+MAIN);check(Dq4RendererPolicy.value(Dq4RendererPolicy.text(bom.files.get(Dq4RendererPolicy.OPTIONS)),"swanstation_GPU_Renderer").equals("Software"),"UTF-8 BOM cannot hide the renderer setting");
        System.out.println("PASS "+checks+" DQ4 renderer policy checks");
    }
}
