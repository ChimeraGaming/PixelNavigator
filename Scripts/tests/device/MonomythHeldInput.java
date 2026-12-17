import android.os.Looper;
import android.os.SystemClock;
import android.view.InputDevice;
import android.view.InputEvent;
import android.view.KeyEvent;
import java.lang.reflect.Method;
import org.json.JSONArray;
import org.json.JSONObject;

/** Bounded ordinary physical-controller input from the authorized shell test runner. */
public final class MonomythHeldInput {
    private static boolean source(InputDevice device,int wanted){return(device.getSources()&wanted)==wanted;}
    private static boolean gamepad(InputDevice device){return !device.isVirtual()&&(source(device,InputDevice.SOURCE_GAMEPAD)||source(device,InputDevice.SOURCE_JOYSTICK));}
    private static InputDevice choose(String requested){
        if(!requested.equals("auto")){InputDevice device=InputDevice.getDevice(Integer.parseInt(requested));if(device==null||device.isVirtual())throw new IllegalArgumentException("Choose an existing physical input device.");return device;}
        InputDevice dpad=null;for(int id:InputDevice.getDeviceIds()){InputDevice device=InputDevice.getDevice(id);if(device==null)continue;if(gamepad(device))return device;if(!device.isVirtual()&&source(device,InputDevice.SOURCE_DPAD))dpad=device;}if(dpad!=null)return dpad;throw new IllegalStateException("No physical gamepad or DPAD input device is present.");
    }
    private static JSONObject device(InputDevice value)throws Exception{
        JSONArray ranges=new JSONArray();for(InputDevice.MotionRange range:value.getMotionRanges())ranges.put(new JSONObject().put("axis",range.getAxis()).put("source",Integer.toHexString(range.getSource())).put("min",range.getMin()).put("max",range.getMax()).put("flat",range.getFlat()));
        boolean[] keys=value.hasKeys(KeyEvent.KEYCODE_DPAD_RIGHT,KeyEvent.KEYCODE_DPAD_LEFT,KeyEvent.KEYCODE_DPAD_UP,KeyEvent.KEYCODE_DPAD_DOWN,KeyEvent.KEYCODE_BUTTON_A);
        return new JSONObject().put("id",value.getId()).put("name",value.getName()).put("descriptor",value.getDescriptor()).put("virtual",value.isVirtual()).put("sources",Integer.toHexString(value.getSources())).put("physicalGamepad",gamepad(value)).put("hasRight",keys[0]).put("hasLeft",keys[1]).put("hasUp",keys[2]).put("hasDown",keys[3]).put("hasA",keys[4]).put("motionRanges",ranges);
    }
    private static Object manager()throws Exception{
        Class<?> type;try{type=Class.forName("android.hardware.input.InputManagerGlobal");}catch(ClassNotFoundException old){type=Class.forName("android.hardware.input.InputManager");}Method get=type.getDeclaredMethod("getInstance");get.setAccessible(true);return get.invoke(null);
    }
    private static boolean inject(Object manager,KeyEvent event,int display)throws Exception{
        Method setDisplay=InputEvent.class.getDeclaredMethod("setDisplayId",int.class);setDisplay.setAccessible(true);setDisplay.invoke(event,display);Method inject=manager.getClass().getDeclaredMethod("injectInputEvent",InputEvent.class,int.class);inject.setAccessible(true);return Boolean.TRUE.equals(inject.invoke(manager,event,2));
    }
    public static void main(String[] args)throws Exception{
        if(Looper.myLooper()==null)Looper.prepare();JSONObject report=new JSONObject().put("gameMemoryCommands",0).put("romHooks",0);try{
            String mode=args.length==0?"list":args[0];if(mode.equals("list")){JSONArray devices=new JSONArray();for(int id:InputDevice.getDeviceIds()){InputDevice value=InputDevice.getDevice(id);if(value!=null)devices.put(device(value));}report.put("passed",true).put("mode","list").put("devices",devices);}
            else if(mode.equals("hold")){
                if(args.length<3)throw new IllegalArgumentException("Usage: hold <physicalDeviceId|auto> <displayId> [durationMs<=800] [gamepad|dpad]");InputDevice input=choose(args[1]);int display=Integer.parseInt(args[2]),duration=Math.max(50,Math.min(800,args.length>3?Integer.parseInt(args[3]):650));if(display<0)throw new IllegalArgumentException("Display ID must be nonnegative.");String requested=args.length>4?args[4]:source(input,InputDevice.SOURCE_GAMEPAD)?"gamepad":"dpad";if(!requested.equals("gamepad")&&!requested.equals("dpad"))throw new IllegalArgumentException("Source must be gamepad or dpad.");int eventSource=requested.equals("gamepad")?InputDevice.SOURCE_GAMEPAD:InputDevice.SOURCE_DPAD;Object manager=manager();long downTime=SystemClock.uptimeMillis();boolean down=false,up=false;
                report.put("mode","hold").put("device",device(input)).put("display",display).put("keyCode",KeyEvent.KEYCODE_DPAD_RIGHT).put("source",requested).put("durationMs",duration);
                try{down=inject(manager,new KeyEvent(downTime,downTime,KeyEvent.ACTION_DOWN,KeyEvent.KEYCODE_DPAD_RIGHT,0,0,input.getId(),0,KeyEvent.FLAG_FROM_SYSTEM,eventSource),display);report.put("downAccepted",down);if(!down)throw new IllegalStateException("Input service rejected key down.");Thread.sleep(duration);}
                finally{try{up=inject(manager,new KeyEvent(downTime,SystemClock.uptimeMillis(),KeyEvent.ACTION_UP,KeyEvent.KEYCODE_DPAD_RIGHT,0,0,input.getId(),0,KeyEvent.FLAG_FROM_SYSTEM,eventSource),display);report.put("upAccepted",up);}catch(Throwable error){report.put("upError",error.toString());}}
                report.put("passed",down&&up);
            }else throw new IllegalArgumentException("Mode must be list or hold.");
        }catch(Throwable error){report.put("passed",false).put("error",error.toString());}System.out.println(report.toString());
    }
}
