package com.chimeragaming.pixelnavigator.games.poolradiance;
import java.util.*;

/** Interpret regional event scripts; temporary writes stay in local arrays. */
public final class PoolScript {
 public static final class Param {public int type,value,address=-1,start,end;public byte[] text;}
 public static final class Node {public int address,opcode,next;public Param[] parameters;}
 public static final class Result {
  public final String kind,text;public final int source;public final int[] values;public final String[] options;public final boolean random;
  Result(String k,String t,int at,int[] v,String[] choices,boolean rng){kind=k;text=t;source=at;values=v;options=choices;random=rng;}
 }
 final byte[] prg;final int region,entry,low,high;public final PoolNativeLogic nativeLogic;public final int[] memory;public final List<Integer> path=new ArrayList<>();final Map<Integer,Node> nodes;boolean eq,ge,random;int cursor=-1;final ArrayDeque<Integer> calls=new ArrayDeque<>();Result pending;
 public PoolScript(byte[] original,byte[] ram,byte[] sram,int region,Map<Integer,Node> decoded){if(original==null||original.length!=524288||region<0||region>=30)throw new IllegalArgumentException("Native regional program");prg=original;this.region=region;int logical=u(prg,63*8192+0x134b+region);low=u(prg,63*8192+0x1bd6+logical);high=u(prg,63*8192+0x1bd6+logical+1);entry=u(prg,59*8192+0xea3+region)*256;nodes=decoded==null?new HashMap<>():decoded;nativeLogic=new PoolNativeLogic(prg);nativeLogic.load(ram,sram);memory=nativeLogic.memory;memory[0x6b]=region;}
 static int u(byte[] b,int at){return b[at]&255;}int read(int at){at&=65535;if(at>=0xc000)return u(prg,62*8192+at-0xc000);if(at>=0x8000)return u(prg,(at<0xa000?low:high)*8192+(at&8191));return memory[at];}
 int value(Param p){if(p.type==0||p.type==2)return p.value;if(p.type==128)return p.start+1;return read(p.address)+(p.type==3?read(p.address+1)<<8:0);}int target(Param p){return p.address>=0?p.address:p.start+1;}
 void write(Param p,int value){int at=target(p);if(at<0||at>=0x8000)throw new IllegalStateException("Original script write bounds");memory[at]=value&255;if(p.type>=2)memory[(at+1)&32767]=(value>>>8)&255;}
 public Param parameter(int at){Param p=new Param();p.start=at;p.type=read(at++);if(p.type==0)p.value=read(at++);else if(p.type==2){p.value=read(at)|(read(at+1)<<8);at+=2;}else if(p.type==1||p.type==3||(p.type>128&&p.type<256)){p.address=read(at)|(read(at+1)<<8);at+=2;}else if(p.type==128){java.io.ByteArrayOutputStream text=new java.io.ByteArrayOutputStream();for(int n=0;n<2048;n++){int b=read(at++);if(b==181){p.text=text.toByteArray();break;}text.write(b);}if(p.text==null)throw new IllegalStateException("Original text bound");}else throw new IllegalStateException("Original typed argument");p.end=at;return p;}
 public Node node(int at){Node cached=nodes.get(at);if(cached!=null)return cached;if(at<0x8000||at>=0xc000)throw new IllegalStateException("Original instruction address");Node n=new Node();n.address=at;n.opcode=read(at++);if(n.opcode>=62)throw new IllegalStateException("Original opcode");int count=n.opcode<60?u(prg,63*8192+0x1043+n.opcode):n.opcode==60?1:0;boolean variable=n.opcode==21||n.opcode==37||n.opcode==38||n.opcode==43;List<Param> args=new ArrayList<>();if(variable)count=n.opcode==21?3:2;for(int i=0;i<count;i++){Param p=parameter(at);at=p.end;args.add(p);}if(variable){int extra=value(args.get(args.size()-1));if(extra<0||extra>=32)throw new IllegalStateException("Original variable arguments");for(int i=0;i<extra;i++){Param p=parameter(at);at=p.end;args.add(p);}}n.next=at;n.parameters=args.toArray(new Param[0]);nodes.put(n.address,n);return n;}
 void compare(int a,int b){eq=a==b;ge=a>=b;}
 public void nativeCell(){int x=memory[0x600],y=memory[0x601],f=memory[0x602],layout=memory[0x6c];if(x>15||y>15||f>3||layout>32)return;int logical=u(prg,60*8192+0x10ab+layout),page=u(prg,60*8192+0x10cc+layout);if(page<0xa0||page>0xbc)return;int bank=u(prg,63*8192+0x1bd6+logical),base=bank*8192+(page-0xa0)*256,cell=y*16+x,front=((y+(f==0?-1:f==2?1:0))&15)*16+((x+(f==1?1:f==3?-1:0))&15);memory[0x603]=(u(prg,base+(f/2)*256+cell)>>(f%2==0?4:0))&15;memory[0x604]=u(prg,base+512+cell);memory[0x609]=u(prg,base+512+front);}
 String text(Param p){byte[] bytes=p.text;if(bytes==null){java.io.ByteArrayOutputStream out=new java.io.ByteArrayOutputStream();int at=target(p);for(int i=0;i<2048;i++){int b=read(at+i);if(b==181)break;out.write(b);}bytes=out.toByteArray();}StringBuilder s=new StringBuilder();for(byte raw:bytes){int b=raw&255;if(b>=32&&b<127)s.append((char)b);else if(b==182)s.append('\n');}return s.toString().trim();}
 Result result(String kind,String text,Node n,int[] values,String[] options){cursor=n.next;pending=new Result(kind,text,n.address,values,options,random);return pending;}
 public void resume(int choice){if(pending==null)throw new IllegalStateException("No original event to resume");Node n=node(pending.source);int op=n.opcode;if(op==43){if(choice<0||choice>=n.parameters.length-2)throw new IllegalArgumentException("Original choice");Param target=new Param();target.type=1;target.address=target(n.parameters[0]);write(target,choice);}else if(op==39){for(int i=0;i<7;i++){memory[0x725a+i*2]=pending.values[i]&255;memory[0x725b+i*2]=(pending.values[i]>>>8)&255;}memory[0x7268]=pending.values[7]&255;}else if(op!=17&&op!=18)throw new IllegalStateException("Original action cannot be predicted");pending=null;}
 public Result run(int method,int randomValue){cursor=entry+method*4;calls.clear();pending=null;if(method==0)memory[0x7144]=0;return next(randomValue);}
 public Result next(int randomValue){if(cursor<0x8000||cursor>=0xc000)return null;int pc=cursor;ArrayDeque<Integer> stack=calls;Map<Long,Integer> loops=new HashMap<>();
  for(int step=0;step<5000;step++){Node n=node(pc);pc=n.next;path.add(n.address);long key=n.address;for(int i=0x500;i<0x510;i++)key=key*31+memory[i];for(int i=0x7138;i<0x713c;i++)key=key*31+memory[i];int visits=loops.containsKey(key)?loops.get(key):0;if(visits>=8)return null;loops.put(key,visits+1);int op=n.opcode;Param[] ps=n.parameters;int[] v=new int[ps.length];for(int i=0;i<v.length;i++)v[i]=value(ps[i]);
   switch(op){case 0:return null;case 1:pc=target(ps[0]);break;case 2:stack.push(pc);pc=target(ps[0]);break;
    case 3:if((ps[0].type&128)!=0){int a=target(ps[0]),b=target(ps[1]),i=0;while(i<256&&read(a+i)==read(b+i)&&read(a+i)!=181)i++;compare(read(a+i),read(b+i));}else compare(v[0],v[1]);break;
    case 4:write(ps[2],v[0]+v[1]);break;case 5:write(ps[2],v[1]-v[0]);break;case 6:write(ps[2],(v[1]&255)==0?65535:v[0]/(v[1]&255));break;case 7:write(ps[2],(v[0]&255)*(v[1]&255));break;
    case 8:random=true;write(ps[1],Math.min(v[0],randomValue));break;
    case 9:if((ps[0].type&128)!=0){int a=target(ps[0]),b=target(ps[1]);for(int i=0;i<256;i++){int z=read(a+i);memory[b+i]=z;if(z==181)break;}}else write(ps[1],v[0]);break;
    case 10:case 11:case 29:case 30:case 34:case 35:case 50:case 52:case 54:case 59:nativeLogic.skipClockDisplay=op==52;nativeLogic.handler(region,n.address,u(prg,59*8192+0xec1+op)|(u(prg,59*8192+0xeff+op)<<8),randomValue);random|=nativeLogic.randomRead;eq=(memory[0xac]&2)!=0;ge=(memory[0xac]&1)!=0;break;
    case 12:memory[0x88]=(v[0]-1)&255;memory[0x89]=v[1]>=128?Math.min(randomValue,2):v[1];memory[0x87]=(v[2]-1)&255;memory[0x8d]=memory[0x89]|128;break;
    case 13:if(memory[0x89]>0)memory[0x89]--;memory[0x8d]=memory[0x89]|128;break;
    case 14:if(v[0]<128){memory[0x87]=(v[0]-1)&255;memory[0x89]=0;}else if(memory[0x87]<128){memory[0x87]=255;memory[0x8d]=0;}break;
    case 15:case 16:case 21:case 49:case 51:case 58:case 60:case 61:break;
    case 17:case 18:{String t=text(ps[0]);if(!t.isEmpty())return result("text",t,n,v,new String[0]);break;}
    case 19:if(stack.isEmpty())return null;pc=stack.pop();break;
    case 20:compare(v[0],v[1]);if(eq)compare(v[2],v[3]);break;
    case 22:case 23:case 24:case 25:case 26:case 27:{boolean yes=op==22?eq:op==23?!eq:op==24?!ge:op==25?ge&&!eq:op==26?!ge||eq:ge;if(!yes)pc=node(n.next).next;break;}
    case 28:for(int i=12;i<16;i++)memory[0x6001+117*i]=0;for(int i=12;i<32;i++)memory[0x6ccd+22*i]=0;break;
    case 31:write(ps[1],target(ps[0]));break;
    case 32:return result("region","",n,v,new String[0]);
    case 33:if(v[0]<128)memory[0x6c]=v[0];break;
    case 36:return result("battle","",n,v,new String[0]);
    case 37:case 38:if(v[0]<v[1]){if(op==38)stack.push(pc);pc=target(ps[2+v[0]]);}break;
    case 39:return result("nativeLoot","",n,v,new String[0]);
    case 40:return result("resourceChange","",n,v,new String[0]);
    case 44:case 41:return result("nativeConversation","",n,v,new String[0]);
    case 42:write(ps[2],read((target(ps[0])+v[1])&65535));break;
    case 43:{String[] choices=new String[ps.length-2];for(int i=0;i<choices.length;i++)choices[i]=text(ps[i+2]);return result("choice","",n,v,choices);}
    case 45:{int target=target(ps[0]);if(target==0x8018)nativeCell();else if(target==0x801e||target==0x802d)return result("nativeTravel","",n,v,new String[0]);else if(target!=0xc003&&target!=0xc00f&&target!=0xc01e&&target!=0xc012&&target!=0xc015&&target!=0xc018&&target!=0xc01b)throw new IllegalStateException("Native call requires audit "+Integer.toHexString(target));break;}
    case 46:return result("hazard","",n,v,new String[0]);
    case 47:case 48:{int value=(op==47?v[0]&v[1]:v[0]|v[1])&255;write(ps[2],value);eq=value==0;ge=(ps[1].start&255)+ps[1].end-ps[1].start>=256;break;}
    case 53:{Param target=new Param();target.type=ps[2].type;target.address=(target(ps[1])+v[2])&65535;write(target,v[0]);break;}
    case 55:if(v[0]<128)memory[0x6d]=v[0];if(v[1]<128)memory[0x70]=v[1];break;
    case 57:return result("partyChoice","",n,v,new String[0]);
    case 56:return null;
    default:throw new IllegalStateException("Native opcode requires audit "+op);
   }
  }throw new IllegalStateException("Original script instruction bound");
 }
}
