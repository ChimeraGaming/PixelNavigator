package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import java.util.ArrayDeque;
import java.util.Arrays;

/** The cartridge's sector, metatile and SNES-format sprite tables. */
public final class Bof1GbaMap {
    public final int[] layout, attributes, definitions;
    private int[] worldTiles;
    private Bof1GbaState.Snapshot worldState;
    /** Preserve native tile replacements made by story scripts while the world camera moves. */
    public boolean captureWorld(Bof1GbaState.Snapshot state){
        if(state.map!=0||state.battle)return false;
        boolean changed=false;
        if(worldTiles==null){worldTiles=new int[1024*1024];Arrays.fill(worldTiles,-1);}
        if(worldState!=null&&(!Arrays.equals(worldState.flags,state.flags)||!Arrays.equals(worldState.treasureFlags,state.treasureFlags)
            ||!Arrays.equals(worldState.grid,state.grid)||!Arrays.equals(worldState.low,state.low)
            ||!Arrays.equals(worldState.patches,state.patches)||!Arrays.equals(worldState.changes,state.changes))){changed=true;Arrays.fill(worldTiles,-1);}
        worldState=state;
        int originX=displayOrigin(state.cameraX,Bof1GbaState.half(state.io,24));
        int originY=displayOrigin(state.cameraY,Bof1GbaState.half(state.io,26));
        int startX=(4-(originX&7)+8)&7,startY=(4-(originY&7)+8)&7,palette=state.globals[0x1e8c]&15;
        for(int y=startY;y<164;y+=8)for(int x=startX;x<244;x+=8){
            int wx=(originX+x)&8191,wy=(originY+y)&8191;
            int word=nativeWord(state,2,x,y),upper=nativeWord(state,0,x,y);
            boolean front=(upper&1023)!=0;if(front)word=upper;
            if((word&1023)>=992)continue;
            int original=tile(state,wx,wy),converted=(original&1023)|((original&0xc000)>>4)|(((((original>>10)&7)+palette)&15)<<12);
            int key=(wy>>3)*1024+(wx>>3);
            if(word==converted&&front==((original&8192)!=0)){if(worldTiles[key]!=-1){worldTiles[key]=-1;changed=true;}continue;}
            int replacement=(word&1023)|((word&0xc00)<<4)|((((word>>12)-palette)&7)<<10)|(front?8192:0);
            if(worldTiles[key]!=replacement){worldTiles[key]=replacement;changed=true;}
        }
        return changed;
    }
    private static int nativeWord(Bof1GbaState.Snapshot state,int bg,int x,int y){
        int control=Bof1GbaState.half(state.io,8+bg*2),width=(control&16384)!=0?512:256,height=(control&32768)!=0?512:256;
        int px=(x+Bof1GbaState.half(state.io,16+bg*4))%width,py=(y+Bof1GbaState.half(state.io,18+bg*4))%height;
        int at=((control>>8)&31)*2048+(px/256+(py/256)*(width/256))*2048+((py/8%32)*32+px/8%32)*2;
        return Bof1GbaState.half(state.tilemaps,at);
    }
    public Bof1GbaMap(byte[] data) {
        int count=Bof1GbaState.half(data,0),cells=Bof1GbaState.half(data,2);
        if(data.length!=4+count*2+cells*2+8192+1024)throw new IllegalArgumentException("Invalid map bank");
        layout=new int[count];attributes=new int[cells];definitions=new int[4096];
        int at=4;
        for(int i=0;i<count;i++,at+=2)layout[i]=Bof1GbaState.half(data,at);
        for(int i=0;i<cells;i++,at+=2)attributes[i]=Bof1GbaState.half(data,at);
        for(int i=0;i<4096;i++,at+=2)definitions[i]=Bof1GbaState.half(data,at);
    }
    public int tile(Bof1GbaState.Snapshot s,int x,int y) {
        x&=8191;y&=65535;
        int sector=s.grid[(y>>8)*32+(x>>8)]&255;
        int index=sector*64+((x&224)>>5)+((y&224)>>2);
        if(index>=layout.length)return 0;
        int low=s.type==4||s.globals[0x1dec]!=0?0:s.low[index];
        int cell=(layout[index]&1023)|((low|s.patches[index]|s.changes[index])&255)<<8;
        cell+=((x&16)>>4)|((y&16)>>3);
        if(cell>=attributes.length)return 0;
        int definition=attributes[cell]*4+((x&8)>>3)+((y&8)>>2);
        return definition<definitions.length?definitions[definition]:0;
    }
    public Bounds bounds(Bof1GbaState.Snapshot s) {
        // World actors and the native camera wrap both coordinates with 0x1fff.
        if(s.type==0&&s.bank==0)return new Bounds(0,0,8192,8192);
        int start=(s.y>>8)*32+((s.x&8191)>>8),minX=start%32,maxX=minX,minY=start/32,maxY=minY;
        boolean[] visited=new boolean[8192];ArrayDeque<Integer> queue=new ArrayDeque<>();
        visited[start]=true;queue.add(start);
        while(!queue.isEmpty()) {
            int current=queue.remove(),x=current%32,y=current/32;
            minX=Math.min(minX,x);maxX=Math.max(maxX,x);minY=Math.min(minY,y);maxY=Math.max(maxY,y);
            for(int next:new int[]{x>0?current-1:-1,x<15?current+1:-1,y>0?current-32:-1,y<255?current+32:-1}) {
                if(next<0||next>=8192||visited[next]||next%32>15)continue;
                int sector=s.grid[next]&255;
                if(sector==0||sector*64>=layout.length)continue;
                visited[next]=true;queue.add(next);
            }
        }
        return new Bounds(minX*256,minY*256,(maxX-minX+1)*256,(maxY-minY+1)*256);
    }
    public Raster render(Bof1GbaState.Snapshot s,Bounds bounds) {
        return render(s,bounds,animatedTiles(s));
    }
    public int[] animatedTiles(Bof1GbaState.Snapshot s) {
        int[] remap=new int[32];for(int i=0;i<32;i++)remap[i]=992+i;
        int camX=Bof1GbaState.half(s.globals,0xe2)+8,camY=Bof1GbaState.half(s.globals,0xe6)+32;
        int dx=(Bof1GbaState.half(s.globals,0x132)-Bof1GbaState.half(s.globals,0xe2))&8191;
        int dy=(Bof1GbaState.half(s.globals,0x136)-Bof1GbaState.half(s.globals,0xe6))&65535;
        for(int layer=0;layer<2;layer++) {
            if(layer==1&&(s.globals[0x176]&255)==0)continue;
            // RAM and display registers can be sampled on adjacent game frames.
            // Sample tile centers, using the displayed scroll phase, so walking
            // cannot mistake a neighboring sign tile for an animation frame.
            int reference=layer+2;
            int originX=camX+(layer==1?dx:0),originY=camY+(layer==1?dy:0);
            originX=displayOrigin(originX,Bof1GbaState.half(s.io,16+reference*4));
            originY=displayOrigin(originY,Bof1GbaState.half(s.io,18+reference*4));
            int startX=(4-(originX&7)+8)&7,startY=(4-(originY&7)+8)&7;
            for(int y=startY;y<160;y+=8)for(int x=startX;x<240;x+=8) {
                int original=tile(s,originX+x,originY+y);
                if((original&1023)<992)continue;
                int bg=(original&8192)!=0?layer:layer+2,control=Bof1GbaState.half(s.io,8+bg*2);
                int width=(control&16384)!=0?512:256,height=(control&32768)!=0?512:256;
                int px=(x+Bof1GbaState.half(s.io,16+bg*4))%width,py=(y+Bof1GbaState.half(s.io,18+bg*4))%height;
                int at=((control>>8)&31)*2048+(px/256+(py/256)*(width/256))*2048+((py/8%32)*32+px/8%32)*2;
                if(at+2>s.tilemaps.length)continue;
                int nativeWord=Bof1GbaState.half(s.tilemaps,at);
                int palette=(((original>>10)&7)+(s.globals[0x1e8c]&15))&15;
                int converted=((original&0xc000)>>4)|(palette<<12);
                if((nativeWord&0xfc00)==converted&&(nativeWord&1023)>=992)remap[(original&1023)-992]=nativeWord&1023;
            }
        }
        return remap;
    }
    private static int displayOrigin(int world,int scroll){return world+((scroll-world+128)&255)-128;}
    public Raster render(Bof1GbaState.Snapshot s,Bounds bounds,int[] animated) {
        return render(s,bounds,animated,new Treasure[0],new int[0]);
    }
    public Raster render(Bof1GbaState.Snapshot s,Bounds bounds,int[] animated,Treasure[] treasures,int[] opened) {
        captureWorld(s);
        int step=1;while(Math.max(bounds.width,bounds.height)/step>2048)step*=2;
        int width=bounds.width/step,height=bounds.height/step;
        int[] back=new int[width*height],front=new int[back.length],colors=colors(s.palette);
        Arrays.fill(back,colors[0]);
        boolean secondary=(s.globals[0x176]&255)!=0;
        int dx=(Bof1GbaState.half(s.globals,0x132)-Bof1GbaState.half(s.globals,0xe2))&8191;
        int dy=(Bof1GbaState.half(s.globals,0x136)-Bof1GbaState.half(s.globals,0xe6))&65535;
        int palette=s.globals[0x1e8c]&15;
        for(int y=0;y<bounds.height;y+=8)for(int x=0;x<bounds.width;x+=8) {
            int primary=tile(s,bounds.x+x,bounds.y+y);
            if(s.map==0&&worldTiles!=null){int replacement=worldTiles[(((bounds.y+y)&8191)>>3)*1024+(((bounds.x+x)&8191)>>3)];if(replacement>=0)primary=replacement;}
            int sx=bounds.x+x+dx,sy=bounds.y+y+dy;
            if((s.type==0||s.type==3)&&Bof1GbaState.half(s.globals,0x168)==0x1000){
                // Native BG1 setup repeats its aligned 256-pixel sector for these map types.
                sx=(Bof1GbaState.half(s.globals,0x132)&~255)+(sx&255);
                sy=(Bof1GbaState.half(s.globals,0x136)&~255)+(sy&255);
            }
            int second=secondary?tile(s,sx,sy):0;
            if((primary&1023)>=992)primary=(primary&~1023)|animated[(primary&1023)-992];
            if((second&1023)>=992)second=(second&~1023)|animated[(second&1023)-992];
            int openedWord=-1;
            if(opened.length==4)for(Treasure treasure:treasures){
                int tx=bounds.x+x-treasure.x,ty=bounds.y+y-treasure.y;
                if(treasure.openedTiles&&tx>=0&&tx<16&&ty>=0&&ty<16&&s.treasureCollected(treasure.flagByte,treasure.flagBit)){
                    openedWord=opened[(ty/8)*2+tx/8];break;
                }
            }
            if(openedWord>=0){
                // The native chest queue writes final GBA tile words to the primary lower layer.
                int sourcePalette=(openedWord>>12)&7;
                primary=(openedWord&1023)|((openedWord&0xc00)<<4)|(sourcePalette<<10);
            }
            for(int py=0;py<8;py+=step)for(int px=0;px<8;px+=step) {
                int out=(y+py)/step*width+(x+px)/step;
                if(secondary) {
                    int color=pixel(s.tiles,colors,second,px,py,palette);
                    if(color!=0){if((second&8192)!=0)front[out]=color;else back[out]=color;}
                }
                int color=pixel(s.tiles,colors,primary,px,py,openedWord>=0?(openedWord>>12)&8:palette);
                if(color!=0){if(openedWord<0&&(primary&8192)!=0)front[out]=color;else back[out]=color;}
            }
        }
        return new Raster(bounds,width,height,back,front);
    }
    public static int[] colors(byte[] palette) {
        int[] colors=new int[512];
        for(int i=0;i<colors.length;i++) {
            int value=Bof1GbaState.half(palette,i*2),r=value&31,g=(value>>5)&31,b=(value>>10)&31;
            colors[i]=0xff000000|((r*255/31)<<16)|((g*255/31)<<8)|(b*255/31);
        }
        return colors;
    }
    private static int pixel(byte[] tiles,int[] colors,int word,int x,int y,int palette) {
        if((word&16384)!=0)x=7-x;if((word&32768)!=0)y=7-y;
        int at=(word&1023)*32+y*4+x/2;
        int value=((tiles[at]&255)>>((x&1)*4))&15;
        return value==0?0:colors[((((word>>10)&7)+palette)&15)*16+value];
    }
    public static Sprite sprite(Bof1GbaState.Snapshot s,Bof1GbaState.Actor actor,byte[] templates) {
        int offset=actor.frame+((actor.transform&128)!=0?65536:0)+((actor.transform&192)==192?131072:0);
        if(offset+actor.count*4>templates.length)return null;
        int left=128,top=128,right=-128,bottom=-128;
        for(int i=0;i<actor.count;i++) {
            int at=offset+i*4,word=(Bof1GbaState.half(templates,at+2)+actor.tile)&65535;
            int size=(word&4096)!=0?16:8,x=templates[at+1],y=templates[at];
            if(actor.flip)x=-x-size;
            left=Math.min(left,x);top=Math.min(top,y);right=Math.max(right,x+size);bottom=Math.max(bottom,y+size);
        }
        int width=right-left,height=bottom-top;
        if(width<=0||height<=0||width>256||height>256)return null;
        int[] pixels=new int[width*height],colors=colors(s.palette);
        // Earlier pieces have the lower OAM index and cover later pieces.
        for(int i=actor.count-1;i>=0;i--) {
            int at=offset+i*4,word=(Bof1GbaState.half(templates,at+2)+actor.tile)&65535;
            int size=(word&4096)!=0?16:8,tile=(word&15)|((word&496)<<1);
            int x=templates[at+1],y=templates[at]-top;
            if(actor.flip){x=-x-size;word^=16384;}x-=left;
            for(int py=0;py<size;py++)for(int px=0;px<size;px++) {
                int sx=(word&16384)!=0?size-1-px:px,sy=(word&32768)!=0?size-1-py:py;
                int address=((tile+sx/8+(sy/8)*32)&1023)*32+(sy&7)*4+(sx&7)/2;
                int nibble=((s.sprites[address]&255)>>((sx&1)*4))&15;
                if(nibble!=0)pixels[(y+py)*width+x+px]=colors[256+actor.palette*16+nibble];
            }
        }
        return new Sprite(left,top,width,height,pixels);
    }
    public static final class Bounds {
        public final int x,y,width,height;
        public Bounds(int x,int y,int width,int height){this.x=x;this.y=y;this.width=width;this.height=height;}
        public boolean contains(int x,int y){return x>=this.x&&y>=this.y&&x<this.x+width&&y<this.y+height;}
    }
    public static final class Raster {
        public final Bounds bounds;public final int width,height;public final int[] back,front;
        Raster(Bounds bounds,int width,int height,int[] back,int[] front){this.bounds=bounds;this.width=width;this.height=height;this.back=back;this.front=front;}
    }
    public static final class Sprite {
        public final int x,y,width,height;public final int[] pixels;
        Sprite(int x,int y,int width,int height,int[] pixels){this.x=x;this.y=y;this.width=width;this.height=height;this.pixels=pixels;}
    }
    public static final class Treasure {
        public final int x,y,flagByte,flagBit,width;public final boolean openedTiles;
        public Treasure(int x,int y,int flagByte,int flagBit,boolean wide,boolean openedTiles){this.x=x;this.y=y;this.flagByte=flagByte;this.flagBit=flagBit;this.width=wide?32:16;this.openedTiles=openedTiles;}
    }
}
