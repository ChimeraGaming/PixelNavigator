package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.nio.file.*;import java.util.*;
public final class Dq4PickupHostTest{
 static int checks;static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
 static void word(byte[] ram,int at,int value){for(int i=0;i<4;i++)ram[at+i]=(byte)(value>>>(i*8));}
 static DragonQuestIVState.Snapshot state(byte[] ram)throws Exception{return new DragonQuestIVState(new Dq4StateHostTest.Client(ram)).readNative();}
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);byte[] unclaimed=null;
  for(String name:new String[]{"claimed-01","unclaimed-01","unclaimed-02","claimed-02"}){
   byte[] ram=Files.readAllBytes(root.resolve(name+"-ram.bin"));DragonQuestIVState.Snapshot snapshot=state(ram);
   check(snapshot!=null&&snapshot.hasFlags()&&snapshot.hasPickups,"Live native flags and item table "+name);
   check(snapshot.pickups.size()==3,"Native table contains exactly three real loot sites, excluding eight empty containers");int herbs=0,pending=0;
   for(DragonQuestIVState.Pickup item:snapshot.pickups){
    if(!snapshot.isClaimed(item.flag))pending++;
    if(item.item==110){herbs++;check(item.flag==0x10220&&item.type==11&&item.kind==0,"Exact native Herb barrel record");check(item.x==-700&&item.y==0&&item.z==-1500,"Native cached Herb coordinates");check(snapshot.isClaimed(item.flag)==name.startsWith("claimed"),"Claimed bit follows both real pickups and reset");}
   }
   check(herbs==1&&pending==(name.startsWith("claimed")?2:3),"Only the claimed Herb marker disappears");
   if(name.equals("unclaimed-02"))unclaimed=ram;
   Dq4StateHostTest.Client client=new Dq4StateHostTest.Client(ram);DragonQuestIVState reader=new DragonQuestIVState(client);reader.readNative();int before=client.calls;check(reader.readNative()!=null&&client.calls-before==2,"Native items stay in two serialized steady batches");
  }
  check(unclaimed!=null,"Unclaimed fixture present");byte[] ram=unclaimed.clone();word(ram,(int)DragonQuestIVState.FIELD,0);DragonQuestIVState.Snapshot snapshot=state(ram);check(snapshot!=null&&!snapshot.hasPickups,"Missing item table cannot break the map or invent markers");
  ram=unclaimed.clone();int field=(int)(DragonQuestIVState.word(ram,(int)DragonQuestIVState.FIELD)&0x1fffff);ram[field+0xc0]=1;ram[field+0xc1]=9;snapshot=state(ram);check(snapshot!=null&&!snapshot.hasPickups,"Oversize item table rejected without losing tracking");
  ram=unclaimed.clone();field=(int)(DragonQuestIVState.word(ram,(int)DragonQuestIVState.FIELD)&0x1fffff);int table=(int)(DragonQuestIVState.word(ram,field+0x90)&0x1fffff),herb=table+3*40;
  word(ram,herb,0x20010001);ram[0x10360]|=2;snapshot=state(ram);check(snapshot.isClaimed(0x20010001),"Native local-bank flag resolves independently of persistent bank");check(!snapshot.isClaimed(0x10220),"Local flag cannot alias persistent Herb flag");
  ram=unclaimed.clone();int desc=(int)DragonQuestIVState.word(ram,herb+8);word(ram,herb+8,desc&~16);snapshot=state(ram);check(snapshot.pickups.size()==2,"Inactive native search site is not advertised");
  ram=unclaimed.clone();word(ram,herb,0x60010001);snapshot=state(ram);check(snapshot.pickups.size()==2,"Unsupported flag bank cannot create a permanent false marker");
  Dq4StateHostTest.Client failure=new Dq4StateHostTest.Client(unclaimed);failure.dropped=DragonQuestIVState.FLAGS;DragonQuestIVState reader=new DragonQuestIVState(failure);check(reader.readNative()==null,"Incomplete claim flags cannot publish false unclaimed items");
  System.out.println("PASS "+checks+" native hidden-item and claimed-flag checks");
 }
}
