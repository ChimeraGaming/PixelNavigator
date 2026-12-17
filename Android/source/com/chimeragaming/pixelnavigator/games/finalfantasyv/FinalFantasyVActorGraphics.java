package com.chimeragaming.pixelnavigator.games.finalfantasyv;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/** Add native field NPC parts beyond the game viewport without replacing visible OAM. */
public final class FinalFantasyVActorGraphics {
    private final FinalFantasyVActorTables tables;
    private volatile String fallbackReason;
    public FinalFantasyVActorGraphics(byte[] fieldTablesBin){
        FinalFantasyVActorTables parsed=null;
        try{parsed=new FinalFantasyVActorTables(fieldTablesBin);}catch(RuntimeException invalid){fallbackReason="Unsupported field tables";}
        tables=parsed;
    }
    public boolean isSupported(){return tables!=null;}
    public String fallbackReason(){return fallbackReason;}
    public List<FinalFantasyVState.Actor> actors(FinalFantasyVState.Snapshot state){
        List<FinalFantasyVState.Actor> raw=state==null?Collections.emptyList():state.fieldActors;
        if(state==null||tables==null)return raw;
        fallbackReason=null;
        if(!state.field||state.world||state.transitioning||state.mapId<5||state.mapId>=547||state.rendererBase==0)return raw;
        if(state.mapId==363){fallbackReason="Alternate field actor renderer";return raw;}
        if(raw.isEmpty()||state.saveData.length!=FinalFantasyVState.SAVE_SIZE||state.io.length<0x60||state.vramObj.length!=0x8000)return raw;
        int display=FinalFantasyVState.half(state.io,0),count=state.saveData[0x8f1]&255;
        if((display&0x1000)==0||(display&0x80)!=0||count==0)return raw;
        if(count>FinalFantasyVState.NPC_COUNT||state.backgroundStyle<0||state.backgroundStyle>=12||state.priorityStyle<0||state.priorityStyle>=12
                ||FinalFantasyVState.half(state.saveData,0x1010)!=state.mapId){fallbackReason="Unsupported field renderer state";return raw;}
        try{return augment(state,raw,count,display);}catch(RuntimeException unsupported){fallbackReason="Unsupported field actor data";return raw;}
    }
    private List<FinalFantasyVState.Actor> augment(FinalFantasyVState.Snapshot state,List<FinalFantasyVState.Actor> raw,int count,int display){
        FinalFantasyVNativeActors.PriorityOverride override=(upper,map,slot,priority,save)->{
            int callback=tables.word((upper?0x129758:0x12a018)+map*4);
            return upper?FinalFantasyVNativeUpperPriority.apply(callback,slot,priority,save,tables,state.priorityStyle,display)
                    :FinalFantasyVNativeLowerPriority.apply(callback,slot,priority,save,tables,state.priorityStyle,display);
        };
        FinalFantasyVNativeActors.Context original=new FinalFantasyVNativeActors.Context(tables,state.saveData,state.backgroundStyle,state.selectedActor,override);
        List<FinalFantasyVNativeActors.Part> nativeParts=parts(original,-1);
        Collections.sort(nativeParts,PART_ORDER);
        FinalFantasyVNativeActors.Part[] originalParts=new FinalFantasyVNativeActors.Part[count*16];
        for(FinalFantasyVNativeActors.Part part:nativeParts)if(part.slot<count)originalParts[part.slot*16+part.part]=part;
        List<Entry> existing=new ArrayList<>();boolean[] matched=new boolean[nativeParts.size()];int lastPriority=-1;
        for(FinalFantasyVState.Actor actor:raw){
            if(actor.player||actor.priority<lastPriority)throw new IllegalArgumentException("Unsupported OAM order");lastPriority=actor.priority;
            int key=Integer.MIN_VALUE;
            for(int n=0;n<nativeParts.size();n++)if(!matched[n]){
                FinalFantasyVNativeActors.Part part=nativeParts.get(n);
                if(actor.attr0==part.attr0&&actor.attr1==part.attr1&&actor.attr2==part.attr2&&actor.screenX==part.x&&actor.screenY==part.y){key=part.sortKey;matched[n]=true;break;}
            }
            existing.add(new Entry(actor,key));
        }
        byte[] virtualSave=state.saveData.clone();int scrollX=FinalFantasyVState.half(virtualSave,0x884),scrollY=FinalFantasyVState.half(virtualSave,0x886);
        int offsetX=FinalFantasyVState.signedHalf(virtualSave,0xfa2),offsetY=FinalFantasyVState.signedHalf(virtualSave,0xfa4);
        List<Entry> added=new ArrayList<>();int sequence=0;
        for(int slot=0;slot<count;slot++){
            int at=0x1368+slot*20,cx=FinalFantasyVState.half(virtualSave,at)&0x3fff,cy=FinalFantasyVState.half(virtualSave,at+2)&0x3fff;
            int x=((cx>>>3)-272-2*offsetX)&~1,y=((cy>>>3)-164-2*offsetY)&~1;
            x|=scrollX&1;y|=scrollY&1;
            putHalf(virtualSave,0x884,x);putHalf(virtualSave,0x886,y);
            int virtualCameraX=Math.floorDiv(x,2)+24+offsetX,virtualCameraY=Math.floorDiv(y,2)+8+offsetY;
            FinalFantasyVNativeActors.Context virtual=new FinalFantasyVNativeActors.Context(tables,virtualSave,state.backgroundStyle,state.selectedActor,override);
            for(FinalFantasyVNativeActors.Part part:parts(virtual,slot)){
                FinalFantasyVNativeActors.Part current=originalParts[part.slot*16+part.part];int size=part.part>=4||((part.attr1>>>14)&3)!=0?16:8;
                if(current==null||intersectsViewport(current.x,current.y,size,size))continue;
                int screenX=virtualCameraX+part.x-state.cameraX,screenY=virtualCameraY+part.y-state.cameraY;
                if(intersectsViewport(screenX,screenY,size,size))continue;
                boolean overlap=false;
                for(FinalFantasyVState.Actor actor:raw)if(intersects(screenX,screenY,size,size,actor.screenX,actor.screenY,actor.screenWidth,actor.screenHeight)){overlap=true;break;}
                if(overlap)continue;
                int a0=(part.attr0&0xff00)|(screenY&255),a1=(part.attr1&0xfe00)|(screenX&511);
                FinalFantasyVState.Actor actor=new FinalFantasyVState.Actor(128+sequence++,a0,a1,part.attr2,screenX,screenY,size,size,state.cameraX,state.cameraY);
                if(!graphicsAvailable(actor,display))continue;
                added.add(new Entry(actor,part.sortKey));
            }
        }
        if(added.isEmpty())return raw;
        Collections.sort(added,ENTRY_ORDER);List<Entry> ordered=new ArrayList<>(raw.size()+added.size());
        for(int priority=0;priority<4;priority++){
            int next=0,lastKey=Integer.MAX_VALUE;List<Entry> extras=new ArrayList<>();
            for(Entry entry:added)if(entry.actor.priority==priority)extras.add(entry);
            for(Entry entry:existing)if(entry.actor.priority==priority){
                if(entry.key!=Integer.MIN_VALUE){
                    if(entry.key>lastKey)throw new IllegalArgumentException("Incoherent native actor order");lastKey=entry.key;
                    while(next<extras.size()&&extras.get(next).key>entry.key)ordered.add(extras.get(next++));
                }
                ordered.add(entry);
            }
            while(next<extras.size())ordered.add(extras.get(next++));
        }
        List<FinalFantasyVState.Actor> result=new ArrayList<>(ordered.size());
        for(int n=0;n<ordered.size();n++){
            FinalFantasyVState.Actor actor=ordered.get(n).actor;
            result.add(new FinalFantasyVState.Actor(n,actor.attr0,actor.attr1,actor.attr2,actor.screenX,actor.screenY,actor.width,actor.height,state.cameraX,state.cameraY));
        }
        return Collections.unmodifiableList(result);
    }
    private List<FinalFantasyVNativeActors.Part> parts(FinalFantasyVNativeActors.Context context,int slot){
        List<FinalFantasyVNativeActors.Part> result=FinalFantasyVNativeActors.standardParts(context,slot,true);
        if(slot<0||slot<2)for(FinalFantasyVNativeActors.Part part:FinalFantasyVNativeSpecialActors.parts(context,true))if(slot<0||part.slot==slot)result.add(part);
        return result;
    }
    private static boolean graphicsAvailable(FinalFantasyVState.Actor actor,int display){
        int stride=(display&0x40)!=0?actor.width/8:32;
        return (actor.tile+(actor.height/8-1)*stride+actor.width/8)*32<=0x8000;
    }
    private static boolean intersectsViewport(int x,int y,int w,int h){return intersects(x,y,w,h,0,0,240,160);}
    private static boolean intersects(int x,int y,int w,int h,int xx,int yy,int ww,int hh){return x<xx+ww&&xx<x+w&&y<yy+hh&&yy<y+h;}
    private static void putHalf(byte[] bytes,int at,int value){bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>>8);}
    private static final Comparator<FinalFantasyVNativeActors.Part> PART_ORDER=(a,b)->{int order=Integer.compare((a.attr2>>>10)&3,(b.attr2>>>10)&3);return order!=0?order:Integer.compare(b.sortKey,a.sortKey);};
    private static final Comparator<Entry> ENTRY_ORDER=(a,b)->{int order=Integer.compare(a.actor.priority,b.actor.priority);return order!=0?order:Integer.compare(b.key,a.key);};
    private static final class Entry{final FinalFantasyVState.Actor actor;final int key;Entry(FinalFantasyVState.Actor actor,int key){this.actor=actor;this.key=key;}}
}

