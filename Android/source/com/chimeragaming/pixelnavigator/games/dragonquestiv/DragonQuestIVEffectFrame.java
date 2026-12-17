package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.io.*;import java.util.*;

/** Original animated field-object state and scalar native quad layout. */
public final class DragonQuestIVEffectFrame {
 public final int rotation,instance,phase,flags,inset;public final long header,sequence,frameTable;public final float[] viewMatrix;
 private DragonQuestIVEffectFrame(int rotation,int instance,int phase,int flags,int inset,long header,long sequence,long table,float[] matrix){this.rotation=rotation;this.instance=instance;this.phase=phase;this.flags=flags;this.inset=inset;this.header=header;this.sequence=sequence;frameTable=table;viewMatrix=matrix;}
 static int half(byte[] b,int p){return(b[p]&255)|((b[p+1]&255)<<8);}static int integer(byte[] b,int p){return half(b,p)|(half(b,p+2)<<16);}static long word(byte[] b,int p){return integer(b,p)&0xffffffffL;}
 static boolean pointer(long value,int count){return(value&3)==0&&value>=0x80010000L&&count>=0&&value<=0x80200000L-count;}
 public static List<DragonQuestIVEffectFrame> decode(byte[] rows,int count)throws IOException{
  if(count<0||count>2048||rows==null||rows.length!=count*108)throw new IOException("Native effect pool bounds");List<DragonQuestIVEffectFrame> result=new ArrayList<>();
  for(int i=0;i<count;i++){int at=i*108,flags=integer(rows,at+72);if(integer(rows,at+104)==0||(flags&1)==0)continue;int rotation=half(rows,at+76);long header=word(rows,at+84),sequence=word(rows,at+88),frames=word(rows,at+92);int phase=half(rows,at+98);if(!pointer(header,8)||!pointer(sequence,8)||!pointer(frames,12)||sequence!=header+8+phase*8L)throw new IOException("Native effect source identity");float[] matrix=new float[16];matrix[15]=1;
   for(int r=0;r<3;r++)for(int c=0;c<3;c++)matrix[c*4+r]=(short)half(rows,at+(r*3+c)*2)/4096f;
   for(int axis=0;axis<3;axis++){int value=integer(rows,at+20+axis*4);if(Math.abs((long)value)>10000000)throw new IOException("Native effect translation");matrix[12+axis]=value;}
   result.add(new DragonQuestIVEffectFrame(rotation,half(rows,at+78),phase,flags,Math.abs((long)integer(rows,at+60))<0x1c80&&Math.abs((long)integer(rows,at+68))<0x1c80?2:3,header,sequence,frames,matrix));
  }return Collections.unmodifiableList(result);
 }
 public static int[] rotationScale(byte[] quad,int at,byte[] table)throws IOException{
  if(quad==null||at<0||at>quad.length-12||table==null||table.length!=16384)throw new IOException("Native effect rotation bounds");int angle=half(quad,at+6)&4095,sine=(short)half(table,angle*4),cosine=(short)half(table,angle*4+2);int[] matrix={cosine,-sine,0,sine,cosine,0,0,0,4096},scale={(short)half(quad,at+8),(short)half(quad,at+10),0};for(int i=0;i<9;i++)matrix[i]=(short)((matrix[i]*scale[i%3])>>12);return matrix;
 }
 public static int[] composeView(float[] view,int[] local)throws IOException{
  if(view==null||view.length!=16||local==null||local.length!=9)throw new IOException("Native effect matrix bounds");int[] result=new int[9];for(int r=0;r<3;r++)for(int c=0;c<3;c++){long sum=0;for(int k=0;k<3;k++){float value=view[k*4+r];if(!Float.isFinite(value)||Math.abs(value)>8)throw new IOException("Native effect fixed matrix");sum+=(int)(value*4096)* (long)local[k*3+c];}result[r*3+c]=(int)Math.max(-32768,Math.min(32767,sum>>12));}return result;
 }
 public float[] vertices(byte[] frame,int at,int centerX,int centerY,int inset,byte[] table)throws IOException{
  int[] q=quad(frame,at,centerX,centerY,inset),local=rotationScale(frame,at,table),matrix=composeView(viewMatrix,local);int[] origin=new int[3];for(int r=0;r<3;r++){long value=(int)(viewMatrix[r]*4096)*(long)q[2]+(int)(viewMatrix[4+r]*4096)*(long)q[3];origin[r]=(int)(value>>12)+(int)viewMatrix[12+r];}float[] output=new float[12];for(int corner=0;corner<4;corner++){int x=q[0]+((corner&1)!=0?q[4]:0),y=q[1]+((corner&2)!=0?q[5]:0);for(int r=0;r<3;r++)output[corner*3+r]=origin[r]+(((long)matrix[r*3]*x+(long)matrix[r*3+1]*y)>>12);}return output;
 }
 static int units(int value){int scaled=value*125;return scaled/10+(scaled&1);}
 public static int[] quad(byte[] frame,int at,int centerX,int centerY,int inset)throws IOException{
  if(frame==null||at<0||at>frame.length-12||(inset!=2&&inset!=3)||centerX<Short.MIN_VALUE||centerX>Short.MAX_VALUE||centerY<Short.MIN_VALUE||centerY>Short.MAX_VALUE)throw new IOException("Native effect quad bounds");
  int u=frame[at]&255,v=frame[at+1]&255,ox=frame[at+2]&255,oy=frame[at+3]&255,w=frame[at+4]&255,h=frame[at+5]&255;
  if(w>=4){u++;w-=inset;}if(h>=4){v++;h-=inset;}if(u+w>=256)w--;if(v+h>=256)h--;int width=units(w),height=units(h),left=-(width/2),top=-(height/2);return new int[]{left,top,units(ox+centerX-128)-left,units(oy+centerY-128)-top,width,height,u,v,u+w,v+h};
 }
}
