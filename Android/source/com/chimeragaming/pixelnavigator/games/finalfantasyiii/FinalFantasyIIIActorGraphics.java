package com.chimeragaming.pixelnavigator.games.finalfantasyiii;

import android.content.Context;
import android.graphics.Bitmap;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.DataInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Replays the original sprite tables against native actor records, including offscreen NPCs. */
public final class FinalFantasyIIIActorGraphics {
    final byte[] characters,npcHalf,npcQuarter,npcGraphics,npcAnimation,layouts,vehicles;
    final LinkedHashMap<String,Sprite> cache=new LinkedHashMap<String,Sprite>(128,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Sprite> entry){return size()>256;}
    };
    public FinalFantasyIIIActorGraphics(Context context)throws IOException{
        try(DataInputStream input=new DataInputStream(GameAssetOpener.open(context.getAssets(),"games/final_fantasy_iii_nes/actors/actor-data.bin"))){
            byte[] magic=new byte[8];input.readFully(magic);
            if(!Arrays.equals(magic,new byte[]{'P','N','F','F','3','A','1',0})||input.readInt()!=7)throw new IOException("Invalid sprite package");
            characters=section(input,0x4000);npcHalf=section(input,0xc00);npcQuarter=section(input,0x1000);
            npcGraphics=section(input,0x200);npcAnimation=section(input,0x100);layouts=section(input,0xee);vehicles=section(input,0x2000);
            if(input.read()!=-1)throw new IOException("Invalid sprite package length");
        }
    }
    static byte[] section(DataInputStream input,int size)throws IOException{
        if(input.readInt()!=size)throw new IOException("Invalid sprite section");byte[] data=new byte[size];input.readFully(data);return data;
    }
    static int u(byte[] data,int at){return data[at]&255;}
    byte[] slice(byte[] data,int start,int count){return start<0||start+count>data.length?null:Arrays.copyOfRange(data,start,start+count);}
    byte[] character(int id){return slice(characters,id*256,256);}
    byte[] npc(int id){
        if(id<64)return character(id);
        byte[] source;int offset,size;
        if(id<0x58){source=npcHalf;offset=(id-0x40)*128;size=128;}
        else{source=npcQuarter;offset=(id-0x58)*64;size=64;}
        byte[] data=slice(source,offset,size);if(data==null)return null;
        byte[] expanded=new byte[256];for(int i=0;i<256;i++)expanded[i]=data[i%size];return expanded;
    }
    int direction(int facing){return facing>=0&&facing<16?u(layouts,facing):0;}
    byte[] layout(int pointer){return slice(layouts,pointer-0xdc1a,8);}
    byte[] npcLayout(int pointer){return slice(npcAnimation,pointer-0xb41a,8);}
    int[] colors(FinalFantasyIIIState.Snapshot state){
        int[] result=new int[16];for(int n=0;n<16;n++)result[n]=FinalFantasyIIIAtlas.color(u(state.palette,16+n));return result;
    }
    Sprite sprite(String key,byte[] graphics,byte[] parts,int tileOffset,int priority,int[] palette){
        if(graphics==null||parts==null)return null;
        String id=key+":"+Arrays.hashCode(parts)+":"+tileOffset+":"+priority+":"+Arrays.hashCode(palette);Sprite known=cache.get(id);if(known!=null)return known;
        int[] pixels=new int[256];boolean[] behind=new boolean[256];boolean mask=false;
        for(int part=0;part<4;part++){
            int tile=(u(parts,part*2)+tileOffset)&15,flags=u(parts,part*2+1);
            boolean lower=(part&1)!=0;
            if((lower&&(priority&0x24)!=0)||(!lower&&(priority&0x14)!=0))flags^=0x20;
            int ox=(part>>1)*8,oy=(part&1)*8;
            for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                int px=(flags&64)!=0?7-x:x,py=(flags&128)!=0?7-y:y,offset=tile*16+py;
                int color=((u(graphics,offset)>>(7-px))&1)|(((u(graphics,offset+8)>>(7-px))&1)<<1);
                if(color==0)continue;int at=(oy+y)*16+ox+x;pixels[at]=palette[(flags&3)*4+color];
                if((flags&32)!=0){behind[at]=true;mask=true;}
            }
        }
        Sprite value=new Sprite(Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888),pixels,behind,mask);cache.put(id,value);return value;
    }
    void add(List<Drawing> out,Sprite sprite,int x,int y,FinalFantasyIIIAtlas.MapImage map){
        if(sprite==null)return;
        Bitmap image=sprite.image;
        if(sprite.mask&&!map.world){
            int[] pixels=sprite.pixels.clone();boolean changed=false;
            for(int n=0;n<256;n++)if(sprite.behind[n]&&map.opaque(x+(n&15),y+(n>>4))){pixels[n]=0;changed=true;}
            if(changed)image=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);
        }
        out.add(new Drawing(image,x,y));
    }
    public List<Drawing> compose(FinalFantasyIIIAtlas.MapImage map,FinalFantasyIIIState.Snapshot state){
        if(state==null||!state.field)return Collections.emptyList();
        if(state.world)return world(map,state);
        int[] palette=colors(state);List<Drawing> out=new ArrayList<>();
        // OAM priority is first actor wins. The native producer reverses NPC
        // order on odd frames; render in the opposite order for Canvas.
        List<FinalFantasyIIIState.Actor> actors=state.actors;
        for(int n=0;n<actors.size();n++){
            int index=(state.frame&1)==0?actors.size()-1-n:n;
            FinalFantasyIIIState.Actor actor=actors.get(index);int frame=0,clock=0,type=actor.movement&0xf0;
            if(type==0)frame=((actor.subX|actor.subY)<<1)&8;
            else if(type==0xc0||type==0xe0){clock=state.frame>>1;frame=clock&8;}
            else if((type&0xc0)==0x40){clock=state.frame;frame=clock&8;}
            else if(type==0xd0||type==0xf0){clock=state.frame<<1;frame=clock&8;}
            int pointer=actor.animation+frame+actor.palette,offset=0;
            if((actor.movement&0x50)==0x50&&(clock&16)!=0)offset=-8;
            if((actor.interaction&128)!=0){
                pointer=0xb41a+actor.palette;
                if(state.direction==1)pointer+=16;
                else if(state.direction==4)pointer+=48;
                else if(state.direction==8)pointer+=32;
                offset=0;frame=0;
            }
            int graphics=u(npcGraphics,(state.worldId>=2?256:0)+actor.graphicsId);
            int priority=u(state.sram,0x1101+actor.index*16);
            Sprite image=sprite("n"+graphics,npc(graphics),npcLayout(pointer),offset,priority,palette);
            // B1F1 subtracts one before the tile/camera calculation; OAM's
            // Y coordinate and B20D then place the image three pixels above the tile.
            int x=actor.x,y=actor.y-3;
            if(frame!=0&&type==0){if(actor.subY!=0)x--;else y--;}
            add(out,image,x,y,map);
        }
        guest(out,map,state,palette);
        if(state.playerVisible){
            int frame=(u(state.ram,0x35)|u(state.ram,0x36))&8,offset=direction(state.direction)+frame;
            if((u(state.sram,0x2f)&64)!=0)offset=direction(new int[]{1,4,2,8}[(state.frame>>3)&3]);
            Sprite image=sprite("p"+state.job(),character(state.job()),layout(0xdc2a+offset),0,u(state.ram,0x43),palette);
            int x=state.x-8,y=state.y-11;
            if(frame!=0){if(u(state.ram,0x36)!=0)x--;else y--;}
            add(out,image,x,y,map);
        }
        return Collections.unmodifiableList(out);
    }
    void guest(List<Drawing> out,FinalFantasyIIIAtlas.MapImage map,FinalFantasyIIIState.Snapshot state,int[] palette){
        int guest=u(state.sram,0xb);if(guest==0||(u(state.ram,0x7e)&0xc0)!=0)return;
        int all=u(state.sram,0x102)&u(state.sram,0x142)&u(state.sram,0x182)&u(state.sram,0x1c2),id;
        if(guest!=4&&(all&32)!=0)id=22;
        else if(guest!=4&&(all&8)!=0)id=23;
        else{
            id=guest-1;if(id>=3)id--;if(id<0||id>=8)return;id+=24;
        }
        int frame=(u(state.ram,0x13)|u(state.ram,0x14))&8;
        int offset=guest==4?0x30:direction(u(state.ram,0xa7))+frame;
        byte[] graphics=guest==4?shadow():character(id);
        Sprite image=sprite("g"+(guest==4?"shadow":id),graphics,layout(0xdc6a+offset),0,u(state.ram,0xa8),palette);
        int x=u(state.ram,0xac)*16+u(state.ram,0x13),y=u(state.ram,0xad)*16+u(state.ram,0x14)-4;
        if(frame!=0){if(u(state.ram,0x13)!=0)y--;else x--;}
        add(out,image,x,y,map);
    }
    byte[] shadow(){
        // The normal map loader clears the first two guest tiles and copies
        // the original shadow glyph into the following two tiles.
        byte[] out=new byte[256];byte[] glyph=slice(npcQuarter,0x780,32);if(glyph!=null)System.arraycopy(glyph,0,out,32,32);return out;
    }
    List<Drawing> world(FinalFantasyIIIAtlas.MapImage map,FinalFantasyIIIState.Snapshot state){
        int[] palette=colors(state);byte[] ppu=new byte[4096],player=character(state.job());
        if(player!=null)System.arraycopy(player,0,ppu,0,256);
        int guest=u(state.sram,0xb),guestId=guest-1;if(guestId>=3)guestId--;
        byte[] guestGraphics=guest==4?shadow():guestId>=0?character(24+guestId):null;
        if(guestGraphics!=null)System.arraycopy(guestGraphics,0,ppu,256,256);
        System.arraycopy(vehicles,0x800,ppu,0x200,0x600);
        // Cid's airship and Nautilus replace the same native tile window.
        if((u(state.sram,0x20)&64)!=0)System.arraycopy(vehicles,0xe00,ppu,0x680,0x180);
        if((u(state.sram,0x20)&1)!=0)System.arraycopy(vehicles,0xf80,ppu,0x680,0x180);
        System.arraycopy(vehicles,0x700,ppu,0x800,0x100);
        System.arraycopy(vehicles,0x1e80,ppu,0x900,0x80);
        System.arraycopy(vehicles,0x1900,ppu,0x980,0x80);
        System.arraycopy(vehicles,0x1a80,ppu,0xc00,0x400);
        if(state.worldId>=2){
            System.arraycopy(vehicles,0x1980,ppu,0xa00,0x100);System.arraycopy(vehicles,0x1f00,ppu,0xb00,0x100);
        }else{
            int base=(u(state.sram,0x20)&12)==0?0x1500:0x1700;System.arraycopy(vehicles,base,ppu,0xa00,0x200);
        }
        List<Drawing> out=new ArrayList<>();
        for(int n=63;n>=0;n--){
            int at=0x200+n*4,sy=u(state.ram,at),tile=u(state.ram,at+1),flags=u(state.ram,at+2),sx=u(state.ram,at+3);
            if(sy>=239)continue;
            byte[] one=slice(ppu,tile*16,16);if(one==null)continue;
            String key="w"+tile+":"+Arrays.hashCode(one)+":"+flags+":"+Arrays.hashCode(palette);
            Sprite image=cache.get(key);
            if(image==null){
                int[] pixels=new int[64];for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                    int px=(flags&64)!=0?7-x:x,py=(flags&128)!=0?7-y:y;
                    int color=((u(one,py)>>(7-px))&1)|(((u(one,py+8)>>(7-px))&1)<<1);
                    if(color!=0)pixels[y*8+x]=palette[(flags&3)*4+color];
                }
                image=new Sprite(Bitmap.createBitmap(pixels,8,8,Bitmap.Config.ARGB_8888),pixels,new boolean[64],false);cache.put(key,image);
            }
            int x=(state.cameraX+sx)&4095,y=(state.cameraY+sy+1)&4095;
            Bitmap bitmap=image.image;
            if((flags&32)!=0){
                int[] pixels=image.pixels.clone();boolean changed=false;
                for(int i=0;i<64;i++)if(pixels[i]!=0&&map.opaque(x+(i&7),y+(i>>3))){pixels[i]=0;changed=true;}
                if(changed)bitmap=Bitmap.createBitmap(pixels,8,8,Bitmap.Config.ARGB_8888);
            }
            out.add(new Drawing(bitmap,x,y));
        }
        return Collections.unmodifiableList(out);
    }
    static final class Sprite{
        final Bitmap image;final int[] pixels;final boolean[] behind;final boolean mask;
        Sprite(Bitmap image,int[] pixels,boolean[] behind,boolean mask){this.image=image;this.pixels=pixels;this.behind=behind;this.mask=mask;}
    }
    public static final class Drawing{
        public final Bitmap image;public final int x,y;
        Drawing(Bitmap image,int x,int y){this.image=image;this.x=x;this.y=y;}
    }
}
