package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.io.*;import java.util.*;

/** Original field tiled-background pool, crop and camera-relative coordinates. */
public final class DragonQuestIVTileFrame {
 public final int instance,flags,width,height,size,foreground,definitionCount,left,top,right,bottom,x,z;public final long definitions,grid;public final float[] matrix;
 private DragonQuestIVTileFrame(byte[] b,int at)throws IOException{
  definitionCount=DragonQuestIVState.half(b,at+128);flags=DragonQuestIVState.integer(b,at+132);instance=DragonQuestIVState.half(b,at+130);width=DragonQuestIVState.half(b,at+96);height=DragonQuestIVState.half(b,at+98);size=DragonQuestIVState.half(b,at+124);foreground=DragonQuestIVState.half(b,at+126);
  left=DragonQuestIVState.integer(b,at+100);top=DragonQuestIVState.integer(b,at+104);right=DragonQuestIVState.integer(b,at+108);bottom=DragonQuestIVState.integer(b,at+112);definitions=DragonQuestIVState.word(b,at+88);grid=DragonQuestIVState.word(b,at+92);x=DragonQuestIVState.integer(b,at+72);z=DragonQuestIVState.integer(b,at+80);
  if(definitionCount<1||definitionCount>65535||width<1||width>1024||height<1||height>1024||size<1||size>32767||foreground>1||!DragonQuestIVState.pointer(definitions,8)||!DragonQuestIVState.halfPointer(grid,width*height*2)||Math.abs((long)left)>65536||Math.abs((long)top)>65536||Math.abs((long)right)>65536||Math.abs((long)bottom)>65536||right<left||bottom<top||(long)(right-left)*(bottom-top)>65536)throw new IOException("Native tile bounds");
  matrix=new float[12];for(int i=0;i<9;i++)matrix[i]=(short)DragonQuestIVState.half(b,at+i*2)/4096f;for(int i=0;i<3;i++){int value=DragonQuestIVState.integer(b,at+20+i*4);if(Math.abs((long)value)>10000000)throw new IOException("Native tile matrix");matrix[9+i]=value;}
 }
 public static List<DragonQuestIVTileFrame> decode(byte[] b,int count)throws IOException{
  if(count<0||count>2048||b==null||b.length!=count*148)throw new IOException("Native tile pool");List<DragonQuestIVTileFrame> result=new ArrayList<>();for(int i=0;i<count;i++){int at=i*148;if(DragonQuestIVState.integer(b,at+144)==0||(DragonQuestIVState.integer(b,at+132)&1)==0)continue;if(DragonQuestIVState.half(b,at+34)!=2)throw new IOException("Native tile object identity");result.add(new DragonQuestIVTileFrame(b,at));}return Collections.unmodifiableList(result);
 }
 public int maskX(){return(flags&64)!=0?-1:(width%2==0?width-1:width);}public int maskY(){return(flags&128)!=0?-1:(height%2==0?height-1:height);}
 public static final class Quad{public final int column,row;public final boolean flipY;public final float[] points;Quad(int c,int r,boolean flip,float[] p){column=c;row=r;flipY=flip;points=p;}}
 public List<Quad> quads(int tilePixels,int h)throws IOException{
  if(tilePixels<1||tilePixels>256)throw new IOException("Native tile pixel size");List<Quad> result=new ArrayList<>();int mx=maskX(),my=maskY();
  if((flags&8)!=0){int n=(255+tilePixels)/tilePixels+2,sx=x/tilePixels-1,sy=z/tilePixels-1;for(int r=0;r<n;r++){int row=(height-(sy+r+1))&my;if(row<0||row>=height)continue;float y0=-(z%tilePixels)-tilePixels+r*tilePixels;for(int c=0;c<n;c++){int column=(sx+c)&mx;if(column<0||column>=width)continue;float x0=-(x%tilePixels)-tilePixels+c*tilePixels;result.add(new Quad(column,row,true,new float[]{x0,y0,x0+tilePixels,y0,x0,y0+tilePixels,x0+tilePixels,y0+tilePixels}));}}
  }else for(int row=top;row<bottom;row++)for(int column=left;column<right;column++){int c=column&mx,r=row&my;if(c<0||c>=width||r<0||r>=height)throw new IOException("Native tile wrapped cell");float[] points=new float[8];for(int corner=0;corner<4;corner++){float[] v=project(column+(corner&1),row+(corner>>1),h);points[corner*2]=v[0];points[corner*2+1]=v[1];}result.add(new Quad(c,r,false,points));}return Collections.unmodifiableList(result);
 }
 public float[] project(int column,int row,int h)throws IOException{
  if(h<1||h>65535)throw new IOException("Native tile projection");int vx=(column-width/2)*size,vz=(row-height/2)*size;float a=matrix[0]*vx+matrix[2]*vz+matrix[9],b=matrix[3]*vx+matrix[5]*vz+matrix[10],c=matrix[6]*vx+matrix[8]*vz+matrix[11];if(c<=0)throw new IOException("Native tile plane behind camera");return new float[]{128+h*a/c,112+h*b/c};
 }
}
