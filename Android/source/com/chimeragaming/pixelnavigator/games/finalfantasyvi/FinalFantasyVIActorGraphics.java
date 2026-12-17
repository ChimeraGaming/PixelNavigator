package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/** Extend native field actors outside the viewport using their current allocated graphics. */
public final class FinalFantasyVIActorGraphics {
    private final Tables tables;
    private volatile String fallbackReason;

    public FinalFantasyVIActorGraphics(byte[] nativeTables) {
        Tables parsed=null;
        try { parsed=new Tables(nativeTables); }
        catch (RuntimeException invalid) { fallbackReason="Unsupported field actor tables"; }
        tables=parsed;
    }

    public boolean isSupported() { return tables!=null; }
    public String fallbackReason() { return fallbackReason; }

    public List<FinalFantasyVIState.Actor> actors(FinalFantasyVIState.Snapshot state) {
        List<FinalFantasyVIState.Actor> raw=state==null?Collections.emptyList():state.fieldActors;
        if (state!=null && state.world) return FinalFantasyVIWorldGraphics.actors(state);
        if (state==null || tables==null) return raw;
        fallbackReason=null;
        if (!state.field || state.world || state.transitioning || state.menu || state.battle || state.title) return raw;
        if (state.saveData.length<0x1130 || state.nativeActorContext.length<0x7120 || state.io.length<0x60 || state.vramObj.length!=0x8000) return raw;
        int display=u16(state.io,0);
        if ((display&0x1000)==0 || (display&0x80)!=0) return raw;
        try { return extend(state,raw,display); }
        catch (RuntimeException unsupported) { fallbackReason="Unsupported field actor state"; return raw; }
    }

