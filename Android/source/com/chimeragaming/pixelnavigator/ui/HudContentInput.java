package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.GridView;
import android.widget.ScrollView;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/** Controller navigation stays inside the active page. HUD navigation uses touch. */
final class HudContentInput {
    private GridView dexGrid;
    private int dexPosition,detailButton;
    private long motionAt;
    static int button(int key){
        switch(key){
            case KeyEvent.KEYCODE_DPAD_UP: return 64;
            case KeyEvent.KEYCODE_DPAD_DOWN: return 128;
            case KeyEvent.KEYCODE_DPAD_LEFT: case KeyEvent.KEYCODE_BUTTON_L1: return 32;
            case KeyEvent.KEYCODE_DPAD_RIGHT: case KeyEvent.KEYCODE_BUTTON_R1: return 16;
            case KeyEvent.KEYCODE_BUTTON_A: case KeyEvent.KEYCODE_DPAD_CENTER: case KeyEvent.KEYCODE_ENTER: return 1;
            case KeyEvent.KEYCODE_BUTTON_B: case KeyEvent.KEYCODE_BACK: case KeyEvent.KEYCODE_ESCAPE: return 2;
            case KeyEvent.KEYCODE_BUTTON_SELECT: return 4;
            case KeyEvent.KEYCODE_BUTTON_START: return 8;
            default: return 0;
        }
    }
    boolean key(PokemonGamePages page,KeyEvent event)throws Exception {
        int button=button(event.getKeyCode());if(button==0)return KeyEvent.isGamepadButton(event.getKeyCode());
        int code=event.getKeyCode();if((code==KeyEvent.KEYCODE_BUTTON_L1||code==KeyEvent.KEYCODE_BUTTON_R1)&&page.shoulderButtons())button=code==KeyEvent.KEYCODE_BUTTON_R1?512:256;
        if(event.getAction()==KeyEvent.ACTION_DOWN&&!event.isCanceled()&&(event.getRepeatCount()==0||button>=16))page.controllerButton(button);
        return true;
    }
    boolean motion(PokemonGamePages page,MotionEvent event)throws Exception {
        if(!event.isFromSource(InputDevice.SOURCE_JOYSTICK))return false;
        float x=event.getAxisValue(MotionEvent.AXIS_HAT_X),y=event.getAxisValue(MotionEvent.AXIS_HAT_Y);
        if(Math.abs(x)<.5f&&Math.abs(y)<.5f){x=event.getAxisValue(MotionEvent.AXIS_X);y=event.getAxisValue(MotionEvent.AXIS_Y);}
        if(Math.max(Math.abs(x),Math.abs(y))<.6f){motionAt=0;return true;}
        if(event.getActionMasked()==MotionEvent.ACTION_MOVE&&(motionAt==0||event.getEventTime()-motionAt>=160)){
            motionAt=event.getEventTime();page.controllerButton(Math.abs(x)>Math.abs(y)?(x<0?32:16):(y<0?64:128));
        }
        return true;
    }
    void dex(ViewGroup dex,int button)throws Exception {
        GridView grid=(GridView)find(dex,GridView.class);
        if(grid!=null){
            if(grid!=dexGrid){dexGrid=grid;dexPosition=Math.min(dexPosition,Math.max(0,grid.getCount()-1));GradientDrawable selector=new GradientDrawable();selector.setColor(Color.TRANSPARENT);selector.setStroke(Math.max(2,Math.round(3*grid.getResources().getDisplayMetrics().density)),Color.rgb(114,196,199));selector.setCornerRadius(8*grid.getResources().getDisplayMetrics().density);grid.setSelector(selector);grid.setDrawSelectorOnTop(true);grid.setFocusableInTouchMode(true);}
            int selected=grid.getSelectedItemPosition();if(selected>=0)dexPosition=selected;
            int columns=Math.max(1,grid.getNumColumns());
            if(button==64)dexPosition-=columns;else if(button==128)dexPosition+=columns;else if(button==32)dexPosition--;else if(button==16)dexPosition++;
            dexPosition=Math.max(0,Math.min(grid.getCount()-1,dexPosition));
            if(grid.getCount()==0)return;
            grid.requestFocus();grid.setSelection(dexPosition);
            if(button==1){Object entry=grid.getAdapter().getItem(dexPosition);Method show=dex.getClass().getDeclaredMethod("showDetail",entry.getClass());show.setAccessible(true);show.invoke(dex,entry);detailButton=0;}
        }else if(button==2){
            Method index=dex.getClass().getDeclaredMethod("showIndex");index.setAccessible(true);index.invoke(dex);
            GridView restored=(GridView)find(dex,GridView.class);if(restored!=null){restored.setFocusableInTouchMode(true);restored.requestFocus();restored.setSelection(Math.max(0,Math.min(restored.getCount()-1,dexPosition)));}
        }else{
            ScrollView scroll=(ScrollView)find(dex,ScrollView.class);
            if((button==64||button==128)&&scroll!=null){int amount=Math.max(48,scroll.getHeight()/3);scroll.smoothScrollBy(0,button==64?-amount:amount);return;}
            List<Button> actions=new ArrayList<>();buttons(dex,actions);if(actions.isEmpty())return;
            if(button==32||button==16)detailButton=Math.max(0,Math.min(actions.size()-1,detailButton+(button==32?-1:1)));
            Button target=actions.get(Math.min(detailButton,actions.size()-1));target.setFocusableInTouchMode(true);target.requestFocus();if(button==1)target.performClick();
        }
    }
    private static View find(View view,Class<?> type){if(type.isInstance(view))return view;if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int i=0;i<group.getChildCount();i++){View found=find(group.getChildAt(i),type);if(found!=null)return found;}}return null;}
    private static void buttons(View view,List<Button> result){if(view instanceof Button)result.add((Button)view);else if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int i=0;i<group.getChildCount();i++)buttons(group.getChildAt(i),result);}}
}