/** Read sparse cartridge tables with bounds checks; no game code is executed. */
final class FinalFantasyVActorTables {
    private static final int[][] REQUIRED={{0x11dee6,48},{0x129758,2188},{0x12a018,2188},{0x125800,1280},{0x128fd8,55},{0x12900f,4},{0x129013,64},{0x125d80,480},{0x125f60,32},{0x125f74,8},{0x129336,4}};
    private final byte[][] data=new byte[REQUIRED.length][];
    FinalFantasyVActorTables(byte[] bytes){
        if(bytes==null||bytes.length!=6451||bytes[0]!='F'||bytes[1]!='F'||bytes[2]!='5'||bytes[3]!='A'||read(bytes,4)!=1||read(bytes,8)!=REQUIRED.length)throw new IllegalArgumentException("Invalid actor tables");
        int cursor=12;
        for(int n=0;n<REQUIRED.length;n++){
            if(cursor+8>bytes.length)throw new IllegalArgumentException("Truncated actor tables");int offset=read(bytes,cursor),length=read(bytes,cursor+4);cursor+=8;
            if(offset!=REQUIRED[n][0]||length!=REQUIRED[n][1]||length>bytes.length-cursor)throw new IllegalArgumentException("Invalid actor table range");
            data[n]=Arrays.copyOfRange(bytes,cursor,cursor+length);cursor+=length;
        }
        if(cursor!=bytes.length)throw new IllegalArgumentException("Invalid actor table size");
        for(int n=0;n<REQUIRED.length;n++)for(int q=0;q<n;q++){
            int start=Math.max(REQUIRED[n][0],REQUIRED[q][0]),end=Math.min(REQUIRED[n][0]+REQUIRED[n][1],REQUIRED[q][0]+REQUIRED[q][1]);
            for(int at=start;at<end;at++)if(data[n][at-REQUIRED[n][0]]!=data[q][at-REQUIRED[q][0]])throw new IllegalArgumentException("Inconsistent actor table overlap");
        }
    }
    int byteAt(int offset){for(int n=0;n<REQUIRED.length;n++)if(offset>=REQUIRED[n][0]&&offset-REQUIRED[n][0]<data[n].length)return data[n][offset-REQUIRED[n][0]]&255;throw new IllegalArgumentException("Missing actor table byte");}
    int half(int offset){return byteAt(offset)|(byteAt(offset+1)<<8);}
    int word(int offset){return half(offset)|(half(offset+2)<<16);}
    private static int read(byte[] bytes,int at){return(bytes[at]&255)|((bytes[at+1]&255)<<8)|((bytes[at+2]&255)<<16)|((bytes[at+3]&255)<<24);}
}

