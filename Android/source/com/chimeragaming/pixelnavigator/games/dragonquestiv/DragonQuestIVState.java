package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Read-only field state for the verified English v1.3 PlayStation executable. */
public final class DragonQuestIVState {
    public static final long MODULE=0x0eb3e8L,COLLISION=0x0f7140L,ACTORS=0x0c2c38L,CAMERA=0x0e8c28L;
    private static final int CAMERA_BYTES=0xd0;
    public static final long FLAGS=0x10060L;public static final int FLAG_BYTES=0x3a0;
    public static final long FIELD=0xffa24L;private static final int FIELD_BYTES=0xc4,PICKUP_SIZE=40;
    public static final int ACTOR_COUNT=36,ACTOR_SIZE=0x178,ACTOR_BYTES=ACTOR_COUNT*ACTOR_SIZE;
    private static final long RESIDENT=0x17f00L,TRANSLATION=0x918f4L;
    private static final String RESIDENT_SHA="32733afe6cfd97d22d76e2850b5a19dae0b27f440365bc8b851cb81bdd3e2323";
    private static final String TRANSLATION_SHA="7416afd066ade583b7d626d335e89199617ce77ddbcc1342f8c86602204ca09c";
    final Object client;
    final Constructor<?> pair;
    final Method read;
    final DragonQuestIVEffectReader effectReader=new DragonQuestIVEffectReader();
    final DragonQuestIVTextureReader textureReader=new DragonQuestIVTextureReader();
    final DragonQuestIVTileReader tileReader=new DragonQuestIVTileReader();
    final Map<String,SpriteSource> spriteCache=new HashMap<>();
    boolean verified;
    long verifiedAt,modulePointer,collisionPointer,cameraPointer,fieldPointer,pickupPointer;int pickupCount;
    String fieldKey="";
    public volatile String status="Waiting for Dragon Quest IV";

