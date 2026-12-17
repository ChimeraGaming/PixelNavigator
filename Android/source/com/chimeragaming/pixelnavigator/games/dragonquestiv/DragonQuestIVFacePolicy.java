package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.Context;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.*;
import java.nio.*;
import java.util.*;
import java.util.zip.InflaterInputStream;
import org.json.JSONObject;

/** Native primitive boundaries retained for the original first-triangle face test. */
final class DragonQuestIVFacePolicy {
    final Plan[] groups;
    final float[] rotation=new float[9];
    boolean initialized;
    int updates,visibleFaces,hiddenFaces;
    DragonQuestIVFacePolicy(Plan[] groups){this.groups=groups;}
    static DragonQuestIVFacePolicy read(DataInputStream in,DragonQuestIVScene scene)throws IOException{
        byte[] magic=new byte[8];in.readFully(magic);
        if(!Arrays.equals(magic,new byte[]{'D','Q','4','F','A','C','E','1'}))throw new IOException("Native face format");
        int count=in.readInt();if(count!=scene.groups.length)throw new IOException("Native face group count");
        Plan[] plans=new Plan[count];
        for(int i=0;i<count;i++){
            int vertices=in.readInt(),faces=in.readInt();DragonQuestIVScene.Group group=scene.groups[i];
            if(vertices!=group.count||faces<1||faces>vertices/3)throw new IOException("Native face counts");
            byte[] sizes=new byte[faces];in.readFully(sizes);int sum=0;
            for(byte value:sizes){int size=value&127;if(size!=3&&size!=6)throw new IOException("Native primitive size");sum+=size;}
            if(sum!=vertices)throw new IOException("Native primitive ownership");plans[i]=new Plan(group,sizes);
        }
        if(in.read()!=-1)throw new IOException("Unexpected native face data");return new DragonQuestIVFacePolicy(plans);
    }
    boolean update(float[] current){
        if(current==null||current.length!=9)throw new IllegalArgumentException("Native camera rotation");
        for(float value:current)if(!Float.isFinite(value))throw new IllegalArgumentException("Native camera value");
        if(initialized&&Arrays.equals(rotation,current))return false;
        System.arraycopy(current,0,rotation,0,9);initialized=true;updates++;visibleFaces=hiddenFaces=0;
        for(Plan plan:groups){plan.update(current);visibleFaces+=plan.visible;hiddenFaces+=plan.sizes.length-plan.visible;}return true;
    }
    static boolean front(FloatBuffer v,int start,float[] r){
        int a=start*11,b=a+11,c=b+11;
        double ax=v.get(a),ay=v.get(a+1),az=v.get(a+2);
        double bx=v.get(b)-ax,by=v.get(b+1)-ay,bz=v.get(b+2)-az;
        double cx=v.get(c)-ax,cy=v.get(c+1)-ay,cz=v.get(c+2)-az;
        double px=r[0]*bx+r[1]*by+r[2]*bz,py=r[3]*bx+r[4]*by+r[5]*bz;
        double qx=r[0]*cx+r[1]*cy+r[2]*cz,qy=r[3]*cx+r[4]*cy+r[5]*cz;
        return px*qy-py*qx>0;
    }
    static final class Chunk{
        final int first,vertices,faceStart,faceEnd;
        final ShortBuffer indices;
        Chunk(int first,int vertices,int faceStart,int faceEnd){this.first=first;this.vertices=vertices;this.faceStart=faceStart;this.faceEnd=faceEnd;indices=DragonQuestIVScene.direct(vertices*2).asShortBuffer();}
    }
    static final class Plan{
        final DragonQuestIVScene.Group group;final byte[] sizes;final Chunk[] chunks;int visible;
        Plan(DragonQuestIVScene.Group group,byte[] sizes){
            this.group=group;this.sizes=sizes;ArrayList<Chunk> result=new ArrayList<>();int first=0,start=0,count=0;
            for(int i=0;i<sizes.length;i++){int size=sizes[i]&127;if(count+size>65535){result.add(new Chunk(first,count,start,i));first+=count;start=i;count=0;}count+=size;}
            if(count>0)result.add(new Chunk(first,count,start,sizes.length));chunks=result.toArray(new Chunk[0]);
        }
        void update(float[] r){
            visible=0;
            for(Chunk chunk:chunks){int vertex=chunk.first;chunk.indices.clear();
                for(int i=chunk.faceStart;i<chunk.faceEnd;i++){int size=sizes[i]&127;
                    if((sizes[i]&128)==0&&(group.billboard!=0||front(group.vertices,vertex,r))){for(int n=0;n<size;n++)chunk.indices.put((short)(vertex-chunk.first+n));visible++;}vertex+=size;
                }chunk.indices.flip();
            }
        }
    }
    static final class Assets{
        final Context context;final JSONObject scenes;
        Assets(Context context)throws Exception{
            this.context=context;JSONObject records;
            try(InputStream in=GameAssetOpener.open(context.getAssets(),"games/dragon_quest_iv/maps/face_policy/catalog-r9.json")){
                ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];int count;
                while((count=in.read(buffer))!=-1){if(out.size()+count>2*1024*1024)throw new IOException("Native face catalog size");out.write(buffer,0,count);}
                JSONObject catalog=new JSONObject(out.toString("UTF-8"));if(catalog.getInt("version")!=1)throw new IOException("Native face catalog version");records=catalog.getJSONObject("scenes");
            }catch(FileNotFoundException oldPack){records=new JSONObject();}scenes=records;
        }
        DragonQuestIVFacePolicy scene(DragonQuestIVScene scene)throws Exception{
            if(scene.world)return null;JSONObject record=scenes.optJSONObject(scene.key);if(record==null)return null;
            String path=record.getString("file");if(!path.matches("maps/face_policy/[0-9a-f]{32}\\.dq4faces"))throw new IOException("Native face path");
            try(DataInputStream in=new DataInputStream(new BufferedInputStream(new InflaterInputStream(GameAssetOpener.open(context.getAssets(),"games/dragon_quest_iv/"+path))))){return read(in,scene);}
        }
    }
}
