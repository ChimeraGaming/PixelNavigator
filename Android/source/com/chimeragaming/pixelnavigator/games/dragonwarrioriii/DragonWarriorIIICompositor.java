package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;

import android.graphics.Bitmap;
import java.util.*;

/** CGB OBJ winner is selected before the winning pixel is tested against BG priority. */
public final class DragonWarriorIIICompositor {
    public static final class Drawing{
        public final Bitmap image;public final int x,y;
        Drawing(Bitmap image,int x,int y){this.image=image;this.x=x;this.y=y;}
    }
    public static List<Drawing> compose(DragonWarriorIIIAtlas atlas,DragonWarriorIIIAtlas.MapImage map,DragonWarriorIIIState.Snapshot state){
        if(atlas==null||map==null||state==null||(!state.field&&!state.scene)||(state.high[0x40]&2)==0)return Collections.emptyList();
        List<DragonWarriorIIIState.Actor> actors=new ArrayList<>(atlas.actors(state));
        // This CGB-only cartridge uses native OAM index priority. Gambatte does not expose a writable OPRI mode.
        actors.sort(Comparator.comparingInt(a->a.index));
        Map<Long,Integer> winners=new HashMap<>();List<Drawing> result=new ArrayList<>();
        boolean[][] visibleLine=new boolean[144][40];int heightNative=(state.high[0x40]&4)!=0?16:8;
        for(int line=0;line<144;line++){
            int accepted=0;
            for(int index=0;index<40;index++){
                int top=(state.oam[index*4]&255)-16;
                if(line>=top&&line<top+heightNative){if(accepted<10)visibleLine[line][index]=true;accepted++;}
            }
        }
        boolean bgPriority=(state.high[0x40]&1)!=0,clearPriority=!state.scene&&state.ram[0xd24]!=0;
        for(DragonWarriorIIIState.Actor actor:actors){
            DragonWarriorIIIAtlas.Frame frame=atlas.actor(state,actor);if(frame==null)continue;
            int width=frame.image.getWidth(),height=frame.image.getHeight();int[] pixels=new int[width*height];frame.image.getPixels(pixels,0,width,0,0,width,height);boolean any=false;
            for(int y=0;y<height;y++)for(int x=0;x<width;x++){
                int at=y*width+x;if((pixels[at]>>>24)==0)continue;
                int nativeLine=actor.screenY+y;
                if(actor.index<40&&nativeLine>=0&&nativeLine<144&&!visibleLine[nativeLine][actor.index]){pixels[at]=0;continue;}
                int px=frame.x+x,py=frame.y+y;if(map.world){px=Math.floorMod(px,map.width);py=Math.floorMod(py,map.height);}
                long key=((long)py<<32)^(px&0xffffffffL);
                if(winners.containsKey(key)){pixels[at]=0;continue;}
                winners.put(key,actor.index);
                int mask=map.maskAt(px,py);
                if(bgPriority&&(mask&1)!=0&&(actor.behindBG||(!clearPriority&&(mask&2)!=0)))pixels[at]=0;else any=true;
            }
            if(any)result.add(new Drawing(Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888),frame.x,frame.y));
        }
        return result;
    }
}