/** Native current-pose field NPC geometry. */
final class FinalFantasyVNativeActors {
    public interface PriorityOverride {
        int apply(boolean upper, int map, int slot, int priority, byte[] save);
    }
    public static final class Context {
        public final FinalFantasyVActorTables rom; public final byte[] save;
        public final int style, selectedPaletteSlot;
        public final PriorityOverride priorityOverride;
        public Context(FinalFantasyVActorTables rom, byte[] save, int style, int selectedPaletteSlot,
                       PriorityOverride priorityOverride) {
            this.rom=rom; this.save=save; this.style=style;
            this.selectedPaletteSlot=selectedPaletteSlot;
            this.priorityOverride=priorityOverride;
        }
    }
    public static final class Part {
        public final int slot, part, x, y, attr0, attr1, attr2, sortKey, pose;
        public Part(int slot,int part,int x,int y,int attr0,int attr1,int attr2,int sortKey,int pose) {
            this.slot=slot; this.part=part; this.x=x; this.y=y;
            this.attr0=attr0; this.attr1=attr1; this.attr2=attr2; this.sortKey=sortKey; this.pose=pose;
        }
    }
    private static int u8(FinalFantasyVActorTables a,int p) { return a.byteAt(p); }
    private static int u16(FinalFantasyVActorTables a,int p) { return a.half(p); }
    private static int u32(FinalFantasyVActorTables a,int p) { return a.word(p); }
    private static int u8(byte[] a,int p) { return a[p]&255; }
    private static int u16(byte[] a,int p) { return u8(a,p)|(u8(a,p+1)<<8); }
    private static int u32(byte[] a,int p) { return u16(a,p)|(u16(a,p+2)<<16); }
    public static List<Part> standardParts(Context c, int onlySlot, boolean retainOffscreen) {
        List<Part> parts=new ArrayList<>();
        byte[] s=c.save;FinalFantasyVActorTables r=c.rom;
        int count=u8(s,0x8F1),map=u16(s,0x1010),nativeMap=u16(s,0x7F2);
        for (int i=Math.max(0,onlySlot);i<count&&(onlySlot<0||i==onlySlot);i++) {
            int a=0x1368+i*20,active=u8(s,a+14);
            if ((active&1)==0 || (u8(s,0x15A5)!=0 && i<=1)) continue;
            int cx=u16(s,a),cy=u16(s,a+2),frame=u8(s,a+5),flags=u8(s,a+6),move=u8(s,a+7);
            int heightIndex=u8(s,a+17)>>>((active&4)!=0?2:1);
            int height=u8(r,0x128FD8+heightIndex);
            int x=(short)(((((cx>>>3)-(u16(s,0x884)-16))&0x7FF)>>>1)-u16(s,0xFA2)-32);
            int y=(short)(((((cy>>>3)-(u16(s,0x886)-16)-2*height)&0x7FF)>>>1)-u16(s,0xFA4)-18+((cx&0x40)!=0?1:0));
            if (!retainOffscreen && (x < -16 || x > 240 || y < -16 || y > 160)) continue;
            int pose;
            if ((move&0x70)==0 || (move&0x70)==0x50) {
                pose=frame&0x7F;
                if (pose<16 || pose>63) {
                    if (u8(s,a+17)==0 && (active&8)!=0) {
                        int extra=((move&8)==0 && (flags&0x80)!=0)?0:((flags&0x20)>>>5);
                        pose=(frame&0x7F)|extra;
                    } else if ((frame&0x80)!=0) {
                        pose=(frame+((flags&0x20)>>>5))&0x7F;
                    }
                }
            } else {
                int shift=u8(r,0x12900F+(move&3));
                int offset=((move&0x70)>>>2)|((u8(s,0x861)>>>shift)&3);
                pose=(u8(s,a+16)+u8(r,0x129013+offset))&255;
            }
            if (pose<=7 && (move&0x70)==0x50) pose+=0x40;
            if (pose>=80) throw new IllegalArgumentException("Unverified native pose "+pose);
            int top=u16(s,a+10),bottom=u16(s,a+12);
            for (int p=0;p<4;p++) {
                boolean upper=p<2; int gfx=upper?top:bottom;
                int profile=0x11DEE6+c.style*4+((gfx&0x3000)==0x3000?2:0);
                int priority=u8(r,profile);
                int callback=u32(r,(upper?0x129758:0x12A018)+map*4);
                int noop=upper?0x08036DC1:0x08036DBD;
                if (callback!=noop) {
                    if (c.priorityOverride==null) throw new IllegalArgumentException("Native map priority override "+Integer.toHexString(callback));
                    priority=c.priorityOverride.apply(upper,map,i,priority,s);
                }
                int pal=(gfx>>>9)&7;
                if (c.selectedPaletteSlot==i || (nativeMap==0x203 && i==0)) pal=12;
                else if (nativeMap==0x21D && i>=5 && i<=12) pal=11;
                int word=u32(r,0x125800+pose*16+p*4);
                int px=x+((p&1)*8),py=y+(upper?0:8);
                int attr0=py&255;
                int attr1=(px&511)|(((word>>>30)&1)<<12);
                int attr2=(((gfx&511)+((word>>>16)&511))&1023)|((priority&3)<<10)|(pal<<12);
                parts.add(new Part(i,p,px,py,attr0,attr1,attr2,(upper?496:442)-i,pose));
            }
        }
        return parts;
    }
}

