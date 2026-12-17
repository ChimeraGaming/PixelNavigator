package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.content.Context;
import android.graphics.*;
import java.io.*;
import java.lang.reflect.Method;
import java.util.*;

/** Draw the visible native field actors using their current animation records. */
public final class Bof4FieldActors {
    private static final int PARTY_BASE=0x83800;
    private static volatile State state;
    private static byte[] partyBank,partyDirectory;
    private static String partyArea;
    private static final Map<String,Source> sources=new LinkedHashMap<String,Source>(3,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Source> e){return size()>3;}
    };
    private static final Map<String,Sprite> sprites=new LinkedHashMap<String,Sprite>(96,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Sprite> e){return size()>96;}
    };
    private static final Paint paint=new Paint();
    private static final Paint pickupPaint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Map<Integer,byte[]> atlases=new HashMap<>();
    private static final class State {
        final String area;final byte[] npcs,party,palette,bank;final int selected;
        State(String a,byte[] n,byte[] p,byte[] c,byte[] b,int s){area=a;npcs=n;party=p;palette=c;bank=b;selected=s;}
    }
    private static final class Source {byte[] animations,palette,metadata;short[] vram=new short[512*1024];Map<Integer,Prop> props=new HashMap<>();}
    private static final class Prop {Bitmap image;float x,y,scale,margin;}
    public static final class Sprite {
        public final Bitmap image;public final int left,top;
        Sprite(Bitmap b,int x,int y){image=b;left=x;top=y;}
    }
    private static int half(byte[] b,int a){return(b[a]&255)|((b[a+1]&255)<<8);}
    private static int word(byte[] b,int a){return half(b,a)|(half(b,a+2)<<16);}
    private static int address(byte[] b,int a){return word(b,a)&0x1fffff;}
    private static String area(int id){int group=id&0xfc00;String p=group==0x400?"D":group==0x800?"E":group==0x1000?"M":group==0x200?"S":null;return p==null?null:String.format(Locale.US,"%s%03d",p,id&0x3ff);}
    public static void update(Object client) {
        try {
            Map<Long,byte[]> reads=Bof4BattleSupport.batch(client,new long[]{0x11c944,0x1172b0,0x116fb0,0x38200,PARTY_BASE,0x1172af,0x1381bc},new int[]{4,6400,756,1536,16,1,18});
            byte[] field=reads.get(0x11c944L),npcs=reads.get(0x1172b0L),party=reads.get(0x116fb0L),palette=reads.get(0x38200L),directory=reads.get((long)PARTY_BASE),selector=reads.get(0x1172afL);
            if(field==null||npcs==null||party==null||palette==null||directory==null||selector==null)return;
            String area=area(half(field,0));if(area==null||area.equals("E005")){state=null;return;}
            Bof4FieldMap.update(reads.get(0x1381bcL));
            if(partyBank==null||!Arrays.equals(directory,partyDirectory)||!area.equals(partyArea)) {
                int length=0x100000-PARTY_BASE,count=(length+16383)/16384;
                long[] addresses=new long[count];int[] sizes=new int[count];
                for(int i=0;i<count;i++){addresses[i]=PARTY_BASE+i*16384;sizes[i]=Math.min(16384,length-i*16384);}
                Map<Long,byte[]> pages=Bof4BattleSupport.batch(client,addresses,sizes);byte[] bank=new byte[length];
                for(int i=0;i<count;i++){byte[] page=pages.get(addresses[i]);if(page==null||page.length!=sizes[i])return;System.arraycopy(page,0,bank,i*16384,page.length);}
                partyBank=bank;partyDirectory=directory;partyArea=area;
                synchronized(Bof4FieldActors.class){sprites.clear();atlases.clear();}
            }
            state=new State(area,npcs,party,palette,partyBank,selector[0]&255);
        }catch(Exception ignored){}
    }
    private static int readInt(InputStream in)throws IOException {byte[] b=read(in,4);return word(b,0);}
    private static byte[] read(InputStream in,int size)throws IOException {
        if(size<0||size>1048576)throw new IOException("Invalid actor bank length");byte[] b=new byte[size];int at=0;
        while(at<size){int n=in.read(b,at,size-at);if(n<0)throw new EOFException();at+=n;}return b;
    }
    private static byte[] unpack(byte[] data,int base) {
        int length=word(data,base);if(length<0||length>131072)throw new IllegalArgumentException();
        byte[] result=new byte[length],ring=new byte[512];int in=base+4,out=0,write=494,control=0;
        while(out<length){control>>>=1;if((control&256)==0)control=(data[in++]&255)|0xff00;
            if((control&1)!=0){byte value=data[in++];result[out++]=value;ring[write]=value;write=(write+1)&511;}
            else {int low=data[in++]&255,high=data[in++]&255,offset=low|((high&240)<<4),count=(high&15)+3;
                for(int i=0;i<count;i++){byte value=ring[(offset+i)&511];if(out>=length)throw new IllegalArgumentException();result[out++]=value;ring[write]=value;write=(write+1)&511;}}
        }
        if(out!=length)throw new IllegalArgumentException();return result;
    }
    private static Source source(Context context,String area)throws Exception {
        Source source=sources.get(area);if(source!=null)return source;
        try(InputStream in=Bof4MapAssets.open(context,"actors/"+area+".bin")) {
            if(!Arrays.equals(read(in,4),new byte[]{66,79,70,50}))throw new IOException("Invalid actor bank");
            source=new Source();source.animations=read(in,readInt(in));source.palette=read(in,readInt(in));source.metadata=read(in,readInt(in));int count=readInt(in);
            if(count<0||count>64)throw new IOException("Invalid texture count");
            for(int i=0;i<count;i++) {
                int address=readInt(in);byte[] tiled=read(in,readInt(in));int columns=(address>>8)&255,x=((address>>>24)&255)*32,y=((address>>>16)&255)*32;
                if(tiled.length==1)continue;
                if(columns==0||tiled.length%2048!=0)throw new IOException("Invalid texture upload");
                for(int tile=0;tile<tiled.length/2048;tile++)for(int dy=0;dy<32;dy++)for(int dx=0;dx<32;dx++) {
                    int xx=x+(tile%columns)*32+dx,yy=y+(tile/columns)*32+dy;
                    if(xx<1024&&yy<512)source.vram[yy*1024+xx]=(short)half(tiled,tile*2048+dy*64+dx*2);
                }
            }
            if(in.read()==80) {
                if(in.read()!=82||in.read()!=80||in.read()!=49)throw new IOException("Invalid object bank");
                int objects=readInt(in);if(objects<0||objects>256)throw new IOException("Invalid object count");
                for(int i=0;i<objects;i++) {
                    int model=readInt(in);Prop p=new Prop();p.x=Float.intBitsToFloat(readInt(in));p.y=Float.intBitsToFloat(readInt(in));p.scale=Float.intBitsToFloat(readInt(in));p.margin=Float.intBitsToFloat(readInt(in));
                    byte[] png=read(in,readInt(in));p.image=BitmapFactory.decodeByteArray(png,0,png.length);
                    if(p.image==null||p.scale<=0)throw new IOException("Invalid object texture");source.props.put(model,p);
                }
            }
        }
        sources.put(area,source);return source;
    }
    public static synchronized Sprite sprite(Context context,boolean party,int slot) {
        State s=state;if(s==null||slot<0||slot>=(party?3:32))return null;
        byte[] actor=party?s.party:s.npcs;int at=slot*(party?252:200);
        if((actor[at]&3)!=3)return null;
        if(!party&&(actor[at]&4)!=0)return null;
        try {
            boolean banked=party||address(actor,at+112)>=PARTY_BASE;
            Source source=banked?null:source(context,s.area);byte[] data=banked?s.bank:source.animations;int base=banked?PARTY_BASE:0x3e000;
            int anim=address(actor,at+112)-base,table=address(actor,at+116)-base;
            if(anim<0||table<0||anim+2>=data.length||table+2>=data.length)return null;
            int frame=table+half(actor,at+130),count=data[frame]&255,mirror=actor[at+97]&1,model=actor[at+84]&255;
            if(count==0||count>64||frame+1+count*7>data.length)return null;
            byte[] palette=banked?data:s.palette;int paletteAt=banked?address(actor,at+120)-base:0;
            if(banked)paletteAt+=word(data,paletteAt+4)+4;else {if(model>=word(source.metadata,0))return null;paletteAt=(source.metadata[6+model*8]&255)*32;}
            if(paletteAt<0||paletteAt+32>palette.length)return null;
            int paletteHash=Arrays.hashCode(Arrays.copyOfRange(palette,paletteAt,paletteAt+32));
            int bank=banked?address(actor,at+120)-base:0;
            int imageId=banked?data[bank+word(data,bank+12)+(actor[at+98]&127)]&255:0;
            String key=s.area+":"+party+":"+slot+":"+bank+":"+frame+":"+imageId+":"+mirror+":"+paletteHash;
            Sprite cached=sprites.get(key);if(cached!=null)return cached;
            int[] colors=new int[16];for(int i=0;i<16;i++){int c=half(palette,paletteAt+i*2);colors[i]=c==0?0:Color.rgb((c&31)*255/31,((c>>5)&31)*255/31,((c>>10)&31)*255/31);}
            int left=256,top=256,right=-256,bottom=-256;
            for(int i=0;i<count;i++){int p=frame+1+i*7,x=data[p],y=data[p+1],w=data[p+4]&255,h=data[p+5]&255;left=Math.min(left,x);top=Math.min(top,y);right=Math.max(right,x+w);bottom=Math.max(bottom,y+h);}
            if(right<=left||bottom<=top||right-left>256||bottom-top>256)return null;
            Bitmap image=Bitmap.createBitmap(right-left,bottom-top,Bitmap.Config.ARGB_8888);int[] pixels=new int[image.getWidth()*image.getHeight()];
            for(int i=0;i<count;i++) {
                int p=frame+1+i*7,x=data[p],y=data[p+1],u=data[p+2]&255,v=data[p+3]&255,w=data[p+4]&255,h=data[p+5]&255,flags=data[p+6]&255;
                int aw=0,ah=0;byte[] atlas=null;
                if(banked){int images=bank+word(data,bank);if(imageId>=word(data,images)/4)return null;int imageAt=images+word(data,images+imageId*4);aw=half(data,imageAt)*4;ah=half(data,imageAt+2);atlas=atlases.get(imageAt);if(atlas==null){int format=word(data,imageAt+4);if(format==0)atlas=Arrays.copyOfRange(data,imageAt+8,imageAt+8+aw*ah/2);else if(format==2)atlas=unpack(data,imageAt+8);else return null;if(atlas.length!=aw*ah/2)return null;atlases.put(imageAt,atlas);}}
                for(int yy=0;yy<h;yy++)for(int xx=0;xx<w;xx++) {
                    int sx=u+xx,sy=v+yy,indexColor;
                    if(banked){if(sx>=aw||sy>=ah)return null;int pixel=sy*aw+sx;indexColor=(atlas[pixel/2]>>(4*(pixel&1)))&15;}
                    else {int page=actor[at+86]&31;sy=(sy+(actor[at+87]&255))&255;sx&=255;int value=source.vram[((page&16)*16+sy)*1024+(page&15)*64+sx/4]&65535;indexColor=(value>>(4*(sx&3)))&15;}
                    int color=colors[indexColor];if(color==0)continue;int tx=x-left+xx,ty=y-top+yy;
                    if((flags&64)!=0)tx=x-left+w-1-xx;if((flags&128)!=0)ty=y-top+h-1-yy;
                    if(mirror!=0)tx=image.getWidth()-1-tx;pixels[ty*image.getWidth()+tx]=color;
                }
            }
            image.setPixels(pixels,0,image.getWidth(),0,0,image.getWidth(),image.getHeight());
            Sprite result=new Sprite(image,mirror!=0?-right:left,top);sprites.put(key,result);return result;
        }catch(Exception ignored){return null;}
    }
    private static Object get(Object value,String name)throws Exception {Method m=value.getClass().getMethod("get"+name);m.setAccessible(true);return m.invoke(value);}
    private static float number(Object value,String name)throws Exception{return((Number)get(value,name)).floatValue();}
    private static float[] point(Object asset,Object transform,float x,float y,float z)throws Exception {
        float scale=number(asset,"RenderScale"),margin=number(asset,"Margin");
        float[] projected=Bof4FieldMap.coordinates(asset,x,y,z);
        float px=margin+(projected[0]-number(asset,"ProjectedMinX"))*scale,py=margin+(projected[1]-number(asset,"ProjectedMinY"))*scale;
        return pixel(transform,px,py);
    }
    private static float[] pixel(Object transform,float px,float py)throws Exception {
        Method m=transform.getClass().getMethod("point",float.class,float.class);m.setAccessible(true);Object pair=m.invoke(transform,px,py);
        return new float[]{number(pair,"First"),number(pair,"Second")};
    }
    private static void draw(Context context,Canvas canvas,Object asset,Object transform,boolean party,int slot)throws Exception {
        State s=state;if(s==null)return;byte[] actor=party?s.party:s.npcs;int at=slot*(party?252:200);float[] xy=point(asset,transform,word(actor,at+12)/8192f,word(actor,at+16)/8192f,word(actor,at+20)/8192f);
        if(!party&&(actor[at]&4)!=0) {
            Prop prop=source(context,s.area).props.get(actor[at+84]&255);
            Bof4FieldMap.Rendered view=Bof4FieldMap.find(asset);
            if(view!=null){Bof4FieldMap.Picture picture=Bof4FieldMap.containerPicture(view,actor,at);if(picture==null)return;prop=new Prop();prop.image=picture.image;prop.x=picture.x;prop.y=picture.y;prop.scale=picture.scale;prop.margin=24;}
            if(prop==null)return;
            float scale=number(asset,"RenderScale"),margin=number(asset,"Margin"),x=word(actor,at+12)/8192f,y=word(actor,at+16)/8192f,z=word(actor,at+20)/8192f;
            if(Bof4FieldMap.containerKind(asset,actor[at+84]&255)>=0){float[] origin=Bof4FieldMap.containerOrigin(actor,at);x=origin[0];y=origin[1];z=origin[2];}
            float[] projected=Bof4FieldMap.coordinates(asset,x,y,z);
            float px=margin+(projected[0]-number(asset,"ProjectedMinX")+prop.x-prop.margin/prop.scale)*scale,py=margin+(projected[1]-number(asset,"ProjectedMinY")+prop.y-prop.margin/prop.scale)*scale;
            float[] a=pixel(transform,px,py),b=pixel(transform,px+prop.image.getWidth()*scale/prop.scale,py),c=pixel(transform,px,py+prop.image.getHeight()*scale/prop.scale);
            Matrix matrix=new Matrix();matrix.setPolyToPoly(new float[]{0,0,prop.image.getWidth(),0,0,prop.image.getHeight()},0,new float[]{a[0],a[1],b[0],b[1],c[0],c[1]},0,3);
            canvas.drawBitmap(prop.image,matrix,paint);
            if(pickupPending(asset,slot)&&pickupEnabled(context)) {
                float phase=(android.os.SystemClock.uptimeMillis()%1650)/1650f;
                pickupPaint.setStyle(Paint.Style.STROKE);pickupPaint.setStrokeWidth(2);
                pickupPaint.setColor(Color.argb((int)(180*(1-phase)),255,204,86));
                canvas.drawCircle(xy[0],xy[1],Math.max(8,Math.min(24,scale*number(transform,"Scale")*4))*(1+phase),pickupPaint);
            }
            return;
        }
        Sprite sprite=sprite(context,party,slot);if(sprite==null)return;
        float scale=number(asset,"RenderScale")*number(transform,"Scale")*.5f;
        canvas.drawBitmap(sprite.image,null,new RectF(xy[0]+sprite.left*scale,xy[1]+sprite.top*scale,xy[0]+(sprite.left+sprite.image.getWidth())*scale,xy[1]+(sprite.top+sprite.image.getHeight())*scale),paint);
    }
    public static boolean pickupPending(Object asset,int slot) {
        State s=state;if(s==null||slot<0||slot>=32)return false;int at=slot*200;
        if((s.npcs[at]&7)!=7)return false;
        int kind=Bof4FieldMap.containerKind(asset,s.npcs[at+84]&255);return kind==0||kind==2;
    }
    private static boolean pickupEnabled(Context context) {
        try {
            Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.PixelNavigatorSettings");
            return (Boolean)type.getMethod("boolean",Context.class,String.class,boolean.class).invoke(type.getField("INSTANCE").get(null),context,"show_pickup_items",true);
        }catch(Exception ignored){return true;}
    }
    public static boolean useCatalogItem(Object asset,Object item) {
        State s=state;if(s==null)return true;
        try {
            for(int slot=0;slot<32;slot++) {
                int at=slot*200;if(Bof4FieldMap.containerKind(asset,s.npcs[at+84]&255)<0)continue;
                if(Math.abs(word(s.npcs,at+12)/8192f-number(item,"X"))<2&&Math.abs(word(s.npcs,at+16)/8192f-number(item,"Y"))<2&&Math.abs(word(s.npcs,at+20)/8192f-number(item,"Z"))<2)return false;
            }
        }catch(Exception ignored){}
        return true;
    }
    public static void drawOthers(Context context,Canvas canvas,Object asset,Object transform,Object frame) {
        State s=state;if(s==null)return;
        try {
            int base=((Number)get(frame,"BaseDescriptor")).intValue();List<?> layers=(List<?>)get(asset,"LayerOrder");List<int[]> visible=new ArrayList<>();
            for(int i=0;i<3;i++){int at=i*252;if(i!=s.selected&&(s.party[at]&3)==3&&layers.contains((base+(s.party[at+24]&255))&255))visible.add(new int[]{1,i});}
            for(int i=0;i<32;i++){int at=i*200;if((s.npcs[at]&3)==3&&layers.contains((base+(s.npcs[at+24]&255))&255))visible.add(new int[]{0,i});}
            Collections.sort(visible,(a,b)->Float.compare(depth(s,a,asset),depth(s,b,asset)));
            for(int[] actor:visible)draw(context,canvas,asset,transform,actor[0]==1,actor[1]);
        }catch(Exception ignored){}
    }
    private static float depth(State s,int[] slot,Object asset){byte[] b=slot[0]==1?s.party:s.npcs;int at=slot[1]*(slot[0]==1?252:200);return Bof4FieldMap.depth(asset,word(b,at+12),word(b,at+16),word(b,at+20));}
    public static void drawPlayer(Context context,Canvas canvas,Object asset,Object transform) {
        State s=state;if(s==null)return;try{draw(context,canvas,asset,transform,true,s.selected);}catch(Exception ignored){}
    }
}
