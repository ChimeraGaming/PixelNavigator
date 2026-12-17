import android.app.UiAutomation;
import android.graphics.Rect;
import android.os.HandlerThread;
import android.os.Looper;
import android.view.accessibility.AccessibilityNodeInfo;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
/** Invoke one visible, enabled app control through its ordinary accessibility click action. */
public final class ClickVisibleControl {
 public static void main(String[] args)throws Exception{
  if(args.length!=2)throw new IllegalArgumentException("Expected exact package and control text");
  HandlerThread thread=new HandlerThread("ui-control-audit");thread.start();UiAutomation automation=null;
  try{
   Class<?> connectionType=Class.forName("android.app.IUiAutomationConnection");
   Object connection=Class.forName("android.app.UiAutomationConnection").getDeclaredConstructor().newInstance();
   Constructor<UiAutomation> constructor=UiAutomation.class.getDeclaredConstructor(Looper.class,connectionType);constructor.setAccessible(true);
   automation=constructor.newInstance(thread.getLooper(),connection);
   Method connect=UiAutomation.class.getDeclaredMethod("connect");connect.setAccessible(true);connect.invoke(automation);
   automation.waitForIdle(200,3000);AccessibilityNodeInfo root=automation.getRootInActiveWindow();
   if(root==null)throw new IllegalStateException("No active UI root");
   List<AccessibilityNodeInfo> matches=new ArrayList<>();
   for(AccessibilityNodeInfo node:root.findAccessibilityNodeInfosByText(args[1]))if(args[0].contentEquals(node.getPackageName())&&args[1].contentEquals(node.getText())&&node.isVisibleToUser()&&node.isEnabled()&&node.isClickable())matches.add(node);
   if(matches.size()!=1)throw new IllegalStateException("Expected exactly one enabled visible control, got "+matches.size());
   Rect bounds=new Rect();matches.get(0).getBoundsInScreen(bounds);boolean clicked=matches.get(0).performAction(AccessibilityNodeInfo.ACTION_CLICK);
   System.out.println("Control "+args[1]+" bounds="+bounds+" actionClick="+clicked);if(!clicked)throw new IllegalStateException("Control rejected its ordinary click action");
  }finally{if(automation!=null)try{UiAutomation.class.getMethod("disconnect").invoke(automation);}catch(Exception ignored){}thread.quitSafely();}
 }
}
