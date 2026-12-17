package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Reads the verified Fresh Fire plus Sound Restoration build without changing game RAM. */
public final class Bof2GbaState {
    private static final byte[] FRESH={0x38,0x20,0x08,(byte)0x80,(byte)0xa1,0x1c,0x49,0x19};
    private static final byte[] SOUND={0x04,(byte)0xe0,0x2d,(byte)0xe5,0x00,(byte)0xe0,0x4f,(byte)0xe1};
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private final byte[] poses;
    private int anchorArea=-1,anchorBaseX,anchorBaseY,anchorFootX,anchorFootY;
    private boolean verified;
    private long verifiedAt;
    private byte[] backgroundGraphics;
    private int backgroundArea=-1;
    private long backgroundControls;
    private volatile Battle battle;
    private long battleReadAt;
    private byte[] monsterTable,dropTable;
    public String status="Waiting for gameplay";

    public Bof2GbaState(Object client)throws Exception{this(client,null);}

    public Bof2GbaState(Object client,byte[] poses)throws Exception{
        this.client=client;
        this.poses=poses;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }

    private void request(List<Object> ranges,long address,int size)throws Exception{
        for(int offset=0;offset<size;offset+=0x4000)
            ranges.add(pair.newInstance(address+offset,Math.min(0x4000,size-offset)));
    }
    private static byte[] bytes(Map<Long,byte[]> result,long address,int size){
        byte[] output=new byte[size];
        for(int offset=0;offset<size;offset+=0x4000){
            byte[] part=result.get(address+offset);int length=Math.min(0x4000,size-offset);
            if(part==null||part.length!=length)return null;
            System.arraycopy(part,0,output,offset,length);
        }
        return output;
    }
    private static boolean starts(byte[] input,byte[] expected){
        if(input==null||input.length<expected.length)return false;
        for(int i=0;i<expected.length;i++)if(input[i]!=expected[i])return false;
        return true;
    }

