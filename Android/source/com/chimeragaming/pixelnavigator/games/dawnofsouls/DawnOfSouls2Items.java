package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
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

/** Original FF2 treasure placements, terrain chest frames and available-bit state. */
final class DawnOfSouls2Items implements DawnOfSoulsItemSource {
    private static final String BASE="games/final_fantasy_i_ii_dawn_of_souls_mob22/items/";
    private final Map<Integer,List<DawnOfSoulsItems.Item>> maps=new HashMap<>();
    private final Map<Integer,DawnOfSoulsAtlas.Frame[]> frames=new HashMap<>();

    DawnOfSouls2Items(Context context)throws Exception{
        JSONObject catalog=json(context,"ff2_catalog.json");
        if(catalog.getInt("gamePart")!=2||catalog.getLong("flagPointerAddress")!=0x0200099cL
                ||catalog.getInt("flagOffset")!=0x42c||catalog.getInt("flagBytes")!=36
                ||!"lsb-first".equals(catalog.getString("flagOrder"))||catalog.getInt("collectedWhen")!=0
                ||catalog.getInt("closedTerrainId")!=2||catalog.getInt("openedTerrainId")!=3)
            throw new IllegalStateException("Chest collection format differs from native FF2");
        JSONObject art=json(context,"ff2_art.json").getJSONObject("maps");
        JSONObject areas=catalog.getJSONObject("maps");java.util.Iterator<String> keys=areas.keys();
        while(keys.hasNext()){
            String key=keys.next();int mapId=Integer.parseInt(key);
            if(mapId<0||mapId>=393)throw new IllegalStateException("Invalid native FF2 map ID");
            JSONArray values=areas.getJSONArray(key);List<DawnOfSoulsItems.Item> items=new ArrayList<>();
            for(int i=0;i<values.length();i++){
                JSONObject value=values.getJSONObject(i);int id=value.getInt("id"),x=value.getInt("x"),y=value.getInt("y");
                if(id<0||id>=280||x<8||x>=768||y<8||y>=768||(x&15)!=8||(y&15)!=8)
                    throw new IllegalStateException("Invalid native FF2 chest placement");
                items.add(new DawnOfSoulsItems.Item(id,x,y,value.getString("kind"),
                        value.getLong("contents"),value.getString("label")));
                JSONObject pair=art.getJSONObject(key).getJSONObject(Integer.toString(id));
                frames.put((mapId<<9)|id,new DawnOfSoulsAtlas.Frame[]{frame(context,pair.getJSONObject("closed")),
                        frame(context,pair.getJSONObject("opened"))});
            }
            maps.put(mapId,Collections.unmodifiableList(items));
        }
    }
    public List<DawnOfSoulsItems.Item> items(DawnOfSoulsState.Snapshot state){
        if(state.gamePart!=2)return Collections.emptyList();
        List<DawnOfSoulsItems.Item> items=maps.get(state.mapId);
        return items==null?Collections.emptyList():items;
    }
    public boolean collected(DawnOfSoulsItems.Item item,DawnOfSoulsState.Snapshot state){
        return state.gamePart==2&&state.chestCollected(item.id);
    }
    public DawnOfSoulsAtlas.Frame chest(DawnOfSoulsItems.Item item,DawnOfSoulsState.Snapshot state){
        DawnOfSoulsAtlas.Frame[] pair=state.gamePart==2?frames.get((state.mapId<<9)|item.id):null;
        return pair==null?null:pair[collected(item,state)?1:0];
    }
    private static JSONObject json(Context context,String file)throws Exception{
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+file)){
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] buffer=new byte[8192];int count;
            while((count=stream.read(buffer))!=-1)bytes.write(buffer,0,count);
            return new JSONObject(new String(bytes.toByteArray(),StandardCharsets.UTF_8));
        }
    }
    private static DawnOfSoulsAtlas.Frame frame(Context context,JSONObject value)throws Exception{
        if(value.getInt("width")!=16||value.getInt("height")!=16
                ||value.getInt("offsetX")!=-8||value.getInt("offsetY")!=-8)
            throw new IllegalStateException("Native FF2 chest terrain anchors differ");
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+value.getString("file"))){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
            Bitmap image=BitmapFactory.decodeStream(stream,null,options);
            if(image==null||image.getWidth()!=16||image.getHeight()!=16)
                throw new IllegalStateException("Native FF2 chest terrain artwork is incomplete");
            return new DawnOfSoulsAtlas.Frame(image,-8,-8);
        }
    }
}
