package com.chimeragaming.pixelnavigator.games.dragonwars;
import java.util.*;

/** Bounded original area program. Its temporary writes remain in private memory. */
public final class DragonScript {
 static final int[] ARITY={1,1,1,1,1,2,2,2,0,2,1,1,1,0,0,1,1,1,2,0,0,0,2,2,2,1,1,2,0,0,2,0,2,0,0,2,2,0,4,-1,-1,4,-1,1,0,4,1,1,1,0,0,0,1,0,0,1,1,2,0,1,0,2,0,1,1,1,1,1,1,2,1,0,0,0,0,1,1,1,-1,-1,-1,1,0,1,0,0,2,2,0,0,0,1,0,1,2,0,1,0,8,2,0,2,1,1,0,1,1,1,0,0,0,1,0,0,0,0};
 public static final class Node {public final int address,opcode,next;public final int[] args,branches;Node(int a,int o,int n,int[] v,int[] b){address=a;opcode=o;next=n;args=v;branches=b;}}
 public static final class Result {public final String kind,text;public final Node node;public final int[] values;Result(String k,String t,Node n,int[] v){kind=k;text=t;node=n;values=v;}}
 public final DragonNativeLogic nativeLogic;public final int[] memory;final byte[] prg;final int bank;final Map<Integer,Node> nodes;final ArrayDeque<Integer> calls=new ArrayDeque<>();int cursor;public final List<Integer> path=new ArrayList<>();Result pending;
 public DragonScript(byte[] prg,byte[] ram,byte[] sram,int area,int x,int y,int facing,int member,Map<Integer,Node> cache){this.prg=prg;bank=area<15?10:11;nativeLogic=new DragonNativeLogic(prg);nativeLogic.load(ram,sram);memory=nativeLogic.memory;nativeLogic.bank(bank);memory[0x6a29]=x;memory[0x6a2a]=y;memory[0x6a2b]=area;memory[0x6a2c]=facing;memory[0xa2]=member;nodes=cache==null?new HashMap<>():cache;nativeLogic.hook=c->{int pc=c.pc;if(pc==0xf733||pc==0xf774||pc==0xf786||pc==0xf79b||pc==0xf7ad||pc==0xf7bf||pc==0xf7d1||pc==0xe0fa||pc==0xe429||pc==0xe641||pc==0xed7f||pc==0xed95||pc==0xe622||pc==0xf236||pc==0xe57d||pc==0xf7fa||pc==0xf5ef){c.ret();return true;}return false;};}
 int read(int at){if(at<0x8000||at>=0xc000)throw new IllegalStateException("Original area address");return prg[bank*16384+at-0x8000]&255;}
 public Node node(int pc){Node old=nodes.get(pc);if(old!=null)return old;int op=read(pc);if(op==255){Node n=new Node(pc,op,pc+1,new int[0],new int[0]);nodes.put(pc,n);return n;}if(op>=116)throw new IllegalStateException("Original event opcode");int len=ARITY[op];if(op==39)len=5;if(op==40)len=9;if(op==42||op==78||op==79||op==80){int count=read(pc+1);if(count<1||count>4)throw new IllegalStateException("Native encounter groups");len=1+3*count+6;}int[] args=new int[len];for(int i=0;i<len;i++)args[i]=read(pc+1+i);int[] branches=op==5||op==6||op==7||op==9?new int[]{args[0]|args[1]<<8}:op==39||op==40?new int[(len-1)/2]:op==42||op==78||op==79||op==80?new int[3]:new int[0];if(op==39||op==40)for(int i=0;i<branches.length;i++)branches[i]=args[1+i*2]|args[2+i*2]<<8;if(op==42||op==78||op==79||op==80)for(int i=0;i<3;i++)branches[i]=args[len-6+i*2]|args[len-5+i*2]<<8;for(int target:branches)if(target<0x8000||target>=0xc000)throw new IllegalStateException("Original branch bound");Node n=new Node(pc,op,pc+1+len,args,branches);nodes.put(pc,n);return n;}
 Result result(String k,String t,Node n,int[] values){return pending=new Result(k,t,n,values);}
 public Result run(int entry){cursor=entry;calls.clear();pending=null;return next();}
 public void resume(int choice){if(pending==null)return;Node n=pending.node;if(pending.kind.equals("choice")){if(choice<0||choice>=n.branches.length)throw new IllegalArgumentException("Native choice");cursor=n.branches[choice];}else if(!pending.kind.equals("text")&&!pending.kind.equals("portrait"))throw new IllegalStateException("Choose this action in the game");pending=null;}
 void helper(Node n){int offset=15*16384+0xd4b+n.opcode*2,target=(prg[offset]&255)|((prg[offset+1]&255)<<8);nativeLogic.handler(bank,n.address,target);}
 int word(int[] v){return v[0]|v[1]<<8;}
 public Result next(){pending=null;Map<Integer,Integer> visits=new HashMap<>();for(int step=0;step<1024;step++){Node n=node(cursor);int op=n.opcode;cursor=n.next;path.add(n.address);int count=visits.containsKey(n.address)?visits.get(n.address):0;if(count>8)throw new IllegalStateException("Original event loop bound");visits.put(n.address,count+1);int[] a=n.args;if(op==255)return null;if(op<5){String t=DragonNativeText.text(prg,memory,bank,op,a[0]);if(!t.isEmpty())return result("text",t,n,a);continue;}
 switch(op){case 5:case 6:if(((memory[0x600]&1)!=0)==(op==5))cursor=n.branches[0];break;case 7:calls.push(cursor);cursor=n.branches[0];break;case 8:if(calls.isEmpty())return null;cursor=calls.pop();break;case 9:cursor=n.branches[0];break;
 case 19:return result("chance","A native random condition changes this interaction.",n,a);
 case 27:case 28:case 30:case 31:case 32:case 33:case 35:return result("partyEffect","",n,a);
 case 36:case 94:return result("payment","",n,a);
 case 38:case 45:return result("travel","",n,a);
 case 39:case 40:return result("choice","Choose in the game.",n,a);
 case 42:case 78:case 79:case 80:{int[] groups=a.clone();for(int i=0;i<groups[0];i++){nativeLogic.bank(bank);nativeLogic.execute(0xd4ae,groups[1+3*i],0,0,0);groups[1+3*i]=memory[0xb2];}return result("battle","",n,groups);}
 case 55:case 72:case 73:case 74:case 95:case 97:case 98:case 100:case 102:case 104:case 113:return result("interaction","",n,a);
 case 61:case 86:case 87:memory[0x520]=a[0];memory[0x540]=a[1];return result("portrait","",n,a);
 case 63:case 64:case 103:return result("item","",n,a);
 case 65:case 83:{memory[0xbe]=a[0];nativeLogic.bank(bank);nativeLogic.execute(op==65?0xd5f6:0xd90b,0,0,0,0);boolean owns=(memory[0x600]&1)==(op==83?1:0);if(!owns)return result("requiresItem","",n,a);helper(n);break;}
 case 67:helper(n);break;
 case 56:memory[0xbb]=a[0];nativeLogic.bank(1);nativeLogic.execute(0xad30,0,0,0,0);if(memory[0x6008]>0&&memory[0x6008]<=50){int[] rows=new int[memory[0x6008]*4];for(int i=0;i<rows.length;i++)rows[i]=memory[0x6010+i];return result("loot","",n,rows);}break;
 case 88:case 90:case 93:case 99:case 114:return result("interaction","",n,a);
 case 105:case 106:case 107:{int id=a[0],at=6*16384+0xee0+id*16;memory[0x520]=prg[at]&255;memory[0x540]=prg[at+1]&255;return result("portrait","",n,new int[]{memory[0x520],memory[0x540]});}
 case 115:return result("blocked","",n,a);
 case 13:case 14:case 17:case 43:case 46:case 52:case 59:case 60:case 62:case 71:case 82:case 89:case 92:case 108:case 109:case 110:break;
 default:helper(n);break;
 }
 }throw new IllegalStateException("Original event instruction bound");}
 public int outcomes(int at){ArrayDeque<Integer> todo=new ArrayDeque<>();Set<Integer> seen=new HashSet<>();todo.add(at);int flags=0;while(!todo.isEmpty()&&seen.size()<8192){Node n=node(todo.remove());if(!seen.add(n.address))continue;int op=n.opcode;if(op==255||op==8)continue;if(op==38||op==45){flags|=4;continue;}if(op==56||op==63||op==64||op==103)flags|=1;if(op==42||op==78||op==79||op==80)flags|=2;for(int branch:n.branches)todo.add(branch);if(op!=9&&op!=39&&op!=40&&op!=42&&op!=78&&op!=79&&op!=80)todo.add(n.next);}return flags;}
}
