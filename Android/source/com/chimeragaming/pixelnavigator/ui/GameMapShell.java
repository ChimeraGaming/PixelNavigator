package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.Color;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import com.chimeragaming.pixelnavigator.games.jak.PrecursorTrackingView;
import com.chimeragaming.pixelnavigator.games.zeldaoracleseasons.OracleSeasonsTrackingView;
import com.chimeragaming.pixelnavigator.games.zeldaoracleages.OracleAgesTrackingView;
import java.lang.reflect.Field;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/** Full-screen map and tap navigation for non-Pokemon games. */
public final class GameMapShell {
    private static final Map<View,Boolean> installed =
        Collections.synchronizedMap(new WeakHashMap<View,Boolean>());
    private static final Map<View,Touch> touches =
        Collections.synchronizedMap(new WeakHashMap<View,Touch>());

    private static final class Touch {
        float x,y;
        long at;
        boolean candidate;
    }

    private GameMapShell() {}

    public static boolean isMapOnly(View hud) {
        return Boolean.TRUE.equals(installed.get(hud));
    }

    public static void install(View hud, View mapView) {
        if (!(hud instanceof FrameLayout)) return;
        Object game=field(hud,"game");
        if ("pokemon".equals(profile(game,"getCategoryId"))) return;
        FrameLayout content = (FrameLayout) field(hud, "content");
        View mapHit = (View) field(hud, "mapHit");
        View settingsHit = (View) field(hud, "settingsHit");
        View hubHit = (View) field(hud, "hubHit");
        Context context = hud.getContext();
        OracleSeasonsTrackingView seasonsMap=mapView instanceof OracleSeasonsTrackingView
            ?(OracleSeasonsTrackingView)mapView:null;
        OracleAgesTrackingView agesMap=mapView instanceof OracleAgesTrackingView
            ?(OracleAgesTrackingView)mapView:null;
        String gameId=profile(game,"getId");
        String gameName=profile(game,"getDisplayName");
        String preference=seasonsMap!=null?"oracle_seasons.map_only":"map_only."+gameId;
        boolean mapOnly=context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE)
            .getBoolean(preference,true);
        if (seasonsMap!=null) seasonsMap.setMapOnly(mapOnly);
        if (agesMap!=null) agesMap.setMapOnly(mapOnly);

        FrameLayout overlay = new FrameLayout(context);
        overlay.setBackgroundColor(Color.BLACK);
        overlay.setClickable(true);
        overlay.setContentDescription(gameName+" tap menu");

        LinearLayout menu = new LinearLayout(context);
        menu.setOrientation(LinearLayout.VERTICAL);
        menu.setBackgroundColor(Color.BLACK);
        overlay.addView(menu,new FrameLayout.LayoutParams(-1,-1));

        LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.VERTICAL);
        header.setPadding(dp(context,28),dp(context,30),dp(context,28),dp(context,18));
        menu.addView(header,new LinearLayout.LayoutParams(-1,-2));
        TextView gameTitle = text(context,gameName,28,0xff58aaff,true);
        header.addView(gameTitle);
        TextView title = text(context,"Tap Menu",23,Color.WHITE,false);
        LinearLayout.LayoutParams titleParams=new LinearLayout.LayoutParams(-1,-2);
        titleParams.topMargin=dp(context,6);
        header.addView(title,titleParams);
        TextView description = text(context,
            "Map and game options for "+gameName+".",14,0xff9ca5b3,false);
        LinearLayout.LayoutParams descriptionParams=new LinearLayout.LayoutParams(-1,-2);
        descriptionParams.topMargin=dp(context,8);
        header.addView(description,descriptionParams);
        TextView itemHint = text(context,
            "Hold items on the map to see their contents.",14,0xff9ca5b3,false);
        LinearLayout.LayoutParams hintParams=new LinearLayout.LayoutParams(-1,-2);
        hintParams.topMargin=dp(context,6);
        header.addView(itemHint,hintParams);
        menu.addView(rule(context),new LinearLayout.LayoutParams(-1,dp(context,1)));

        LinearLayout columns = new LinearLayout(context);
        columns.setOrientation(LinearLayout.HORIZONTAL);
        menu.addView(columns,new LinearLayout.LayoutParams(-1,0,1));
        LinearLayout left = column(context);
        LinearLayout right = column(context);
        columns.addView(left,new LinearLayout.LayoutParams(0,-1,1));
        columns.addView(rule(context),new LinearLayout.LayoutParams(dp(context,1),-1));
        columns.addView(right,new LinearLayout.LayoutParams(0,-1,1));

        TextView back = text(context,"EXIT SETTINGS",16,0xff58aaff,false);
        back.setGravity(Gravity.RIGHT|Gravity.CENTER_VERTICAL);
        back.setClickable(true);
        back.setFocusable(true);
        back.setContentDescription("Exit settings");
        FrameLayout.LayoutParams backParams = new FrameLayout.LayoutParams(
            -2,dp(context,48),Gravity.TOP|Gravity.RIGHT);
        backParams.setMargins(dp(context,16),dp(context,16),dp(context,28),0);
        content.addView(back,backParams);
        back.setVisibility(View.GONE);
        back.setOnClickListener(view -> {
            mapHit.performClick();
            back.setVisibility(View.GONE);
        });

        ScrollView settingsPage=(ScrollView)field(hud,"settingsPage");
        LinearLayout settingsList=(LinearLayout)settingsPage.getChildAt(0);
        TextView section=new TextView(context);
        section.setText(gameName+" view");
        section.setTextColor(0xffffd5b8);
        section.setTextSize(17);
        section.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        section.setPadding(0,dp(context,24),0,dp(context,8));
        settingsList.addView(section,1);
        Switch viewChoice=new Switch(context);
        viewChoice.setText("Map-only view with tap menu");
        viewChoice.setTextColor(0xffffffff);
        viewChoice.setTextSize(16);
        viewChoice.setPadding(0,dp(context,8),0,dp(context,16));
        viewChoice.setChecked(mapOnly);
        settingsList.addView(viewChoice,2);
        viewChoice.setOnCheckedChangeListener((button,enabled) -> {
            installed.put(hud,enabled);
            context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE)
                .edit().putBoolean(preference,enabled).apply();
            if(seasonsMap!=null)seasonsMap.setMapOnly(enabled);
            if(agesMap!=null)agesMap.setMapOnly(enabled);
            overlay.setVisibility(View.GONE);
            back.setVisibility(enabled?View.VISIBLE:View.GONE);
            hud.requestLayout();
            hud.invalidate();
        });

        addRow(context,left,"Settings","OPEN",() -> {
            settingsHit.performClick();
            overlay.setVisibility(View.GONE);
            back.setVisibility(View.VISIBLE);
        });
        View achievements=RetroAchievementsControl.row(context,game);
        left.addView(achievements,new LinearLayout.LayoutParams(-1,dp(context,58)));
        left.addView(rule(context),new LinearLayout.LayoutParams(-1,dp(context,1)));
        addRow(context,right,"Map","VIEW",() -> {
            mapHit.performClick();
            back.setVisibility(View.GONE);
            overlay.setVisibility(View.GONE);
        });
        if(mapView instanceof PrecursorTrackingView){
            PrecursorTrackingView precursor=(PrecursorTrackingView)mapView;
            precursor.addMapSettings(settingsList);
            addRow(context,right,"Items","OPEN",() -> {
                overlay.setVisibility(View.GONE);
                precursor.showMapItems();
            });
            addRow(context,right,"HUD","OPEN",() -> {
                overlay.setVisibility(View.GONE);
                precursor.showHudSettings();
            });
            addRow(context,left,"Switch Map","SWITCH",() -> {
                overlay.setVisibility(View.GONE);
                precursor.switchMap();
            });
        }
        menu.addView(rule(context),new LinearLayout.LayoutParams(-1,dp(context,1)));
        LinearLayout footer=new LinearLayout(context);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        footer.setPadding(dp(context,28),0,dp(context,28),0);
        menu.addView(footer,new LinearLayout.LayoutParams(-1,dp(context,74)));
        TextView exit=text(context,"EXIT MAP",16,0xff58aaff,false);
        exit.setGravity(Gravity.CENTER_VERTICAL);
        exit.setOnClickListener(view -> {
            overlay.setVisibility(View.GONE);
            hubHit.performClick();
        });
        footer.addView(exit,new LinearLayout.LayoutParams(0,-1,1));
        TextView close=text(context,"CLOSE",16,0xff58aaff,false);
        close.setGravity(Gravity.RIGHT|Gravity.CENTER_VERTICAL);
        close.setOnClickListener(view -> overlay.setVisibility(View.GONE));
        footer.addView(close,new LinearLayout.LayoutParams(0,-1,1));

        content.addView(overlay,new FrameLayout.LayoutParams(-1,-1));
        overlay.setVisibility(View.GONE);
        if(seasonsMap!=null)seasonsMap.setOnMapTapListener(
            () -> overlay.setVisibility(View.VISIBLE));
        else touches.put(hud,new Touch());
        installed.put(hud,mapOnly);
    }

    public static boolean touch(View hud,MotionEvent event) {
        if(!isMapOnly(hud))return false;
        View map=(View)field(hud,"mapPage");
        if(map.getVisibility()!=View.VISIBLE)return false;
        FrameLayout content=(FrameLayout)field(hud,"content");
        View overlay=content.getChildAt(content.getChildCount()-1);
        View tracker=(View)field(hud,"telemetrySource");
        if(waitingForGame(tracker)){
            Touch active=touches.get(hud);
            if(active!=null)active.candidate=false;
            return false;
        }
        if(overlay.getVisibility()==View.VISIBLE)return false;
        if(tracker instanceof OracleSeasonsTrackingView)return false;
        Touch touch=touches.get(hud);
        if(touch==null)return false;
        int action=event.getActionMasked();
        if(directControlAt(map,event)){
            touch.candidate=false;
            return false;
        }
        if(action==MotionEvent.ACTION_DOWN){
            touch.x=event.getX();touch.y=event.getY();
            touch.at=event.getEventTime();touch.candidate=true;
        }else if(action==MotionEvent.ACTION_POINTER_DOWN || action==MotionEvent.ACTION_CANCEL){
            touch.candidate=false;
        }else if(action==MotionEvent.ACTION_MOVE && touch.candidate){
            int slop=ViewConfiguration.get(hud.getContext()).getScaledTouchSlop();
            if(Math.abs(event.getX()-touch.x)>slop ||
                    Math.abs(event.getY()-touch.y)>slop)touch.candidate=false;
        }else if(action==MotionEvent.ACTION_UP){
            boolean tapped=touch.candidate &&
                event.getEventTime()-touch.at<ViewConfiguration.getLongPressTimeout();
            touch.candidate=false;
            if(tapped){
                MotionEvent cancel=MotionEvent.obtain(event);
                cancel.setAction(MotionEvent.ACTION_CANCEL);
                ((FrameLayout)map).getChildAt(0).dispatchTouchEvent(cancel);
                cancel.recycle();
                overlay.setVisibility(View.VISIBLE);
                return true;
            }
        }
        return false;
    }

    private static boolean directControlAt(View map,MotionEvent event){
        if(!(map instanceof FrameLayout))return false;
        FrameLayout page=(FrameLayout)map;
        Rect hit=new Rect();int[] location=new int[2];
        int x=(int)event.getRawX(),y=(int)event.getRawY();
        for(int index=page.getChildCount()-1;index>0;index--){
            if(controlContains(page.getChildAt(index),x,y,hit,location))return true;
        }
        // Tracker controls can opt out of the shared map tap gesture.
        return page.getChildCount()>0 && taggedControlAt(page.getChildAt(0),x,y,hit,location);
    }

    private static boolean taggedControlAt(View view,int x,int y,Rect hit,int[] location){
        if(view.getVisibility()!=View.VISIBLE)return false;
        if("map_direct_control".equals(view.getTag()) && controlContains(view,x,y,hit,location))return true;
        if(view instanceof ViewGroup){
            ViewGroup group=(ViewGroup)view;
            for(int index=group.getChildCount()-1;index>=0;index--){
                if(taggedControlAt(group.getChildAt(index),x,y,hit,location))return true;
            }
        }
        return false;
    }

    private static boolean controlContains(View control,int x,int y,Rect hit,int[] location){
        if(!control.isShown()||!control.isEnabled()||!control.isClickable())return false;
        if(!control.getLocalVisibleRect(hit))return false;
        control.getLocationOnScreen(location);hit.offset(location[0],location[1]);
        return hit.contains(x,y);
    }


    private static boolean waitingForGame(View tracker){
        if(tracker==null)return false;
        try{
            return Boolean.FALSE.equals(tracker.getClass().getMethod("hasDetectedGame").invoke(tracker));
        }catch(ReflectiveOperationException ignored){return false;}
    }

    private static boolean battleActive(View tracker){
        if(tracker==null)return false;
        if(optionalField(tracker,"shownBattle")!=null
                ||optionalField(tracker,"liveBattle")!=null)return true;
        Object current=optionalField(tracker,"current");
        Object state=optionalField(current,"state");
        return Boolean.TRUE.equals(optionalField(state,"battle"));
    }

    private static Object optionalField(Object owner,String name){
        if(owner==null)return null;
        for(Class<?> type=owner.getClass();type!=null;type=type.getSuperclass()){
            try{
                Field field=type.getDeclaredField(name);
                field.setAccessible(true);
                return field.get(owner);
            }catch(NoSuchFieldException ignored){
            }catch(IllegalAccessException ignored){return null;}
        }
        return null;
    }

    public static void geometry(View hud,int width,int height) {
        if (!isMapOnly(hud)) return;
        ((Rect)field(hud,"contentRect")).set(0,0,width,height);
        for (String name:new String[]{"questsRect","mapRect","settingsRect",
                "dexRect","hubRect"}) ((Rect)field(hud,name)).setEmpty();
    }

    private static LinearLayout column(Context context) {
        LinearLayout column=new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(dp(context,28),0,dp(context,14),0);
        return column;
    }

    private static void addRow(Context context,LinearLayout column,String label,
                               String actionLabel,Runnable action) {
        LinearLayout row=new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setClickable(true);
        row.setFocusable(true);
        row.setContentDescription(label);
        row.setOnClickListener(view -> action.run());
        column.addView(row,new LinearLayout.LayoutParams(-1,dp(context,58)));
        TextView name=text(context,label,17,Color.WHITE,true);
        row.addView(name,new LinearLayout.LayoutParams(0,-2,1));
        TextView open=text(context,actionLabel,15,0xff58aaff,true);
        row.addView(open,new LinearLayout.LayoutParams(-2,-2));
        column.addView(rule(context),new LinearLayout.LayoutParams(-1,dp(context,1)));
    }

    private static TextView text(Context context,String value,int size,int color,boolean bold) {
        TextView view=new TextView(context);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        if(bold)view.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        return view;
    }

    private static View rule(Context context) {
        View line=new View(context);
        line.setBackgroundColor(0xff21303e);
        return line;
    }

    private static int dp(Context context,int value) {
        return Math.round(value*context.getResources().getDisplayMetrics().density);
    }

    private static Object field(View view,String name) {
        try {
            Field field=view.getClass().getDeclaredField(name);
            field.setAccessible(true);
            return field.get(view);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException("Missing companion field: "+name,e);
        }
    }

    private static String profile(Object game,String method){
        try{return (String)game.getClass().getMethod(method).invoke(game);}
        catch(ReflectiveOperationException e){
            throw new IllegalStateException("Missing game profile method: "+method,e);
        }
    }
}
