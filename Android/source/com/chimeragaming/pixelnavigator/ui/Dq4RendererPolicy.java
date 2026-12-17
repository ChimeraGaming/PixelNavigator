package com.chimeragaming.pixelnavigator.ui;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.regex.Pattern;

/** Separate launch files keep DQ4's renderer requirement out of other games' profiles. */
public final class Dq4RendererPolicy {
    public static final String PROFILE="pixelnavigator-dragon-quest-iv.cfg";
    public static final String OPTIONS="pixelnavigator-dragon-quest-iv.opt";
    public interface Store {
        byte[] read(String name)throws IOException;
        void write(String name,byte[] data)throws IOException;
        void remove(String name)throws IOException;
    }
    private Dq4RendererPolicy(){}
    static String text(byte[] bytes)throws IOException{
        if(bytes==null)return "";
        if(bytes.length>2*1024*1024)throw new IOException("RetroArch profile is too large");
        try{String value=StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(bytes)).toString();return value.startsWith("\ufeff")?value.substring(1):value;}
        catch(Exception malformed){throw new IOException("RetroArch profile is not UTF-8 text",malformed);}
    }
    static String value(String source,String key){
        java.util.regex.Matcher match=Pattern.compile("(?m)^\\s*"+Pattern.quote(key)+"\\s*=\\s*\"([^\"\\r\\n]*)\"").matcher(source);
        return match.find()?match.group(1):"";
    }
    static String set(String source,String key,String value)throws IOException{
        if(value.indexOf('"')>=0||value.indexOf('\n')>=0||value.indexOf('\r')>=0||value.indexOf('\0')>=0)throw new IOException("Invalid profile value");
        String newline=source.contains("\r\n")?"\r\n":"\n",replacement=key+" = \""+value+"\"";
        Pattern setting=Pattern.compile("^\\s*"+Pattern.quote(key)+"\\s*=.*$");StringBuilder out=new StringBuilder();boolean found=false;
        for(String line:source.split("(?<=\\n)",-1)){
            String bare=line.endsWith("\r\n")?line.substring(0,line.length()-2):line.endsWith("\n")?line.substring(0,line.length()-1):line;
            if(setting.matcher(bare).matches()){if(!found){out.append(replacement);if(line.endsWith("\n"))out.append(newline);found=true;}}
            else out.append(line);
        }
        if(!found){if(out.length()>0&&out.charAt(out.length()-1)!='\n')out.append(newline);out.append(replacement).append(newline);}
        return out.toString();
    }
    static void safeName(String name)throws IOException{
        if(name==null||!name.matches("[A-Za-z0-9_. -]+")||name.equals(".")||name.equals(".."))throw new IOException("Invalid profile filename");
    }
    static byte[] bytes(String value){return value.getBytes(StandardCharsets.UTF_8);}
    static void restore(Store store,String name,byte[] before)throws IOException{if(before==null)store.remove(name);else store.write(name,before);}
    public static String prepare(Store store,String mainPath)throws IOException{
        if(mainPath==null||!mainPath.startsWith("/")||mainPath.contains("\\")||mainPath.contains("\0")||mainPath.contains("\n")||mainPath.contains("\r")||mainPath.contains("\""))throw new IOException("Invalid RetroArch profile path");
        for(String part:mainPath.split("/"))if(part.equals(".")||part.equals(".."))throw new IOException("Invalid RetroArch profile path");
        int slash=mainPath.lastIndexOf('/');String parent=mainPath.substring(0,slash+1),mainName=mainPath.substring(slash+1);safeName(mainName);
        if(mainName.equals(PROFILE)||mainName.equals(OPTIONS))throw new IOException("Base RetroArch profile is required");
        byte[] main=store.read(mainName);if(main==null||main.length==0)throw new IOException("RetroArch profile is missing");String config=text(main);
        byte[] beforeOptions=store.read(OPTIONS),beforeProfile=store.read(PROFILE),seed=beforeOptions;
        if(seed==null){String configured=value(config,"core_options_path");String name=configured.startsWith(parent)?configured.substring(parent.length()):"";
            if(!name.isEmpty()&&!name.contains("/")&&!name.equals(PROFILE)&&!name.equals(OPTIONS)){safeName(name);seed=store.read(name);}
            if(seed==null)seed=store.read("retroarch-core-options.cfg");
        }
        byte[] options=bytes(set(text(seed),"swanstation_GPU_Renderer","Software"));
        config=set(config,"core_options_path",parent+OPTIONS);
        config=set(config,"global_core_options","true");config=set(config,"game_specific_options","false");
        byte[] profile=bytes(set(config,"config_save_on_exit","false"));
        boolean wroteOptions=false,wroteProfile=false;
        try{
            if(!Arrays.equals(beforeOptions,options)){wroteOptions=true;store.write(OPTIONS,options);}
            if(!Arrays.equals(store.read(OPTIONS),options))throw new IOException("DQ4 display settings readback failed");
            if(!Arrays.equals(beforeProfile,profile)){wroteProfile=true;store.write(PROFILE,profile);}
            if(!Arrays.equals(store.read(PROFILE),profile))throw new IOException("DQ4 launch profile readback failed");
            if(!Arrays.equals(store.read(mainName),main))throw new IOException("Base RetroArch profile changed during setup");
            return parent+PROFILE;
        }catch(Exception cause){
            IOException failure=cause instanceof IOException?(IOException)cause:new IOException("DQ4 profile access failed",cause);
            try{if(wroteProfile)restore(store,PROFILE,beforeProfile);}catch(Exception rollback){failure.addSuppressed(rollback);}
            try{if(wroteOptions)restore(store,OPTIONS,beforeOptions);}catch(Exception rollback){failure.addSuppressed(rollback);}
            throw failure;
        }
    }
}