    private List<FinalFantasyVIState.Actor> extend(FinalFantasyVIState.Snapshot state,List<FinalFantasyVIState.Actor> raw,int display) {
        byte[] ram=state.saveData,context=state.nativeActorContext;
        int sizeMode=u8(context,0x7101)>>>5,smallSize=tables.byteAt(0x4e6701+sizeMode*2);
        int priorityMap=u8(context,0x27d8),profile=u8(context,0x312c),count=u8(ram,0xdd);
        if (smallSize!=1 || priorityMap>3 || profile>1 || count>48 || (count&1)!=0) throw new IllegalArgumentException();
        List<Part> full=new ArrayList<>(),nativeParts=new ArrayList<>();
        int cameraX=u16(ram,0x5c),cameraY=u16(ram,0x60)+32,shake=(short)u16(ram,0x7f);
        boolean[] seen=new boolean[48];
        for (int at=0;at<count;at+=2) {
            int offset=u16(ram,0x803+at);
            if (offset==1968) continue;
            if (offset<0 || offset>=1968 || offset%41!=0 || seen[offset/41]) throw new IllegalArgumentException();
            seen[offset/41]=true;
            int a=0x867+offset;
            if ((u8(ram,a)&0x80)==0) continue;
            int kind=u8(ram,a+1)&0x60;
            if ((u8(ram,a+1)&0xe0)==0x80 || (u8(ram,a+0x25)&0xc0)!=0 || (u8(ram,a+0x15)&0x80)!=0) throw new IllegalArgumentException();
            if ((u8(ram,a+0x25)&0x20)!=0) kind=0;
            if (kind!=0 && kind!=0x40) throw new IllegalArgumentException();
            int graphics=u8(ram,a+0x28)&~1;
            if (graphics>=48 || u16(ram,0x10f7+graphics)!=offset) throw new IllegalArgumentException();
            int x=(short)(u16(ram,a+3)-cameraX),y=(short)(u16(ram,a+6)-cameraY-shake),base=tables.half(0x4e674a+graphics)&255;
            int key=(24-at/2)*4;
            List<Part> parts=new ArrayList<>();
            boolean emitted;
            if (kind==0) {
                int pose=u8(ram,a+0xf),height=u16(ram,a+8);
                if (pose>=128) throw new IllegalArgumentException();
                int top=base|((tables.byteAt(0x2d398+pose)|u8(ram,a+0x19))<<8);
                int bottom=((base+2)&255)|((tables.byteAt(0x2d418+pose)|u8(ram,a+0x1a))<<8);
                parts.add(part(key,x,y-height-16,top,priorityMap));
                parts.add(part(10000+key,x,y-height,bottom,priorityMap));
                int sy=(short)(u16(ram,a+6)-u16(ram,0x60)-1-shake-height);
                emitted=x>=-16 && x<=239 && sy>=-16 && sy<=239;
            } else {
                int direction=u8(ram,a+0x18);
                if (direction>=4) throw new IllegalArgumentException();
                int phase=(u8(ram,a+(u16(ram,a+0xa)!=0?3:6))>>>2),pose=(direction<<3)+(phase&6);
                int head=base|(((u8(ram,a+0x1a)&14)|(direction==1?0x60:0x20))<<8);
                if ((u8(ram,a+1)&0x80)!=0) parts.add(part(key,x,y-30+((phase>>>1)&1),head,priorityMap));
                parts.add(part(key+1,x-8,y-24,tables.half(0x4e677a+pose),priorityMap));
                parts.add(part(key+2,x+8,y-24,tables.half(0x4e679a+pose),priorityMap));
                parts.add(part(10000+key,x-8,y-8,tables.half(0x4e67ba+pose),priorityMap));
                parts.add(part(10000+key+1,x+8,y-8,tables.half(0x4e67da+pose),priorityMap));
                int sy=(short)(u16(ram,a+6)-u16(ram,0x60)-1-shake);
                emitted=x>=-32 && x<=287 && sy>=0 && sy<=255;
            }
            full.addAll(parts);
            if (emitted) for (Part part:parts) if (((part.y+31)&255)!=0xef) nativeParts.add(part.copy());
        }
        Collections.sort(full,PART_ORDER);Collections.sort(nativeParts,PART_ORDER);
        applyPriority(full,profile);applyPriority(nativeParts,profile);
        List<Entry> existing=new ArrayList<>();boolean[] used=new boolean[nativeParts.size()];
        for (FinalFantasyVIState.Actor actor:raw) {
            int key=Integer.MIN_VALUE;
            for (int n=0;n<nativeParts.size();n++) {
                Part part=nativeParts.get(n);
                if (!used[n] && matches(actor,part)) { key=part.key;used[n]=true;break; }
            }
            existing.add(new Entry(actor,key));
        }
        for (int n=0;n<nativeParts.size();n++) if (visible(nativeParts.get(n)) && !used[n]) throw new IllegalArgumentException();
        List<Entry> added=new ArrayList<>();int sequence=128;
        for (Part part:full) {
            if (visible(part)) continue;
            boolean present=false;
            for (FinalFantasyVIState.Actor actor:raw) if (matches(actor,part)) { present=true;break; }
            if (present || !graphicsAvailable(part,display)) continue;
            FinalFantasyVIState.Actor actor=new FinalFantasyVIState.Actor(sequence++,part.attr0,part.attr1,part.attr2,part.x,part.y,16,16,state.cameraX,state.cameraY);
            added.add(new Entry(actor,part.key));
        }
        if (added.isEmpty()) return raw;
        Collections.sort(added,ENTRY_ORDER);
        List<FinalFantasyVIState.Actor> result=new ArrayList<>(raw.size()+added.size());
        for (int priority=0;priority<4;priority++) {
            List<Entry> extras=new ArrayList<>();for (Entry entry:added) if (entry.actor.priority==priority) extras.add(entry);
            int cursor=0,lastKey=-1;
            for (Entry entry:existing) if (entry.actor.priority==priority) {
                if (entry.key!=Integer.MIN_VALUE) {
                    if (entry.key<lastKey) throw new IllegalArgumentException();lastKey=entry.key;
                    while (cursor<extras.size() && extras.get(cursor).key<entry.key) result.add(extras.get(cursor++).actor);
                }
                result.add(entry.actor);
            }
            while (cursor<extras.size()) result.add(extras.get(cursor++).actor);
        }
        return Collections.unmodifiableList(result);
    }

