package com.chimeragaming.pixelnavigator.games.poolradiance;

/** Original native background body and OAM, composed into a complete transparent unit. */
public final class PoolBattleUnit {
 public final int width,height;public final int[] pixels;
 PoolBattleUnit(int w,int h,int[] data){width=w;height=h;pixels=data;}
 static int pattern(byte[] chr,int[] banks,int address){int page=address/1024,bank=page<2?(banks[0]&254)+page:page<4?(banks[1]&254)+page-2:banks[page-2];if(bank<0||bank>=chr.length/1024)throw new IllegalArgumentException("Original CHR bank");return chr[bank*1024+(address&1023)]&255;}
 static int pixel(byte[] chr,int[] banks,int tile,int row,int column,int table){int at=table+tile*16,bit=7-column;return((pattern(chr,banks,at+row)>>bit)&1)|(((pattern(chr,banks,at+row+8)>>bit)&1)<<1);}
 public static PoolBattleUnit render(byte[] prg,byte[] chr,int[] colors,byte[] ram,byte[] sram,int slot,int overrideOrientation){if(slot<12||slot>31||chr.length!=131072||colors.length!=64)throw new IllegalArgumentException("Native unit source");PoolNativeLogic core=new PoolNativeLogic(prg);core.load(ram,sram);core.lowBank=58;core.highBank=52;int[] mem=core.memory;int pose=0x69a+slot*4;mem[pose]=8;mem[pose+1]=8;if(overrideOrientation>=0)mem[pose+3]=overrideOrientation;int instance=0x6ccd+22*slot,record=0x6001+(mem[instance+2]&15)*117,size=(mem[record+16]>>>4)&7,w=size==3||size==4?2:1,glyph=mem[pose+2];if(glyph>65)return null;
  mem[0x15]=mem[0x16]=mem[0x17]=mem[0x18]=0;mem[4]=slot*4;mem[5]=32;mem[0x7c]=record&255;mem[0x7d]=record>>>8;for(int at=0x200;at<0x300;at+=4)mem[at]=248;int[] screen=new int[256*240];
  if(glyph<51){int logical=mem[0x9d],bank=prg[63*8192+0x1bd6+logical]&255,base=mem[0x93]|mem[0x94]<<8;core.execute(0x89fb,0,0,128|slot,1);int palette=core.a&3;
   for(int column=0;column<w;column++){mem[0x9e]=16;mem[0x9f]=16+column*2;core.execute(0x8933,128|slot,0,0,1);int code=core.a;for(int y=0;y<16;y++)for(int x=0;x<16;x++){int pointer=base+code*4+(y/8)*2+x/8;if(pointer<0xa000||pointer>=0xc000)throw new IllegalArgumentException("Native metatile address");int tile=prg[bank*8192+pointer-0xa000]&255,mask=mem[0x7dba];if(mask!=0&&y>=8&&((mask&1)==0?x<8:x>=8))tile=0x9f;int v=pixel(chr,core.chrBanks,tile,y&7,x&7,(mem[0x13]&16)!=0?0x1000:0);if(v!=0)screen[(128+y)*256+128+column*16+x]=0xff000000|colors[mem[0x3c0+palette*4+v]&63];}}
  }
  core.execute(glyph>=51?0x8c7f:0x8b30,0,0,0,1);
  for(int at=0x2fc;at>=0x220;at-=4){int oy=mem[at],tile=mem[at+1],attr=mem[at+2],ox=mem[at+3];if(oy>=239)continue;for(int y=0;y<8;y++)for(int x=0;x<8;x++){int px=ox+x,py=oy+1+y;if(px>=256||py>=240)continue;int row=(attr&128)!=0?7-y:y,col=(attr&64)!=0?7-x:x,v=pixel(chr,core.chrBanks,tile,row,col,(mem[0x13]&8)!=0?0x1000:0);if(v!=0)screen[py*256+px]=0xff000000|colors[mem[0x3d0+(attr&3)*4+v]&63];}}
  int l=256,t=240,r=0,b=0;for(int y=0;y<240;y++)for(int x=0;x<256;x++)if(screen[y*256+x]!=0){l=Math.min(l,x);r=Math.max(r,x+1);t=Math.min(t,y);b=Math.max(b,y+1);}if(r<=l||b<=t)return null;int width=r-l,height=b-t;int[] result=new int[width*height];for(int y=0;y<height;y++)System.arraycopy(screen,(t+y)*256+l,result,y*width,width);return new PoolBattleUnit(width,height,result);
 }
}
