package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** The current native on-foot avatar used as an indicator at the live world position. */
public final class FinalFantasyVIWorldGraphics {
    private FinalFantasyVIWorldGraphics() {}

    public static List<FinalFantasyVIState.Actor> actors(FinalFantasyVIState.Snapshot state) {
        if (state==null || !state.world || !state.worldCoordinatesKnown || state.nativeMode!=2 || !state.partyVisible || state.transitioning) return Collections.emptyList();
        byte[] object=state.worldActorData,context=state.nativeActorContext,oam=state.oam;
        if (object.length!=8 || context.length<0x7120 || oam.length!=1024 || state.vramObj.length!=0x8000 || state.io.length<0x60) return Collections.emptyList();
        int script=half(object,0),priorityMap=context[0x27d8]&255;
        if (script<0x26 || script>0x2d || half(object,2)!=128 || half(object,4)!=128 || priorityMap>3 || (context[0x7101]&255)!=3 || (state.ram[0xe7]&0x20)!=0) return Collections.emptyList();
        int display=half(state.io,0);
        if ((display&0x1000)==0 || (display&0x80)!=0) return Collections.emptyList();
        int pose=script-0x26,priority=3;
        boolean forest=(pose&4)!=0;
        int anchorX=(int)Math.floor(state.worldX)-120,anchorY=(int)Math.floor(state.worldY)-96;
        List<FinalFantasyVIState.Actor> result=new ArrayList<>(6);
        for (int part=0;part<6;part++) {
            int index=20+part,at=index*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4);
            boolean flip=part<4?(pose&2)!=0:(pose&1)!=0;
            int x=112+((part&1)^(flip?1:0))*8,y=72+(part/2)*8;
            int expected0=y|((forest&&part>=4)?0x400:0),expected1=x|(flip?0x1000:0),expected2=(0x1e0+part)|(priority<<10)|((forest&&part>=4)?0x4000:0);
            if (a0!=expected0 || a1!=expected1 || a2!=expected2) return Collections.emptyList();
            int tile=a2&1023;
            if ((tile+1)*32>state.vramObj.length) return Collections.emptyList();
            result.add(new FinalFantasyVIState.Actor(index,a0,a1,a2,x,y,8,8,anchorX,anchorY));
        }
        return Collections.unmodifiableList(result);
    }
    private static int half(byte[] bytes,int at) { return (bytes[at]&255)|((bytes[at+1]&255)<<8); }
}
