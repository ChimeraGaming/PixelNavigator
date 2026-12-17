package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;
import java.nio.file.*;
import java.util.*;
public final class DragonWarriorIIIStateTest {
 static int checks;
 static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
 static byte[] bytes(Path p,String suffix)throws Exception{return Files.readAllBytes(Paths.get(p.toString()+suffix));}
 static byte[][] banks(Path p)throws Exception{byte[][] b=new byte[8][];for(int n=0;n<8;n++)b[n]=bytes(p,"-wram"+n+".bin");return b;}
 static DragonWarriorIIIState.Snapshot capture(Path p)throws Exception{return DragonWarriorIIIState.decode(banks(p),bytes(p,"-high.bin"),bytes(p,"-oam.bin"),bytes(p,"-vram0.bin"),bytes(p,"-vram1.bin"));}
 public static final class Client {
  final byte[][] banks;final byte[] rom,high,oam,vram,expanded;int calls,largest,traffic;Client lateFrame;boolean transition,treasureChange,animationChange,scenePhaseChange,sceneModeChange,wrongGame,disconnected;
  Client(Path p,byte[] rom)throws Exception{banks=banks(p);this.rom=rom;high=bytes(p,"-high.bin");oam=bytes(p,"-oam.bin");vram=bytes(p,"-vram0.bin");expanded=new byte[24576];for(int n=2;n<8;n++)System.arraycopy(banks[n],0,expanded,(n-2)*4096,4096);}
  void follow(Client next){
   for(int n=0;n<8;n++)System.arraycopy(next.banks[n],0,banks[n],0,4096);
   System.arraycopy(next.high,0,high,0,256);System.arraycopy(next.oam,0,oam,0,160);System.arraycopy(next.vram,0,vram,0,8192);
   for(int n=2;n<8;n++)System.arraycopy(banks[n],0,expanded,(n-2)*4096,4096);
  }
  byte[] at(long address,int count){
   // This reproduces the exact stock Gambatte descriptors and official RetroArch lookup.
   long[] starts={0xc000,0xd000,0xff80,0x8000,0xfe00,0,0xff00,0x10000};
   long[] selects={0,0,0,0,0xffffffe0L,0,0,0xffffa000L};
   byte[][] data={banks[0],banks[1],Arrays.copyOfRange(high,128,256),vram,oam,Arrays.copyOf(rom,16384),Arrays.copyOfRange(high,0,128),expanded};
   for(int n=0;n<starts.length;n++){
    long offset=address-starts[n];boolean match=selects[n]==0?offset>=0&&offset<data[n].length:((starts[n]^address)&selects[n])==0;
    if(match&&offset>=0&&offset+count<=data[n].length)return Arrays.copyOfRange(data[n],(int)offset,(int)offset+count);
   }return null;
  }
  public Map<Long,byte[]> readBatch(List<kotlin.Pair<Long,Integer>> requests,long timeout){
   calls++;if(lateFrame!=null&&calls==2)follow(lateFrame);if(transition&&calls==2)banks[0][0xc78]++;if(scenePhaseChange&&calls==2)banks[0][0xcd2]++;if(sceneModeChange&&calls==2)banks[0][0x295]=2;if(treasureChange&&calls==2)banks[0][0xbeb]^=2;
   Map<Long,byte[]> out=new HashMap<>();for(kotlin.Pair<Long,Integer> request:requests){long a=request.getFirst();int n=request.getSecond();largest=Math.max(largest,n);traffic+=n;if(disconnected)continue;if(animationChange&&a==0xc180)banks[0][0xd7c]++;byte[] value=at(a,n);if(value!=null){if(wrongGame&&a==0x100)value[0]^=1;out.put(a,value);}}return out;
  }
 }
 public static void main(String[] args)throws Exception {
  Path repo=Paths.get(args[0]),base=repo.resolve("build/dragon-warrior-iii/state-research");byte[] rom=Files.readAllBytes(base.resolve("cartridge.gbc"));
  Path forest=base.resolve("motion/00-none-2");DragonWarriorIIIState.Snapshot state=capture(forest);
  check(state!=null&&state.field&&state.mode==2&&!state.battle,"Native field mode");
  check(state.mapGroup==0x4e&&state.mapVariant==0&&state.headerBank==0xd6&&state.headerPointer==0x6325,"Original dream header identity");
  check(state.mapKey().equals("map-d6-6325")&&state.widthTiles==16&&state.heightTiles==16,"Physical header map key and dimensions");
  check(state.cameraX==0&&state.cameraY==0&&state.x==72&&state.y==112,"Native controlled leader point");
  check(state.rawActors.size()==2&&state.rawActors.get(0).screenX==64&&state.rawActors.get(0).screenY==96,"Actual 8x16 hardware parts");
  check(Arrays.equals(Arrays.copyOfRange(state.palette,0,64),bytes(forest,"-bgpal.bin"))&&Arrays.equals(Arrays.copyOfRange(state.palette,64,128),bytes(forest,"-objpal.bin")),"Native engine palettes independently equal hardware palettes");
  DragonWarriorIIIState.Snapshot up=capture(base.resolve("motion/02-up-13")),right=capture(base.resolve("motion-right/01-right-11"));
  check(up.x==72&&up.y==102&&right.x==82&&right.y==112,"Naturally captured continuous movement on both axes");
  check(!capture(base.resolve("title/02-none-847")).field&&capture(base.resolve("title/02-none-847")).title,"Title excludes stale field state");
  check(!capture(base.resolve("motion/05-none-270")).field,"Story waterfall renderer does not fabricate current stored map");
  Path cave=base.resolve("questions/pulse-100");state=capture(cave);check(state.cameraX==112&&state.cameraY==320&&state.x==200&&state.y==400,"Scrolled cave native camera and point");
  Path town=base.resolve("test-north/05-none-767");state=capture(town);check(state.field&&state.rawActors.size()>=8&&state.x==488&&state.y==192,"NPC0 is not presumed to be leading player; authoritative point retained");
  DragonWarriorIIIState.Snapshot potBefore=capture(base.resolve("actual-pot/before")),potAfter=capture(base.resolve("actual-pot/after-close"));
  check(potBefore.treasureStatus(0x22,1)==0&&potAfter.treasureStatus(0x22,1)==1,"Naturally opened TinyMedal barrel exact original flag");
  check((potBefore.ram[0xbeb]&255)==1&&(potAfter.ram[0xbeb]&255)==3,"Only original barrel collection bit changed");
  check(!capture(base.resolve("door-command/03-none-88")).field&&capture(base.resolve("door-command/03-none-88")).mode==5,"Actual ordinary menu mode excludes stale field");
  DragonWarriorIIIState.Snapshot world=capture(base.resolve("world-natural/03-none-152")),worldStep=capture(base.resolve("world-natural/05-none-167"));
  check(world.world&&world.field&&world.mapKey().equals("map-b0-57d0")&&world.widthTiles==256&&world.heightTiles==256,"Naturally reached original World of Light");
  check(world.cameraX==2672&&world.cameraY==3394&&world.x==2760&&world.y==3474,"Native world camera retains continuous sub-tile movement");
  check(worldStep.cameraX==2685&&worldStep.cameraY==3392&&worldStep.x==2773&&worldStep.y==3472,"Natural continuous world party point follows original camera producer");
  check(!capture(base.resolve("world-natural/00-down-17")).field,"World reload latch rejects old town resource header");
  int nativeCases=0;for(String line:Files.readAllLines(base.resolve("native-positions.tsv"))){String[] fields=line.split("\t");int[] v=new int[8];for(int n=0;n<8;n++)v[n]=Integer.parseInt(fields[n]);
   byte[][] b=new byte[8][4096];b[0][0x295]=2;b[0][0xc78]=127;b[0][0xcc0]=(byte)0x80;b[0][0xcc2]=0x40;b[0][0xcd3]=16;b[0][0xcd4]=16;b[0][0xca7]=(byte)v[2];b[0][0xca6]=(byte)v[3];
   byte[] h=new byte[256];h[0x40]=(byte)0x87;h[0xb8]=(byte)v[4];h[0xb9]=(byte)(v[4]>>8);h[0xba]=(byte)v[5];h[0xbb]=(byte)(v[5]>>8);
   state=DragonWarriorIIIState.decode(b,h,new byte[160],new byte[8192],null);
   check(state!=null&&state.world&&state.x==(v[6]&4095)&&state.y==(v[7]&4095),"Original CPU case "+nativeCases);nativeCases++;
  }check(nativeCases==405,"All independent original CPU cases consumed");
  int treasureCases=0;for(String line:Files.readAllLines(base.resolve("native-treasure-flags.tsv"))){String[] row=line.split("\t");int kind=Integer.parseInt(row[0]),id=Integer.parseInt(row[1]),address=Integer.parseInt(row[2]),mask=Integer.parseInt(row[3]);
   byte[][] b=banks(forest);Arrays.fill(b[0],0xbbb,0xc1b,(byte)0);state=DragonWarriorIIIState.decode(b,bytes(forest,"-high.bin"),bytes(forest,"-oam.bin"),bytes(forest,"-vram0.bin"),null);
   check(state.treasureStatus(kind,id)==0,"Original native clear treasure flag");b[0][address-0xc000]=(byte)mask;check(state.treasureStatus(kind,id)==1&&state.treasureCollected(kind,id),"Original native exact set treasure flag");treasureCases++;
  }check(treasureCases==588,"All original CPU reward and flag records consumed");
  check(state.treasureStatus(0x21,132)==-1&&state.treasureStatus(4,0)==-1&&state.treasureStatus(0x0d,122)==-1,"Unproven object and out-of-table IDs remain unknown");
  Client client=new Client(forest,rom);check(client.at(0x12000,512)==null&&client.at(0x13000,512)==null,"Actual descriptor selection holes reproduced");
  DragonWarriorIIIState reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));state=reader.readNative();
  check(state!=null&&state.field&&client.calls==2&&client.largest==8193,"Single warm data batch and late consistency check");
  for(int bank=0;bank<8;bank++)check(Arrays.equals(state.wramBanks[bank],banks(forest)[bank]),"Exact physical bank "+bank);
  check(client.traffic<42000&&state.vram1.length==0,"Bounded loopback traffic; unavailable VRAM1 is explicit");
  // Replay two genuine native moving-world frames across the read boundary.
  // The second batch verifies generation identity, not that the character has stopped.
  Client movingClient=new Client(base.resolve("world-natural/03-none-152"),rom);
  movingClient.lateFrame=new Client(base.resolve("world-natural/05-none-167"),rom);
  DragonWarriorIIIState movingReader=new DragonWarriorIIIState(movingClient,Arrays.copyOfRange(rom,0x100,0x150));
  DragonWarriorIIIState.Snapshot movingFirst=movingReader.readNative();
  check(movingFirst!=null&&movingFirst.field&&movingFirst.world&&!movingReader.trackingResetSuggested&&movingReader.status.equals("Live"),"Actual native camera movement during identity read remains live");
  check(movingFirst.cameraX==world.cameraX&&movingFirst.cameraY==world.cameraY&&movingFirst.x==world.x&&movingFirst.y==world.y,"Moving read retains the complete first captured frame rather than mixing in the later camera");
  check(DragonWarriorIIIState.word(movingClient.high,0xb8)!=movingFirst.cameraX&&DragonWarriorIIIState.word(movingClient.high,0xba)!=movingFirst.cameraY,"The actual native camera advanced on both axes before the identity batch");
  DragonWarriorIIIState.Snapshot movingNext=movingReader.readNative();
  check(movingNext!=null&&movingNext.cameraX==worldStep.cameraX&&movingNext.cameraY==worldStep.cameraY&&movingNext.x==worldStep.x&&movingNext.y==worldStep.y,"Next poll immediately follows the second genuine moving frame without waiting for release");
  Client movingReload=new Client(base.resolve("world-natural/03-none-152"),rom);
  movingReload.lateFrame=new Client(base.resolve("world-natural/00-down-17"),rom);
  DragonWarriorIIIState movingReloadReader=new DragonWarriorIIIState(movingReload,Arrays.copyOfRange(rom,0x100,0x150));
  check(movingReloadReader.readNative()==null&&movingReloadReader.trackingResetSuggested&&movingReloadReader.status.equals("Entering area"),"Actual native reload latch during a moving read still rejects a torn generation");
  // The original waterfall/personality renderer deliberately retains the forest header.
  // Reuse one reader across the actual progression; it must never stall or invent a field.
  client=new Client(forest,rom);reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));
  check(reader.readNative().field,"Transition sequence starts in the actual live forest");
  for(String scene:new String[]{"motion/04-up-150","motion/05-none-270","waterfall-walk/00-right-17","waterfall-walk/01-up-178","waterfall-walk/02-none-478","waterfall-walk/03-a-485","waterfall-walk/04-none-665","questions/pulse-010","questions/pulse-020","questions/pulse-030","questions/pulse-040"}){
   client.follow(new Client(base.resolve(scene),rom));state=reader.readNative();
   check(state!=null&&state.mode==7&&!state.field&&state.scene&&!state.transitioning&&state.sceneKey().equals("scene-waterfall")&&state.mapKey().equals("map-d6-6325"),"Native story renderer excludes its deliberately stale forest map: "+scene);
   check(!reader.trackingResetSuggested&&reader.status.equals("Live"),"Repeated valid story polling remains available: "+scene);
  }
  state=capture(base.resolve("motion/05-none-270"));
  check(state.scene&&state.scenePhase==0&&state.cameraX==48&&state.cameraY==80&&state.x==120&&state.y==192,"Native waterfall scene camera and controlled feet use their own renderer");
  check(state.rawActors.size()>2&&state.rawActors.get(0).screenX==64&&state.rawActors.get(0).worldX==112,"Scene original OAM uses waterfall projection, not stale forest coordinates");
  state=capture(base.resolve("questions/pulse-010"));
  check(state.scene&&state.scenePhase==1&&state.high[0x43]==96&&state.cameraX==(state.high[0x96]&255)&&state.cameraY==(state.high[0x9a]&255),"Mode7 camera follows the original base-register shadows including its dialogue page");
  state=capture(base.resolve("questions/pulse-030"));
  check(state.scenePlayerKnown&&state.x==state.cameraX+(state.oam[1]&255)&&state.y==state.cameraY+(state.oam[0]&255),"Dialogue scratch reuse cannot displace the source-proven controlled OAM pair");
  check(state.rawActors.get(0).player&&state.rawActors.get(1).player&&!state.rawActors.get(2).player,"Only the exact native scene-owned character pair is marked player");
  byte[] brokenPair=bytes(base.resolve("motion/05-none-270"),"-oam.bin");brokenPair[7]=1;
  DragonWarriorIIIState.Snapshot unknownPlayer=DragonWarriorIIIState.decode(banks(base.resolve("motion/05-none-270")),bytes(base.resolve("motion/05-none-270"),"-high.bin"),brokenPair,new byte[8192],null);
  check(unknownPlayer.scene&&!unknownPlayer.scenePlayerKnown&&unknownPlayer.x==0&&unknownPlayer.y==0,"An unproven scene character is explicitly unknown, never replaced by a guessed NPC");
  Client phaseClient=new Client(base.resolve("motion/05-none-270"),rom);phaseClient.scenePhaseChange=true;
  DragonWarriorIIIState phaseReader=new DragonWarriorIIIState(phaseClient,Arrays.copyOfRange(rom,0x100,0x150));
  check(phaseReader.readNative()==null&&!phaseReader.trackingResetSuggested,"Late waterfall phase change rejects mixed scene without clearing unrelated animation history");
  check(phaseReader.readNative()!=null&&phaseReader.status.equals("Live"),"Waterfall phase retry recovers on the same reader");
  Client oldFieldClient=new Client(base.resolve("motion/05-none-270"),rom);oldFieldClient.transition=true;
  DragonWarriorIIIState oldFieldReader=new DragonWarriorIIIState(oldFieldClient,Arrays.copyOfRange(rom,0x100,0x150));
  check(oldFieldReader.readNative().scene&&!oldFieldReader.trackingResetSuggested,"Waterfall uses native scene identity rather than its irrelevant retained field group");
  Client newModeClient=new Client(base.resolve("motion/05-none-270"),rom);newModeClient.sceneModeChange=true;
  DragonWarriorIIIState newModeReader=new DragonWarriorIIIState(newModeClient,Arrays.copyOfRange(rom,0x100,0x150));
  check(newModeReader.readNative()==null&&newModeReader.trackingResetSuggested,"Actual renderer generation change during waterfall polling rejects the mixed scene");
  Path thor=repo.resolve("build/dragon-warrior-iii/transition-fix/live/pn-dw3-transition/current");
  state=DragonWarriorIIIState.decode(banks(thor),bytes(thor,"-high.bin"),bytes(thor,"-oam.bin"),bytes(thor,"-vram0.bin"),new byte[0]);
  check(state.scene&&!state.field&&!state.transitioning&&state.scenePlayerKnown&&state.cameraX==48&&state.cameraY==64&&state.x==152&&state.y==160,"Actual user waterfall capture resolves original scene and native controlled character");
  Client thorClient=new Client(thor,rom);DragonWarriorIIIState thorReader=new DragonWarriorIIIState(thorClient,Arrays.copyOfRange(rom,0x100,0x150));
  check(thorReader.readNative().scene&&thorReader.status.equals("Live"),"Actual user memory capture passes the production scene read path");
  byte[][] sceneBanks=banks(base.resolve("motion/05-none-270"));sceneBanks[0][0xcd2]=4;
  check(!DragonWarriorIIIState.decode(sceneBanks,bytes(base.resolve("motion/05-none-270"),"-high.bin"),new byte[160],new byte[8192],null).scene,"Unproven native waterfall phase stays unsupported");
  sceneBanks[0][0xcd2]=0;sceneBanks[0][0x299]=1;
  check(!DragonWarriorIIIState.decode(sceneBanks,bytes(base.resolve("motion/05-none-270"),"-high.bin"),new byte[160],new byte[8192],null).scene,"Waterfall reload excludes unfinished native assets");
  client.follow(new Client(base.resolve("questions/pulse-050"),rom));state=reader.readNative();
  check(state!=null&&state.mode==2&&!state.field&&state.ram[0x299]==1,"Original cave reload cannot reuse the previous forest header");
  client.follow(new Client(cave,rom));state=reader.readNative();
  check(state!=null&&state.field&&state.mapKey().equals("map-da-714f")&&reader.status.equals("Live"),"Same reader resumes immediately on the actual loaded waterfall cave");
  check(!reader.trackingResetSuggested&&state.cameraX==112&&state.cameraY==320,"Story progression does not permanently lose the new cave camera or tracking history");
  client=new Client(forest,rom);client.transition=true;reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));check(reader.readNative()==null&&reader.status.equals("Entering area")&&reader.trackingResetSuggested,"Late map identity change rejects and resets native tracking generation");
  client=new Client(forest,rom);client.animationChange=true;reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));check(reader.readNative()==null&&!reader.trackingResetSuggested,"Native animation queued during data batch rejects mixed glyph phase without losing history");
  client=new Client(forest,rom);client.treasureChange=true;reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));check(reader.readNative()==null&&!reader.trackingResetSuggested,"Treasure opened during polling rejects mixed state without losing history");
  client=new Client(forest,rom);client.wrongGame=true;reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));check(reader.readNative()==null&&reader.status.equals("Different game"),"Different ROM rejected");
  client=new Client(forest,rom);client.disconnected=true;reader=new DragonWarriorIIIState(client,Arrays.copyOfRange(rom,0x100,0x150));check(reader.readNative()==null,"Incomplete network snapshot rejected");
  byte[][] b=banks(forest);b[0][0x299]=1;check(!DragonWarriorIIIState.decode(b,bytes(forest,"-high.bin"),bytes(forest,"-oam.bin"),bytes(forest,"-vram0.bin"),null).field,"Native map reload latch excludes old map");
  b=banks(forest);b[0][0x295]=1;check(DragonWarriorIIIState.decode(b,bytes(forest,"-high.bin"),bytes(forest,"-oam.bin"),bytes(forest,"-vram0.bin"),null).battle,"Native battle dispatch mode");
  check(DragonWarriorIIIState.decode(new byte[7][4096],new byte[256],new byte[160],new byte[8192],null)==null,"Malformed physical memory rejected");
  System.out.println("PASS "+checks+" Dragon Warrior III native state, memory descriptor, consistency, and original CPU checks");
 }
}
