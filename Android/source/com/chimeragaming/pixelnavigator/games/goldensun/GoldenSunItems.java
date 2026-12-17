package com.chimeragaming.pixelnavigator.games.goldensun;

import java.util.ArrayList;
import java.util.List;

/** Native pickup events and the event IDs stored in each field tile. */
public final class GoldenSunItems {
    private GoldenSunItems(){}
    public static List<Marker> read(GoldenSunState.Terrain terrain,byte[] events,byte[] flags,byte[] owner,long actorBase,byte[] actors) {
        List<Marker> markers=new ArrayList<>();if(events==null || flags==null)return markers;
        for(int event=0;event+12<=events.length;event+=12) {
            int kind=GoldenSunState.integer(events,event);if(kind==-1)break;if((kind&15)!=3)continue;
            int action=GoldenSunState.integer(events,event+8),type=(action>>>20)&4095;
            if(type!=1 && type!=2)continue;
            int flag=GoldenSunState.half(events,event+6),target=GoldenSunState.half(events,event+4)&255,id=action&65535;
            boolean claimed=false;
            if(flag!=65535){int bit=flag&4095;boolean set=(flags[bit>>3]&(1<<(bit&7)))!=0;claimed=set==((flag&4096)==0);}
            boolean actorItem=(kind&16)!=0 && target<65;
            boolean chest=kind==0x13 && target==0x64;
            if(claimed && type==2)continue;
            if(terrain.map==6 && flag==0x0f41 && target==0x64 && id==0xbc) {
                // Kraden's raised-ledge jar is drawn above its event tile.
                if(!claimed)markers.add(new Marker(136,136,id,false,flag,true,false,false));
                continue;
            }
            if(actorItem) {
                long address=GoldenSunState.integer(owner,0x14+target*4)&0xffffffffL;int at=(int)(address-actorBase);
                if(at<0 || at>actors.length-112)continue;
                float x=GoldenSunState.integer(actors,at+8)/65536f,y=(GoldenSunState.integer(actors,at+16)-GoldenSunState.integer(actors,at+12))/65536f;
                if(inside(terrain,x,y))markers.add(new Marker(x,y,id,type==2,flag,false,claimed,chest));
            }else {
                boolean[] visited=new boolean[16384];
                for(int cell=0;cell<16384;cell++) {
                    if(visited[cell] || (terrain.grid[cell*4+2]&255)!=target)continue;
                    int[] queue=new int[16384];int tail=1,head=0;queue[0]=cell;visited[cell]=true;long sx=0,sy=0;
                    while(head<tail) {
                        int p=queue[head++],x=p%128,y=p/128;sx+=x*16+8;sy+=y*16+8;
                        int[] next={x>0?p-1:-1,x<127?p+1:-1,y>0?p-128:-1,y<127?p+128:-1};
                        for(int q:next)if(q>=0 && !visited[q] && (terrain.grid[q*4+2]&255)==target){visited[q]=true;queue[tail++]=q;}
                    }
                    float x=sx/(float)tail,y=sy/(float)tail;
                    if(inside(terrain,x,y))markers.add(new Marker(x,y,id,type==2,flag,true,claimed,chest));
                }
            }
        }
        return markers;
    }
    private static boolean inside(GoldenSunState.Terrain t,float x,float y){return x>=t.x && y>=t.y && x<t.x+t.width && y<t.y+t.height;}
    public static final class Marker {
        public final float x,y;public final int id,flag;public final boolean coins,hidden,claimed,chest;
        Marker(float x,float y,int id,boolean coins,int flag,boolean hidden,boolean claimed,boolean chest){this.x=x;this.y=y;this.id=id;this.coins=coins;this.flag=flag;this.hidden=hidden;this.claimed=claimed;this.chest=chest;}
    }
}