/** Native large NPC body and accessory geometry. */
final class FinalFantasyVNativeSpecialActors {
 private static int u8(FinalFantasyVActorTables a,int p){return a.byteAt(p);}
 private static int u32(FinalFantasyVActorTables a,int p){return a.word(p);}
 private static int u8(byte[] a,int p){return a[p]&255;}
 private static int u16(byte[] a,int p){return u8(a,p)|(u8(a,p+1)<<8);}
 private static int u32(byte[] a,int p){return u16(a,p)|(u16(a,p+2)<<16);}
 private static int tileWord(FinalFantasyVActorTables r,int p){int b=u8(r,p+2);return(b&240)+((b&15)<<1)|(u8(r,p+3)<<8);}
 private static int priority(FinalFantasyVNativeActors.Context c,int word){return u8(c.rom,0x11DEE6+c.style*4+((word&0x3000)==0x3000?2:0));}
 private static void emit(List<FinalFantasyVNativeActors.Part> out,int slot,int part,int x,int y,int word,int prio,int key,int pose,boolean retainOffscreen){
  if(!retainOffscreen&&(x< -16||x>240||y< -16||y>160))return;
  int attr0=y&255,attr1=(x&511)|0x4000|(((word>>>14)&3)<<12);
  int attr2=(word&511)|((prio&3)<<10)|(((word>>>9)&7)<<12);
  out.add(new FinalFantasyVNativeActors.Part(slot,part,x,y,attr0,attr1,attr2,key,pose));
 }
 public static List<FinalFantasyVNativeActors.Part> parts(FinalFantasyVNativeActors.Context c,boolean retainOffscreen){
  List<FinalFantasyVNativeActors.Part> out=new ArrayList<>();byte[] s=c.save;FinalFantasyVActorTables r=c.rom;
  if(u8(s,0x15A5)==0||(u8(s,0x1376)&1)==0)return out;
  int frame=u8(s,0x136D),active=u8(s,0x1376),move=u8(s,0x136F),mode=frame>>>3,pose;
  if((move&4)!=0){mode=1;pose=7;}
  else if((active&8)!=0){pose=u8(s,0x136C)==0?0:8+((u8(s,0x136A)>>>7)&1);}
  else if((active&0x80)!=0){pose=u8(r,0x129336+((u8(s,0x861)>>>3)&3));}
  else pose=frame&7;
  int cx=u16(s,0x1368),cy=u16(s,0x136A);
  int qx=((cx>>>3)+16-u16(s,0x884))&65535;
  int qy=((cy>>>3)+24-u16(s,0x886))&65535;
  if(u8(s,0x1379)!=0){int h=u8(r,0x128FD8+(u8(s,0x1379)>>>((active&4)!=0?2:1)));qy=(qy-2*h)&65535;}
  for(int p=0;p<12;p++){
   int at=0x125D80+(pose*12+p)*4;
   if(p!=0&&u8(r,at+2)==0)continue;
   int word=tileWord(r,at);
   if(p==0){int over=0x125F60+(mode&7)*4;if(u8(r,over+2)==0)continue;word|=tileWord(r,over);}
   int x=(short)((((qx+(byte)r.byteAt(at))&0x7FF)>>>1)-32);
   int y=(short)((((qy+(byte)r.byteAt(at+1))&0x7FF)>>>1)-24+((p==0&&(mode&8)!=0)?2:0)+1);
   int prio=priority(c,word),map=u16(s,0x1010),callback=u32(r,0x129758+map*4);
   if(callback!=0x08036DC1){if(c.priorityOverride==null)throw new IllegalArgumentException("Native special priority override");prio=c.priorityOverride.apply(true,map,p,prio,s);}
   emit(out,0,p,x,y,word,prio,512-p,pose,retainOffscreen);
  }
  int ax=u16(s,0x137C),ay=u16(s,0x137E),event=u16(s,0x8E6);
  int acx=((ax>>>3)-(u16(s,0x884)-16))&65535,acy=((ay>>>3)-(u16(s,0x886)-24))&65535;
  for(int p=0;p<2;p++){
   int at=0x125F74+p*4;
   int x=(short)((((acx+(byte)r.byteAt(at))&0x7FF)>>>1)-32);
   int yy=(acy+u8(r,at+1))&0x7FF;
   int y=(short)((yy<=479?(yy>>>1)-24:232)+1);
   int word=tileWord(r,at),area=u16(s,0x7F4);
   if(u8(s,0x87A)!=0){
    boolean high=area==0xD4||area==0x129||(area==0x146&&ay>0x27FF)
       ||(area==0x105&&event==0x475&&ax==0x1500&&ay>0x18FF)
       ||(area==0x109&&event==0x43A&&ax==0x2300&&ay>0x17FF)
       ||(area==0x16C&&event==0xBE&&ax==0x1300&&ay>0x2000);
    if(high)word|=0x3000;
   }
   int prio=priority(c,word);
   if(u16(s,0x1010)==0x109&&event!=0x50)prio=0;
   emit(out,1,12+p,x,y,word,prio,386-p,pose,retainOffscreen);
  }
  return out;
 }
}

