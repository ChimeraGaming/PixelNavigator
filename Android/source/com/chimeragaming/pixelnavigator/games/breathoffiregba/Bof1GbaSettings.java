package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.CheckBox;
import android.content.Context;
import android.content.Intent;
import android.text.InputType;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class Bof1GbaSettings {
    private static final ExecutorService WORKER=Executors.newSingleThreadExecutor();
    private Bof1GbaSettings() {}
    public static void attach(Object hud,LinearLayout parent) {
        try {
            Field field=hud.getClass().getDeclaredField("game");field.setAccessible(true);
            Object game=field.get(hud);
            if(!"breath_of_fire_gba".equals(game.getClass().getMethod("getId").invoke(game)))return;
            Method setting=hud.getClass().getDeclaredMethod("gameSettingSwitch",String.class,String.class,boolean.class);
            setting.setAccessible(true);
            parent.addView((Switch)setting.invoke(hud,"Entrance / exit labels (E)","show_entrances",true));
            Context context=parent.getContext();
            Button create=new Button(context);create.setText("Create DrWarp ROM copy");parent.addView(create);
            create.setOnClickListener(v->context.startActivity(new Intent(context,Bof1DrWarpPatchActivity.class)));
            TextView help=new TextView(context);help.setTextColor(0xffcccccc);
            help.setText("Experimental exploration. Create a patched copy, then select it for this game. GBA destinations differ from SNES DrWarp codes.");parent.addView(help);
            Switch enabled=new Switch(context);enabled.setText("DrWarp");enabled.setTextColor(0xffeeeeee);
            enabled.setChecked(context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).getBoolean(Bof1DrWarp.ENABLED,false));parent.addView(enabled);
            TextView status=new TextView(context);status.setTextColor(0xff99cccc);parent.addView(status);
            enabled.setOnCheckedChangeListener((button,on)->WORKER.execute(()->{
                String result=Bof1DrWarp.setEnabled(context,on);parent.post(()->{status.setText(result);boolean actual=context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE).getBoolean(Bof1DrWarp.ENABLED,false);if(enabled.isChecked()!=actual)enabled.setChecked(actual);});
            }));
            EditText destination=new EditText(context);destination.setHint("GBA destination (0-495)");destination.setText("390");destination.setInputType(InputType.TYPE_CLASS_NUMBER);destination.setTextColor(0xffeeeeee);parent.addView(destination);
            Button choose=new Button(context);choose.setText("Choose destination");parent.addView(choose);
            choose.setOnClickListener(v->{
                java.util.ArrayList<String> labels=new java.util.ArrayList<>();
                java.util.ArrayList<Integer> maps=new java.util.ArrayList<>();
                labels.add(Bof1DrWarp.label(context,390));maps.add(390);
                for(int map=0;map<496;map++){
                    if(map==390)continue;
                    labels.add(Bof1DrWarp.label(context,map));maps.add(map);
                }
                android.widget.LinearLayout picker=new android.widget.LinearLayout(context);picker.setOrientation(1);
                EditText search=new EditText(context);search.setHint("Search location or map number");picker.addView(search);
                android.widget.ListView list=new android.widget.ListView(context);picker.addView(list,new LinearLayout.LayoutParams(-1,(int)(context.getResources().getDisplayMetrics().heightPixels*0.5f)));
                android.widget.ArrayAdapter<String> adapter=new android.widget.ArrayAdapter<>(context,android.R.layout.simple_list_item_1,labels);list.setAdapter(adapter);
                android.app.AlertDialog dialog=new android.app.AlertDialog.Builder(context).setTitle("GBA teleport destination").setView(picker).setNegativeButton("Cancel",null).create();
                search.addTextChangedListener(new android.text.TextWatcher(){public void beforeTextChanged(CharSequence s,int start,int count,int after){}public void onTextChanged(CharSequence s,int start,int before,int count){adapter.getFilter().filter(s);}public void afterTextChanged(android.text.Editable s){}});
                list.setOnItemClickListener((view,row,index,id)->{destination.setText(adapter.getItem(index).substring(0,3));status.setText(adapter.getItem(index)+" selected. Tap Warp to travel.");dialog.dismiss();});dialog.show();
                com.chimeragaming.pixelnavigator.ui.PopupTheme.apply(dialog);
            });
            CheckBox custom=new CheckBox(context);custom.setText("Custom position");custom.setTextColor(0xffeeeeee);parent.addView(custom);
            LinearLayout position=new LinearLayout(context);position.setOrientation(LinearLayout.HORIZONTAL);
            EditText x=new EditText(context),y=new EditText(context);x.setHint("X (0-8191)");y.setHint("Y (0-65535)");
            for(EditText input:new EditText[]{x,y}){input.setInputType(InputType.TYPE_CLASS_NUMBER);input.setTextColor(0xffeeeeee);position.addView(input,new LinearLayout.LayoutParams(0,-2,1));}
            position.setVisibility(android.view.View.GONE);parent.addView(position);custom.setOnCheckedChangeListener((button,on)->position.setVisibility(on?android.view.View.VISIBLE:android.view.View.GONE));
            LinearLayout actions=new LinearLayout(context);Button go=new Button(context),back=new Button(context);go.setText("Warp");back.setText("Return");actions.addView(go,new LinearLayout.LayoutParams(0,-2,1));actions.addView(back,new LinearLayout.LayoutParams(0,-2,1));parent.addView(actions);
            go.setOnClickListener(v->{
                try{int map=Integer.parseInt(destination.getText().toString());int[] point=custom.isChecked()?new int[]{Integer.parseInt(x.getText().toString()),Integer.parseInt(y.getText().toString())}:Bof1DrWarp.entry(context,map);
                    go.setEnabled(false);WORKER.execute(()->{String result=Bof1DrWarp.warp(context,map,point[0],point[1]);parent.post(()->{status.setText(result);go.setEnabled(true);});});
                }catch(Exception invalid){status.setText(invalid.getMessage()==null?"Choose a valid destination":invalid.getMessage());}
            });
            back.setOnClickListener(v->WORKER.execute(()->{String result=Bof1DrWarp.restore(context);parent.post(()->status.setText(result));}));
        }catch(ReflectiveOperationException failure){throw new IllegalStateException("BOF1 map settings could not be created",failure);}
    }
}