    @SuppressWarnings("unchecked") public Snapshot readNative(){
        try{
            List<Object> ranges=new ArrayList<>();
            long now=System.nanoTime();
            boolean verify=!verified||now-verifiedAt>=1_000_000_000L;
            if(verify){
                request(ranges,0x080000a0L,30);
                request(ranges,0x08000b0cL,FRESH.length);
                request(ranges,0x08400000L,SOUND.length);
            }
            request(ranges,0x03001410L,8);
            request(ranges,0x03004d50L,0x6c);
            request(ranges,0x030047dcL,6*0xc4);
            request(ranges,0x03004ddcL,4*0xc4);
            request(ranges,0x03002670L,10);
            request(ranges,0x03002890L,12*0x6c);
            request(ranges,0x03002db0L,16*0x7c);
            request(ranges,0x03005070L,10*0x7c);
            request(ranges,0x03002820L,1);
            request(ranges,0x02006e34L,32);
            request(ranges,0x05000000L,0x400);
            request(ranges,0x06000000L,0x4000);
            request(ranges,0x06010000L,0x8000);
            request(ranges,0x07000000L,0x400);
            // Read display scroll immediately after OAM so a moving frame keeps
            // its sprite positions and viewport origin together.
            request(ranges,0x04000000L,0x60);
            Map<Long,byte[]> values=(Map<Long,byte[]>)read.invoke(client,ranges,250L);
            if(verify){
                byte[] header=bytes(values,0x080000a0L,30);
                if(header==null){status="Connection interrupted";return null;}
                if(!"BOF2".equals(new String(header,0,4,StandardCharsets.US_ASCII))
                        ||!"AB2P".equals(new String(header,12,4,StandardCharsets.US_ASCII))
                        ||header[18]!=(byte)150||header[28]!=0){
                    verified=false;backgroundGraphics=null;anchorArea=-1;
                    monsterTable=null;dropTable=null;
                    status="Waiting for Breath of Fire II";return null;
                }
                if(!starts(bytes(values,0x08000b0cL,FRESH.length),FRESH)
                        ||!starts(bytes(values,0x08400000L,SOUND.length),SOUND)){
                    verified=false;backgroundGraphics=null;anchorArea=-1;
                    monsterTable=null;dropTable=null;
                    status="Different Breath of Fire II patch";return null;
                }
                verified=true;verifiedAt=now;
            }
            byte[] io=bytes(values,0x04000000L,0x60),palette=bytes(values,0x05000000L,0x400);
            byte[] screenMaps=bytes(values,0x06000000L,0x4000);
            byte[] objects=bytes(values,0x06010000L,0x8000),oam=bytes(values,0x07000000L,0x400);
            byte[] area=bytes(values,0x03001410L,8);
            byte[] player=bytes(values,0x03004d50L,0x6c);
            byte[] battleEnemies=bytes(values,0x030047dcL,6*0xc4);
            byte[] battleParty=bytes(values,0x03004ddcL,4*0xc4);
            byte[] actorPool=bytes(values,0x03002890L,12*0x6c);
            byte[] specialActors=bytes(values,0x03002db0L,16*0x7c);
            byte[] spriteResources=bytes(values,0x03002670L,10);
            byte[] landmarkPool=bytes(values,0x03005070L,10*0x7c);
            byte[] globalPalette=bytes(values,0x03002820L,1);
            byte[] itemFlags=bytes(values,0x02006e34L,32);
            if(io==null||palette==null||screenMaps==null||objects==null||oam==null
                    ||area==null||player==null||spriteResources==null||actorPool==null
                    ||specialActors==null||landmarkPool==null
                    ||globalPalette==null||itemFlags==null){
                status="Connection interrupted";return null;
            }
            int areaId=(area[4]&255)|((area[5]&255)<<8);
            if(battleLayout(io)){
                status="BattleDex";
                if(battle==null||now-battleReadAt>=100_000_000L){
                    battleReadAt=now;
                    Battle loaded=readBattle(io,palette,screenMaps,objects,oam,
                            battleEnemies,battleParty);
                    if(loaded!=null)battle=loaded;
                }
                return null;
            }
            battle=null;
            if(areaId>=768){status="Waiting for field";return null;}
            // Menus and battles keep a numeric area ID, but replace the field
            // backgrounds with their own layout. Retain the last valid atlas
            // snapshot until the actual field layout returns.
            // Fishing is a separate playable scene with its own BG layout.
            if(areaId!=609&&!fieldLayout(io)){
                status="Menu or battle";return null;
            }
            long controls=graphicsControls(io,8);
            if(backgroundGraphics==null||backgroundArea!=areaId||backgroundControls!=controls){
                List<Object> graphicsRanges=new ArrayList<>();
                request(graphicsRanges,0x06004000L,0xc000);
                request(graphicsRanges,0x03001410L,8);
                request(graphicsRanges,0x04000008L,8);
                Map<Long,byte[]> graphics=(Map<Long,byte[]>)read.invoke(client,graphicsRanges,250L);
                byte[] loaded=bytes(graphics,0x06004000L,0xc000);
                byte[] checkArea=bytes(graphics,0x03001410L,8);
                byte[] checkControls=bytes(graphics,0x04000008L,8);
                if(loaded==null||checkArea==null||checkControls==null){
                    status="Connection interrupted";return null;
                }
                int loadedArea=(checkArea[4]&255)|((checkArea[5]&255)<<8);
                if(loadedArea!=areaId||graphicsControls(checkControls,0)!=controls){
                    status="Waiting for field";return null;
                }
                backgroundGraphics=loaded;backgroundArea=areaId;backgroundControls=controls;
            }
            byte[] vram=new byte[0x18000];
            System.arraycopy(screenMaps,0,vram,0,screenMaps.length);
            System.arraycopy(backgroundGraphics,0,vram,0x4000,backgroundGraphics.length);
            System.arraycopy(objects,0,vram,0x10000,objects.length);
            Bof2GbaNativeFrame frame=areaId==609
                    ?Bof2GbaNativeFrame.decodeFishingScene(io,palette,vram,oam)
                    :Bof2GbaNativeFrame.decodeActors(io,palette,vram,oam);
            if(frame==null){status="Waiting for field";return null;}
            float worldX=word(player,4)/256f,worldY=word(player,8)/256f;
            int[] foot=areaId==609?new int[]{120,80,-1}
                    :findPlayerPoseFoot(oam,player,poses,globalPalette[0]&255);
            if(foot==null)foot=findPlayerFoot(oam);
            if(foot==null){
                foot=fallbackFoot(areaId,anchorArea,worldX,worldY,io,
                        anchorBaseX,anchorBaseY,anchorFootX,anchorFootY);
                if(foot==null){status="Waiting for field";return null;}
            }else{
                anchorArea=areaId;
                anchorBaseX=Math.round(worldX)-foot[0]-(half(io,0x18)&511);
                anchorBaseY=Math.round(worldY)-foot[1]-(half(io,0x1a)&511);
            }
            anchorFootX=foot[0];anchorFootY=foot[1];
            status="Live";
            return new Snapshot(areaId,worldX,worldY,foot[0],foot[1],foot[2],frame,
                    io,palette,vram,oam,actorPool,specialActors,spriteResources,
                    landmarkPool,itemFlags,globalPalette[0]&255);
        }catch(Exception error){status="Connection interrupted";return null;}
    }

