package com.chimeragaming.pixelnavigator.ui;
import java.io.IOException;
import java.util.Arrays;

/** A private Wizardry launch profile fits the selected screen without changing shared settings. */
public final class WizardryDisplayPolicy {
 public static final String PROFILE="pixelnavigator-wizardry.cfg";
 private WizardryDisplayPolicy(){}
 public static String prepare(Dq4RendererPolicy.Store store,String mainPath,int width,int height)throws IOException{
  if(mainPath==null||!mainPath.startsWith("/")||mainPath.contains("\\")||mainPath.contains("\n")||mainPath.contains("\r")||mainPath.contains("\0")||mainPath.contains("\"")||width<1||height<1||width>32768||height>32768)throw new IOException("Invalid Wizardry display profile");for(String part:mainPath.split("/"))if(part.equals(".")||part.equals(".."))throw new IOException("Invalid profile path");
  int slash=mainPath.lastIndexOf('/');String parent=mainPath.substring(0,slash+1),name=mainPath.substring(slash+1);Dq4RendererPolicy.safeName(name);if(name.equals(PROFILE))throw new IOException("Base profile required");byte[] source=store.read(name);if(source==null||source.length==0)throw new IOException("RetroArch profile missing");byte[] before=store.read(PROFILE);String config=Dq4RendererPolicy.text(source);
  int w=Math.min(width,(int)Math.round(height*4d/3)),h=Math.min(height,(int)Math.round(w*3d/4));String[][] values={{"aspect_ratio_index","0"},{"video_aspect_ratio","1.333333"},{"video_force_aspect","true"},{"video_scale_integer","false"},{"video_crop_overscan","false"},{"custom_viewport_width",String.valueOf(w)},{"custom_viewport_height",String.valueOf(h)},{"custom_viewport_x",String.valueOf((width-w)/2)},{"custom_viewport_y",String.valueOf((height-h)/2)},{"config_save_on_exit","false"}};for(String[] value:values)config=Dq4RendererPolicy.set(config,value[0],value[1]);byte[] after=Dq4RendererPolicy.bytes(config);boolean wrote=false;
  try{if(!Arrays.equals(before,after)){wrote=true;store.write(PROFILE,after);}if(!Arrays.equals(store.read(PROFILE),after))throw new IOException("Wizardry display readback failed");if(!Arrays.equals(store.read(name),source))throw new IOException("Shared RetroArch profile changed");return parent+PROFILE;}catch(Exception e){IOException failure=e instanceof IOException?(IOException)e:new IOException("Wizardry display setup failed",e);try{if(wrote)Dq4RendererPolicy.restore(store,PROFILE,before);}catch(Exception rollback){failure.addSuppressed(rollback);}throw failure;}
 }
}
