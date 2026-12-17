package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import java.lang.reflect.Method;

public final class DragonQuestVMods {
    private static final String GAME_ID="dragon_quest_v_ps2";
    private static final String PREFS="pixelnavigator_mod_notices";
    private static final String ACK=GAME_ID+".dqtranslations_1_2_dq.acknowledged";
    private static boolean continuing;
    private DragonQuestVMods() {}
    public static boolean isTarget(Object game){try{return game!=null&&GAME_ID.equals(game.getClass().getMethod("getId").invoke(game));}catch(Exception missing){return false;}}
    public static String modList(){return "The prepared game uses DQ Translations' English v1.2 translation with DQ naming.\n\n"
        +"No additional gameplay patches are included.\n\n"
        +"RetroAchievements supports this v1.2 DQ Naming build. Other translations or added patches may not be recognized.\n\n"
        +"Translation project: dqtranslations.com";}
    static boolean needsNotice(Activity activity,Object game){return isTarget(game)&&!continuing&&(!activity.getSharedPreferences("pixelnavigator_settings",0).getBoolean("quick_launch",true)||!activity.getSharedPreferences(PREFS,0).getBoolean(ACK,false));}
    public static boolean showBeforeLaunch(Activity activity,Object game){if(!needsNotice(activity,game))return false;PopupTheme.show(noticeDialog(activity,game));return true;}
    static AlertDialog noticeDialog(Activity activity,Object game){return new AlertDialog.Builder(activity).setTitle(colored("Dragon Quest V",Color.WHITE)).setMessage(colored(modList(),Color.rgb(215,225,234))).setPositiveButton("Launch game",(dialog,which)->continueLaunch(activity,game)).setNegativeButton("Cancel",null).create();}
    public static void showSettings(Activity activity){PopupTheme.show(new AlertDialog.Builder(activity).setTitle(colored("Game Settings",Color.WHITE)).setMessage(colored(modList(),Color.rgb(215,225,234))).setPositiveButton("Close",null).create());}
    private static CharSequence colored(String text,int color){SpannableString value=new SpannableString(text);value.setSpan(new ForegroundColorSpan(color),0,value.length(),0);return value;}
    private static void continueLaunch(Activity activity,Object game){continuing=true;try{Method launch=activity.getClass().getDeclaredMethod("launchGame",game.getClass());launch.setAccessible(true);launch.invoke(activity,game);activity.getSharedPreferences(PREFS,0).edit().putBoolean(ACK,true).apply();}catch(Exception error){ErrorExplainer.show(activity,"Could not launch game",String.valueOf(error));}finally{continuing=false;}}
}