    private static long word(byte[] data,int at){
        return (data[at]&255L)|((data[at+1]&255L)<<8)
                |((data[at+2]&255L)<<16)|((data[at+3]&255L)<<24);
    }
    private static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    private static long graphicsControls(byte[] data,int at){
        long value=0;
        for(int i=0;i<8;i++)value|=(long)(data[at+i]&255)<<(i*8);
        return value;
    }
    private static boolean fieldLayout(byte[] io){
        return half(io,0x0c)==0x4007&&half(io,0x0e)==0x4207;
    }
    private static boolean battleLayout(byte[] io){
        int display=half(io,0);
        return (display&7)==0&&(display&0x1700)==0x1700
                &&(half(io,8)&0x8c)==0x0c
                &&(half(io,10)&0x8c)==0x0c
                &&(half(io,12)&0x8c)==0x04;
    }
    @SuppressWarnings("unchecked") private Battle readBattle(byte[] io,byte[] palette,
                                                               byte[] screenMaps,byte[] objectGraphics,
                                                               byte[] oam,byte[] enemyPool,
                                                               byte[] partyPool)throws Exception{
        List<Object> ranges=new ArrayList<>();
        request(ranges,0x06004000L,0xc000);
        request(ranges,0x04000000L,0x10);
        if(monsterTable==null||dropTable==null){
            request(ranges,0x081937a0L,4);
            request(ranges,0x0835bdccL,4);
            request(ranges,0x08193874L,200*32);
            request(ranges,0x0835bdd0L,256*2);
        }
        Map<Long,byte[]> values=(Map<Long,byte[]>)read.invoke(client,ranges,250L);
        byte[] graphics=bytes(values,0x06004000L,0xc000);
        byte[] checkIo=bytes(values,0x04000000L,0x10);
        if(graphics==null||checkIo==null||!battleLayout(checkIo)
                ||graphicsControls(io,8)!=graphicsControls(checkIo,8))return null;
        if(monsterTable==null||dropTable==null){
            if(starts(bytes(values,0x081937a0L,4),new byte[]{0x2c,0x02,(byte)0x80,(byte)0x83})
                    &&starts(bytes(values,0x0835bdccL,4),new byte[]{0x2f,0x0b,0x1c,0x06})){
                monsterTable=bytes(values,0x08193874L,200*32);
                dropTable=bytes(values,0x0835bdd0L,256*2);
            }
        }
        byte[] vram=new byte[0x18000];
        System.arraycopy(screenMaps,0,vram,0,screenMaps.length);
        System.arraycopy(graphics,0,vram,0x4000,graphics.length);
        System.arraycopy(objectGraphics,0,vram,0x10000,objectGraphics.length);
        int[] pixels=Bof2GbaNativeFrame.decodeBattleArena(io,palette,vram,oam);
        int[] actors=Bof2GbaNativeFrame.decodeBattleActors(io,palette,vram,oam);
        return pixels==null||actors==null?null:new Battle(pixels,actors,
                readEnemies(enemyPool,monsterTable,dropTable),readParty(partyPool,oam));
    }
    public Battle battle(){return battle;}

