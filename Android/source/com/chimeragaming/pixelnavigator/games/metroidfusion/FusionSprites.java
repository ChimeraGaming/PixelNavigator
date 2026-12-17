package com.chimeragaming.pixelnavigator.games.metroidfusion;

import android.graphics.*;
import org.json.*;
import java.util.*;

/** Composes native 2D OBJ tiles using the game's live OAM frame and palette. */
public final class FusionSprites {
    private final Map<Long,int[]> frames=new HashMap<>();
    private final Map<Long,long[]> animations=new HashMap<>();
    private final NavigableMap<Long,byte[]> samusGraphics=new TreeMap<>();
    private final Map<Integer,long[]> particles=new HashMap<>();
    private final Map<String,byte[]> roomPalettes=new HashMap<>();
    private final Definition[] primary,secondary;
    private final Map<String,Cached> cache=new LinkedHashMap<String,Cached>(64,.75f,true) {
        @Override protected boolean removeEldestEntry(Map.Entry<String,Cached> entry){return size()>256;}
    };
    public FusionSprites(JSONObject catalog) throws Exception {
        JSONObject values=catalog.getJSONObject("frames");Iterator<String> keys=values.keys();
        while(keys.hasNext()) {String key=keys.next();JSONArray source=values.getJSONArray(key);int[] parts=new int[source.length()*3];
            for(int i=0;i<source.length();i++)for(int j=0;j<3;j++)parts[i*3+j]=source.getJSONArray(i).getInt(j);
            frames.put(Long.parseLong(key),parts);}
        values=catalog.getJSONObject("animations");keys=values.keys();
        while(keys.hasNext()) {String key=keys.next();JSONArray source=values.getJSONArray(key);long[] pointers=new long[source.length()];
            for(int i=0;i<pointers.length;i++)pointers[i]=source.getLong(i);animations.put(Long.parseLong(key),pointers);}
        primary=definitions(catalog.getJSONArray("primary"));secondary=definitions(catalog.getJSONArray("secondary"));
        values=catalog.getJSONObject("samusGraphics");keys=values.keys();
        while(keys.hasNext()){String key=keys.next();samusGraphics.put(Long.parseLong(key),android.util.Base64.decode(values.getString(key),android.util.Base64.DEFAULT));}
        values=catalog.getJSONObject("particles");keys=values.keys();
        while(keys.hasNext()){String key=keys.next();JSONArray array=values.getJSONArray(key);long[] tables=new long[array.length()];for(int n=0;n<tables.length;n++)tables[n]=array.getLong(n);particles.put(Integer.parseInt(key),tables);}
        values=catalog.getJSONObject("roomPalettes");keys=values.keys();
        while(keys.hasNext()){String key=keys.next();roomPalettes.put(key,android.util.Base64.decode(values.getString(key),android.util.Base64.DEFAULT));}
    }
    public byte[] backgroundPalette(int area,int room){return roomPalettes.get(area+":"+room);}
    private static Definition[] definitions(JSONArray source) throws Exception {
        Definition[] result=new Definition[source.length()];for(int i=0;i<result.length;i++) {JSONObject value=source.getJSONObject(i);
            result[i]=new Definition(value.getString("name"),value.getInt("maxHp"),value.getInt("damage"),value.getInt("weakness"));}return result;
    }
    public List<Drawing> compose(FusionEntities.Snapshot state) {
        List<Drawing> result=new ArrayList<>();
        for(FusionEntities.Actor actor:state.actors) {
            if((actor.status&0x2004)!=0) continue;
            long[] animation=animations.get(actor.table);if(animation==null || actor.frame>=animation.length)continue;
            Definition[] definitions=(actor.properties&128)!=0?secondary:primary;
            if(actor.id>=definitions.length)continue;Definition definition=definitions[actor.id];
            boolean item=(actor.spritesetProperties&0xf0)==0x20 || (actor.hp==0 && definition.name.contains("X Parasite"))
                || ((actor.properties&128)==0 && (definition.name.endsWith("Ability") || (definition.name.contains("Core X") && definition.maxHp==1)));
            boolean enemy=!item && actor.hp>0 && definition.maxHp>0 && definition.weakness>0;
            List<Piece> pieces=new ArrayList<>();add(pieces,frames.get(animation[actor.frame]),0,0,actor.gfxSlot*64,
                actor.gfxSlot+actor.paletteRow,(actor.status&64)!=0,(actor.status&256)!=0,actor.status,actor.scaling,actor.rotation);
            Drawing drawing=image(state,pieces,actor.x,actor.y,actor.slot,enemy?actor.hp:0,
                enemy?Math.max(definition.maxHp,actor.hp):0,item,false,definition.name,actor.status,actor.scaling,actor.rotation);
            if(drawing!=null)result.add(drawing);
        }
        List<Piece> hero=new ArrayList<>();
        int sx=0,sy=2;
        if(state.pose>=12 && state.pose<=15) {if(state.slope!=0)sy+=2;}
        else if((state.slope&0x30)!=0) {sx=(state.slope&0x10)!=0?2:-2;sy++;}
        if((state.armFlags&0x2000)!=0)add(hero,frames.get(state.arm),sx,sy,0,0,false,false);
        add(hero,frames.get(state.body),sx,sy,0,0,false,false);
        if((state.armFlags&0x1000)!=0)add(hero,frames.get(state.arm),sx,sy,0,0,false,false);
        Drawing player=image(state,hero,state.x,state.y,-1,0,0,false,true,"Samus",0,256,0);
        if(player!=null)result.add(player);
        for(FusionEntities.Effect effect:state.effects) {
            long pointer=effect.table;
            if(effect.name.equals("Particle")) {long[] tables=particles.get(effect.type);if(tables==null || tables.length==0)continue;pointer=tables[effect.stage>=2?tables.length-1:0];}
            if(effect.frame>=0){long[] animation=animations.get(pointer);if(animation==null || effect.frame>=animation.length)continue;pointer=animation[effect.frame];}
            List<Piece> pieces=new ArrayList<>();add(pieces,frames.get(pointer),0,0,0,effect.palette,effect.flipX,effect.flipY);
            Drawing drawing=image(state,pieces,effect.x,effect.y,-2,0,0,false,false,effect.name,0,256,0);if(drawing!=null)result.add(drawing);
        }
        return result;
    }
    private static final int[][] WIDTH={{8,16,32,64},{16,32,32,64},{8,8,16,32}};
    private static final int[][] HEIGHT={{8,16,32,64},{8,8,16,32},{16,32,32,64}};
    private static void add(List<Piece> parts,int[] frame,int offsetX,int offsetY,int tileOffset,int paletteOffset,boolean flipX,boolean flipY) {
        add(parts,frame,offsetX,offsetY,tileOffset,paletteOffset,flipX,flipY,0,256,0);
    }
    private static void add(List<Piece> parts,int[] frame,int offsetX,int offsetY,int tileOffset,int paletteOffset,boolean flipX,boolean flipY,int status,int scaling,int rotation) {
        if(frame==null)return;
        boolean whole=(status&8)!=0,affine=whole || (status&128)!=0,doubleSize=affine && (status&0x4000)!=0;
        double angle=rotation*Math.PI/128,cos=Math.cos(angle),sin=Math.sin(angle),factor=scaling/256.0;
        if(affine && scaling==0)return;
        for(int i=0;i<frame.length;i+=3) {
            int a=frame[i],b=frame[i+1],c=frame[i+2],shape=a>>>14,size=b>>>14;
            if(shape>2)continue;
            int width=WIDTH[shape][size],height=HEIGHT[shape][size],x=(b&511),y=(a&255);
            if(x>=256)x-=512;if(y>=128)y-=256;
            boolean hx=(b&0x1000)!=0,hy=(b&0x2000)!=0;
            if(!whole){if(flipX){x=-x-width;hx=!hx;}if(flipY){y=-y-height;hy=!hy;}}
            if(whole) {
                double cx=(x+width/2.0)*factor,cy=(y+height/2.0)*factor;
                x=(int)Math.floor(cx*cos-cy*sin)-width*(doubleSize?1:0)-width/2*(doubleSize?0:1);
                y=(int)Math.floor(cx*sin+cy*cos)-height*(doubleSize?1:0)-height/2*(doubleSize?0:1);
                // The game's whole-sprite matrices use each piece's original horizontal flip.
                hy=false;
            } else if(affine){hx=flipX;hy=false;}
            parts.add(new Piece(x+offsetX,y+offsetY,width,height,(c&1023)+tileOffset,((c>>>12)+paletteOffset)&15,hx,hy,
                affine,doubleSize,cos,sin,factor));
        }
    }
    private Drawing image(FusionEntities.Snapshot state,List<Piece> pieces,float x,float y,int slot,int hp,int maxHp,
            boolean item,boolean player,String name,int status,int scaling,int rotation) {
        if(pieces.isEmpty())return null;
        int left=512,top=512,right=-512,bottom=-512;
        for(Piece piece:pieces){left=Math.min(left,piece.x);top=Math.min(top,piece.y);right=Math.max(right,piece.x+piece.outputWidth);bottom=Math.max(bottom,piece.y+piece.outputHeight);}
        int width=right-left,height=bottom-top;if(width<1 || height<1 || width>512 || height>512)return null;
        byte[] graphics=state.graphics;
        if(player) {
            graphics=graphics.clone();int[] offsets={4,12,20,28,44,52},tiles={0,32,20,52,64,96};
            // These are the exact original DMA sources selected with the captured OAM pose.
            // Reading OBJ VRAM later can otherwise mix two body/cannon animation frames.
            for(int n=0;n<offsets.length;n++) {
                int at=offsets[n],length=FusionEntities.half(state.samusInfo,at+4);long pointer=FusionEntities.word(state.samusInfo,at);
                if(length==0)continue;Map.Entry<Long,byte[]> block=samusGraphics.floorEntry(pointer);
                if(block==null)continue;int start=(int)(pointer-block.getKey());
                if(start>=0 && start+length<=block.getValue().length && tiles[n]*32+length<=graphics.length)
                    System.arraycopy(block.getValue(),start,graphics,tiles[n]*32,length);
            }
        }
        int[] pixels=new int[width*height];
        // Lower numbered OBJ pieces have priority over later pieces.
        for(int index=pieces.size()-1;index>=0;index--) {
            Piece p=pieces.get(index);
            for(int py=0;py<p.outputHeight;py++)for(int px=0;px<p.outputWidth;px++) {
                int tx=px,ty=py;
                if(p.affine) {
                    double dx=px-p.outputWidth/2.0,dy=py-p.outputHeight/2.0;
                    double sourceX=(p.cos*dx+p.sin*dy)/p.factor,sourceY=(-p.sin*dx+p.cos*dy)/p.factor;
                    if(p.flipX)sourceX=-sourceX;
                    tx=(int)Math.floor(sourceX+p.width/2.0);ty=(int)Math.floor(sourceY+p.height/2.0);
                    if(tx<0 || tx>=p.width || ty<0 || ty>=p.height)continue;
                } else {tx=p.flipX?p.width-1-px:px;ty=p.flipY?p.height-1-py:py;}
                int address=((p.tile+(ty/8)*32+tx/8)&1023)*32+(ty&7)*4+(tx&7)/2;
                int color=(graphics[address]>>((tx&1)*4))&15;if(color==0)continue;
                int raw=FusionEntities.half(state.palette,(p.palette*16+color)*2);
                pixels[(p.y-top+py)*width+p.x-left+px]=Color.rgb((raw&31)*255/31,((raw>>5)&31)*255/31,((raw>>10)&31)*255/31);
            }
        }
        int visibleTop=height;
        outer:for(int row=0;row<height;row++)for(int col=0;col<width;col++)if((pixels[row*width+col]>>>24)!=0){visibleTop=row;break outer;}
        if(visibleTop==height)return null;
        String key=width+":"+height+":"+Arrays.hashCode(pixels);Cached cached=cache.get(key);
        if(cached==null || !Arrays.equals(cached.pixels,pixels)) {
            cached=new Cached(pixels,Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888));cache.put(key,cached);
        }
        return new Drawing(cached.image,x,y,left,top,visibleTop,slot,hp,maxHp,item,player,name,status,scaling,rotation);
    }
    private static final class Cached {
        final int[] pixels;final Bitmap image;Cached(int[] pixels,Bitmap image){this.pixels=pixels;this.image=image;}
    }
    private static final class Piece {
        final int x,y,width,height,outputWidth,outputHeight,tile,palette;final boolean flipX,flipY,affine;
        final double cos,sin,factor;
        Piece(int x,int y,int width,int height,int tile,int palette,boolean flipX,boolean flipY,boolean affine,boolean doubleSize,double cos,double sin,double factor){
            this.x=x;this.y=y;this.width=width;this.height=height;this.outputWidth=width*(doubleSize?2:1);this.outputHeight=height*(doubleSize?2:1);
            this.tile=tile;this.palette=palette;this.flipX=flipX;this.flipY=flipY;this.affine=affine;this.cos=cos;this.sin=sin;this.factor=factor;
        }
    }
    private static final class Definition {
        final String name;final int maxHp,damage,weakness;
        Definition(String name,int maxHp,int damage,int weakness){this.name=name;this.maxHp=maxHp;this.damage=damage;this.weakness=weakness;}
    }
    public static final class Drawing {
        public final Bitmap image;public final float x,y;public final int left,top,visibleTop,slot,hp,maxHp,status,scaling,rotation;
        public final boolean item,player;public final String name;
        Drawing(Bitmap image,float x,float y,int left,int top,int visibleTop,int slot,int hp,int maxHp,boolean item,boolean player,String name,int status,int scaling,int rotation) {
            this.image=image;this.x=x;this.y=y;this.left=left;this.top=top;this.visibleTop=visibleTop;this.slot=slot;this.hp=hp;this.maxHp=maxHp;
            this.item=item;this.player=player;this.name=name;this.status=status;this.scaling=scaling;this.rotation=rotation;
        }
    }
}
