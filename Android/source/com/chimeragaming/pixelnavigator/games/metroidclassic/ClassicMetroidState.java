package com.chimeragaming.pixelnavigator.games.metroidclassic;

import android.content.Context;
import android.graphics.*;
import android.util.Base64;
import org.json.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;

/** Native FMRE revision zero room buffers and NES object state. */
public final class ClassicMetroidState {
    final Object client;
    final Method read;
    final Constructor<?> pair;
    final Region[] regions=new Region[6];
    public String status="Waiting for gameplay";
    public ClassicMetroidState(Context context,Object client)throws Exception {
        this.client=client;read=client.getClass().getMethod("readBatch",List.class,long.class);
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        try(InputStream in=context.getAssets().open("games/metroid_classic_nes/catalog.json")) {
            byte[] buffer=new byte[8192];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);
        }
        JSONArray list=new JSONObject(out.toString("UTF-8")).getJSONArray("regions");
        for(int i=0;i<list.length();i++){Region r=new Region(list.getJSONObject(i));regions[r.bank]=r;}
    }
    @SuppressWarnings("unchecked") public Snapshot read()throws Exception {
        List<Object> requests=new ArrayList<>();
        requests.add(pair.newInstance(0x080000a0L,30));
        requests.add(pair.newInstance(0x03007200L,0x800));
        requests.add(pair.newInstance(0x02030000L,0x1400));
        requests.add(pair.newInstance(0x05000000L,1024));
        Map<Long,byte[]> values=(Map<Long,byte[]>)read.invoke(client,requests,160L);
        byte[] header=values.get(0x080000a0L),cpu=values.get(0x03007200L),wram=values.get(0x02030000L),palette=values.get(0x05000000L);
        if(header==null || header.length!=30){status="Waiting for gameplay";return null;}
        if(header[12]!='F' || header[13]!='M' || header[14]!='R' || header[15]!='E' || header[28]!=0){status="Different game";return null;}
        if(cpu==null || cpu.length!=0x800 || wram==null || wram.length!=0x1400 || palette==null || palette.length!=1024){status="Waiting for gameplay";return null;}
        if(u(cpu,0x31)!=0 || u(cpu,0x1e)==5){status="Paused";return null;}
        int bank=u(cpu,0x23);
        if(u(cpu,0x1d)!=0 || u(cpu,0x1e)!=3 || bank<1 || bank>5 || u(cpu,0x4f)>31 || u(cpu,0x50)>31){status="Waiting for gameplay";return null;}
        Region region=regions[bank];
        if(region.colors==null)region.setColors(palette);
        int[] a=locate(region,cpu,wram,0),b=locate(region,cpu,wram,1);
        if(a==null || b==null){status="Changing rooms";return null;}
        int[] hero=u(cpu,0x30c)==0?a:b;
        int x=hero[0]*256+u(cpu,0x30e),y=hero[1]*240+u(cpu,0x30d);
        int cameraX=x-u(cpu,0x51),cameraY=y-u(cpu,0x52);
        List<Actor> actors=new ArrayList<>();
        List<Drawing> objects=new ArrayList<>();
        for(int slot=0;slot<6;slot++) {
            int at=slot*16,state=u(wram,0xaf4+at),frame=u(wram,0xaf7+at),hp=u(cpu,0x40b+at);
            if(state==0 || state==3)continue;
            int[] cell=u(wram,0xafb+at)==0?a:b;
            int ax=cell[0]*256+u(cpu,0x401+at),ay=cell[1]*240+u(cpu,0x400+at);
            boolean item=state==5 && frame>=0x80 && frame<=0x83;
            int type=u(wram,0xb02+at),max=type<region.health.length?region.health[type]:hp;
            if((u(cpu,0x40f+at)&128)!=0 && max!=255)max=Math.min(255,max*2);
            if(state==1 && type<16)frame=region.initial[type*2];
            if(item || hp>0) {
                int control=item?0xa0|((u(cpu,0x2d)&2)>>1):state==4?0xa1:(u(cpu,0x40f+at)&128)!=0?0xa3:0;
                region.compose(objects,region.frames,frame,ax,ay,control);
                actors.add(new Actor(ax,ay,region.radius(frame),item?0:hp,Math.max(hp,max),item));
            }
        }
        for(int slot=0;slot<2;slot++) {
            int at=0x748+slot*8,type=u(cpu,at);
            if(type==255)continue;
            int[] cell=u(cpu,at+3)==0?a:b;
            int ax=cell[0]*256+u(cpu,at+2),ay=cell[1]*240+u(cpu,at+1);
            region.powerup(objects,ax,ay,type,u(cpu,0x2d));
            actors.add(new Actor(ax,ay,8,0,0,true));
        }
        int[] bounds=bounds(region,cpu,wram,a,b);
        for(int cy=bounds[2];cy<=bounds[3];cy++)for(int cx=bounds[0];cx<=bounds[1];cx++) {
            if((cx==a[0] && cy==a[1]) || (cx==b[0] && cy==b[1]))continue;
            int id=u(wram,0x1000+cy*32+cx);if(id>=region.rooms.length)continue;
            for(int[] spawn:region.enemies[id]) {
                int type=spawn[1]&63;if(type>=16 || ((spawn[1]&64)!=0 && u(wram,0x87a+((u(cpu,0x74)&6)>>1))!=0))continue;
                int frame=region.initial[type*2],ax=cx*256+spawn[2],ay=cy*240+spawn[3],hp=region.health[type];
                if((spawn[1]&128)!=0 && hp!=255)hp=Math.min(255,hp*2);
                region.compose(objects,region.frames,frame,ax,ay,(spawn[1]&128)!=0?0xa3:0);
                if(hp>0)actors.add(new Actor(ax,ay,region.radius(frame),hp,hp,false));
            }
        }
        for(int[] pickup:region.pickups) {
            int cx=pickup[0],cy=pickup[1],type=pickup[2];
            if(cx<bounds[0] || cx>bounds[1] || cy<bounds[2] || cy>bounds[3] || collected(wram,cx,cy,type))continue;
            if((cx==a[0] && cy==a[1]) || (cx==b[0] && cy==b[1]))continue;
            int ax=cx*256+pickup[3],ay=cy*240+pickup[4];region.powerup(objects,ax,ay,type,u(cpu,0x2d));
            actors.add(new Actor(ax,ay,8,0,0,true));
        }
        List<Drawing> sprites=new ArrayList<>();
        Set<Long> visible=new HashSet<>();
        Map<Long,Float> spacing=new HashMap<>();
        for(Drawing drawing:objects)spacing.put(drawing.key(),drawing.renderY);
        List<Drawing> samus=new ArrayList<>();
        region.compose(samus,region.objects,u(cpu,0x303),x,y,u(cpu,0x4d)<<4);
        for(Drawing drawing:samus)spacing.put(drawing.key(),drawing.renderY);
        for(int at=0;at<256;at+=4) {
            int sy=u(cpu,0x200+at),tile=u(cpu,0x201+at),attr=u(cpu,0x202+at),sx=u(cpu,0x203+at);
            if(sy>=239 || (sy<64 && sx<96))continue;
            Drawing drawing=new Drawing(cameraX+sx,cameraY+sy+1,tile,attr);Float py=spacing.get(drawing.key());
            if(py!=null)drawing=new Drawing(drawing.x,drawing.y,tile,attr,py);
            sprites.add(drawing);visible.add(drawing.key());
        }
        for(Drawing drawing:objects)if(visible.add(drawing.key()))sprites.add(drawing);
        status="Live";return new Snapshot(region,cpu,wram,palette,a,b,x,y,sprites,actors);
    }
    static boolean collected(byte[] wram,int x,int y,int type) {
        int high=(type<<2)|(x>>3),low=((x<<5)|y)&255;
        for(int n=0;n<Math.min(118,u(wram,0x886));n+=2)if(u(wram,0x887+n)==low && u(wram,0x888+n)==high)return true;
        return false;
    }
    public static int[] bounds(Region region,byte[] cpu,byte[] wram,int[] a,int[] b) {
        int[] cell=u(cpu,0x30c)==0?a:b;int x=cell[0],y=cell[1],lo=x,hi=x,up=y,down=y;
        if((u(cpu,0x49)&2)==0){while(up>0 && valid(region,wram,x,up-1))up--;while(down<31 && valid(region,wram,x,down+1))down++;}
        else {
            while(lo>0 && valid(region,wram,lo-1,y) && (region.doors[u(wram,0x1000+y*32+lo)]&1)==0 && (region.doors[u(wram,0x1000+y*32+lo-1)]&2)==0)lo--;
            while(hi<31 && valid(region,wram,hi+1,y) && (region.doors[u(wram,0x1000+y*32+hi)]&2)==0 && (region.doors[u(wram,0x1000+y*32+hi+1)]&1)==0)hi++;
        }
        return new int[]{lo,hi,up,down};
    }
    static boolean valid(Region region,byte[] wram,int x,int y){return u(wram,0x1000+y*32+x)<region.rooms.length;}
    static int[] locate(Region region,byte[] cpu,byte[] wram,int table) {
        int direction=u(cpu,0x49),mx=u(cpu,0x50),my=u(cpu,0x4f);
        int target=(u(cpu,0xff)^direction)&1,tx=mx,ty=my;
        if(table!=target){if(direction==0)ty++;else if(direction==1)ty--;else if(direction==2)tx++;else tx--;}
        if(tx>=0 && tx<32 && ty>=0 && ty<32) {
            int id=u(wram,0x1000+ty*32+tx);
            if(id<region.rooms.length){int diff=0;for(int i=0;i<960;i++)if(region.rooms[id][i]!=wram[table*1024+i])diff++;
                if(diff<=128)return new int[]{tx,ty,id};}
        }
        int best=100000,bestRoom=-1;
        for(int room=0;room<region.rooms.length;room++) {
            int diff=0;byte[] original=region.rooms[room];
            for(int i=0;i<960;i++)if(original[i]!=wram[table*1024+i])diff++;
            if(diff<best){best=diff;bestRoom=room;}
        }
        if(best>128)return null;
        int distance=100000;int[] result=null;
        for(int y=Math.max(0,my-2);y<=Math.min(31,my+2);y++)for(int x=Math.max(0,mx-2);x<=Math.min(31,mx+2);x++) {
            if(u(wram,0x1000+y*32+x)!=bestRoom)continue;
            int d=Math.abs(x-mx)+Math.abs(y-my);
            if(d<distance){distance=d;result=new int[]{x,y,bestRoom};}
        }
        return result;
    }
    static int u(byte[] b,int at){return b[at]&255;}
    static int color(byte[] b,int index){int c=u(b,index*2)|(u(b,index*2+1)<<8);return Color.rgb((c&31)*255/31,((c>>5)&31)*255/31,((c>>10)&31)*255/31);}
    public static final class Region {
        public final int bank;public final String name;public final byte[][] rooms;public final byte[] chr;
        public final int[] health,doors;int[] colors;final Map<Integer,Bitmap> images=new java.util.concurrent.ConcurrentHashMap<>();
        final Frame[] frames,objects;final int[] initial;final int[][][] enemies;final int[][] pickups;
        Region(JSONObject obj)throws Exception {
            bank=obj.getInt("bank");name=obj.getString("name");chr=Base64.decode(obj.getString("chr"),Base64.DEFAULT);
            JSONArray list=obj.getJSONArray("rooms");rooms=new byte[list.length()][];
            for(int i=0;i<rooms.length;i++)rooms[i]=Base64.decode(list.getString(i),Base64.DEFAULT);
            health=numbers(obj.getJSONArray("health"));doors=numbers(obj.getJSONArray("doors"));
            frames=frames(obj.getJSONArray("frames"));objects=frames(obj.getJSONArray("objects"));initial=numbers(obj.getJSONArray("initial"));
            list=obj.getJSONArray("enemies");enemies=new int[list.length()][][];for(int i=0;i<enemies.length;i++)enemies[i]=rows(list.getJSONArray(i));
            pickups=rows(obj.getJSONArray("pickups"));
        }
        static int[][] rows(JSONArray list)throws Exception {int[][] result=new int[list.length()][];for(int i=0;i<result.length;i++)result[i]=numbers(list.getJSONArray(i));return result;}
        static Frame[] frames(JSONArray list)throws Exception {Frame[] result=new Frame[list.length()];for(int i=0;i<result.length;i++){JSONObject f=list.getJSONObject(i);result[i]=new Frame(f.getInt("head"),f.getInt("radius"),rows(f.getJSONArray("pieces")));}return result;}
        int radius(int frame){return frame<frames.length?frames[frame].radius:8;}
        void compose(List<Drawing> result,Frame[] library,int index,int x,int y,int control) {
            if(index<0 || index>=library.length)return;Frame frame=library[index];int mirror=frame.head^((control&16)<<2);
            for(int[] piece:frame.pieces) {
                int dy=(mirror&128)!=0?-piece[0]-8:piece[0],dx=(mirror&64)!=0?-piece[1]-8:piece[1];
                int attr=piece[3]>=0?piece[3]:(frame.head&192)|((frame.head>>4)&3)|32;
                if((control&128)!=0)attr=((piece[3]>=0?piece[3]:frame.head)&192)|control;
                attr^=(control&16)<<2;
                // FMRE uses the GBA sprite packing: eight-pixel pieces advance six pixels vertically.
                result.add(new Drawing(x+dx+piece[5],y+dy+piece[4],piece[2],attr,y+(dy+piece[4])*.75f));
            }
        }
        void powerup(List<Drawing> result,int x,int y,int type,int count) {
            int start=result.size();compose(result,objects,0x50|(type&15),x,y,0x80|((count>>1)&3));
            if((type==2 || type==6 || type==7) && result.size()>start+1){Drawing d=result.get(start+1);result.set(start+1,new Drawing(d.x,d.y,d.tile,type==7?1:0,d.renderY));}
        }
        static int[] numbers(JSONArray list)throws Exception {int[] result=new int[list.length()];for(int i=0;i<result.length;i++)result[i]=list.getInt(i);return result;}
        void setColors(byte[] palette){colors=new int[64];for(int i=0;i<64;i++)colors[i]=color(palette,i);}
        public Bitmap render(byte[] data) {
            int[] pixels=new int[256*240];
            for(int y=0;y<240;y++)for(int x=0;x<256;x++) {
                int tx=x/8,ty=y/8,tile=u(data,ty*32+tx),a=u(data,960+(ty/4)*8+tx/4);
                int bank=(a>>(((ty%4)/2)*4+((tx%4)/2)*2))&3,at=4096+tile*16+(y&7);
                int shift=7-(x&7),value=((chr[at]>>shift)&1)|(((chr[at+8]>>shift)&1)<<1);
                pixels[y*256+x]=colors[bank*16+value];
            }
            return Bitmap.createBitmap(pixels,256,240,Bitmap.Config.ARGB_8888);
        }
        public Bitmap room(int id){Bitmap result=images.get(id);if(result==null){result=render(rooms[id]);images.put(id,result);}return result;}
        public Bitmap sprite(Drawing drawing,byte[] palette) {
            int[] pixels=new int[64];int at=drawing.tile*16;
            for(int y=0;y<8;y++)for(int x=0;x<8;x++) {
                int sx=(drawing.attr&64)!=0?7-x:x,sy=(drawing.attr&128)!=0?7-y:y;
                int shift=7-sx,value=((chr[at+sy]>>shift)&1)|(((chr[at+sy+8]>>shift)&1)<<1);
                pixels[y*8+x]=value==0?Color.TRANSPARENT:color(palette,256+(drawing.attr&3)*16+value);
            }
            return Bitmap.createBitmap(pixels,8,8,Bitmap.Config.ARGB_8888);
        }
    }
    static final class Frame {final int head,radius;final int[][] pieces;Frame(int head,int radius,int[][] pieces){this.head=head;this.radius=radius;this.pieces=pieces;}}
    public static final class Drawing {public final int x,y,tile,attr;public final float renderY;Drawing(int x,int y,int tile,int attr){this(x,y,tile,attr,y);}Drawing(int x,int y,int tile,int attr,float renderY){this.x=x;this.y=y;this.tile=tile;this.attr=attr;this.renderY=renderY;}long key(){return ((long)x<<24)|((long)y<<8)|tile;}}
    public static final class Actor {public final int x,y,radius,hp,max;public final boolean item;Actor(int x,int y,int radius,int hp,int max,boolean item){this.x=x;this.y=y;this.radius=radius;this.hp=hp;this.max=max;this.item=item;}}
    public static final class Snapshot {
        public final Region region;public final byte[] cpu,wram,palette;public final int[] a,b;public final int x,y;
        public final List<Drawing> drawings;public final List<Actor> actors;
        Snapshot(Region region,byte[] cpu,byte[] wram,byte[] palette,int[] a,int[] b,int x,int y,List<Drawing> drawings,List<Actor> actors){this.region=region;this.cpu=cpu;this.wram=wram;this.palette=palette;this.a=a;this.b=b;this.x=x;this.y=y;this.drawings=drawings;this.actors=actors;}
    }
}