    private static String battleName(byte[] data,int at,int length){
        StringBuilder name=new StringBuilder();
        for(int i=0;i<length;i++){
            int code=data[at+i]&255;
            if(code==0||code==0x80)break;
            if(code>=0x2a&&code<=0x43)name.append((char)('A'+code-0x2a));
            else if(code>=0x48&&code<=0x61)name.append((char)('a'+code-0x48));
            else if(code==0xef)name.append('.');
            else name.append('?');
        }
        return name.toString();
    }
    private static List<BattleEnemy> readEnemies(byte[] pool,byte[] monsters,byte[] drops){
        List<BattleEnemy> enemies=new ArrayList<>();
        if(pool==null)return enemies;
        for(int slot=0;slot<6;slot++){
            int at=slot*0xc4;
            String name=battleName(pool,at,8);
            int hp=half(pool,at+8),maxHp=half(pool,at+10);
            if(name.isEmpty()||hp<=0||maxHp==0||maxHp>30000)continue;
            String normalDrop="",rareDrop="",dropChance="";
            if(monsters!=null&&drops!=null){
                int match=-1;
                for(int i=0;i<200;i++){
                    int record=i*32;
                    if(!name.equals(battleName(monsters,record,8))
                            ||half(monsters,record+8)!=maxHp)continue;
                    if(match>=0){match=-1;break;}
                    match=record;
                }
                if(match>=0){
                    int set=monsters[match+0x18]&255;
                    int normal=drops[set*2]&255,rare=drops[set*2+1]&255;
                    normalDrop=normal==0?"None":Bof2GbaDrops.itemName(normal);
                    rareDrop=rare==0?"None":Bof2GbaDrops.itemName(rare);
                    dropChance=Bof2GbaDrops.chance(monsters[match+0x13]&255);
                }
            }
            enemies.add(new BattleEnemy(slot,name,hp,maxHp,
                    half(pool,at+0x24),half(pool,at+0x26),half(pool,at+0x28),
                    half(pool,at+0x18),half(pool,at+0x1a),
                    normalDrop,rareDrop,dropChance));
        }
        return enemies;
    }
    private static List<BattlePartyMember> readParty(byte[] pool,byte[] oam){
        List<BattlePartyMember> party=new ArrayList<>();
        if(pool==null||oam==null)return party;
        for(int slot=0;slot<4;slot++){
            int at=slot*0xc4,level=pool[at+7]&255;
            if((pool[at+4]&0x80)!=0||level<1||level>99)continue;
            String name=battleName(pool,at,4);
            if(name.isEmpty())continue;
            int left=240,top=160,right=0;
            for(int sprite=0;sprite<128;sprite++){
                int o=sprite*8,attr0=half(oam,o),attr1=half(oam,o+2);
                if(((half(oam,o+4)>>12)&15)!=slot||((attr0>>8)&3)==2)continue;
                int x=attr1&511,y=attr0&255;
                if(x>=256)x-=512;
                int shape=attr0>>14,size=attr1>>14;
                int width=battleSpriteSize(shape,size,true);
                int height=battleSpriteSize(shape,size,false);
                if(width==0||height==0||x>=240||x+width<=0||y>=160)continue;
                left=Math.min(left,x);right=Math.max(right,x+width);
                top=Math.min(top,y);
            }
            if(right>left&&top<160)
                party.add(new BattlePartyMember(name,level,(left+right)/2f,top));
        }
        return party;
    }
    private static int battleSpriteSize(int shape,int size,boolean width){
        if(shape==0)return 8<<size;
        if(shape==1)return width?new int[]{16,32,32,64}[size]
                :new int[]{8,8,16,32}[size];
        if(shape==2)return width?new int[]{8,8,16,32}[size]
                :new int[]{16,32,32,64}[size];
        return 0;
    }

