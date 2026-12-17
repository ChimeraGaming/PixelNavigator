package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.HashMap;
import java.util.Map;
import java.util.Arrays;

/** Original field sprite cache and native OAM producer geometry. */
public final class DragonWarriorIIIActorGraphics {
    private final byte[] graphics,attributes,sceneObjects;
    private final boolean supported;
    private DragonWarriorIIIState.Snapshot cachedState;
    private byte[] cachedBank1;
    private List<DragonWarriorIIIState.Actor> cachedActors;
    private Map<Integer,Integer> originalParts=new HashMap<>();

    public DragonWarriorIIIActorGraphics(byte[] graphics,byte[] attributes){this(graphics,attributes,null);}
    public DragonWarriorIIIActorGraphics(byte[] graphics,byte[] attributes,byte[] sceneObjects){
        supported=graphics!=null&&graphics.length==131072&&attributes!=null&&attributes.length==256;
        this.graphics=supported?graphics.clone():new byte[0];
        this.attributes=supported?attributes.clone():new byte[0];
        this.sceneObjects=sceneObjects!=null&&sceneObjects.length==1216?sceneObjects.clone():new byte[0];
    }
    public boolean isSupported(){return supported;}
    public String fallbackReason(){return supported?null:"Original actor graphics are unavailable";}
    private static int u(byte[] data,int at){return data[at]&255;}
    private static int word(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static boolean nativeField(DragonWarriorIIIState.Snapshot state){
        return state!=null&&state.field&&!state.transitioning&&state.ram.length==4096&&state.high.length==256&&
            state.wramBanks.length==8&&state.wramBanks[5].length==4096&&state.wramBanks[7].length==4096;
    }
    private static boolean normalActors(byte[] ram){
        return (u(ram,0x54e)&2)==0&&(u(ram,0xdc6)&15)==0&&u(ram,0xcb6)!=2&&u(ram,0xcc7)!=0x17;
    }
    private static int scriptGlyph(byte[] ram,byte[] bank,int index){
        int at=0x600+index*16,kind=u(bank,at),glyph=u(bank,at+1);
        if((u(bank,0x580)&128)==0||u(bank,at+11)==254||
            (u(bank,at+7)&128)!=0||(u(bank,at+14)&192)!=0)return -1;
        if(kind>1){
            int party=kind&127;
            if((kind&128)==0||party>=u(ram,0x553)||party>=4)return -1;
            if(glyph==u(ram,0x54f+party)){
                int resolved=u(ram,0x554+party);
                if(resolved>=4||(u(ram,0x549)&63)!=0||(u(ram,0x580+resolved*0x48)&1)!=0)return -1;
                glyph=u(ram,0x54f+resolved);
            }
        }
        int any=0;for(int n=1;n<8;n++)any|=u(bank,at+n);return any==0?-1:glyph;
    }
    private static boolean npc(byte[] bank,int index){
        int at=0x200+index*32,slot=u(bank,at+15)&15,owner=u(bank,0x620+slot);
        return (u(bank,at+15)&128)!=0&&(u(bank,at+6)&128)==0&&(u(bank,at+7)&48)==0&&
            (owner&128)!=0&&(owner&31)==index&&((owner>>5)&3)==(u(bank,at+7)&3);
    }
    private boolean npc(DragonWarriorIIIState.Snapshot state,byte[] bank,int index){
        if(npc(bank,index))return true;
        int at=0x200+index*32,slot=u(bank,at+15)&15,owner=u(bank,0x620+slot),glyph=u(bank,at+4);
        if((u(bank,at+15)&128)==0||(u(bank,at+6)&128)!=0||(u(bank,at+7)&48)!=0||
            (owner&128)==0||((owner>>5)&3)!=(u(bank,at+7)&3)||specialActor(glyph))return false;
        Group group=group(index,word(bank,at+2),word(bank,at),slot*8,u(bank,at+6),glyph,false);
        if(group==null)return false;
        // The draw record owns the allocated slot. A retained cache owner index can differ.
        // Accept that visible case only when the complete native producer pose is present.
        int visible=0;
        for(Piece piece:group.pieces){
            int x=piece.x-state.cameraX,y=piece.y-state.cameraY;
            if(x+8<=0||x>=160||y+16<=0||y>=144)continue;
            visible++;if(find(state.rawActors,piece,state.cameraX,state.cameraY)<0)return false;
        }
        return visible>0;
    }
    private static int effectGlyph(DragonWarriorIIIState.Snapshot state){
        byte[] effect=state.wramBanks[5],ram=state.ram;
        if(u(effect,0x6a0)!=1||u(effect,0x6a9)!=120||word(effect,0x6ac)!=0x6cbe)return -1;
        int type=u(effect,0x6a3),glyph;
        if(type==2&&word(effect,0x6aa)==0x6b88)glyph=0xad;
        else if(type==1&&word(effect,0x6aa)==0x6ab3){
            glyph=u(ram,0x228);if(glyph!=0x96&&glyph!=0x97)return -1;
            int pointer=0x4000+(glyph&31)*512,bank=0x42+(glyph>>5);
            if(u(ram,0xda0)!=(pointer>>8)||u(ram,0xda1)!=(pointer&255)||u(ram,0xda2)!=0x87||
                u(ram,0xda3)!=0x80||u(ram,0xda4)!=bank||u(ram,0xda5)!=1||u(ram,0xda6)!=7||u(ram,0xda7)!=0)return -1;
        }else return -1;
        int count=u(ram,0x180);if(count>16)return -1;
        for(int n=0;n<count;n++){
            int at=0x181+n*8,destination=(u(ram,at+2)<<8)|u(ram,at+3),length=(u(ram,at+6)+1)*16;
            if(u(ram,at+5)==1&&destination<0x8800&&destination+length>0x8780)return -1;
        }
        for(DragonWarriorIIIState.Actor actor:state.rawActors)
            if(actor.height==16&&actor.bank==1&&(actor.tile&248)==120)return glyph;
        return -1;
    }
    private static void source(int[] slots,int slot,int glyph,int direction){
        int offset=glyph*512+direction*128;
        if(slots[slot]==-1)slots[slot]=offset;
        else if(slots[slot]!=offset)slots[slot]=-2;
    }
    /** Gambatte does not expose VRAM bank 1; reproduce only original, bound cache slots. */
    public synchronized byte[] bank1Tiles(DragonWarriorIIIState.Snapshot state){
        if(state!=null&&state.vram1.length==8192)return state.vram1;
        prepare(state);return cachedBank1;
    }
    public synchronized List<DragonWarriorIIIState.Actor> actors(DragonWarriorIIIState.Snapshot state){
        prepare(state);return cachedActors;
    }
    /** An offscreen NPC has no hardware cache slot; its part comes from the native ROM pose. */
    public synchronized byte[] actorTiles(DragonWarriorIIIState.Snapshot state,DragonWarriorIIIState.Actor actor){
        prepare(state);Integer offset=originalParts.get(actor.index);
        return offset==null?null:Arrays.copyOfRange(graphics,offset,offset+32);
    }
    static boolean roomVisible(DragonWarriorIIIState.Snapshot state,int x,int y){
        if(x<0||y<0||x>=state.widthTiles*16||y>=state.heightTiles*16)return false;
        if(u(state.ram,0xcb1)==1)return true;
        // Original 0:1CDF uses the current room, independently of VRAM residency.
        int at=(y>>4)*state.widthTiles+(x>>4),region=(u(state.wramBanks[1],at)&30)>>1;
        if(region==15)return true;
        if((u(state.ram,0xcee)&1)!=0&&region!=0)region=1;
        return region==u(state.ram,0xc89);
    }
    static boolean whollyOffscreen(Group group,DragonWarriorIIIState.Snapshot state){
        for(Piece piece:group.pieces){int x=piece.x-state.cameraX,y=piece.y-state.cameraY;if(x+8>0&&x<160&&y+16>0&&y<144)return false;}
        return true;
    }
    private void prepare(DragonWarriorIIIState.Snapshot state){
        if(cachedState==state&&cachedBank1!=null)return;
        cachedState=state;cachedBank1=new byte[8192];originalParts=new HashMap<>();
        cachedActors=state==null?Collections.<DragonWarriorIIIState.Actor>emptyList():state.rawActors;
        if(state!=null&&state.scene){
            if(sceneObjects.length==1216)System.arraycopy(sceneObjects,0,cachedBank1,0,1216);
            List<DragonWarriorIIIState.Actor> result=new ArrayList<>(state.rawActors.size());
            for(DragonWarriorIIIState.Actor raw:state.rawActors){
                boolean player=state.scenePlayerKnown&&raw.index<2;
                result.add(new DragonWarriorIIIState.Actor(raw.index,raw.rawY,raw.rawX,raw.tile,raw.flags,raw.height,
                    raw.screenX,raw.screenY,raw.worldX,raw.worldY,raw.nativeActor||player,player));
            }
            cachedActors=Collections.unmodifiableList(result);return;
        }
        if(!supported||!nativeField(state))return;
        byte[] ram=state.ram,b5=state.wramBanks[5],b7=state.wramBanks[7];
        int[] slots=new int[16];for(int n=0;n<16;n++)slots[n]=-1;
        for(int n=0;n<16;n++){
            int glyph=scriptGlyph(ram,b7,n);if(glyph<0)continue;
            int at=0x600+n*16;source(slots,n,glyph,u(b7,at+7)&3);
        }
        int count=u(b5,0x632);
        if(normalActors(ram)&&count<=32)for(int n=0;n<count;n++)if(npc(state,b5,n)){
            int at=0x200+n*32;source(slots,u(b5,at+15)&15,u(b5,at+4),u(b5,at+7)&3);
        }
        int effect=effectGlyph(state);if(effect>=0)source(slots,15,effect,0);
        for(int slot=0;slot<16;slot++)if(slots[slot]>=0)
            System.arraycopy(graphics,slots[slot],cachedBank1,slot*128,128);
        if((u(state.high,0x40)&4)==0)return;
        List<Group> groups=new ArrayList<>();
        int leaderSlot=u(ram,0x554),leaderGlyph=leaderSlot<4?u(ram,0xdd6+leaderSlot):-1;
        for(int n=0;n<16;n++){
            int glyph=scriptGlyph(ram,b7,n);if(glyph<0||slots[n]<0)continue;
            int at=0x600+n*16,x=word(b7,at+4),y=word(b7,at+2);
            boolean player=glyph==leaderGlyph&&x+8==state.x&&y+16==state.y;
            Group group=group(100+n,x,y,n*8,u(b7,at+6),glyph,player);
            if(group!=null)groups.add(group);
        }
        if(normalActors(ram)){
            if(count<=32)for(int n=0;n<count;n++)if(npc(state,b5,n)){
                int at=0x200+n*32,slot=u(b5,at+15)&15;
                if(slots[slot]<0)continue;
                int glyph=u(b5,at+4);if(specialActor(glyph))continue;
                Group group=group(n,word(b5,at+2),word(b5,at),slot*8,u(b5,at+6),glyph,false);
                if(group!=null)groups.add(group);
            }
            if((u(ram,0x54e)&128)==0&&leaderSlot<4&&u(ram,0x553)>0){
                int pose=(u(ram,0xdb4)&3)*2+(u(ram,0xdba)&1);
                Group leader=new Group(200,state.x-8,state.y-16,true);
                int flags=u(attributes,leaderGlyph),tile=leaderSlot*32+pose*4;
                leader.pieces.add(new Piece(state.x-8,state.y-16,tile,flags));
                leader.pieces.add(new Piece(state.x,state.y-16,tile+2,flags));groups.add(leader);
            }
        }
        List<DragonWarriorIIIState.Actor> result=new ArrayList<>(state.rawActors);
        boolean[] owned=new boolean[state.rawActors.size()];
        List<Group> offscreen=new ArrayList<>();
        for(Group group:groups){
            boolean matched=true;int visible=0;
            for(Piece piece:group.pieces){
                int sx=piece.x-state.cameraX,sy=piece.y-state.cameraY;
                if(sx+8<=0||sx>=160||sy+16<=0||sy>=144)continue;
                visible++;if(find(state.rawActors,piece,state.cameraX,state.cameraY)<0){matched=false;break;}
            }
            if(visible>0){
                if(!matched)continue;
                for(Piece piece:group.pieces){
                    int at=find(result,piece,state.cameraX,state.cameraY);if(at<0)continue;
                    owned[at]=true;
                    DragonWarriorIIIState.Actor raw=result.get(at);
                    result.set(at,new DragonWarriorIIIState.Actor(raw.index,raw.rawY,raw.rawX,raw.tile,raw.flags,raw.height,
                        raw.screenX,raw.screenY,raw.worldX,raw.worldY,true,group.player));
                }
            }else if(!state.world&&group.id>=100&&group.id<200)offscreen.add(group);
        }
        boolean coherent=true;for(boolean known:owned)coherent&=known;
        if(coherent)for(Group group:offscreen){
            int part=0;
            for(Piece piece:group.pieces){
                if(findWorld(result,piece)>=0){part++;continue;}
                int sx=piece.x-state.cameraX,sy=piece.y-state.cameraY;
                result.add(new DragonWarriorIIIState.Actor(40+group.id*4+part,(sy+16)&255,(sx+8)&255,piece.tile,piece.flags,16,
                    sx,sy,piece.x,piece.y,true,group.player));part++;
            }
        }
        if(normalActors(ram)&&!state.world&&count<=32)for(int n=0;n<count;n++){
            int at=0x200+n*32,glyph=u(b5,at+4),pose=u(b5,at+6),direction=u(b5,at+7);
            if((pose&128)!=0||(direction&48)!=0||glyph==0x81||specialActor(glyph))continue;
            int x=word(b5,at+2),y=word(b5,at);if(!roomVisible(state,x,y))continue;
            int base=(u(b5,at+15)&15)*8;
            Group group=group(n,x,y,base,pose,glyph,false);
            if(group==null)continue;
            boolean matched=true;
            for(Piece piece:group.pieces){int sx=piece.x-state.cameraX,sy=piece.y-state.cameraY;
                if(sx+8>0&&sx<160&&sy+16>0&&sy<144&&find(state.rawActors,piece,state.cameraX,state.cameraY)<0){matched=false;break;}
            }
            if(!matched)continue;
            int part=0,source=glyph*512+(direction&3)*128;
            for(Piece piece:group.pieces){
                int sx=piece.x-state.cameraX,sy=piece.y-state.cameraY;
                if(sx+8>0&&sx<160&&sy+16>0&&sy<144){part++;continue;}
                int index=40+n*4+part,offset=source+(piece.tile-base)*16;
                if(offset<0||offset+32>graphics.length){part++;continue;}
                if(findWorld(result,piece)>=0){part++;continue;}
                result.add(new DragonWarriorIIIState.Actor(index,(sy+16)&255,(sx+8)&255,piece.tile,piece.flags,16,sx,sy,piece.x,piece.y,true,false));
                originalParts.put(index,offset);part++;
            }
        }
        // Unmatched hardware pieces remain intact; an unknown piece is never declared to be UI.
        cachedActors=Collections.unmodifiableList(result);
    }
    private static boolean specialActor(int glyph){
        if(glyph<0x80||glyph>=0x90)return false;
        return (glyph>=0x82&&glyph<=0x8a)||glyph==0x8d;
    }
    private Group group(int id,int x,int y,int tile,int pose,int glyph,boolean player){
        if(glyph==0x81)return null;
        Group group=new Group(id,x,y,player);
        if(glyph==0x2f){
            int[] ys={-16,0,-16,0},xs=pose==0?new int[]{0,0,8,8}:new int[]{8,8,0,0};
            int[] ts=pose==0?new int[]{0,4,0,4}:new int[]{2,6,2,6},flags={15,14,47,46};
            for(int n=0;n<4;n++)group.pieces.add(new Piece(x+xs[n],y+ys[n],tile+ts[n],flags[n]));
        }else{
            if(pose>1)return null;
            int flags=u(attributes,glyph)|8;
            group.pieces.add(new Piece(x,y,tile+pose*4,flags));
            group.pieces.add(new Piece(x+8,y,tile+pose*4+2,flags));
        }
        return group;
    }
    private static int find(List<DragonWarriorIIIState.Actor> actors,Piece piece,int cameraX,int cameraY){
        for(int n=0;n<actors.size();n++){
            DragonWarriorIIIState.Actor actor=actors.get(n);
            if(actor.index<40&&actor.height==16&&actor.screenX==piece.x-cameraX&&actor.screenY==piece.y-cameraY&&
                actor.tile==piece.tile&&actor.flags==piece.flags)return n;
        }
        return -1;
    }
    private static int findWorld(List<DragonWarriorIIIState.Actor> actors,Piece piece){
        for(int n=0;n<actors.size();n++){
            DragonWarriorIIIState.Actor actor=actors.get(n);
            if(actor.height==16&&actor.worldX==piece.x&&actor.worldY==piece.y&&actor.tile==piece.tile&&actor.flags==piece.flags)return n;
        }
        return -1;
    }
    private static final class Group {
        final int id,x,y;final boolean player;final List<Piece> pieces=new ArrayList<>();
        Group(int id,int x,int y,boolean player){this.id=id;this.x=x;this.y=y;this.player=player;}
    }
    private static final class Piece {
        final int x,y,tile,flags;
        Piece(int x,int y,int tile,int flags){this.x=x;this.y=y;this.tile=tile;this.flags=flags;}
    }
}
