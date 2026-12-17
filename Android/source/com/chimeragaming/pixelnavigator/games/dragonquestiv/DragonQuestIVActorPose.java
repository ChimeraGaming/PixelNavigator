package com.chimeragaming.pixelnavigator.games.dragonquestiv;

/** The native actor matrix faces the camera; its translation follows current field coordinates. */
final class DragonQuestIVActorPose {
    static int frameIndex(DragonQuestIVState.Actor actor,int fallback){
        if(actor.source==null||actor.source.nativeFrames==null||actor.nativeUV==null)return fallback;
        short[][] frames=actor.source.nativeFrames;
        if(fallback>=0&&fallback<frames.length&&matches(frames[fallback],actor.nativeUV))return fallback;
        for(int i=0;i<frames.length;i++)if(matches(frames[i],actor.nativeUV))return i;
        return fallback;
    }
    static boolean matches(short[] frame,int[] uv){
        int x=frame[0]&255,y=frame[1]&255,right=(frame[0]+frame[2])&255,bottom=(frame[1]+frame[3])&255;
        return uv.length==9&&uv[0]==x&&uv[1]==y&&uv[2]==right&&uv[3]==y&&uv[4]==x&&uv[5]==bottom&&uv[6]==right&&uv[7]==bottom&&(uv[8]&0x19f)==(frame[4]&0x19f);
    }
    static float[] vertices(DragonQuestIVState.Actor actor,DragonQuestIVState.Camera camera,int[] frame){
        if(actor.viewRotation==null||actor.viewRotation.length!=9||frame.length!=8)throw new IllegalArgumentException("Native actor pose");
        int[] position={(short)(actor.x+actor.offsetX),(short)(actor.y+actor.offsetY),(short)(actor.z+actor.offsetZ)},anchor=new int[3];
        for(int row=0;row<3;row++){long value=0;for(int column=0;column<3;column++)value+=(long)Math.round(camera.rotation[row*3+column]*4096)*position[column];anchor[row]=(int)(value>>12)+(int)camera.translation[row];}
        float[] result=new float[12];
        for(int corner=0;corner<4;corner++){int x=(short)(frame[4]+((corner&1)==0?0:frame[6])),y=(short)(frame[5]+((corner&2)==0?0:frame[7]));
            int z=0;if(actor.nativeQuad!=null){x=actor.nativeQuad[corner*3];y=actor.nativeQuad[corner*3+1];z=actor.nativeQuad[corner*3+2];}
            for(int row=0;row<3;row++)result[corner*3+row]=anchor[row]+(int)(((long)actor.viewRotation[row*3]*x+(long)actor.viewRotation[row*3+1]*y+(long)actor.viewRotation[row*3+2]*z)>>12);
        }return result;
    }
}
