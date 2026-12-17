package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Cartridge item locations with their saved collection bits. */
final class Bof2GbaItems {
    private static final String ASSET="games/breath_of_fire_ii_gba/items/catalog.json";
    private final Map<Integer,List<Pickup>> areas;
    private final Paint fill=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint edge=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint number=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint legend=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float density;

    Bof2GbaItems(Context context){
        density=context.getResources().getDisplayMetrics().density;
        Map<Integer,List<Pickup>> parsed=new HashMap<>();
        try(InputStream input=GameAssetOpener.open(context.getAssets(),ASSET);
            ByteArrayOutputStream output=new ByteArrayOutputStream()){
            byte[] buffer=new byte[4096];int count;
            while((count=input.read(buffer))!=-1)output.write(buffer,0,count);
            JSONObject root=new JSONObject(new String(output.toByteArray(),StandardCharsets.UTF_8));
            if(root.getInt("formatVersion")!=1)throw new IllegalArgumentException("BOF2 item catalog version");
            JSONArray areaRows=root.getJSONArray("areas");
            for(int i=0;i<areaRows.length();i++){
                JSONObject area=areaRows.getJSONObject(i);
                int areaId=area.getInt("areaId");
                if(areaId<0||areaId>=768)continue;
                JSONArray itemRows=area.getJSONArray("pickups");
                List<Pickup> pickups=new ArrayList<>();
                for(int j=0;j<itemRows.length();j++){
                    JSONObject row=itemRows.getJSONObject(j);
                    int x=row.getInt("xTile"),y=row.getInt("yTile");
                    int width=row.getInt("widthTiles"),height=row.getInt("heightTiles");
                    int item=row.getInt("itemId"),flag=row.getInt("flagIndex");
                    if(x<0||y<0||width<1||height<1||item<0||flag<0||flag>=256)continue;
                    String name=row.optString("name","");
                    pickups.add(new Pickup((x+width/2f)*16f,(y+height/2f)*16f,
                            item,flag,name.isEmpty()?"Item":name));
                }
                if(!pickups.isEmpty())parsed.put(areaId,Collections.unmodifiableList(pickups));
            }
        }catch(Exception ignored){
            parsed.clear();
        }
        areas=Collections.unmodifiableMap(parsed);
        fill.setColor(Color.rgb(255,210,66));
        fill.setStyle(Paint.Style.FILL);
        edge.setColor(Color.rgb(28,21,9));
        edge.setStyle(Paint.Style.STROKE);
        number.setColor(Color.rgb(28,21,9));
        number.setTextAlign(Paint.Align.CENTER);
        number.setFakeBoldText(true);
        number.setTextSize(13f*density);
        legend.setColor(Color.rgb(255,229,155));
        legend.setTextSize(16f*density);
        legend.setFakeBoldText(true);
        legend.setShadowLayer(3f*density,density,density,Color.BLACK);
    }

    void draw(Canvas canvas,int areaId,byte[] flags,float focusX,float focusY,
              float scale,float centerX,float centerY){
        List<Pickup> pickups=areas.get(areaId);
        if(pickups==null||flags==null||flags.length<32)return;
        float radius=13f*density;
        edge.setStrokeWidth(Math.max(2f*density,radius/5f));
        int ordinal=0;
        List<String> labels=new ArrayList<>();
        for(Pickup pickup:pickups){
            if((flags[pickup.flagIndex>>3]&(1<<(pickup.flagIndex&7)))!=0)continue;
            ordinal++;
            labels.add(ordinal+": "+pickup.name);
            float x=centerX+(pickup.x-focusX)*scale;
            float y=centerY+(pickup.y-focusY)*scale;
            float badgeY=y-radius-6f*density;
            if(x+radius<0||badgeY+radius<0||x-radius>canvas.getWidth()
                    ||badgeY-radius>canvas.getHeight())continue;
            canvas.drawLine(x,badgeY+radius,x,y,edge);
            canvas.drawCircle(x,badgeY,radius,fill);
            canvas.drawCircle(x,badgeY,radius,edge);
            canvas.drawText(String.valueOf(ordinal),x,
                    badgeY-(number.ascent()+number.descent())/2f,number);
        }
        float left=14f*density;
        float baseline=24f*density;
        for(String label:labels){
            canvas.drawText(label,left,baseline,legend);
            baseline+=21f*density;
        }
    }

    private static final class Pickup{
        final float x,y;final int itemId,flagIndex;
        final String name;
        Pickup(float x,float y,int itemId,int flagIndex,String name){
            this.x=x;this.y=y;this.itemId=itemId;this.flagIndex=flagIndex;
            this.name=name;
        }
    }
}
