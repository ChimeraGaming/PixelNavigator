package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import java.util.HashMap;
import java.util.Map;

/** Keeps live background pixels in area world coordinates while cartridge maps are decoded. */
final class Bof2GbaLiveAtlas {
    private static final int PAGE=256;
    private final Map<Integer,Area> areas=new HashMap<>();
    private final Paint paint=new Paint();

    Bof2GbaLiveAtlas(){paint.setFilterBitmap(false);}

    Position capture(Bof2GbaState.Snapshot snapshot,Bitmap background){
        Area area=areas.get(snapshot.areaId);
        if(area==null){area=new Area();areas.put(snapshot.areaId,area);}
        Boolean gray=snapshot.monochrome;
        if(gray!=null){
            if(area.paletteKnown&&area.grayscale!=gray)area.pages.clear();
            area.paletteKnown=true;area.grayscale=gray;
        }
        int scrollX=half(snapshot.io,0x10)&511,scrollY=half(snapshot.io,0x12)&511;
        int control=half(snapshot.io,8);
        int periodX=(control&0x4000)!=0?512:256;
        int periodY=(control&0x8000)!=0?512:256;
        int observedX=Math.round(snapshot.worldX)-snapshot.playerFootX;
        int observedY=Math.round(snapshot.worldY)-snapshot.playerFootY;
        if(!area.calibrated){
            area.baseX=observedX-scrollX;area.baseY=observedY-scrollY;
            area.calibrated=true;
        }
        int originX=unwrap(area.baseX,scrollX,observedX,periodX);
        int originY=unwrap(area.baseY,scrollY,observedY,periodY);
        // A new camera origin can occur within an area during scripted movement.
        if(Math.abs(originX-observedX)>24)originX=observedX;
        if(Math.abs(originY-observedY)>24)originY=observedY;
        if(gray!=null&&snapshot.playerOamSlot<8)paint(area,background,originX,originY);
        return new Position(originX,originY);
    }

    private static int unwrap(int base,int scroll,int observed,int period){
        int origin=base+scroll;
        return origin+Math.round((observed-origin)/(float)period)*period;
    }
    private static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    private static long key(int pageX,int pageY){return((long)pageX<<32)|(pageY&0xffffffffL);}

    private void paint(Area area,Bitmap background,int originX,int originY){
        int firstX=Math.floorDiv(originX,PAGE),lastX=Math.floorDiv(originX+background.getWidth()-1,PAGE);
        int firstY=Math.floorDiv(originY,PAGE),lastY=Math.floorDiv(originY+background.getHeight()-1,PAGE);
        for(int y=firstY;y<=lastY;y++)for(int x=firstX;x<=lastX;x++){
            long id=key(x,y);
            Page page=area.pages.get(id);
            if(page==null){page=new Page(x,y);area.pages.put(id,page);}
            page.canvas.drawBitmap(background,originX-x*PAGE,originY-y*PAGE,paint);
        }
    }

    void draw(Canvas target,int areaId,float focusX,float focusY,float scale,float centerX,float centerY){
        Area area=areas.get(areaId);
        if(area==null)return;
        for(Page page:area.pages.values()){
            float x=centerX+(page.x*PAGE-focusX)*scale;
            float y=centerY+(page.y*PAGE-focusY)*scale;
            target.drawBitmap(page.bitmap,null,new android.graphics.RectF(x,y,x+PAGE*scale,y+PAGE*scale),paint);
        }
    }

    static final class Position{
        final int x,y;
        Position(int x,int y){this.x=x;this.y=y;}
    }
    private static final class Area{
        boolean calibrated,paletteKnown,grayscale;
        int baseX,baseY;
        final Map<Long,Page> pages=new HashMap<>();
    }
    private static final class Page{
        final int x,y;
        final Bitmap bitmap=Bitmap.createBitmap(PAGE,PAGE,Bitmap.Config.ARGB_8888);
        final Canvas canvas=new Canvas(bitmap);
        Page(int x,int y){this.x=x;this.y=y;}
    }
}
