package com.chimeragaming.pixelnavigator.ui;
import android.app.Activity;
import android.content.DialogInterface;
import java.lang.reflect.Method;

/** Bind download completion actions to the game that finished downloading. */
public final class DownloadCompletion {
    private DownloadCompletion() {}
    public static DialogInterface.OnClickListener skipSaveCheck(Activity activity,Object game){
        return (dialog,which)->{
            dialog.dismiss();
            if(activity.isFinishing()||activity.isDestroyed())return;
            try{Method launch=activity.getClass().getDeclaredMethod("launchGame",game.getClass());launch.setAccessible(true);launch.invoke(activity,game);}
            catch(Exception error){ErrorExplainer.show(activity,"Could not launch downloaded game",String.valueOf(error));}
        };
    }
}
