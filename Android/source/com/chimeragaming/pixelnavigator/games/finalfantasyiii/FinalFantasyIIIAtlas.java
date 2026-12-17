package com.chimeragaming.pixelnavigator.games.finalfantasyiii;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Rect;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Cartridge-native FFIII layouts, tiles, palettes and mutable field cells. */
public final class FinalFantasyIIIAtlas {
    public static final String ROOT="games/final_fantasy_iii_nes/";
    private final Context context;
    private final JSONObject[] maps=new JSONObject[512],worldOneMaps=new JSONObject[256],worlds=new JSONObject[5];
    private final LinkedHashMap<String,byte[]> files=new LinkedHashMap<String,byte[]>(8,.75f,true){
        protected boolean removeEldestEntry(java.util.Map.Entry<String,byte[]> entry){return size()>10;}
    };
    private MapImage current;
    private byte[] previousGraphics,previousPalette,previousFlags,previousDynamic;
    private static final int[] COLORS={0x666666,0x002a88,0x1412a7,0x3b00a4,0x5c007e,0x6e0040,0x6c0600,0x561d00,0x333500,0x0b4800,0x005200,0x004f08,0x00404d,0x000000,0x000000,0x000000,0xadadad,0x155fd9,0x4240ff,0x7527fe,0xa01acc,0xb71e7b,0xb53120,0x994e00,0x6b6d00,0x388700,0x0c9300,0x008f32,0x007c8d,0x000000,0x000000,0x000000,0xfffeff,0x64b0ff,0x9290ff,0xc676ff,0xf36aff,0xfe6ecc,0xfe8170,0xea9e22,0xbcbe00,0x88d800,0x5ce430,0x45e082,0x48cdde,0x4f4f4f,0x000000,0x000000,0xfffeff,0xc0dfff,0xd3d2ff,0xe8c8ff,0xfbc2ff,0xfec4ea,0xfeccc5,0xf7d8a5,0xe4e594,0xcfef96,0xbdf4ab,0xb3f3cc,0xb5ebf2,0xb8b8b8,0x000000,0x000000};
    public static int color(int index){return 0xff000000|COLORS[index&63];}
    public FinalFantasyIIIAtlas(Context context)throws Exception{
        Context application=context.getApplicationContext();this.context=application==null?context:application;
        JSONObject catalog=new JSONObject(new String(bytes("maps/catalog.json"),StandardCharsets.UTF_8));
        if(catalog.getInt("schema")!=1||!"final_fantasy_iii_nes".equals(catalog.getString("game")))throw new IOException("Unsupported Final Fantasy III map pack");
        JSONArray entries=catalog.getJSONArray("maps");for(int n=0;n<entries.length();n++){JSONObject m=entries.getJSONObject(n);maps[m.getInt("id")]=m;}
        entries=catalog.getJSONArray("world1Maps");for(int n=0;n<entries.length();n++){JSONObject m=entries.getJSONObject(n);worldOneMaps[m.getInt("id")]=m;}
        entries=catalog.getJSONArray("worlds");for(int n=0;n<entries.length();n++){JSONObject m=entries.getJSONObject(n);worlds[m.getInt("id")]=m;}
    }
    byte[] bytes(String path)throws IOException{
        byte[] old=files.get(path);if(old!=null)return old;
        try(InputStream in=GameAssetOpener.open(context.getAssets(),ROOT+path);ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];int read;while((read=in.read(buffer))!=-1)out.write(buffer,0,read);
            byte[] value=out.toByteArray();files.put(path,value);return value;
        }
    }
    static int u(byte[] b,int at){return at>=0&&at<b.length?b[at]&255:0;}
    static int normalTile(int tile){
        if(tile<128)return tile;
        if(tile<0xc0)return 0x70+((tile-0x80)>>4);
        if(tile<0xd0)return 0x74+((tile-0xc0)>>2);
        if(tile<0xe0)return 0x7c;
        if(tile<0xf0)return 0x78+((tile-0xe0)>>2);
        return 0x60+((tile-0xf0)>>2);
    }
    /** Reject a foreign field layout sampled while a map header is changing. */
    static boolean compatible(byte[] expected,byte[] live){
        if(expected.length!=live.length)return false;
        for(int i=0;i<expected.length;i++){
            int original=u(expected,i),actual=normalTile(u(live,i));
            if(actual==original)continue;
            if(original==0x7c&&actual==0x7d)continue;
            if(original>=0x70&&original<=0x71&&actual==0x7e)continue;
            if((original==0x5b||original==0x5c)&&actual==original+2)continue;
            return false;
        }
        return true;
    }
    static int waterPair(byte[] buffer,int at,boolean left){
        int word=u(buffer,at)|(u(buffer,at+1)<<8);
        return left?((word<<1)|(word>>>15))&65535:((word>>>1)|(word<<15))&65535;
    }
    /** Native 3A:858F and 3D:B7F9 update one pair of scanlines at a time.
     * The work buffer rotates after the last scanline. Rows not copied yet
     * still use that buffer's inverse rotation from the preceding cycle.
     */
    static byte[] backgroundGraphics(byte[] source,FinalFantasyIIIState.Snapshot state){
        byte[] graphics=Arrays.copyOfRange(source,648,4744);int horizontal=u(state.ram,0x6d),vertical=u(state.ram,0x6e);
        int phase=horizontal&15,count=(phase*11)&15,written=0;
        for(int n=1;n<=count;n++)written|=1<<((n*3)&15);
        if(state.world&&state.worldId>=4){
            for(int row=0;row<16;row++){
                int at=0x1f00+row*2;
                int value=(written&(1<<row))!=0||(horizontal&16)!=0?u(state.sram,at)|(u(state.sram,at+1)<<8):waterPair(state.sram,at,(vertical&4)==0);
                int address=(row<8?0x800:0x900)+8+(row&7);graphics[address]=(byte)value;graphics[address+16]=(byte)(value>>>8);
            }
        }else{
            if((horizontal&128)!=0)for(int row=0;row<16;row++){
                int at=0x1f00+row*2;
                int value=(written&(1<<row))!=0||(horizontal&16)!=0?u(state.sram,at)|(u(state.sram,at+1)<<8):waterPair(state.sram,at,true);
                int address=0x220+(row/8)*32+(row&7);graphics[address]=(byte)value;graphics[address+16]=(byte)(value>>>8);
            }
            if((vertical&128)!=0){
                int last=(vertical&15)/2;
                for(int row=0;row<8;row++){
                    int at=0x1f20+(((row>0&&row<=last)||(vertical&16)!=0)?row:(row+1)&7)*2;
                    graphics[0x260+row]=state.sram[at];graphics[0x270+row]=state.sram[at+1];
                }
            }
        }
        return graphics;
    }
    public synchronized MapImage map(FinalFantasyIIIState.Snapshot state)throws Exception{
        int id=state.mapId+(state.worldId>=2?256:0);
        JSONObject data=state.world?(state.worldId>=0&&state.worldId<5?worlds[state.worldId]:null):(state.worldId==1?worldOneMaps[state.mapId]:(id>=0&&id<512?maps[id]:null));
        if(data==null)return null;
        String key=data.getString("key");boolean fresh=current==null||!key.equals(current.key);
        byte[] original=bytes(data.getString("layout")),source=bytes(data.getString("source"));
        boolean world=state.world;int graphicsLength=4096;
        if(source.length!=8+512+128+graphicsLength+16||source[0]!='F'||source[1]!='3'||source[2]!=(world?'W':'B')||source[3]!='G'||u(source,4)!=1)throw new IOException("Incomplete native FFIII map dictionary");
        byte[] cells=original;
        if(!world&&state.sram.length>=0x1800){
            byte[] live=Arrays.copyOfRange(state.sram,0x1400,0x1800);
            if(!compatible(original,live))return null;cells=live;
        }
        byte[] palette=Arrays.copyOfRange(state.ram,0x3c0,0x3d0);
        // The field buffer preserves event palette changes; PPU fades use a separate buffer.
        for(byte value:palette)if((value&255)>=64)return null;
        byte[] flags=Arrays.copyOfRange(state.sram,0x40,0x80);
        byte[] graphics=backgroundGraphics(source,state);
        byte[] dynamic=world?Arrays.copyOfRange(state.sram,0x2e,0x2f):new byte[0];
        byte[] properties=Arrays.copyOfRange(state.ram,0x400,0x500);
        boolean sameCells=!fresh&&Arrays.equals(current.cells,cells),sameProperties=!fresh&&Arrays.equals(current.properties,properties);
        boolean samePalette=!fresh&&Arrays.equals(previousPalette,palette),sameGraphics=!fresh&&Arrays.equals(previousGraphics,graphics);
        boolean sameFlags=!fresh&&Arrays.equals(previousFlags,flags),sameDynamic=!fresh&&Arrays.equals(previousDynamic,dynamic);
        if(sameCells&&sameProperties&&samePalette&&sameGraphics&&sameFlags&&sameDynamic)return current;
        boolean[] changedChr=new boolean[256];
        if(!sameGraphics)for(int chr=0;chr<256;chr++)for(int b=0;b<16;b++)if(fresh||graphics[chr*16+b]!=previousGraphics[chr*16+b]){changedChr[chr]=true;break;}
        int[][] pixels=fresh?new int[256][]:current.pixels.clone();byte[][] masks=fresh?new byte[256][]:current.masks.clone();Bitmap[] tiles=fresh?new Bitmap[256]:current.tiles.clone();
        for(int raw=0;raw<256;raw++){
            int tile=world?(raw&127):normalTile(raw);
            if(!world&&raw==0x7d)tile=0x7d;
            int bank=world&&tile>=64?256:0,local=world?tile&63:tile,n=world?64:128;
            int paletteId=u(source,8+512+tile)&3;
            if(world&&state.worldId==3){
                int bits=u(state.sram,0x2e);
                if(tile>=64&&tile<=67&&(bits&(2<<(tile-64)))!=0){tile=0;local=0;bank=0;paletteId=u(source,8+512)&3;}
                if(tile==74&&(bits&32)!=0){tile=3;local=3;bank=0;paletteId=u(source,8+512+3)&3;}
            }
            boolean changed=fresh||!samePalette||(!sameDynamic&&world&&state.worldId==3&&((raw&127)>=64&&(raw&127)<=67||(raw&127)==74));
            if(!changed)for(int q=0;q<4;q++)if(changedChr[u(source,8+bank+local+q*n)]){changed=true;break;}
            if(!changed)continue;
            int[] p=new int[256];byte[] mask=new byte[256];
            for(int q=0;q<4;q++){
                int chr=u(source,8+bank+local+q*n),glyph=chr*16;
                for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                    int c=((u(graphics,glyph+y)>>(7-x))&1)|(((u(graphics,glyph+y+8)>>(7-x))&1)<<1);
                    int dest=((q>>1)*8+y)*16+(q&1)*8+x;
                    p[dest]=color(u(palette,c==0?0:paletteId*4+c));mask[dest]=(byte)(c==0?0:1);
                }
            }
            boolean samePixels=!fresh&&Arrays.equals(current.pixels[raw],p);
            pixels[raw]=samePixels?current.pixels[raw]:p;masks[raw]=!fresh&&Arrays.equals(current.masks[raw],mask)?current.masks[raw]:mask;
            tiles[raw]=samePixels?current.tiles[raw]:Bitmap.createBitmap(p,16,16,Bitmap.Config.ARGB_8888);
        }
        int width=data.getInt("width"),height=data.getInt("height");
        Bitmap image=fresh?Bitmap.createBitmap(1,1,Bitmap.Config.ARGB_8888):current.image;
        List<Chest> chests;
        if(sameFlags)chests=current.chests;
        else{chests=new ArrayList<>();JSONArray rawChests=data.getJSONArray("chests");
            for(int n=0;n<rawChests.length();n++){JSONObject c=rawChests.getJSONObject(n);chests.add(new Chest(c,state));}}
        RectF[] components=sameCells&&sameProperties?current.components:new RectF[1024];
        current=new MapImage(key,data.getString("name"),width,height,image,world,chests,cells,tiles,pixels,masks,properties,components);
        previousGraphics=graphics;previousPalette=palette;previousFlags=flags;previousDynamic=dynamic;return current;
    }
    public static final class Chest{
        public final int tileX,tileY,x,y,id,slot,itemId;public final String label;public final boolean collected;
        Chest(JSONObject data,FinalFantasyIIIState.Snapshot state)throws Exception{
            tileX=data.getInt("tileX");tileY=data.getInt("tileY");x=tileX*16+8;y=tileY*16+8;id=data.getInt("id");slot=data.getInt("slot");itemId=data.getInt("itemId");label=data.optString("label","Treasure chest");
            int flags=0x40+(state.worldId==0?0:32)+(id>>3);collected=(u(state.sram,flags)&(1<<(id&7)))==0;
        }
        public boolean pulse(){return true;}
    }
    public static final class MapImage{
        public final String key,name;public final int width,height;public final Bitmap image;public final boolean world;public final List<Chest> chests;
        private final byte[] cells,properties;private final Bitmap[] tiles;private final int[][] pixels;private final byte[][] masks;private final RectF[] components;
        MapImage(String key,String name,int width,int height,Bitmap image,boolean world,List<Chest> chests,byte[] cells,Bitmap[] tiles,int[][] pixels,byte[][] masks,byte[] properties,RectF[] components){this.components=components;this.properties=properties;this.key=key;this.name=name;this.width=width;this.height=height;this.image=image;this.world=world;this.chests=Collections.unmodifiableList(chests);this.cells=cells;this.tiles=tiles;this.pixels=pixels;this.masks=masks;}
        public boolean opaque(int x,int y){
            if(world){x=Math.floorMod(x,width);y=Math.floorMod(y,height);}else if(x<0||y<0||x>=width||y>=height)return false;
            int tile=u(cells,(y/16)*(width/16)+x/16);return masks[tile][(y&15)*16+(x&15)]!=0;
        }
        public int maskAt(int x,int y){return opaque(x,y)?1:0;}
        public synchronized RectF bounds(int x,int y){
            if(world)return new RectF(0,0,width,height);
            int sx=x/16,sy=y/16;if(sx<0||sy<0||sx>=32||sy>=32)return new RectF(0,0,width,height);
            int start=sy*32+sx;if(components[start]!=null)return new RectF(components[start]);
            if((u(properties,u(cells,start))&3)==3)return new RectF(0,0,width,height);
            int[] queue=new int[1024];boolean[] visited=new boolean[1024];int head=0,tail=1,left=sx,right=sx,top=sy,bottom=sy;queue[0]=start;visited[start]=true;
            while(head<tail){int cell=queue[head++],cx=cell%32,cy=cell/32;left=Math.min(left,cx);right=Math.max(right,cx);top=Math.min(top,cy);bottom=Math.max(bottom,cy);
                for(int d=0;d<4;d++){int nx=cx+(d==0?-1:d==1?1:0),ny=cy+(d==2?-1:d==3?1:0);if(nx<0||ny<0||nx>=32||ny>=32)continue;int next=ny*32+nx;if(visited[next]||(u(properties,u(cells,next))&3)==3)continue;visited[next]=true;queue[tail++]=next;}
            }
            RectF bounds=new RectF(Math.max(0,left-2)*16,Math.max(0,top-2)*16,Math.min(32,right+3)*16,Math.min(32,bottom+3)*16);
            for(int i=0;i<tail;i++)components[queue[i]]=bounds;return new RectF(bounds);
        }
        public void drawWorld(Canvas canvas,float panX,float panY,float scale,int viewportWidth,int viewportHeight){if(world)draw(canvas,panX,panY,scale,viewportWidth,viewportHeight);}
        public void draw(Canvas canvas,float panX,float panY,float scale,int viewportWidth,int viewportHeight){
            if(scale<=0)return;int left=(int)Math.floor(-panX/(16*scale)),top=(int)Math.floor(-panY/(16*scale)),right=(int)Math.ceil((viewportWidth-panX)/(16*scale)),bottom=(int)Math.ceil((viewportHeight-panY)/(16*scale));
            Rect clip=canvas.getClipBounds();
            left=Math.max(left,(int)Math.floor((clip.left-panX)/(16*scale)));top=Math.max(top,(int)Math.floor((clip.top-panY)/(16*scale)));
            right=Math.min(right,(int)Math.ceil((clip.right-panX)/(16*scale)));bottom=Math.min(bottom,(int)Math.ceil((clip.bottom-panY)/(16*scale)));
            Paint paint=new Paint();paint.setFilterBitmap(false);RectF dest=new RectF();int cols=width/16,rows=height/16;
            if(!world){left=Math.max(0,left);top=Math.max(0,top);right=Math.min(cols,right);bottom=Math.min(rows,bottom);}
            for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){int tid=u(cells,Math.floorMod(y,rows)*cols+Math.floorMod(x,cols));dest.set(panX+x*16*scale,panY+y*16*scale,panX+(x+1)*16*scale,panY+(y+1)*16*scale);canvas.drawBitmap(tiles[tid],null,dest,paint);}
        }
        /** Explicit export only. Normal tracking renders only visible native cells. */
        public Bitmap previewImage(){
            int[] output=new int[width*height];int cols=width/16;
            for(int i=0;i<cells.length;i++){int x=i%cols*16,y=i/cols*16;int[] p=pixels[u(cells,i)];for(int row=0;row<16;row++)System.arraycopy(p,row*16,output,(y+row)*width+x,16);}
            return Bitmap.createBitmap(output,width,height,Bitmap.Config.ARGB_8888);
        }
    }
}
