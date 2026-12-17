package com.chimeragaming.pixelnavigator.games.dragonquestv;

import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.List;

/** Fits original scene bounds using the continuously sampled native view orientation. */
public final class DragonQuestVCamera {
    private final float[] corners,depthCorners;
    private final boolean smallRoom;
    public DragonQuestVCamera(DragonQuestVScene scene){
        corners=bounds(scene.framingMeshes());depthCorners=scene.framingMeshes()==scene.meshes?corners:bounds(scene.meshes);float minX=Float.POSITIVE_INFINITY,maxX=Float.NEGATIVE_INFINITY,minZ=minX,maxZ=maxX;for(int i=0;i<corners.length;i+=3){minX=Math.min(minX,corners[i]);maxX=Math.max(maxX,corners[i]);minZ=Math.min(minZ,corners[i+2]);maxZ=Math.max(maxZ,corners[i+2]);}smallRoom=Math.max(maxX-minX,maxZ-minZ)<=192f;
    }
    private static float[] bounds(List<DragonQuestVScene.Mesh> meshes){
        List<Float> points=new ArrayList<>();
        for(DragonQuestVScene.Mesh mesh:meshes){
            float[] low={Float.POSITIVE_INFINITY,Float.POSITIVE_INFINITY,Float.POSITIVE_INFINITY};
            float[] high={Float.NEGATIVE_INFINITY,Float.NEGATIVE_INFINITY,Float.NEGATIVE_INFINITY};
            for(DragonQuestVScene.Part part:mesh.parts){FloatBuffer vertices=part.vertices();for(int i=0;i<part.vertexCount;i++)for(int a=0;a<3;a++){
                float value=vertices.get(i*12+a);low[a]=Math.min(low[a],value);high[a]=Math.max(high[a],value);
            }}
            if(!Float.isFinite(low[0]))continue;
            float[] model=new float[16];DragonQuestVScenePainter.model(mesh.pose(0),model);
            for(int i=0;i<8;i++){float x=(i&1)==0?low[0]:high[0],y=(i&2)==0?low[1]:high[1],z=(i&4)==0?low[2]:high[2];
                for(int a=0;a<3;a++)points.add(model[a]*x+model[4+a]*y+model[8+a]*z+model[12+a]);
            }
        }
        if(points.isEmpty())throw new IllegalArgumentException("Native scene has no bounds");
        float[] out=new float[points.size()];for(int i=0;i<out.length;i++)out[i]=points.get(i);return out;
    }
    public boolean isSmallRoom(){return smallRoom;}

    public void fitFollowing(float[] view,int width,int height,float zoom,float x,float y,float z,float[] out){
        if(!Float.isFinite(x)||!Float.isFinite(y)||!Float.isFinite(z))throw new IllegalArgumentException("Native player point");
        fit(view,width,height,smallRoom?1:zoom,out);
        if(!smallRoom&&zoom>1.0001f){
            out[12]=-(out[0]*x+out[4]*y+out[8]*z);
            out[13]=-(out[1]*x+out[5]*y+out[9]*z);
        }
    }

    public void fit(float[] view,int width,int height,float zoom,float[] out){
        if(!DragonQuestVState.validCamera(view)||width<1||height<1||out.length!=16||!Float.isFinite(zoom)||zoom<=0)throw new IllegalArgumentException("Native camera projection");
        double[] low={Double.POSITIVE_INFINITY,Double.POSITIVE_INFINITY,Double.POSITIVE_INFINITY},high={Double.NEGATIVE_INFINITY,Double.NEGATIVE_INFINITY,Double.NEGATIVE_INFINITY};
        for(int i=0;i<corners.length;i+=3)for(int a=0;a<3;a++){
            double value=view[a]*corners[i]+view[4+a]*corners[i+1]+view[8+a]*corners[i+2];low[a]=Math.min(low[a],value);high[a]=Math.max(high[a],value);
        }
        low[2]=Double.POSITIVE_INFINITY;high[2]=Double.NEGATIVE_INFINITY;
        for(int i=0;i<depthCorners.length;i+=3){double depth=view[2]*depthCorners[i]+view[6]*depthCorners[i+1]+view[10]*depthCorners[i+2];low[2]=Math.min(low[2],depth);high[2]=Math.max(high[2],depth);}
        double margin=Math.min(width,height)*.035,scale=zoom*Math.min((width-margin*2)/Math.max(1,high[0]-low[0]),(height-margin*2)/Math.max(1,high[1]-low[1]));
        double[] factor={2*scale/width,2*scale/height,2/(high[2]-low[2]+128)};
        java.util.Arrays.fill(out,0);
        for(int a=0;a<3;a++){for(int c=0;c<3;c++)out[c*4+a]=(float)(factor[a]*view[c*4+a]);out[12+a]=(float)(-factor[a]*(low[a]+high[a])*.5);}
        out[15]=1;
    }
}