    private Part part(int key,int x,int y,int word,int priorityMap) {
        int priority=tables.byteAt(0x4e66f1+priorityMap*4+((word>>>12)&3));
        return new Part(key,x,y,y&255,0x4000|(x&511)|((word>>>14)<<12),((word&0x1f0)<<1)|(word&15)|(((word>>>9)&7)<<12)|(priority<<10));
    }
    private static void applyPriority(List<Part> parts,int profile) {
        if (profile==0) return;
        for (int n=parts.size()-1;n>0;n--) {
            Part current=parts.get(n);
            for (int q=n-1;q>=0;q--) {
                Part previous=parts.get(q);
                if ((current.attr2&0xc00)<(previous.attr2&0xc00) && Math.abs(previous.x-current.x)<=15 && Math.abs(previous.y-current.y)<=15)
                    previous.attr2=(previous.attr2&0xf3ff)|(current.attr2&0xc00);
            }
        }
    }
    private static boolean visible(Part p) { return p.x<240 && p.x+16>0 && p.y<160 && p.y+16>0; }
    private static boolean matches(FinalFantasyVIState.Actor a,Part p) { return a.screenX==p.x && a.screenY==p.y && a.attr0==p.attr0 && a.attr1==p.attr1 && a.attr2==p.attr2 && a.width==16 && a.height==16; }
    private static boolean graphicsAvailable(Part p,int display) { int stride=(display&0x40)!=0?2:32;return ((p.attr2&1023)+stride+2)*32<=0x8000; }
    private static int u8(byte[] bytes,int at) { return bytes[at]&255; }
    private static int u16(byte[] bytes,int at) { return u8(bytes,at)|(u8(bytes,at+1)<<8); }
    private static final Comparator<Part> PART_ORDER=(a,b)->Integer.compare(a.key,b.key);
    private static final Comparator<Entry> ENTRY_ORDER=(a,b)->{int order=Integer.compare(a.actor.priority,b.actor.priority);return order!=0?order:Integer.compare(a.key,b.key);};
    private static final class Part {
        final int key,x,y,attr0,attr1;int attr2;
        Part(int key,int x,int y,int attr0,int attr1,int attr2) { this.key=key;this.x=x;this.y=y;this.attr0=attr0;this.attr1=attr1;this.attr2=attr2; }
        Part copy() { return new Part(key,x,y,attr0,attr1,attr2); }
    }
    private static final class Entry { final FinalFantasyVIState.Actor actor;final int key;Entry(FinalFantasyVIState.Actor actor,int key) { this.actor=actor;this.key=key; } }

    private static final class Tables {
        private static final int[][] RANGES={{0x2d398,128},{0x2d418,128},{0x4e66f1,16},{0x4e6701,12},{0x4e674a,48},{0x4e677a,128}};
        private final byte[][] data=new byte[RANGES.length][];
        Tables(byte[] bytes) {
            if (bytes==null || bytes.length!=520 || bytes[0]!='F' || bytes[1]!='F' || bytes[2]!='6' || bytes[3]!='A' || word(bytes,4)!=1 || word(bytes,8)!=6) throw new IllegalArgumentException();
            int cursor=12;
            for (int n=0;n<RANGES.length;n++) {
                int offset=word(bytes,cursor),length=word(bytes,cursor+4);cursor+=8;
                if (offset!=RANGES[n][0] || length!=RANGES[n][1] || length>bytes.length-cursor) throw new IllegalArgumentException();
                data[n]=Arrays.copyOfRange(bytes,cursor,cursor+length);cursor+=length;
            }
            if (cursor!=bytes.length) throw new IllegalArgumentException();
        }
        int byteAt(int at) { for (int n=0;n<RANGES.length;n++) if (at>=RANGES[n][0] && at-RANGES[n][0]<data[n].length) return data[n][at-RANGES[n][0]]&255;throw new IllegalArgumentException(); }
        int half(int at) { return byteAt(at)|(byteAt(at+1)<<8); }
        private static int word(byte[] bytes,int at) { return u16(bytes,at)|(u16(bytes,at+2)<<16); }
    }
}