/** Native upper-body priority callbacks. */
final class FinalFantasyVNativeUpperPriority {
    private static int u8(FinalFantasyVActorTables bytes,int offset){return bytes.byteAt(offset);}
    private static int u8(byte[] bytes,int offset){return bytes[offset]&255;}
    private static boolean between(int value,int low,int high){return value>=low&&value<=high;}
    public static int apply(int callback,int slot,int priority,byte[] save,FinalFantasyVActorTables rom,int style,int dispcnt){
        slot&=255;int actor=0x1368+slot*20;
        int x=u8(save,actor+1)&63,y=u8(save,actor+3)&63,jump=u8(save,actor+17);
        int base=u8(rom,0x11dee6+style*4),alt=u8(rom,0x11dee8+style*4);
        switch(callback){
            case 0x08036dc1:return priority;
            case 0x0803453d:
                return between(x,39,47)||(between(x,8,12)&&y>28)||(between(x,11,12)&&between(y,18,20))?base:alt;
            case 0x080345e5:
                if(x>37)return alt;
                return (between(x,15,18)&&between(y,41,42))||(between(x,19,22)&&between(y,32,34))||(between(x,29,35)&&between(y,34,36))?1:priority;
            case 0x08036871:return jump!=0?0:priority;
            case 0x080369c1:return priority==0?1:priority;
            case 0x080369d1:return slot>19?0:priority;
            case 0x080369e5:return (dispcnt&0x400)==0?0:priority;
            case 0x08036a05:return x==24&&y==36&&u8(save,actor+2)<=32?3:priority;
            case 0x08036a65:return 1;
            case 0x08036a6d:return between(x,21,23)&&between(y,16,17)?2:priority;
            case 0x08036acd:return 2;
            case 0x08036ad5:
                if(slot==11)return alt;
                return between(slot,3,6)?(u8(save,0x13a7)>4?alt:base):priority;
            case 0x08036b51:return between(x,17,18)&&between(y,26,27)?3:priority;
            case 0x08036bf1:return between(x,28,31)&&between(y,33,34)?1:priority;
            case 0x08036c51:return (between(x,26,46)&&between(y,28,30))||(between(x,30,32)&&between(y,30,35))?1:priority;
            case 0x08036cc5:return (between(x,30,34)&&y==30)||(between(x,19,21)&&y==24)?0:priority;
            case 0x08036d31:return 0;
            case 0x08036d39:return alt;
            case 0x08036d55:return x<=31&&y<=29?alt:priority;
            default:throw new IllegalArgumentException("Unverified priority callback "+Integer.toHexString(callback));
        }
    }
}
/** Native lower-body priority callbacks. */
final class FinalFantasyVNativeLowerPriority {
    private static int u8(FinalFantasyVActorTables bytes,int offset){return bytes.byteAt(offset);}
    private static int u8(byte[] b,int p){return b[p]&255;}
    private static boolean between(int n,int low,int high){return n>=low&&n<=high;}
    public static int apply(int callback,int slot,int priority,byte[] save,FinalFantasyVActorTables rom,int style,int dispcnt){
        int a=0x1368+(slot&255)*20;
        int x=u8(save,a+1)&63,y=u8(save,a+3)&63,jump=u8(save,a+17);
        int base=u8(rom,0x11DEE6+style*4),alt=u8(rom,0x11DEE8+style*4);
        switch(callback){
            case 0x08036DBD:return priority;
            case 0x080369A5:return alt;
            case 0x0803698D:return base;
            case 0x080347F1:
                return (between(x,15,18)&&between(y,41,42))||(between(x,19,22)&&between(y,32,34))||(between(x,29,35)&&between(y,34,36))?1:priority;
            case 0x08036911:
                return (between(x,26,45)&&between(y,28,30))||(between(x,30,32)&&between(y,30,35))?1:priority;
            case 0x08034755:
                if((between(x,30,34)&&y==30)||(between(x,19,21)&&y==24))return 0;
                return jump!=0?alt:priority;
            case 0x08036811:return between(x,17,18)&&between(y,26,27)?3:priority;
            case 0x08036745:return between(x,21,23)&&between(y,16,17)?2:priority;
            case 0x080367A5:return 2;
            case 0x08036725:return (dispcnt&0x400)==0?0:priority;
            case 0x08036871:return jump!=0?0:priority;
            case 0x0803468D:
                if(jump!=0)return base;
                if(!between(x,18,22))return 3;
                if(between(y,43,50))return base;
                return between(y,15,17)?alt:priority;
            case 0x08036701:return priority==0?1:priority;
            case 0x08036711:return (slot&255)>19?0:priority;
            case 0x08034879:
                return between(x,39,47)||(between(x,8,12)&&y>28)||(between(x,11,12)&&between(y,18,20))?base:alt;
            case 0x08036985:return 0;
            case 0x080367AD:return between(slot&255,3,6)?(u8(save,0x13A7)>4?alt:base):priority;
            case 0x080368B1:return between(x,28,31)&&between(y,33,34)?1:priority;
            default:throw new IllegalArgumentException("Unverified priority callback "+Integer.toHexString(callback));
        }
    }
}
