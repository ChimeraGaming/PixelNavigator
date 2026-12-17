package com.chimeragaming.pixelnavigator.games.finalfantasyvi;
import java.nio.file.*;
import java.util.*;
public final class FinalFantasyVIEuropeStateTest {
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static byte[] read(Path base,String file)throws Exception{return Files.readAllBytes(base.resolve(file));}
 static void half(byte[] d,int at,int v){d[at]=(byte)v;d[at+1]=(byte)(v>>>8);}
 static void word(byte[] d,int at,int v){half(d,at,v);half(d,at+2,v>>>16);}
 public static void main(String[] args)throws Exception{
  Path repo=Paths.get(args[0]),base=repo.resolve("build/ff6-advance/state-research");byte[] rom=Files.readAllBytes(Paths.get(args[1]));
  FinalFantasyVIState.Snapshot field=FinalFantasyVIStateTest.capture(base,rom,"eu-sound-story/pulse-070");
  check(field!=null&&field.romCode.equals("BZ6P")&&field.field&&!field.world&&field.nativeMode==1,"Europe native field profile and scene");
  check(field.player.worldX==616&&field.player.worldY==784&&field.cameraX==496&&field.cameraY==704,"Independent Europe Sound actual followed party and displayed camera");
  byte[] ram=read(base,"eu-sound-story/pulse-070-ewram.bin"),iw=read(base,"eu-sound-story/pulse-070-iwram.bin"),vram=read(base,"eu-sound-story/pulse-070-vram.bin");
  check(field.nativeActorContext[0x27d4]==iw[0x27e8]&&field.nativeActorContext[0x27d8]==iw[0x27ec]&&field.nativeActorContext[0x312c]==iw[0x314c]&&field.nativeActorContext[0x7101]==iw[0x7101],"Paired native instructions relocate Europe C globals by14/20 and preserve original register shadow");
  FinalFantasyVIStateTest.Client client=new FinalFantasyVIStateTest.Client(base,rom,"eu-sound-story/pulse-070");FinalFantasyVIState reader=new FinalFantasyVIState(client);
  FinalFantasyVIState.Snapshot live=reader.readNative();check(live!=null&&live.romCode.equals("BZ6P")&&live.nativeMode==1&&live.player.worldX==616&&client.calls==1,"Europe live one-batch region discovery and context normalization");
  check(reader.readNative()!=null&&client.calls==2,"Europe warm read stays one batched poll");
  for(int n:new int[]{25,30}){FinalFantasyVIState.Snapshot story=FinalFantasyVIStateTest.capture(base,rom,String.format("eu-sound-story/pulse-%03d",n));check(story!=null&&Math.abs(story.cameraX)<32768&&Math.abs(story.cameraY)<32768,"Native camera ignores fractional upper words in cinematic scrolls");if(story.player!=null)check(Math.abs(story.player.worldX)<32768&&Math.abs(story.player.worldY)<32768,"Fractional camera words never displace the party point");}
  FinalFantasyVIState.Snapshot battle=FinalFantasyVIStateTest.capture(base,rom,"eu-sound-route/05-third-battle");check(battle.battle&&battle.nativeMode==6&&!battle.field&&battle.actors.isEmpty(),"Europe Sound actual ordinary first battle uses native scene6");
  FinalFantasyVIState.Snapshot title=FinalFantasyVIStateTest.capture(base,rom,"eu-sound-title/02-none-846"),menu=FinalFantasyVIStateTest.capture(base,rom,"eu-sound-menu/02-none-98");check(title.title&&title.nativeMode==10&&!title.field&&!title.world&&title.player==null,"Actual Europe Sound title rejects stale map and is ready for waiting art");check(menu.menu&&menu.nativeMode==10&&!menu.field&&!menu.world&&menu.player==null,"Actual Europe Sound main menu excludes stale field actors");
  // The world coordinate inputs below mirror the independent original-cartridge CPU fixtures in world-research/native-position-proof.json.
  byte[] worldRam=ram.clone(),worldIw=iw.clone();half(worldRam,0x1f64,0);half(worldRam,0x82,0);worldIw[0x27e8]=2;worldIw[0x7105]=7;worldIw[0x7100]=15;worldRam[0xe7]=0;half(worldRam,0xdf,0x1f02);half(worldRam,0xe1,0x3c0a);worldRam[0x1f60]=7;worldRam[0x1f61]=9;
  FinalFantasyVIState.Snapshot foot=FinalFantasyVIState.decodeCaptured(rom,worldRam,worldIw,vram,field.palette,field.oam,field.io);
  check(foot.world&&foot.field&&foot.worldCoordinatesKnown&&foot.worldX==496.125f&&foot.worldY==960.625f&&foot.player.worldX==foot.worldX&&foot.widthTiles==256,"Actual native on-foot fixed-point world coordinates; stale saved tiles ignored");
  check(foot.layouts==null&&foot.actors.isEmpty()&&foot.fieldActors.isEmpty(),"Mode7 overview never projects local or screen OAM onto an orthographic world");
  worldRam[0xe7]=0x20;check(FinalFantasyVIState.decodeCaptured(rom,worldRam,worldIw,vram,field.palette,field.oam,field.io).player==null,"Proven native hidden on-foot avatar has no player artwork claim");
  worldIw[0x27e8]=4;word(worldRam,0x33,0x1fffff);word(worldRam,0x37,0x123456);FinalFantasyVIState.Snapshot airship=FinalFantasyVIState.decodeCaptured(rom,worldRam,worldIw,vram,field.palette,field.oam,field.io);
  check(airship.world&&airship.worldX==4095.99609375f&&airship.worldY==564.3359375f&&airship.player==null,"Continuous native vehicle point wraps20bits; unproven vehicle avatar remains absent");
  worldIw[0x27e8]=5;half(worldRam,0x1f64,2);FinalFantasyVIState.Snapshot trench=FinalFantasyVIState.decodeCaptured(rom,worldRam,worldIw,vram,field.palette,field.oam,field.io);check(trench.world&&trench.widthTiles==128&&trench.heightTiles==128&&trench.worldX==2047.99609375f,"Native Serpent Trench uses the proven128-column2048pixel wrap");
  worldIw[0x27e8]=1;check(!FinalFantasyVIState.decodeCaptured(rom,worldRam,worldIw,vram,field.palette,field.oam,field.io).world,"Raw map0/2 alone never creates an active world");worldIw[0x27e8]=5;worldIw[0x7105]=0;check(!FinalFantasyVIState.decodeCaptured(rom,worldRam,worldIw,vram,field.palette,field.oam,field.io).world,"Native Mode7 renderer is required for a world snapshot");
  byte[] uiIw=iw.clone(),uiOam=field.oam.clone(),uiRam=ram.clone();uiRam[0xbc]=0;uiIw[0x3148]=1;uiIw[0x3149]=0;uiIw[0x31c0]=0;half(uiOam,0,96);half(uiOam,2,0x40e4);half(uiOam,4,0xe310);FinalFantasyVIState.Snapshot ui=FinalFantasyVIState.decodeCaptured(rom,uiRam,uiIw,vram,field.palette,uiOam,field.io);check(ui.uiPrefixVerified&&ui.uiSpriteCount==1,"Exact native optional UI record is verified against hardware OAM");for(FinalFantasyVIState.Actor a:ui.fieldActors)check(a.index>=1,"Remove only the proven native UI prefix");uiOam[4]^=1;ui=FinalFantasyVIState.decodeCaptured(rom,uiRam,uiIw,vram,field.palette,uiOam,field.io);check(!ui.uiPrefixVerified&&ui.fieldActors==ui.actors,"Mismatched UI proof preserves all raw objects");
  System.out.println("FFVI Europe Sound: fresh field/battle, context relocation, camera fraction, one-batch reader, exact UI prefix and native CPU-proven world coordinate/gating cases passed.");
 }
}
