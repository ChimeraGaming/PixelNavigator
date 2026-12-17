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
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Authored field doors, including locations outside the native viewport. */
final class DawnOfSoulsDoors {
    private static final String BASE="games/final_fantasy_i_ii_dawn_of_souls_mob22/doors/";
    private final Context context;
    private final JSONObject maps,tilesets;
    private final Map<String,DawnOfSoulsAtlas.Frame> frames=new LinkedHashMap<String,DawnOfSoulsAtlas.Frame>(64,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,DawnOfSoulsAtlas.Frame> entry){return size()>128;}
    };

    DawnOfSoulsDoors(Context context)throws Exception{
        this.context=context;
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+"catalog.json")){
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] buffer=new byte[8192];int count;
            while((count=stream.read(buffer))!=-1)bytes.write(buffer,0,count);
            JSONObject catalog=new JSONObject(new String(bytes.toByteArray(),StandardCharsets.UTF_8));
            maps=catalog.getJSONObject("maps");tilesets=catalog.getJSONObject("tilesets");
        }
    }

    List<Door> drawings(DawnOfSoulsState.Snapshot state)throws Exception{
        if((state.actorModeMask&8)==0)return Collections.emptyList();
        JSONArray placements=maps.optJSONArray(Integer.toString(state.mapId));
        if(placements==null||placements.length()==0)return Collections.emptyList();
        JSONObject source=tilesets.getJSONObject(Integer.toString(state.tilesetId)).getJSONObject("frames");
        List<Door> result=new ArrayList<>(placements.length());
        for(int index=0;index<placements.length();index++){
            JSONObject door=placements.getJSONObject(index);
            int x=door.getInt("tileX"),y=door.getInt("tileY");
            if((x==state.openDoorX&&y==state.openDoorY)
                    ||(x==state.openDoorOtherX&&y==state.openDoorOtherY))continue;
            JSONObject value=source.getJSONObject(Integer.toString(door.getInt("frame")));
            String file=value.getString("file");DawnOfSoulsAtlas.Frame frame=frames.get(file);
            if(frame==null){
                try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+file)){
                    BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
                    Bitmap image=BitmapFactory.decodeStream(stream,null,options);
                    if(image==null)throw new IllegalStateException("Missing native door frame");
                    frame=new DawnOfSoulsAtlas.Frame(image,value.getInt("offsetX"),value.getInt("offsetY"));
                    frames.put(file,frame);
                }
            }
            result.add(new Door(x*16+8,y*16+8,frame));
        }
        return Collections.unmodifiableList(result);
    }

    /** x/y are native world anchor coordinates; add frame.x/frame.y when drawing. */
    static final class Door {
        final int x,y;
        final DawnOfSoulsAtlas.Frame frame;
        Door(int x,int y,DawnOfSoulsAtlas.Frame frame){this.x=x;this.y=y;this.frame=frame;}
    }
}
