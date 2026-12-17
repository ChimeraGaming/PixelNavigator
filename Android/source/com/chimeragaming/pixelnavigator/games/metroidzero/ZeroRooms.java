package com.chimeragaming.pixelnavigator.games.metroidzero;

import android.content.Context;
import android.graphics.*;
import java.io.*;
import java.util.*;
import org.json.*;

/** Authored room artwork with native foreground block changes and fixed palettes. */
public final class ZeroRooms {
    private final Context context;
    private final Map<String,JSONObject> rooms=new HashMap<>();
    private String key="";
    private byte[] previous;
    private Bitmap original,under,over,atlas;
    private boolean variantChanged;
    public ZeroRooms(Context context)throws Exception {
        this.context=context;JSONArray list=new JSONObject(new String(bytes("rooms/manifest.json"),"UTF-8")).getJSONArray("rooms");
        for(int n=0;n<list.length();n++){JSONObject room=list.getJSONObject(n);rooms.put(room.getInt("area")+"_"+room.getInt("room"),room);}
    }
    public byte[] bytes(String name)throws IOException {
        try(InputStream in=context.getAssets().open("games/metroid_zero_mission/"+name);ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();}
    }
    private Bitmap image(String name)throws IOException {
        byte[] bytes=bytes(name);return BitmapFactory.decodeByteArray(bytes,0,bytes.length);
    }
    public String name(ZeroEntities.Snapshot state){JSONObject room=rooms.get(state.area+"_"+state.room);return room==null?"":room.optString("name");}
    public Bitmap render(ZeroEntities.Snapshot state)throws Exception {
        String next=state.area+"_"+state.room,variant=next+":"+state.mothership;
        JSONObject room=rooms.get(next);if(room==null || room.getInt("width")!=state.width || room.getInt("height")!=state.height)return null;
        if(!variant.equals(key)){
            original=image("rooms/"+next+".png");under=image("rooms/"+next+"_under.png");over=image("rooms/"+next+"_over.png");
            String ts=room.getString("tileset").split("_")[0]+"_"+(state.mothership?1:0);
            atlas=image("tilesets/"+ts+".png");previous=bytes("rooms/"+next+".bin");key=variant;variantChanged=!ts.equals(room.getString("tileset"));
        }
        if(!variantChanged && Arrays.equals(previous,state.bg1))return original;
        Bitmap map=original.copy(Bitmap.Config.ARGB_8888,true);Canvas canvas=new Canvas(map);Paint paint=new Paint();paint.setFilterBitmap(false);
        int columns=state.width/16;
        for(int at=0;at<state.bg1.length;at+=2){if(!variantChanged && previous[at]==state.bg1[at] && previous[at+1]==state.bg1[at+1])continue;
            int block=ZeroEntities.half(state.bg1,at);if(block>=1024)continue;int index=at/2,x=index%columns*16,y=index/columns*16;
            Rect cell=new Rect(x,y,x+16,y+16);canvas.drawBitmap(under,cell,cell,paint);
            Rect tile=new Rect(block%32*16,block/32*16,block%32*16+16,block/32*16+16);
            canvas.drawBitmap(atlas,tile,cell,paint);canvas.drawBitmap(over,cell,cell,paint);
        }
        return map;
    }
}
