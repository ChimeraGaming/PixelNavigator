package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;

/** The cartridge patch processes requests only from its native field loop. */
public final class Bof1DrWarp {
    public static final String ENABLED="game.breath_of_fire_gba.drwarp";
    private static final long MAIL=0x0203ffa0L;
    private static final byte[] MAGIC={0x50,0x57,0x52,0x44};
    private static final byte[] SIGNATURE="PNDW044ABFE0002\0".getBytes(StandardCharsets.US_ASCII);
    private static long lastPoll;
    private static boolean pickerOpen;
    private static JSONArray mapCatalog;
    private static JSONArray entryPoints;
    private static final java.util.concurrent.ExecutorService ACTIONS=java.util.concurrent.Executors.newSingleThreadExecutor();
    private Bof1DrWarp() {}
    private static SharedPreferences preferences(Context context){return context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);}
    private static Object client()throws Exception{return Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();}
    private static void close(Object client){try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    @SuppressWarnings("unchecked") private static byte[] read(Object client,long address,int length)throws Exception {
        Constructor<?> pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        List<Object> requests=new ArrayList<>();requests.add(pair.newInstance(address,length));
        Map<Long,byte[]> values=(Map<Long,byte[]>)client.getClass().getMethod("readBatch",List.class,long.class).invoke(client,requests,500L);
        byte[] data=values.get(address);if(data==null||data.length!=length)throw new IllegalStateException("Game connection unavailable");return data;
    }
    private static void write(Object client,long address,byte[] bytes)throws Exception {
        if(!Boolean.TRUE.equals(client.getClass().getMethod("write",long.class,byte[].class).invoke(client,address,bytes)))throw new IllegalStateException("Game did not accept the request");
    }
    private static void patched(Object client)throws Exception {
        byte[] header=read(client,0x080000acL,18);
        if(header[0]!='A'||header[1]!='B'||header[2]!='F'||header[3]!='E'||header[16]!=0)throw new IllegalStateException("Launch Breath of Fire USA GBA revision 0");
        if(!Arrays.equals(SIGNATURE,read(client,0x083fe800L,16)))throw new IllegalStateException("Create and select the DrWarp ROM copy first");
    }
    private static boolean active(byte[] data){return data[0]==MAGIC[0]&&data[1]==MAGIC[1]&&data[2]==MAGIC[2]&&data[3]==MAGIC[3];}
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>8);}
    private static byte[] prepare(Object client)throws Exception {
        byte[] data=read(client,MAIL,28);
        if(!active(data)){
            data=new byte[28];System.arraycopy(MAGIC,0,data,0,4);half(data,20,390);half(data,22,520);half(data,24,9244);
        }
        data[15]=1;return data;
    }
    public static synchronized String setEnabled(Context context,boolean enabled) {
        Object client=null;
        try {
            client=client();patched(client);byte[] data=enabled?prepare(client):read(client,MAIL,28);
            if(enabled){data[4]=1;data[6]=0;write(client,MAIL,data);}
            else if(active(data)){write(client,MAIL+4,new byte[]{0,0});write(client,MAIL+15,new byte[]{0});}
            preferences(context).edit().putBoolean(ENABLED,enabled).apply();
            return enabled?"DrWarp will be granted in the field. A free bag slot is required.":"DrWarp disabled";
        }catch(Exception failure){return message(failure);}finally{if(client!=null)close(client);}
    }
    static synchronized void poll(Context context,Object client,Bof1GbaState.Snapshot state) {
        long now=SystemClock.elapsedRealtime();if(now-lastPoll<1000||state.battle)return;lastPoll=now;
        if(!preferences(context).getBoolean(ENABLED,false))return;
        try{
            patched(client);byte[] data=read(client,MAIL,28);
            if(!active(data)||data[15]!=1){data=prepare(client);data[4]=1;write(client,MAIL,data);}
            if(data[17]==1&&!pickerOpen){
                field(client);write(client,MAIL+17,new byte[]{0});pickerOpen=true;
                new android.os.Handler(android.os.Looper.getMainLooper()).post(()->showPicker(context));
            }
        }catch(Exception unavailable){}
    }
    private static void showPicker(Context context){
        try{
            android.widget.LinearLayout panel=new android.widget.LinearLayout(context);panel.setOrientation(1);panel.setPadding(24,12,24,12);
            android.widget.Spinner destinations=new android.widget.Spinner(context);
            String[] labels=new String[497];labels[0]=label(context,390);
            for(int map=0;map<496;map++)labels[map+1]=label(context,map);
            destinations.setAdapter(new android.widget.ArrayAdapter<String>(context,android.R.layout.simple_spinner_dropdown_item,labels));panel.addView(destinations);
            android.widget.CheckBox custom=new android.widget.CheckBox(context);custom.setText("Custom coordinates");panel.addView(custom);
            android.widget.EditText x=new android.widget.EditText(context),y=new android.widget.EditText(context);
            x.setHint("X (0-8191)");y.setHint("Y (0-65535)");x.setText("520");y.setText("9244");
            for(android.widget.EditText input:new android.widget.EditText[]{x,y}){input.setInputType(android.text.InputType.TYPE_CLASS_NUMBER);panel.addView(input);input.setVisibility(android.view.View.GONE);}
            custom.setOnCheckedChangeListener((button,on)->{x.setVisibility(on?0:8);y.setVisibility(on?0:8);});
            android.app.AlertDialog dialog=new android.app.AlertDialog.Builder(context).setTitle("DrWarp destination").setView(panel)
                .setPositiveButton("Warp",null).setNeutralButton("Return",null).setNegativeButton("Cancel",null).create();
            dialog.setOnDismissListener(v->pickerOpen=false);dialog.show();
            com.chimeragaming.pixelnavigator.ui.PopupTheme.apply(dialog);
            dialog.getButton(-1).setOnClickListener(v->{
                try{
                    int selected=destinations.getSelectedItemPosition();int map=selected==0?390:selected-1;
                    int[] point=custom.isChecked()?new int[]{Integer.parseInt(x.getText().toString()),Integer.parseInt(y.getText().toString())}:entry(context,map);
                    dialog.getButton(-1).setEnabled(false);
                    ACTIONS.execute(()->{String result=warp(context,map,point[0],point[1]);new android.os.Handler(android.os.Looper.getMainLooper()).post(()->{
                        android.widget.Toast.makeText(context,result,android.widget.Toast.LENGTH_LONG).show();
                        if(result.startsWith("Warp requested"))dialog.dismiss();else dialog.getButton(-1).setEnabled(true);
                    });});
                }catch(Exception invalid){android.widget.Toast.makeText(context,message(invalid),android.widget.Toast.LENGTH_LONG).show();}
            });
            dialog.getButton(-3).setOnClickListener(v->ACTIONS.execute(()->{String result=restore(context);new android.os.Handler(android.os.Looper.getMainLooper()).post(()->{
                android.widget.Toast.makeText(context,result,android.widget.Toast.LENGTH_LONG).show();if(result.startsWith("Returned"))dialog.dismiss();
            });}));
        }catch(Exception unavailable){pickerOpen=false;}
    }
    private static void field(Object client)throws Exception {
        byte[] io=read(client,0x04000000L,14),flags=read(client,0x0300169cL,1);
        int display=Bof1GbaState.half(io,0),bg0=Bof1GbaState.half(io,8),bg2=Bof1GbaState.half(io,12);
        if(flags[0]!=0||(display&128)!=0||(display&0x1400)!=0x1400||(bg0&0x8c)!=4||(bg2&0x8c)!=4)
            throw new IllegalStateException("Close the game menu and return to the field first");
    }
    private static void command(String command)throws Exception {
        try(DatagramSocket socket=new DatagramSocket()){
            socket.setSoTimeout(1500);byte[] bytes=(command+"\n").getBytes(StandardCharsets.US_ASCII);
            socket.send(new DatagramPacket(bytes,bytes.length,InetAddress.getByName("127.0.0.1"),55355));
            byte[] reply=new byte[256];DatagramPacket packet=new DatagramPacket(reply,reply.length);socket.receive(packet);
            if(!new String(reply,0,packet.getLength(),StandardCharsets.US_ASCII).startsWith(command.split(" ")[0]))throw new IllegalStateException("Return backup was not confirmed");
        }
    }
    public static synchronized String warp(Context context,int map,int x,int y) {
        Object client=null;
        try {
            if(!preferences(context).getBoolean(ENABLED,false))throw new IllegalStateException("Enable DrWarp first");
            if(map<0||map>=496||x<0||x>8191||y<0||y>65535)throw new IllegalStateException("Destination is outside the game's map range");
            client=client();patched(client);field(client);byte[] data=prepare(client);
            if(data[7]!=0)throw new IllegalStateException("Return from the current exploration first");
            command("SAVE_STATE_SLOT 94344");preferences(context).edit().putBoolean("game.breath_of_fire_gba.drwarp_return",true).apply();
            half(data,20,map);half(data,22,x);half(data,24,y);data[5]=0;write(client,MAIL,data);
            write(client,MAIL+5,new byte[]{1});return "Warp requested. Return restores the state before this trip.";
        }catch(Exception failure){return message(failure);}finally{if(client!=null)close(client);}
    }
    public static synchronized String restore(Context context) {
        Object client=null;
        try {
            client=client();patched(client);
            if(!preferences(context).getBoolean("game.breath_of_fire_gba.drwarp_return",false))throw new IllegalStateException("No Pixel Navigator warp backup is available yet");
            command("LOAD_STATE_SLOT 94344");preferences(context).edit().putBoolean("game.breath_of_fire_gba.drwarp_return",false).apply();return "Returned to the state before exploration";
        }catch(Exception failure){return message(failure);}finally{if(client!=null)close(client);}
    }
    public static int[] entry(Context context,int map)throws Exception {
        synchronized(Bof1DrWarp.class){
            if(entryPoints==null)entryPoints=new JSONArray(assetText(context,"bof1_drwarp_destinations.json"));
            JSONArray entry=entryPoints.optJSONArray(map);
            if(entry==null)throw new IllegalStateException("No entry point mapped here. Enable Custom position to explore it.");
            return new int[]{entry.getInt(0),entry.getInt(1)};
        }
    }
    private static String assetText(Context context,String file)throws Exception{
        try(InputStream input=context.getAssets().open("patches/"+file)){
            java.io.ByteArrayOutputStream out=new java.io.ByteArrayOutputStream();byte[] buffer=new byte[4096];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toString("UTF-8");
        }
    }
    public static synchronized String mapName(Context context,int map){
        try{
            if(mapCatalog==null)mapCatalog=new org.json.JSONObject(assetText(context,"bof1_drwarp_catalog.json")).getJSONArray("maps");
            return mapCatalog.getJSONObject(map).getString("label");
        }catch(Exception unavailable){return map==0?"World Map":"Unnamed area";}
    }
    public static String label(Context context,int map){return String.format(java.util.Locale.ROOT,"%03d - %s",map,mapName(context,map));}
    private static String message(Exception failure){Throwable cause=failure;while(cause.getCause()!=null)cause=cause.getCause();return cause.getMessage()==null?"DrWarp request failed":cause.getMessage();}
}
