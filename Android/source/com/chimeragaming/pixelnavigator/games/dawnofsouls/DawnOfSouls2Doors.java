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
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Original FF2 interactive doors, including their upper tile where applicable. */
final class DawnOfSouls2Doors {
    private static final String BASE="games/final_fantasy_i_ii_dawn_of_souls_mob22/doors/ff2/";
    private final Context context;
    private final JSONObject maps;
    private final Map<Integer,int[]> probes;
    private final Map<String,DawnOfSoulsAtlas.Frame> frames=new LinkedHashMap<String,DawnOfSoulsAtlas.Frame>(64,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,DawnOfSoulsAtlas.Frame> entry){return size()>128;}
    };

    DawnOfSouls2Doors(Context context)throws Exception{
        this.context=context;
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+"catalog.json")){
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] buffer=new byte[8192];int count;
            while((count=stream.read(buffer))!=-1)bytes.write(buffer,0,count);
            maps=new JSONObject(new String(bytes.toByteArray(),StandardCharsets.UTF_8)).getJSONObject("maps");
        }
        Map<Integer,int[]> values=new LinkedHashMap<>();
        Iterator<String> keys=maps.keys();
        while(keys.hasNext()){
            String key=keys.next();JSONArray placements=maps.getJSONArray(key);List<Integer> locations=new ArrayList<>();
            for(int index=0;index<placements.length();index++){
                JSONObject door=placements.getJSONObject(index);locations.add(door.getInt("cellKey"));
                if(door.has("upperCellKey"))locations.add(door.getInt("upperCellKey"));
            }
            int[] cells=new int[locations.size()];for(int index=0;index<cells.length;index++)cells[index]=locations.get(index);
            values.put(Integer.valueOf(key),cells);
        }
        probes=Collections.unmodifiableMap(values);
    }

    /** Keys encode visual layer and native row-major 48-cell tile index. */
    Map<Integer,int[]> probes(){return probes;}

    List<DawnOfSoulsDoors.Door> drawings(DawnOfSoulsState.Snapshot state)throws Exception{return drawings(state,false);}
    List<DawnOfSoulsDoors.Door> foregroundDrawings(DawnOfSoulsState.Snapshot state)throws Exception{return drawings(state,true);}

    private List<DawnOfSoulsDoors.Door> drawings(DawnOfSoulsState.Snapshot state,boolean foreground)throws Exception{
        if(state.gamePart!=2)return Collections.emptyList();
        JSONArray placements=maps.optJSONArray(Integer.toString(state.mapId));
        if(placements==null||placements.length()==0)return Collections.emptyList();
        List<DawnOfSoulsDoors.Door> result=new ArrayList<>(placements.length());
        for(int index=0;index<placements.length();index++){
            JSONObject door=placements.getJSONObject(index);
            if(foreground&&!door.has("foregroundFrames"))continue;
            Integer tile=state.doorTiles.get(door.getInt("cellKey"));
            boolean opened=tile!=null&&tile.intValue()==door.getInt("openTile");
            String pose=opened?"opened":"closed";
            if(!opened&&door.has("upperCellKey")){
                Integer upper=state.doorTiles.get(door.getInt("upperCellKey"));
                if(upper!=null&&upper.intValue()==door.getInt("reclosedUpperTile"))pose="reclosed";
            }
            JSONObject value=(foreground?door.getJSONObject("foregroundFrames"):door).getJSONObject(pose);
            String file=value.getString("file");DawnOfSoulsAtlas.Frame frame=frames.get(file);
            if(frame==null){
                try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+file)){
                    BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
                    Bitmap image=BitmapFactory.decodeStream(stream,null,options);
                    if(image==null)throw new IllegalStateException("Missing original FF2 door frame");
                    frame=new DawnOfSoulsAtlas.Frame(image,value.getInt("offsetX"),value.getInt("offsetY"));
                    frames.put(file,frame);
                }
            }
            result.add(new DawnOfSoulsDoors.Door(door.getInt("tileX")*16+8,door.getInt("tileY")*16+8,frame));
        }
        return Collections.unmodifiableList(result);
    }
}
