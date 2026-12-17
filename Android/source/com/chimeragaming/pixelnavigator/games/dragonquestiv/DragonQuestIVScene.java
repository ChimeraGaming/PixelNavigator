package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.Context;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.*;
import java.nio.*;
import java.util.*;
import java.util.zip.InflaterInputStream;
import org.json.JSONObject;

/** Original field vertices, vertex colors and palette-expanded native textures. */
final class DragonQuestIVScene {
    DragonQuestIVFacePolicy facePolicy;DragonQuestIVEffectAssets.Source effects;DragonQuestIVTileAssets.Source tiles;DragonQuestIVTextureCycles textureCycles;final String key;final boolean world;final float[] bounds;final Texture[] textures;final Group[] groups;final long bytes;
    DragonQuestIVScene(String key,float[] bounds,Texture[] textures,Group[] groups,long bytes){this(key,bounds,textures,groups,bytes,false);}
    DragonQuestIVScene(String key,float[] bounds,Texture[] textures,Group[] groups,long bytes,boolean world){this.key=key;this.bounds=bounds;this.textures=textures;this.groups=groups;this.bytes=bytes;this.world=world;}
    static ByteBuffer direct(int size){return ByteBuffer.allocateDirect(size).order(ByteOrder.nativeOrder());}
    static DragonQuestIVScene read(Context context,String key,String path)throws IOException{return read(context,key,path,false);}
    static DragonQuestIVScene read(Context context,String key,String path,boolean world)throws IOException{
        if(!path.startsWith("maps/scenes/")||path.contains("..")||!path.endsWith(".dq4mesh"))throw new IOException("Invalid native scene path");
        try(DataInputStream in=new DataInputStream(new BufferedInputStream(new InflaterInputStream(GameAssetOpener.open(context.getAssets(),"games/dragon_quest_iv/"+path)),65536))){
            byte[] magic=new byte[8];in.readFully(magic);boolean materials=Arrays.equals(magic,new byte[]{'D','Q','4','M','0','0','2',0});if(!materials&&!Arrays.equals(magic,new byte[]{'D','Q','4','M','0','0','1',0}))throw new IOException("Unknown native scene format");
            float[] bounds=new float[6];for(int i=0;i<6;i++){bounds[i]=in.readFloat();if(!Float.isFinite(bounds[i])||Math.abs(bounds[i])>1_000_000)throw new IOException("Invalid native scene bounds");}
            for(int i=0;i<3;i++)if(bounds[i]>bounds[i+3])throw new IOException("Invalid native scene extent");
            int nt=in.readInt(),ng=in.readInt();if(nt<0||nt>4096||ng<1||ng>8192)throw new IOException("Invalid native scene counts");
            long bytes=0;Texture[] textures=new Texture[nt];Group[] groups=new Group[ng];
            for(int i=0;i<nt;i++){
                int width=in.readInt(),height=in.readInt();if(width<1||height<1||width>4096||height>4096)throw new IOException("Invalid native texture size");
                int size=width*height*4;bytes+=size;if(bytes>96L*1024*1024)throw new IOException("Native scene exceeds memory budget");
                byte[] raw=new byte[size];in.readFully(raw);ByteBuffer data=direct(size);data.put(raw).position(0);textures[i]=new Texture(width,height,data);
            }
            for(int i=0;i<ng;i++){
                int texture=in.readInt(),material=in.readInt(),count=in.readInt();int billboard=material&1;
                if(texture< -1||texture>=nt||(material<0||material>(materials?31:1))||count<3||count>2_000_000||count%3!=0)throw new IOException("Invalid native mesh group");
                long size=count*44L;bytes+=size;if(bytes>96L*1024*1024)throw new IOException("Native scene exceeds memory budget");
                FloatBuffer vertices=direct((int)size).asFloatBuffer();for(int n=0;n<count*11;n++){float value=in.readFloat();if(!Float.isFinite(value))throw new IOException("Invalid native vertex");vertices.put(value);}vertices.position(0);groups[i]=new Group(texture,billboard,count,vertices,materials&&(material&2)!=0?(material>>2)&3:-1,materials&&(material&16)!=0);
            }
            if(in.read()!=-1)throw new IOException("Unexpected native scene data");return new DragonQuestIVScene(key,bounds,textures,groups,bytes,world);
        }
    }
    static final class Texture{final int width,height;final ByteBuffer rgba;Texture(int width,int height,ByteBuffer rgba){this.width=width;this.height=height;this.rgba=rgba;}}
    static final class Group{
        final int texture,billboard,count,blend;final boolean rawTexture;final FloatBuffer vertices;
        Group(int texture,int billboard,int count,FloatBuffer vertices){this(texture,billboard,count,vertices,-1,false);}
        Group(int texture,int billboard,int count,FloatBuffer vertices,int blend,boolean rawTexture){this.texture=texture;this.billboard=billboard;this.count=count;this.vertices=vertices;this.blend=blend;this.rawTexture=rawTexture;}
    }
    static final class Store{
        final Context context;final JSONObject fields,scenes,cycles,special;final DragonQuestIVFacePolicy.Assets facePolicies;final DragonQuestIVEffectAssets effects;final DragonQuestIVTileAssets tiles;
        final LinkedHashMap<String,DragonQuestIVScene> cache=new LinkedHashMap<>(4,.75f,true);
        Store(Context context)throws Exception{this.context=context;facePolicies=new DragonQuestIVFacePolicy.Assets(context);effects=new DragonQuestIVEffectAssets(context);tiles=new DragonQuestIVTileAssets(context);DragonQuestIVAtlas catalog=new DragonQuestIVAtlas(context);fields=catalog.fields;cycles=catalog.json("maps/texture_cycles/catalog-r7.json");scenes=catalog.json("maps/scenes/catalog-r6.json");JSONObject authored;try{authored=catalog.json("maps/scenes/special-r10.json").getJSONObject("scenes");}catch(FileNotFoundException oldPack){authored=new JSONObject();}special=authored;DragonQuestIVAtlas.merge(scenes,catalog.worldScenes);}
        DragonQuestIVScene scene(DragonQuestIVState.Snapshot state)throws Exception{
            JSONObject field=fields.optJSONObject(state.fieldKey);if(field==null)return null;String key=field.getString("geometry");
            DragonQuestIVScene scene=cache.get(key);if(scene!=null)return scene;JSONObject record=scenes.optJSONObject(key);
            if(record==null){JSONObject authored=special.optJSONObject(key);if(authored==null)return null;if(authored.getInt("staticInstances")!=0)throw new IOException("Invalid native empty field");scene=new DragonQuestIVScene(key,new float[6],new Texture[0],new Group[0],0);}else scene=read(context,key,record.getString("file"),record.optBoolean("world",false));scene.facePolicy=facePolicies.scene(scene);scene.effects=effects.scene(key);scene.tiles=tiles.scene(key);JSONObject cycle=cycles.optJSONObject(key);if(cycle!=null){String path=cycle.getString("file");if(!path.matches("maps/texture_cycles/[0-9a-f]{64}\\.dq4cycles"))throw new IOException("Native texture cycle path");try(DataInputStream in=new DataInputStream(new BufferedInputStream(new InflaterInputStream(GameAssetOpener.open(context.getAssets(),"games/dragon_quest_iv/"+path))))){scene.textureCycles=DragonQuestIVTextureCycles.read(in);}}cache.put(key,scene);long bytes=0;for(DragonQuestIVScene entry:cache.values())bytes+=entry.bytes+(entry.textureCycles==null?0:entry.textureCycles.bytes);
            Iterator<Map.Entry<String,DragonQuestIVScene>> oldest=cache.entrySet().iterator();while(cache.size()>2||bytes>112L*1024*1024&&cache.size()>1){DragonQuestIVScene old=oldest.next().getValue();bytes-=old.bytes+(old.textureCycles==null?0:old.textureCycles.bytes);oldest.remove();}return scene;
        }
    }
}
