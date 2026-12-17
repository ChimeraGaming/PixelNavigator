package com.chimeragaming.pixelnavigator.games.dragonwars;

/** Bounded original event helpers executed only against a private memory copy. */
public final class DragonNativeLogic {
 final byte[] code;public final int[] memory=new int[32768];int lowBank=0,highBank=1,select=6,mode;public int a,x,y,pc,sp,p;public boolean randomRead;public long instructions;public interface Hook {boolean before(DragonNativeLogic cpu);}public Hook hook;
 static final int C=1,Z=2,I=4,D=8,B=16,U=32,V=64,N=128;
 public DragonNativeLogic(byte[] originalPrg){if(originalPrg==null||originalPrg.length!=262144)throw new IllegalArgumentException("Native PRG size");code=originalPrg;}
 public void load(byte[] ram,byte[] sram){if(ram.length!=2048||sram.length!=8192)throw new IllegalArgumentException("Native memory size");for(int i=0;i<2048;i++)memory[i]=ram[i]&255;for(int i=0;i<8192;i++)memory[0x6000+i]=sram[i]&255;}
 public void bank(int bank){if(bank<0||bank>15)throw new IllegalArgumentException("Native bank");lowBank=bank*2;highBank=bank*2+1;memory[12]=bank;memory[13]=0;memory[14]=0;mode=0;}
 public int read(int at){at&=65535;if(at>=0xe000)return code[31*8192+(at&8191)]&255;if(at>=0xc000)return code[((mode&64)!=0?lowBank:30)*8192+(at&8191)]&255;if(at>=0xa000)return code[highBank*8192+(at&8191)]&255;if(at>=0x8000)return code[((mode&64)!=0?30:lowBank)*8192+(at&8191)]&255;return memory[at<0x2000?at&2047:at];}
 void write(int at,int value){at&=65535;value&=255;if(at==0x8000){select=value&7;mode=value&192;}else if(at==0x8001){if(select==6)lowBank=value&31;else if(select==7)highBank=value&31;}else if(at<0x8000)memory[at<0x2000?at&2047:at]=value;}
 int fetch(){int v=read(pc);pc=(pc+1)&65535;return v;}int word(){int l=fetch();return l|(fetch()<<8);}int indirect(int at){return read(at)|(read((at+1)&65535)<<8);}int zeroWord(int at){return read(at&255)|(read((at+1)&255)<<8);}
 void flag(int mask,boolean on){p=on?p|mask:p&~mask;}int nz(int value){value&=255;flag(Z,value==0);flag(N,(value&128)!=0);return value;}void push(int v){memory[0x100+sp]=v&255;sp=(sp-1)&255;}int pop(){sp=(sp+1)&255;return memory[0x100+sp];}public void ret(){pc=((pop()|(pop()<<8))+1)&65535;}
 void compare(int left,int right){flag(C,left>=right);nz(left-right);}void adc(int value){int before=a,sum=a+value+(p&C);flag(C,sum>255);flag(V,((~(before^value)&(before^sum))&128)!=0);a=nz(sum);}
 int address(int mode,int op){switch(mode){case 0:return zeroWord((fetch()+x)&255);case 1:return fetch();case 2:return(pc++)&65535;case 3:return word();case 4:return(zeroWord(fetch())+y)&65535;case 5:return(fetch()+x)&255;case 6:return(word()+y)&65535;case 7:return(word()+x)&65535;default:throw new IllegalStateException("Native address mode");}}
 public void execute(int entry,int valueA,int valueX,int valueY,int randomValue){a=valueA&255;x=valueX&255;y=valueY&255;p=U|B;pc=entry;sp=0xfd;memory[0x1fe]=0xfd;memory[0x1ff]=0x5f;randomRead=false;
  for(int step=0;step<200000;step++){if(pc==0x5ffe){instructions+=step;return;}if(pc<0x8000)throw new IllegalStateException("Native code address "+Integer.toHexString(pc));if(hook!=null&&hook.before(this))continue;step();}throw new IllegalStateException("Native helper instruction bound at "+Integer.toHexString(pc)+" bank "+lowBank);
 }
 void step(){int op=fetch();switch(op){
  case 0x08:push(p|B|U);return;case 0x28:p=pop()|U;return;case 0x48:push(a);return;case 0x68:a=nz(pop());return;
  case 0x18:p&=~C;return;case 0x38:p|=C;return;case 0x58:p&=~I;return;case 0x78:p|=I;return;case 0xb8:p&=~V;return;case 0xd8:p&=~D;return;case 0xf8:p|=D;return;
  case 0x20:{int target=word(),back=(pc-1)&65535;push(back>>>8);push(back);pc=target;return;}case 0x60:ret();return;case 0x40:p=pop()|U;pc=pop()|(pop()<<8);return;case 0x4c:pc=word();return;case 0x6c:{int at=word();pc=read(at)|(read((at&0xff00)|((at+1)&255))<<8);return;}
  case 0x88:y=nz(y-1);return;case 0xc8:y=nz(y+1);return;case 0xca:x=nz(x-1);return;case 0xe8:x=nz(x+1);return;
  case 0x8a:a=nz(x);return;case 0x98:a=nz(y);return;case 0xaa:x=nz(a);return;case 0xa8:y=nz(a);return;case 0x9a:sp=x;return;case 0xba:x=nz(sp);return;case 0xea:return;
  case 0x24:case 0x2c:{int v=read(op==0x24?fetch():word());flag(Z,(a&v)==0);flag(N,(v&128)!=0);flag(V,(v&64)!=0);return;}
  case 0xa0:case 0xa4:case 0xac:case 0xb4:case 0xbc:{int at=op==0xa0?pc++:op==0xa4?fetch():op==0xac?word():op==0xb4?(fetch()+x)&255:(word()+x)&65535;y=nz(read(at));return;}
  case 0x84:case 0x8c:case 0x94:write(op==0x84?fetch():op==0x8c?word():(fetch()+x)&255,y);return;
  case 0xc0:case 0xc4:case 0xcc:compare(y,read(op==0xc0?pc++:op==0xc4?fetch():word()));return;
  case 0xe0:case 0xe4:case 0xec:compare(x,read(op==0xe0?pc++:op==0xe4?fetch():word()));return;
 }
 if((op&31)==16){int offset=fetch();if(offset>=128)offset-=256;int group=op>>>5;boolean branch=group==0?(p&N)==0:group==1?(p&N)!=0:group==2?(p&V)==0:group==3?(p&V)!=0:group==4?(p&C)==0:group==5?(p&C)!=0:group==6?(p&Z)==0:(p&Z)!=0;if(branch)pc=(pc+offset)&65535;return;}
 if((op&3)==1){int mode=(op>>>2)&7,kind=op>>>5;if(kind==4&&mode==2)throw new IllegalStateException("Native invalid store");int at=address(mode,op),v=kind==4?0:read(at);switch(kind){case 0:a=nz(a|v);return;case 1:a=nz(a&v);return;case 2:a=nz(a^v);return;case 3:adc(v);return;case 4:write(at,a);return;case 5:a=nz(v);return;case 6:compare(a,v);return;case 7:adc(v^255);return;}}
 if((op&3)==2){int mode=(op>>>2)&7,kind=op>>>5,at=-1,v;if(mode==2&&kind<4)v=a;else{if(mode==0&&kind==5)at=pc++;else if(mode==1)at=fetch();else if(mode==3)at=word();else if(mode==5)at=(fetch()+(kind==4||kind==5?y:x))&255;else if(mode==7&&kind!=4)at=(word()+(kind==5?y:x))&65535;else throw new IllegalStateException("Native group2 "+Integer.toHexString(op));v=kind==4?0:read(at);}int carry=p&C;switch(kind){case 0:flag(C,(v&128)!=0);v=nz(v<<1);break;case 1:flag(C,(v&128)!=0);v=nz((v<<1)|carry);break;case 2:flag(C,(v&1)!=0);v=nz(v>>>1);break;case 3:flag(C,(v&1)!=0);v=nz((v>>>1)|(carry<<7));break;case 4:write(at,x);return;case 5:x=nz(v);return;case 6:v=nz(v-1);break;case 7:v=nz(v+1);break;}if(at<0)a=v;else write(at,v);return;}
 throw new IllegalStateException("Unsupported native opcode "+Integer.toHexString(op)+" at "+Integer.toHexString((pc-1)&65535));
 }
 public void handler(int bank,int sourceAddress,int handler){bank(bank);memory[0xb0]=(sourceAddress+1)&255;memory[0xb1]=(sourceAddress+1)>>>8;execute(handler,0,0,0,0);}
}
