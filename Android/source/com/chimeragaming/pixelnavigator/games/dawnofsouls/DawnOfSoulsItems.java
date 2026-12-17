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

/** Native FF1 chest contents and exact persistent collection flags. */
final class DawnOfSoulsItems implements DawnOfSoulsItemSource {
    private static final String BASE="games/final_fantasy_i_ii_dawn_of_souls_mob22/";
    private final Map<Integer,List<Item>> maps=new HashMap<>();
    private final DawnOfSoulsAtlas.Frame closed,opened;
    private final DawnOfSoulsAtlas.Frame[] chestFrames=new DawnOfSoulsAtlas.Frame[4];
    private final JSONObject socMaps,socFloors;
    private int cachedSocKey=-1;
    private List<Item> cachedSocItems=Collections.emptyList();

    DawnOfSoulsItems(Context context)throws Exception{
        JSONObject catalog=json(context,"items/catalog.json");
        if(catalog.getLong("flagAddress")!=0x02002074L||catalog.getInt("flagBytes")!=32
                ||!"lsb-first".equals(catalog.getString("flagOrder")))
            throw new IllegalStateException("Chest collection format differs from native FF1");
        socMaps=catalog.getJSONObject("socMaps");socFloors=catalog.getJSONObject("socFloors");
        JSONObject areas=catalog.getJSONObject("maps");
        java.util.Iterator<String> keys=areas.keys();
        while(keys.hasNext()){
            String key=keys.next();JSONArray values=areas.getJSONArray(key);List<Item> items=new ArrayList<>();
            for(int i=0;i<values.length();i++){
                JSONObject value=values.getJSONObject(i);
                int id=value.getInt("id");
                if(id<0||id>=256)throw new IllegalStateException("Invalid native chest ID");
                items.add(new Item(id,value.getInt("x"),value.getInt("y"),value.getString("kind"),
                        value.getLong("contents"),value.getString("label")));
            }
            maps.put(Integer.parseInt(key),Collections.unmodifiableList(items));
        }
        JSONObject frames=json(context,"sprites/catalog.json").getJSONObject("objects")
                .getJSONObject("chest").getJSONObject("frames");
        closed=frame(context,frames.getJSONObject(catalog.getString("chestClosedFrame")));
        opened=frame(context,frames.getJSONObject(catalog.getString("chestOpenedFrame")));
        chestFrames[0]=closed;chestFrames[1]=opened;
        chestFrames[2]=frame(context,frames.getJSONObject("085b9edc"));
        chestFrames[3]=frame(context,frames.getJSONObject("085b9ee6"));
    }
    List<Item> items(int mapId){
        List<Item> items=maps.get(mapId);
        return items==null?Collections.emptyList():items;
    }
    public List<Item> items(DawnOfSoulsState.Snapshot state)throws Exception{
        List<Item> permanent=items(state.mapId);
        if(state.mapId<135||!state.socValid)return state.chestsVisible?permanent:Collections.emptyList();
        int key=state.mapId|(state.socDungeon<<8)|(state.socFloor<<12);
        if(key!=cachedSocKey){
            List<Item> loaded=new ArrayList<>(permanent);
            JSONArray placements=socMaps.optJSONArray(Integer.toString(state.mapId));
            JSONArray floors=socFloors.optJSONArray(Integer.toString(state.socDungeon));
            if(placements!=null&&floors!=null&&state.socFloor>=0&&state.socFloor<floors.length()){
                JSONArray contents=floors.getJSONArray(state.socFloor);
                for(int i=0;i<placements.length();i++){
                    JSONObject placement=placements.getJSONObject(i);int ordinal=placement.getInt("ordinal");
                    if(ordinal<0||ordinal>=contents.length())continue;
                    JSONObject value=contents.getJSONObject(ordinal);
                    loaded.add(new Item(0x8000|ordinal,placement.getInt("x"),placement.getInt("y"),
                            value.getString("kind"),value.getLong("contents"),value.getString("label"),
                            true,placement.getInt("mode")));
                }
            }
            cachedSocItems=Collections.unmodifiableList(loaded);cachedSocKey=key;
        }
        List<Item> visible=new ArrayList<>();
        for(Item item:cachedSocItems){
            if(!item.temporary){if(state.chestsVisible)visible.add(item);continue;}
            int ordinal=item.id&0x7fff;
            if((state.socPresenceMask&(1<<ordinal))==0)continue;
            if(item.mode!=0&&(state.actorModeMask&0x10)==0)continue;
            visible.add(item);
        }
        return Collections.unmodifiableList(visible);
    }
    public boolean collected(Item item,DawnOfSoulsState.Snapshot state){
        return item.temporary?(state.socCollectedMask&(1<<(item.id&0x7fff)))!=0:state.chestCollected(item.id);
    }
    public DawnOfSoulsAtlas.Frame chest(Item item,DawnOfSoulsState.Snapshot state){
        int index=collected(item,state)?1:0;
        if(item.temporary&&item.mode==0&&(state.actorModeMask&8)==0)index+=2;
        return chestFrames[index];
    }
    DawnOfSoulsAtlas.Frame chest(boolean collected){return collected?opened:closed;}

    private static JSONObject json(Context context,String path)throws Exception{
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+path)){
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] buffer=new byte[8192];int count;
            while((count=stream.read(buffer))!=-1)bytes.write(buffer,0,count);
            return new JSONObject(new String(bytes.toByteArray(),StandardCharsets.UTF_8));
        }
    }
    private static DawnOfSoulsAtlas.Frame frame(Context context,JSONObject value)throws Exception{
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+"sprites/"+value.getString("file"))){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
            Bitmap image=BitmapFactory.decodeStream(stream,null,options);
            if(image==null||image.getWidth()!=value.getInt("width")||image.getHeight()!=value.getInt("height"))
                throw new IllegalStateException("Native chest artwork is incomplete");
            return new DawnOfSoulsAtlas.Frame(image,value.getInt("offsetX"),value.getInt("offsetY"));
        }
    }
    static final class Item {
        final int id,x,y;
        final String kind,label;
        final long contents;
        final boolean temporary;
        final int mode;
        Item(int id,int x,int y,String kind,long contents,String label){
            this(id,x,y,kind,contents,label,false,0);
        }
        Item(int id,int x,int y,String kind,long contents,String label,boolean temporary,int mode){
            this.id=id;this.x=x;this.y=y;this.kind=kind;this.contents=contents;this.label=label;
            this.temporary=temporary;this.mode=mode;
        }
    }
}
