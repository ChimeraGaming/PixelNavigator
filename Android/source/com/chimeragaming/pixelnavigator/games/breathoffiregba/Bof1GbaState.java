package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Read-only ABFE revision 0 field state and native display resources. */
public final class Bof1GbaState {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    public String status="Waiting for gameplay";
    public Bof1GbaState(Object client) throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> list,long address,int count) throws Exception {
        for(int offset=0;offset<count;offset+=0x4000)list.add(pair.newInstance(address+offset,Math.min(0x4000,count-offset)));
    }
    private static byte[] bytes(Map<Long,byte[]> values,long address,int size) {
        byte[] output=new byte[size];
        for(int offset=0;offset<size;offset+=0x4000) {
            byte[] page=values.get(address+offset);int count=Math.min(0x4000,size-offset);
            if(page==null||page.length!=count)return null;
            System.arraycopy(page,0,output,offset,count);
        }
        return output;
    }
    public Snapshot read(int[] counts) { Snapshot value=readScene(counts);return value!=null&&!value.battle?value:null; }
    @SuppressWarnings("unchecked") public Snapshot readScene(int[] counts) {
        status="Waiting for gameplay";
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x080000a0L,30);
            request(requests,0x03002300L,0x3000);
            request(requests,0x03001674L,0x32);
            request(requests,0x0202b1c0L,0x2000);
            request(requests,0x0202e03eL,32);
            request(requests,0x0202df8eL,64);
            request(requests,0x05000000L,0x400);
            request(requests,0x06000000L,0x4000);
            request(requests,0x06004000L,0x8000);
            request(requests,0x06010000L,0x8000);
            request(requests,0x0600c000L,0x4000);
            request(requests,0x04000000L,0x60);
            // Both patch planes cover the maximum layout bank and are independent of its current ID.
            request(requests,0x02000810L,0x4000);
            request(requests,0x0200d280L,0x4000);request(requests,0x020131b0L,0x4000);
            Map<Long,byte[]> values=(Map<Long,byte[]>)read.invoke(client,requests,250L);
            byte[] header=bytes(values,0x080000a0L,30),globals=bytes(values,0x03002300L,0x3000);
            if(header==null||globals==null){status="Connection interrupted";return null;}
            if(!new String(header,12,4,StandardCharsets.US_ASCII).equals("ABFE")
                    ||header[18]!=(byte)150||header[28]!=0)return null;
            status="Loading map";
            int map=half(globals,0x184),bank=half(globals,0x182),type=half(globals,0x180);
            if(map>=496||bank>=counts.length||type>4||word(globals,0x2580)!=0x030023e0L||half(globals,0x208)!=0)return null;
            byte[] grid=bytes(values,0x0202b1c0L,0x2000),flags=bytes(values,0x0202e03eL,32);
            byte[] treasureFlags=bytes(values,0x0202df8eL,64);
            byte[] palette=bytes(values,0x05000000L,0x400),tiles=bytes(values,0x06004000L,0x8000);
            byte[] tilemaps=bytes(values,0x06000000L,0x4000);
            byte[] sprites=bytes(values,0x06010000L,0x8000),io=bytes(values,0x04000000L,0x60);
            byte[] upper=bytes(values,0x0600c000L,0x4000);
            byte[] low=bytes(values,0x02000810L,0x4000);
            byte[] patches=bytes(values,0x0200d280L,0x4000),changes=bytes(values,0x020131b0L,0x4000);
            if(grid==null||flags==null||treasureFlags==null||palette==null||tiles==null||tilemaps==null||sprites==null||io==null||low==null||patches==null||changes==null)return null;
            int display=half(io,0),bg0=half(io,8),bg1=half(io,10),bg2=half(io,12);
            if((display&7)!=0||half(globals,0x2b90)!=0){status="Waiting for gameplay";return null;}
            if((display&0xf00)==0xf00&&(bg0&0x8c)==8&&(bg1&0x8c)==8&&(bg2&0x8c)==8){status="Game menu";return null;}
            boolean dark=true;for(int i=0;i<512;i++)if(palette[i]!=0){dark=false;break;}
            if((display&128)!=0||dark){status="Loading map";return null;}
            // Native battle setup owns BG0/BG1 character block 3 and the arena on BG2.
            // Field setup restores character block 1 on BG0/BG1, even though enemies remain in RAM.
            boolean battle=(display&0x1400)==0x1400&&(bg0&0x8c)==12&&(bg1&0x8c)==12&&(bg2&0x8c)==4;
            if(!battle&&((display&0x1400)!=0x1400||(bg0&0x8c)!=4||(bg2&0x8c)!=4)){status="Waiting for gameplay";return null;}
            if(!battle&&half(globals,0x10c)!=counts[bank]){status="Loading map";return null;}
            int x=half(globals,0x7b2),y=half(globals,0x7b6);
            List<Actor> actors=new ArrayList<>();List<Enemy> enemies=new ArrayList<>();
            for(int i=0;i<8;i++)actor(actors,globals,0x7b0+i*0x124,i==0);
            if(battle){
                for(int i=0;i<10;i++){
                    int at=0x1120+i*0x124,id=globals[at+0x3c]&255;
                    if((globals[at+0x3a]&3)==0||id>=128||half(globals,at+0xf6)==0)continue;
                    enemies.add(new Enemy(id,i,decodeName(globals,at+0xe8,8),half(globals,at+0xf6),half(globals,at+0xf4),
                            half(globals,at+0xfa),half(globals,at+0xf8),globals[at+0xf2]&255,
                            half(globals,at+0x106),half(globals,at+0x108),globals[at+0x10b]&255));
                    actor(actors,globals,at,false,i);
                }
                if(enemies.isEmpty()&&(globals[0x2c51]&255)==0){status="Loading battle";return null;}
            }else{
                // Movable scenery uses ten separate 0x90-byte records before the party.
                for(int i=0;i<10;i++)actor(actors,globals,0x210+i*0x90,false);
                for(int i=0;i<18;i++)actor(actors,globals,0x1120+i*0x80,false);
                if(actors.isEmpty()||!actors.get(0).player){status="Loading map";return null;}
            }
            Snapshot value=new Snapshot(map,bank,type,x,y,globals,grid,flags,treasureFlags,palette,tiles,sprites,low,patches,changes,tilemaps,io,actors);
            value.battle=battle;value.enemies=enemies;value.vram=new byte[0x10000];
            byte[] camera=bytes(values,0x03001674L,0x32);
            if(camera==null){status="Connection interrupted";return null;}
            value.cameraX=half(globals,0xe2)+(camera[0]&255);value.cameraY=half(globals,0xe6)+(camera[0x30]&255);
            System.arraycopy(tilemaps,0,value.vram,0,0x4000);System.arraycopy(tiles,0,value.vram,0x4000,0x8000);
            if(upper==null){status="Connection interrupted";return null;}System.arraycopy(upper,0,value.vram,0xc000,0x4000);
            status=battle?"Battle":"Live";return value;
        } catch(Exception disconnected) {status="Connection interrupted";return null;}
    }
    private static void actor(List<Actor> actors,byte[] bytes,int offset,boolean player) {
        actor(actors,bytes,offset,player,-1);
    }
    private static void actor(List<Actor> actors,byte[] bytes,int offset,boolean player,int enemySlot) {
        int enabled=bytes[offset+0x3a]&255,count=bytes[offset+0x30]&63;
        if((enabled&3)==0||(enabled&64)!=0||count==0)return;
        Actor actor=new Actor(half(bytes,offset+2),half(bytes,offset+6),half(bytes,offset+0x26),count,
                half(bytes,offset+0x1c),(bytes[offset+0x41]>>1)&7,bytes[offset+0x30]&192,bytes[offset+0x40]!=0,player);
        actor.enemySlot=enemySlot;actors.add(actor);
    }
    public static int half(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
    private static long word(byte[] b,int at){return(half(b,at)|((long)half(b,at+2)<<16));}
    public static final class Actor {
        public int enemySlot=-1;
        public final int x,y,frame,count,tile,palette,transform;public final boolean flip,player;
        Actor(int x,int y,int frame,int count,int tile,int palette,int transform,boolean flip,boolean player){
            this.x=x;this.y=y;this.frame=frame;this.count=count;this.tile=tile;this.palette=palette;this.transform=transform;this.flip=flip;this.player=player;
        }
    }
    public static String decodeName(byte[] bytes,int at,int length){
        StringBuilder text=new StringBuilder();
        for(int i=0;i<length;i++){int value=bytes[at+i]&255;if(value==0)break;
            if(value==2)text.append(' ');else if(value>=0x20&&value<=0x29)text.append((char)('0'+value-0x20));
            else if(value>=0x2a&&value<=0x43)text.append((char)('A'+value-0x2a));
            else if(value>=0x48&&value<=0x61)text.append((char)('a'+value-0x48));
            else if(value==0xef)text.append('.');else if(value==0xf0)text.append('-');else if(value==0x44)text.append('/');
        }return text.toString().trim();
    }
    public static final class Enemy {
        public final int id,slot,hp,maxHp,ap,maxAp,level,power,defense,speed;public final String name;
        Enemy(int id,int slot,String name,int hp,int maxHp,int ap,int maxAp,int level,int power,int defense,int speed){
            this.id=id;this.slot=slot;this.name=name;this.hp=hp;this.maxHp=maxHp;this.ap=ap;this.maxAp=maxAp;
            this.level=level;this.power=power;this.defense=defense;this.speed=speed;
        }
    }
    public static final class Snapshot {
        public boolean battle;public int cameraX,cameraY;public List<Enemy> enemies=java.util.Collections.emptyList();public byte[] vram;
        public final int map,bank,type,x,y;public final byte[] globals,grid,flags,treasureFlags,palette,tiles,sprites,low,patches,changes,tilemaps,io;
        public final List<Actor> actors;
        Snapshot(int map,int bank,int type,int x,int y,byte[] globals,byte[] grid,byte[] flags,byte[] treasureFlags,byte[] palette,
                 byte[] tiles,byte[] sprites,byte[] low,byte[] patches,byte[] changes,byte[] tilemaps,byte[] io,List<Actor> actors){
            this.map=map;this.bank=bank;this.type=type;this.x=x;this.y=y;this.globals=globals;this.grid=grid;
            this.flags=flags;this.treasureFlags=treasureFlags;this.palette=palette;this.tiles=tiles;this.sprites=sprites;this.low=low;this.patches=patches;this.changes=changes;this.tilemaps=tilemaps;this.io=io;this.actors=actors;
        }
        public boolean collected(int flag){return flag>=0&&flag<256&&(flags[flag>>3]&(1<<(flag&7)))!=0;}
        public boolean treasureCollected(int flagByte,int flagBit){return flagByte>=0&&flagByte<treasureFlags.length&&flagBit>=0&&flagBit<8&&(treasureFlags[flagByte]&(1<<flagBit))!=0;}
    }
}