    public DragonQuestIVState(Object client)throws Exception{
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    void request(List<Object> ranges,long address,int count)throws Exception{
        for(int at=0;at<count;at+=1024)ranges.add(pair.newInstance(address+at,Math.min(1024,count-at)));
    }
    static byte[] collect(Map<Long,byte[]> rows,long address,int count){
        byte[] result=new byte[count];
        for(int at=0;at<count;at+=1024){int size=Math.min(1024,count-at);byte[] part=rows.get(address+at);
            if(part==null||part.length!=size)return null;System.arraycopy(part,0,result,at,size);}
        return result;
    }
    @SuppressWarnings("unchecked") Map<Long,byte[]> batch(List<Object> ranges)throws Exception{
        return (Map<Long,byte[]>)read.invoke(client,ranges,200L);
    }
    static boolean pointer(long value,int size){return (value&3)==0&&value>=0x80010000L&&value+size<=0x80200000L;}
    static boolean halfPointer(long value,int size){return (value&1)==0&&value>=0x80010000L&&value+size<=0x80200000L;}
    static long physical(long value){return value&0x1fffffL;}
    public static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    public static int integer(byte[] data,int at){return half(data,at)|(half(data,at+2)<<16);}
    public static long word(byte[] data,int at){return integer(data,at)&0xffffffffL;}
    public static String digest(byte[] data){
        try{byte[] hash=MessageDigest.getInstance("SHA-256").digest(data);StringBuilder result=new StringBuilder(64);
            for(byte value:hash){int n=value&255;result.append("0123456789abcdef".charAt(n>>>4));result.append("0123456789abcdef".charAt(n&15));}return result.toString();
        }catch(Exception unavailable){throw new IllegalStateException(unavailable);}
    }
    void reset(){verified=false;verifiedAt=modulePointer=collisionPointer=cameraPointer=fieldPointer=pickupPointer=0;pickupCount=0;fieldKey="";spriteCache.clear();}
    public Snapshot readNative(){
        try{
            long started=System.nanoTime();boolean verify=!verified||started-verifiedAt>=1_000_000_000L;
            List<Object> ranges=new ArrayList<>();request(ranges,FLAGS,FLAG_BYTES);request(ranges,FIELD,4);if(pointer(fieldPointer,FIELD_BYTES)&&pickupCount>0&&pickupCount<=2048&&pointer(pickupPointer,pickupCount*PICKUP_SIZE))request(ranges,physical(pickupPointer),pickupCount*PICKUP_SIZE);request(ranges,MODULE,4);request(ranges,COLLISION,4);request(ranges,CAMERA,4);
            if(pointer(modulePointer,48)&&pointer(collisionPointer,64))request(ranges,ACTORS,ACTOR_BYTES);
            if(verify){request(ranges,RESIDENT,64);request(ranges,TRANSLATION,64);}
            if(pointer(modulePointer,48))request(ranges,physical(modulePointer),48);
            if(pointer(collisionPointer,64))request(ranges,physical(collisionPointer),64);
            if(pointer(cameraPointer,CAMERA_BYTES))request(ranges,physical(cameraPointer),CAMERA_BYTES);
            effectReader.initial(this,ranges);textureReader.initial(this,ranges);tileReader.initial(this,ranges);
            Map<Long,byte[]> initial=batch(ranges);
            if(verify){
                byte[] resident=collect(initial,RESIDENT,64),translation=collect(initial,TRANSLATION,64);
                if(resident==null||translation==null){status="Connection interrupted";return null;}
                if(!RESIDENT_SHA.equals(digest(resident))||!TRANSLATION_SHA.equals(digest(translation))){reset();status="Different game";return null;}
                verified=true;verifiedAt=started;
            }
            byte[] module=collect(initial,MODULE,4),collision=collect(initial,COLLISION,4),camera=collect(initial,CAMERA,4),pool=collect(initial,ACTORS,ACTOR_BYTES);
            if(module==null||collision==null||camera==null){status="Connection interrupted";return null;}
            long nextModule=word(module,0),nextCollision=word(collision,0),nextCamera=word(camera,0);
            if(!pointer(nextModule,48)||!pointer(nextCollision,64)||!pointer(nextCamera,CAMERA_BYTES)){modulePointer=collisionPointer=cameraPointer=0;status="Entering area";return null;}
            byte[] header=nextModule==modulePointer?collect(initial,physical(nextModule),48):null;
            byte[] shape=nextCollision==collisionPointer?collect(initial,physical(nextCollision),64):null;
            byte[] cameraBody=nextCamera==cameraPointer?collect(initial,physical(nextCamera),CAMERA_BYTES):null;
            byte[] fieldRow=collect(initial,FIELD,4);long nextField=fieldRow==null?0:word(fieldRow,0);
            ranges=new ArrayList<>();request(ranges,MODULE,4);request(ranges,COLLISION,4);request(ranges,CAMERA,4);request(ranges,FIELD,4);
            if(pointer(nextField,FIELD_BYTES))request(ranges,physical(nextField),FIELD_BYTES);
            if(header==null)request(ranges,physical(nextModule),48);
            if(shape==null)request(ranges,physical(nextCollision),64);
            if(cameraBody==null)request(ranges,physical(nextCamera),CAMERA_BYTES);
            if(pool==null)request(ranges,ACTORS,ACTOR_BYTES);
            effectReader.dependent(this,initial,ranges);textureReader.dependent(this,initial,ranges);tileReader.dependent(this,initial,ranges);
            Map<Long,byte[]> dependent=batch(ranges);
            byte[] moduleAfter=collect(dependent,MODULE,4),collisionAfter=collect(dependent,COLLISION,4),cameraAfter=collect(dependent,CAMERA,4);
            if(moduleAfter==null||collisionAfter==null||cameraAfter==null){status="Connection interrupted";return null;}
            if(word(moduleAfter,0)!=nextModule||word(collisionAfter,0)!=nextCollision||word(cameraAfter,0)!=nextCamera){status="Entering area";return null;}
            if(header==null)header=collect(dependent,physical(nextModule),48);
            if(shape==null)shape=collect(dependent,physical(nextCollision),64);
            if(cameraBody==null)cameraBody=collect(dependent,physical(nextCamera),CAMERA_BYTES);
            if(pool==null)pool=collect(dependent,ACTORS,ACTOR_BYTES);
            if(header==null||shape==null||pool==null){status="Connection interrupted";return null;}
            int scriptId=integer(header,0);if(scriptId<0||scriptId>65535){status="Entering area";return null;}
            byte[] flags=collect(initial,FLAGS,FLAG_BYTES);if(flags==null){status="Connection interrupted";return null;}
            String worldKey=DragonQuestIVWorldState.key(header);
            Snapshot snapshot=decode(pool,scriptId,shape,started,worldKey);
            if(snapshot==null){status="Entering area";return null;}
            snapshot.flags=flags;snapshot.camera=Camera.decode(cameraBody);if(snapshot.camera==null){status="Entering area";return null;}
            snapshot.effects=effectReader.decode(initial,dependent,worldKey!=null);snapshot.effectSource=effectReader.source;
            snapshot.tiles=tileReader.decode(initial,dependent,worldKey!=null);
            snapshot.textureFrames=textureReader.decode(initial,dependent,worldKey!=null);snapshot.textureSource=textureReader.source;
            snapshot.world=DragonQuestIVWorldState.decode(header,snapshot);if(worldKey!=null&&snapshot.world==null){status="Entering area";return null;}
            modulePointer=nextModule;collisionPointer=nextCollision;cameraPointer=nextCamera;
            if(!fieldKey.equals(snapshot.fieldKey)){spriteCache.clear();fieldKey=snapshot.fieldKey;}
            byte[] fieldAfter=collect(dependent,FIELD,4),fieldBody=pointer(nextField,FIELD_BYTES)?collect(dependent,physical(nextField),FIELD_BYTES):null;
            boolean nativeTable=fieldAfter!=null&&word(fieldAfter,0)==nextField&&fieldBody!=null;
            long nextPickups=nativeTable?word(fieldBody,0x90):0;int nextCount=nativeTable?half(fieldBody,0xc0):0;
            nativeTable=nativeTable&&nextCount<=2048&&(nextCount==0||pointer(nextPickups,nextCount*PICKUP_SIZE));
            byte[] pickupRows=nativeTable&&nextField==fieldPointer&&nextPickups==pickupPointer&&nextCount==pickupCount?collect(initial,physical(nextPickups),nextCount*PICKUP_SIZE):null;
            boolean needPickups=nativeTable&&nextCount>0&&pickupRows==null;
            ranges=new ArrayList<>();List<Actor> unresolved=new ArrayList<>();
            if(needPickups){request(ranges,physical(nextPickups),nextCount*PICKUP_SIZE);request(ranges,FIELD,4);request(ranges,physical(nextField),FIELD_BYTES);}
            for(Actor actor:snapshot.actors){
                String key=actor.sourceKey();actor.source=spriteCache.get(key);
                if(actor.source!=null)continue;
                if(!halfPointer(actor.palettePointer,32)||!halfPointer(actor.framesPointer,actor.directions*80))continue;
                unresolved.add(actor);request(ranges,physical(actor.palettePointer),32);request(ranges,physical(actor.framesPointer),actor.directions*80);
            }
            if(!unresolved.isEmpty()||needPickups){
                request(ranges,MODULE,4);request(ranges,COLLISION,4);Map<Long,byte[]> sources=batch(ranges);
                moduleAfter=collect(sources,MODULE,4);collisionAfter=collect(sources,COLLISION,4);
                if(moduleAfter==null||collisionAfter==null){status="Connection interrupted";return null;}
                if(word(moduleAfter,0)!=nextModule||word(collisionAfter,0)!=nextCollision){status="Entering area";return null;}
                if(needPickups){
                    byte[] stable=collect(sources,FIELD,4),body=collect(sources,physical(nextField),FIELD_BYTES);
                    nativeTable=stable!=null&&word(stable,0)==nextField&&body!=null&&word(body,0x90)==nextPickups&&half(body,0xc0)==nextCount;
                    if(nativeTable)pickupRows=collect(sources,physical(nextPickups),nextCount*PICKUP_SIZE);
                }
                for(Actor actor:unresolved){
                    byte[] palette=collect(sources,physical(actor.palettePointer),32),frames=collect(sources,physical(actor.framesPointer),actor.directions*80);
                    SpriteSource source=SpriteSource.decode(palette,frames,actor.directions);
                    if(source!=null){spriteCache.put(actor.sourceKey(),source);actor.source=source;}
                }
            }
            if(nativeTable&&(nextCount==0||pickupRows!=null)){
                snapshot.pickups=decodePickups(pickupRows,nextCount);snapshot.hasPickups=true;fieldPointer=nextField;pickupPointer=nextPickups;pickupCount=nextCount;
            }else{fieldPointer=pickupPointer=0;pickupCount=0;}
            snapshot.readNanos=System.nanoTime()-started;status="Live";return snapshot;
        }catch(Exception unavailable){status="Connection interrupted";return null;}
    }
    public static Snapshot decode(byte[] pool,int scriptId,byte[] shape,long sampledAt){return decode(pool,scriptId,shape,sampledAt,null);}
    private static Snapshot decode(byte[] pool,int scriptId,byte[] shape,long sampledAt,String nativeKey){
        if(pool==null||pool.length!=ACTOR_BYTES||shape==null||shape.length!=64||scriptId<0||scriptId>65535)return null;
        List<Actor> actors=new ArrayList<>();Actor player=null;
        for(int slot=0;slot<ACTOR_COUNT;slot++){
            int at=slot*ACTOR_SIZE;
            if(integer(pool,at+0x174)!=1||half(pool,at+0x148)==0||(pool[at+0x7b]&0x7c)!=0x3c)continue;
            int x=integer(pool,at+0x34),y=integer(pool,at+0x38),z=integer(pool,at+0x3c);
            if(Math.abs((long)x)>1_000_000||Math.abs((long)y)>1_000_000||Math.abs((long)z)>1_000_000)continue;
            int directions=pool[at+0x73]&255;if(directions!=1&&directions!=4&&directions!=8)continue;
            Actor actor=new Actor(slot,x,y,z,half(pool,at+0x148),half(pool,at+0x70),directions,
                    (short)half(pool,at+0x140),half(pool,at+0x58),half(pool,at+0x5a),word(pool,at+0x68),word(pool,at+0x6c));
            actor.hidden=(pool[at+0x7b]&128)!=0;actor.viewRotation=new short[9];for(int n=0;n<9;n++)actor.viewRotation[n]=(short)half(pool,at+n*2);actor.offsetX=integer(pool,at+0x4c);actor.offsetY=integer(pool,at+0x50);actor.offsetZ=integer(pool,at+0x54);actor.nativeQuad=new short[12];for(int n=0;n<12;n++)actor.nativeQuad[n]=(short)half(pool,at+0x7c+n*2);actor.nativeUV=new int[]{pool[at+0x94]&255,pool[at+0x95]&255,pool[at+0x98]&255,pool[at+0x99]&255,pool[at+0x9c]&255,pool[at+0x9d]&255,pool[at+0x9e]&255,pool[at+0x9f]&255,half(pool,at+0x9a)};
            actors.add(actor);if(slot==0)player=actor;
        }
        if(player==null)return null;
        return new Snapshot(scriptId,nativeKey==null?scriptId+":"+digest(shape):nativeKey,player,actors,sampledAt);
    }
    static List<Pickup> decodePickups(byte[] data,int count){
        if(count==0)return Collections.emptyList();List<Pickup> result=new ArrayList<>();
        if(data==null||data.length!=count*PICKUP_SIZE)return Collections.emptyList();
        for(int slot=0;slot<count;slot++){
            int at=slot*PICKUP_SIZE,flag=integer(data,at),item=integer(data,at+4),descriptor=integer(data,at+8),type=(descriptor>>>18)&255,kind=(descriptor>>>7)&3;
            if((descriptor&16)==0||flag==0||item<0||item==0xa1||!(type==3||type==5||type>=10&&type<=14))continue;
            int bank=(flag>>>29)&3,index=flag&65535,limit=bank==0?6144:bank==1?1024:bank==2?256:0;if(index>=limit)continue;
            int x=(short)half(data,at+0x1c),y=(short)half(data,at+0x1e),z=(short)half(data,at+0x20);
            result.add(new Pickup(slot,flag,item,kind,type,x,y,z));
        }
        return Collections.unmodifiableList(result);
    }
    public static final class Pickup{
        public final int slot,flag,item,kind,type,x,y,z;
        Pickup(int slot,int flag,int item,int kind,int type,int x,int y,int z){this.slot=slot;this.flag=flag;this.item=item;this.kind=kind;this.type=type;this.x=x;this.y=y;this.z=z;}
        public String label(){return kind==2?item+" gold":kind==3?"Chest":DragonQuestIVItemNames.label(item);}
    }
    public static final class SpriteSource{
        public final int directions;
        public final String paletteSha256,frameFingerprintSha256;public short[][] nativeFrames;
        private SpriteSource(int directions,String palette,String frames){this.directions=directions;paletteSha256=palette;frameFingerprintSha256=frames;}
        public static SpriteSource decode(byte[] palette,byte[] frames,int directions){
            if(palette==null||palette.length!=32||frames==null)return null;
            int count=directions*4;
            if((directions!=1&&directions!=4&&directions!=8)||frames.length!=count*20)return null;
            byte[] fingerprint=new byte[count*16];
            int x=half(frames,0),y=half(frames,2);
            // The loader relocates field UVs into VRAM. Relative UVs retain the original frame layout.
            for(int i=0;i<count;i++){
                int at=i*16;fingerprint[at]=(byte)((half(frames,i*20)-x)&255);fingerprint[at+1]=0;
                fingerprint[at+2]=(byte)((half(frames,i*20+2)-y)&255);fingerprint[at+3]=0;
                System.arraycopy(frames,i*20+4,fingerprint,at+4,4);System.arraycopy(frames,i*20+12,fingerprint,at+8,8);
            }
            SpriteSource source=new SpriteSource(directions,digest(palette),digest(fingerprint));source.nativeFrames=new short[count][10];for(int i=0;i<count;i++)for(int n=0;n<10;n++)source.nativeFrames[i][n]=(short)half(frames,i*20+n*2);return source;
        }
    }
    public static final class Actor{
        public final int slot,x,y,z,graphic,direction,phase,directions,angle,scaleX,scaleY;
        public final long framesPointer,palettePointer;
        public SpriteSource source;public boolean hidden;public short[] viewRotation,nativeQuad;public int[] nativeUV;public int offsetX,offsetY,offsetZ;
        Actor(int slot,int x,int y,int z,int graphic,int animation,int directions,int angle,int scaleX,int scaleY,long frames,long palette){
            this.slot=slot;this.x=x;this.y=y;this.z=z;this.graphic=graphic;direction=animation&255;phase=(animation>>>8)&3;
            this.directions=directions;this.angle=angle;this.scaleX=scaleX;this.scaleY=scaleY;framesPointer=frames;palettePointer=palette;
        }
        String sourceKey(){return graphic+":"+directions+":"+framesPointer+":"+palettePointer;}
    }
    public static final class Snapshot{
        public final int scriptId;
        public final String fieldKey;
        public final Actor player;
        public final List<Actor> actors;
        public final long sampledAt;
        public List<DragonQuestIVEffectFrame> effects=Collections.emptyList();public long effectSource;
        public List<DragonQuestIVTextureFrame> textureFrames=Collections.emptyList();public long textureSource;
        public List<DragonQuestIVTileFrame> tiles=Collections.emptyList();
        public long readNanos;
        public Camera camera;
        public DragonQuestIVWorldState.Data world;
        private byte[] flags;
        public boolean hasFlags(){return flags!=null&&flags.length==FLAG_BYTES;}
        public boolean isClaimed(int flag){
            if(!hasFlags()||flag==0)return false;int bank=(flag>>>29)&3,index=flag&65535;
            int limit=bank==0?6144:bank==1?1024:bank==2?256:0,base=bank==0?0:bank==1?0x300:0x380;
            return index<limit&&(flags[base+(index>>>3)]&(1<<(index&7)))!=0;
        }
        public List<Pickup> pickups=Collections.emptyList();public boolean hasPickups;
        Snapshot(int scriptId,String key,Actor player,List<Actor> actors,long sampledAt){this.scriptId=scriptId;fieldKey=key;this.player=player;this.actors=Collections.unmodifiableList(actors);this.sampledAt=sampledAt;}
    }
    public static final class Camera{
        public final int heading,projection;
        public final float[] rotation,translation;
        Camera(int heading,float[] rotation){this(heading,rotation,new float[3]);}
        Camera(int heading,float[] rotation,float[] translation){this(heading,rotation,translation,256);}
        Camera(int heading,float[] rotation,float[] translation,int projection){this.heading=heading;this.rotation=rotation;this.translation=translation;this.projection=projection;}
        static Camera decode(byte[] body){
            if(body==null||body.length!=CAMERA_BYTES)return null;
            float[] matrix=new float[9];for(int i=0;i<9;i++)matrix[i]=(short)half(body,0xac+i*2)/4096f;
            for(int row=0;row<3;row++){float norm=0;for(int column=0;column<3;column++)norm+=matrix[row*3+column]*matrix[row*3+column];if(norm<.01f||norm>64)return null;}
            float[] translation=new float[3];for(int i=0;i<3;i++)translation[i]=integer(body,0xc0+i*4);
            int projection=integer(body,0x70);if(projection<1||projection>65535)return null;return new Camera(half(body,0x7e)&4095,matrix,translation,projection);
        }
    }
}