    public static final class Battle{
        public final int[] arena,actors;
        public final List<BattleEnemy> enemies;
        public final List<BattlePartyMember> party;
        Battle(int[] arena,int[] actors,List<BattleEnemy> enemies,
               List<BattlePartyMember> party){
            this.arena=arena;this.actors=actors;this.enemies=enemies;this.party=party;
        }
    }
    public static final class BattlePartyMember{
        public final String name;
        public final int level;
        public final float x,y;
        BattlePartyMember(String name,int level,float x,float y){
            this.name=name;this.level=level;this.x=x;this.y=y;
        }
    }
    public static final class BattleEnemy{
        public final int slot,hp,maxHp,power,defense,agility,experience,zenny;
        public final String name;
        public final String normalDrop,rareDrop,dropChance;
        BattleEnemy(int slot,String name,int hp,int maxHp,int power,int defense,int agility,
                    int experience,int zenny,String normalDrop,String rareDrop,String dropChance){
            this.slot=slot;this.name=name;this.hp=hp;this.maxHp=maxHp;
            this.power=power;this.defense=defense;this.agility=agility;
            this.experience=experience;this.zenny=zenny;
            this.normalDrop=normalDrop;this.rareDrop=rareDrop;this.dropChance=dropChance;
        }
    }
    private static int unwrapNear(int origin,int target,int period){
        return origin+Math.round((target-origin)/(float)period)*period;
    }
    private static int[] fallbackFoot(int areaId,int anchorArea,float worldX,float worldY,
                                      byte[] io,int baseX,int baseY,int previousFootX,int previousFootY){
        if(areaId!=anchorArea||!fieldLayout(io))return null;
        int control=half(io,0x0c);
        int periodX=(control&0x4000)!=0?512:256;
        int periodY=(control&0x8000)!=0?512:256;
        int originX=unwrapNear(baseX+(half(io,0x18)&511),
                Math.round(worldX)-previousFootX,periodX);
        int originY=unwrapNear(baseY+(half(io,0x1a)&511),
                Math.round(worldY)-previousFootY,periodY);
        int footX=Math.round(worldX)-originX,footY=Math.round(worldY)-originY;
        if(footX<0||footX>256||footY<0||footY>176)return null;
        return new int[]{footX,footY,-1};
    }
    private static int poseTile(int pieceWord,int slotCode){
        int value=(pieceWord+slotCode)&65535;
        return(value&15)|((value&0x1f0)<<1);
    }
    private static int poseSizePixels(int shape,int size,boolean width){
        if(shape==0)return size==0?8:16;
        if(shape==1)return width?(size==0?16:32):(size==0?8:16);
        if(shape==2)return width?(size==0?8:16):(size==0?16:32);
        return 0;
    }
    private static int[] findPlayerPoseFoot(byte[] oam,byte[] player,byte[] poses,int globalPaletteByte){
        if(oam==null||oam.length<0x400||player==null||player.length<0x6c
                ||poses==null||poses.length<0x180fc)return null;
        int flags=player[0x2e]&255,count=flags&0x3f,pose=half(player,0x28);
        if((flags&0x80)!=0)pose+=0x10000;
        if((flags&0x40)!=0)pose+=0x8000;
        if(count<2||count>32||pose<0||pose+count*4>poses.length)return null;
        int shape=(half(player,0x30)>>14)&3;
        int paletteBank=(((player[0x37]&0x0e)+(globalPaletteByte&255))&15)>>1;
        int slotCode=half(player,0x1e);
        int firstWord=half(poses,pose+2);
        int firstTile=poseTile(firstWord,slotCode),firstSize=(firstWord&0x200)!=0?1:0;
        for(int candidate=0;candidate<128;candidate++){
            int at=candidate*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4);
            if((a0&0x300)>=0x200||(a0>>14)!=shape||(a1>>14)!=firstSize
                    ||(a2&1023)!=firstTile||(a2>>12)!=paletteBank)continue;
            int x=a1&511,y=a0&255;
            if(x>=256)x-=512;
            if(y>=160)y-=256;
            int[] partX=new int[count],partY=new int[count],partSize=new int[count];
            boolean[] used=new boolean[128];used[candidate]=true;
            partX[0]=x;partY[0]=y;partSize[0]=firstSize;
            boolean complete=true;
            for(int p=1;p<count;p++){
                int partWord=half(poses,pose+p*4+2);
                int tile=poseTile(partWord,slotCode),size=(partWord&0x200)!=0?1:0;
                int found=-1,nearest=65;
                for(int slot=0;slot<128;slot++){
                    if(used[slot])continue;
                    int other=slot*8,b0=half(oam,other),b1=half(oam,other+2),b2=half(oam,other+4);
                    if((b0&0x300)>=0x200||(b0>>14)!=shape||(b1>>14)!=size
                            ||(b2&1023)!=tile||(b2>>12)!=paletteBank)continue;
                    int bx=b1&511,by=b0&255;
                    if(bx>=256)bx-=512;
                    if(by>=160)by-=256;
                    int distance=Math.abs(bx-x)+Math.abs(by-y);
                    if(Math.abs(bx-x)<=32&&Math.abs(by-y)<=32&&distance<nearest){
                        found=slot;nearest=distance;
                    }
                }
                if(found<0){complete=false;break;}
                int other=found*8,bx=half(oam,other+2)&511,by=half(oam,other)&255;
                if(bx>=256)bx-=512;
                if(by>=160)by-=256;
                used[found]=true;partX[p]=bx;partY[p]=by;partSize[p]=size;
            }
            if(!complete)continue;
            int footY=Integer.MIN_VALUE;
            for(int p=0;p<count;p++)footY=Math.max(footY,
                    partY[p]+poseSizePixels(shape,partSize[p],false));
            int left=Integer.MAX_VALUE,right=Integer.MIN_VALUE;
            for(int p=0;p<count;p++){
                if(partY[p]+poseSizePixels(shape,partSize[p],false)!=footY)continue;
                left=Math.min(left,partX[p]);
                right=Math.max(right,partX[p]+poseSizePixels(shape,partSize[p],true));
            }
            int footX=(left+right)/2;
            if(footX>=0&&footX<=256&&footY>=0&&footY<=176)
                return new int[]{footX,footY,candidate};
        }
        return null;
    }
    private static int[] findPlayerFoot(byte[] oam){
        for(int slot=0;slot<127;slot++){
            int at=slot*8;
            int head0=half(oam,at),head1=half(oam,at+2),head2=half(oam,at+4);
            int headY=head0&255;
            int headX=head1&511;
            if(headX>=256)headX-=512;
            if(headY<160&&(head0&0xc000)==0&&(head1&0xc000)==0x4000
                    &&(head2&0xffff)==0x0800){
                boolean leftFoot=false,rightFoot=false;
                for(int part=0;part<128;part++){
                    int bodyAt=part*8;
                    int body0=half(oam,bodyAt),body1=half(oam,bodyAt+2),body2=half(oam,bodyAt+4);
                    if((body0&255)!=headY+16||(body0&0xc000)!=0
                            ||(body1&0xc000)!=0||(body2&0xfc00)!=(head2&0xfc00))continue;
                    int bodyX=body1&511;
                    if(bodyX>=256)bodyX-=512;
                    if(bodyX==headX&&(body2&1023)==64)leftFoot=true;
                    if(bodyX==headX+8&&(body2&1023)==65)rightFoot=true;
                }
                if(leftFoot&&rightFoot)return new int[]{headX+8,headY+24,slot};
            }
            if(headY>=160||(head0&0xc000)!=0||(head1&0xc000)!=0
                    ||(head2&1023)!=2)continue;
            for(int bodySlot=slot+1;bodySlot<Math.min(slot+6,128);bodySlot++){
                int bodyAt=bodySlot*8;
                int body0=half(oam,bodyAt),body1=half(oam,bodyAt+2),body2=half(oam,bodyAt+4);
                int bodyY=body0&255;
                if(bodyY>=160||bodyY-headY!=8||(body0&0xc000)!=0
                        ||(body1&0xc000)!=0x4000
                        ||(head2&0xfc00)!=(body2&0xfc00))continue;
                int bodyX=body1&511;
                if(bodyX>=256)bodyX-=512;
                if(headX-bodyX<0||headX-bodyX>7)continue;
                return new int[]{bodyX+8,bodyY+16,slot};
            }
        }
        return null;
    }

    public static final class Snapshot{
        public final int areaId;
        public final float worldX,worldY;
        public final int playerFootX,playerFootY,playerOamSlot;
        public final Boolean monochrome;
        public final Bof2GbaNativeFrame frame;
        public final byte[] io,palette,vram,oam,actorPool,specialActors,
                spriteResources,landmarkPool,itemFlags;
        public final int globalPaletteByte;
        Snapshot(int areaId,float worldX,float worldY,int playerFootX,int playerFootY,int playerOamSlot,
                 Bof2GbaNativeFrame frame,byte[] io,byte[] palette,byte[] vram,byte[] oam,
                 byte[] actorPool,byte[] specialActors,byte[] spriteResources,
                 byte[] landmarkPool,byte[] itemFlags,
                 int globalPaletteByte){
            this.areaId=areaId;this.worldX=worldX;this.worldY=worldY;
            this.playerFootX=playerFootX;this.playerFootY=playerFootY;this.playerOamSlot=playerOamSlot;
            this.monochrome=frame.monochrome();
            this.frame=frame;this.io=io;this.palette=palette;this.vram=vram;this.oam=oam;
            this.actorPool=actorPool;this.specialActors=specialActors;
            this.spriteResources=spriteResources;
            this.landmarkPool=landmarkPool;this.itemFlags=itemFlags;
            this.globalPaletteByte=globalPaletteByte;
        }
    }
}
