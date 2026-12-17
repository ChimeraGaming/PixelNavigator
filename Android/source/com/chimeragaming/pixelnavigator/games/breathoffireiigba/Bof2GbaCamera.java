package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import java.util.HashMap;
import java.util.Map;

/** Places the native game viewport over its cartridge map. */
final class Bof2GbaCamera {
    private final Map<Integer,Area> areas=new HashMap<>();

    Position locate(Bof2GbaState.Snapshot snapshot){
        Area area=areas.get(snapshot.areaId);
        if(area==null){area=new Area();areas.put(snapshot.areaId,area);}
        int control=half(snapshot.io,0x0c);
        int scrollX=half(snapshot.io,0x18)&511;
        int scrollY=half(snapshot.io,0x1a)&511;
        int periodX=(control&0x4000)!=0?512:256;
        int periodY=(control&0x8000)!=0?512:256;
        int observedX=Math.round(snapshot.worldX)-snapshot.playerFootX;
        int observedY=Math.round(snapshot.worldY)-snapshot.playerFootY;
        if(!area.calibrated){
            area.baseX=observedX-scrollX;
            area.baseY=observedY-scrollY;
            area.calibrated=true;
        }
        int originX=unwrap(area.baseX,scrollX,observedX,periodX);
        int originY=unwrap(area.baseY,scrollY,observedY,periodY);
        if(Math.abs(originX-observedX)>8)originX=observedX;
        if(Math.abs(originY-observedY)>8)originY=observedY;
        return new Position(originX,originY);
    }

    private static int unwrap(int base,int scroll,int observed,int period){
        int origin=base+scroll;
        return origin+Math.round((observed-origin)/(float)period)*period;
    }
    private static int half(byte[] bytes,int at){return(bytes[at]&255)|((bytes[at+1]&255)<<8);}

    static final class Position{
        final int x,y;
        Position(int x,int y){this.x=x;this.y=y;}
    }
    private static final class Area{
        boolean calibrated;
        int baseX,baseY;
    }
}
