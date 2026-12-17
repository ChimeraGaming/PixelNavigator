package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.Arrays;
import org.json.JSONObject;

/** Single button presses handled by the cartridge's own menu engine. */
public final class CrystalNativeInput implements AutoCloseable {
    public static final int UNKNOWN=-1,FIELD=0,START=1,BAG=2,PARTY=3,STATS=4,DIALOG=5;
    public static final class Frame {
        public final byte[] tiles,attributes,vram,objects,palettes,vram1;
        public final int kind,pocket,lcdc;
        Frame(byte[] tiles,byte[] attributes,byte[] vram,byte[] objects,byte[] palettes,byte[] vram1,int kind,int pocket,int lcdc){this.tiles=tiles;this.attributes=attributes;this.vram=vram;this.objects=objects;this.palettes=palettes;this.vram1=vram1;this.kind=kind;this.pocket=pocket;this.lcdc=lcdc;}
    }
    private final Object client,banked;
    private final Method read,write,close;
    private final JSONObject layout;
    private final byte[] header;
    public CrystalNativeInput(Context context)throws Exception {
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
        client=type.getConstructor().newInstance();read=type.getMethod("read",long.class,int.class);write=type.getMethod("write",long.class,byte[].class);close=type.getMethod("close");
        Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
        banked=type.getConstructor(int.class,space).newInstance(55355,space.getField("ACHIEVEMENT_RAM").get(null));
        layout=new JSONObject(new String(asset(context,"menus/native.json"),"UTF-8")).getJSONObject("nativeInput");
        header=asset(context,"maps/header.bin");
    }
    private static byte[] asset(Context context,String path)throws Exception {try(InputStream in=context.getAssets().open("games/pokemon_crystal_awakening/"+path)){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[4096];for(int n;(n=in.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();}}
    private byte[] bytes(long address,int count)throws Exception {byte[] result=(byte[])read.invoke(client,address,count);if(result==null||result.length!=count)throw new IllegalStateException("Incomplete native menu frame");return result;}
    private byte[] bankBytes(long address,int count)throws Exception {byte[] result=(byte[])read.invoke(banked,address,count);if(result==null||result.length!=count)throw new IllegalStateException("Incomplete banked menu frame");return result;}
    private void put(long address,byte[] value)throws Exception {if(!Boolean.TRUE.equals(write.invoke(client,address,value)))throw new IllegalStateException("Game input was not accepted");}
    public synchronized byte[] tilemap()throws Exception {return bytes(0xc4a0,360);}
    public synchronized int partyCount()throws Exception {return bytes(0xdcd9,1)[0]&255;}
    public static boolean stats(byte[] tiles){if(tiles==null||tiles.length!=360||(tiles[8]&255)!=0x74||(tiles[14]&255)!=0x6e)return false;for(int x=0;x<20;x++)if((tiles[140+x]&255)!=0x62)return false;return true;}
    public static int row(byte[] tiles,String name){int[] codes=new int[name.length()];for(int i=0;i<codes.length;i++){char c=name.charAt(i);codes[i]=c==' '?0x7f:c>='A'&&c<='Z'?0x80+c-'A':c>='a'&&c<='z'?0xa0+c-'a':c=='.'?0xe8:c=='é'?0xba:0xff;}for(int y=0;y<18;y++)for(int x=0;x+codes.length<=20;x++){boolean match=true;for(int i=0;i<codes.length;i++)if((tiles[y*20+x+i]&255)!=codes[i])match=false;if(match)return y;}return -1;}
    public static int kind(byte[] tiles){if(stats(tiles))return STATS;if(row(tiles,"STATS")>=0||row(tiles,"GIVE")>=0||row(tiles,"USE")>=0||row(tiles,"TOSS")>=0)return DIALOG;boolean pack=true;for(int x=0;x<20;x++)if((tiles[x]&255)!=0x28+x)pack=false;if(pack)return BAG;if(row(tiles,"PACK")>=0&&row(tiles,"EXIT")>=0)return START;if(row(tiles,"CANCEL")>=0){for(int y=2;y<14;y+=2)if((tiles[y*20+11]&255)==0x60)return PARTY;}return UNKNOWN;}
    public synchronized int currentKind()throws Exception {if(!Arrays.equals(header,bytes(0x100,header.length)))throw new IllegalStateException("Cartridge changed");byte[] ram=bytes(0xd000,4096);if((ram[0x22d]&255)!=0)return UNKNOWN;int menu=kind(tilemap());if(menu!=UNKNOWN)return menu;return (ram[0xed]&1)!=0?FIELD:UNKNOWN;}
    public synchronized Frame frame()throws Exception {
        if(!Arrays.equals(header,bytes(0x100,header.length)))return null;
        byte[] ram=bytes(0xd000,4096);if((ram[0x22d]&255)!=0)return null;
        byte[] tiles=tilemap();int occupied=0;for(byte tile:tiles)if((tile&255)!=127)occupied++;if(occupied<2||((ram[0xed]&1)!=0&&kind(tiles)==UNKNOWN))return null;byte[] attributes=bytes(layout.getInt("attributeMap"),360),vram=new byte[8192];
        for(int offset=0;offset<vram.length;offset+=2048)System.arraycopy(bytes(0x8000+offset,2048),0,vram,offset,2048);
        byte[] objects=bytes(0xfe00,160),palettes=bankBytes(layout.getInt("palettes"),128),vram1=new byte[8192];
        int kind=kind(tiles);
        boolean portrait=false;for(byte attr:attributes)if((attr&8)!=0)portrait=true;
        if(portrait){
            System.arraycopy(bytes(layout.getInt("paddedFront"),784),0,vram1,4096,784);
            byte[] extra=new byte[3296];for(int offset=0;offset<extra.length;offset+=2048){int count=Math.min(2048,extra.length-offset);System.arraycopy(bankBytes(layout.getInt("animationTiles")+offset,count),0,extra,offset,count);}
            System.arraycopy(extra,0,vram1,4880,1248);System.arraycopy(extra,1248,vram1,2048,2048);
        }
        int lcdc=bytes(0xff40,1)[0]&255,pocket=bytes(layout.getInt("pocket"),1)[0]&255;
        if(!Arrays.equals(tiles,tilemap())||!Arrays.equals(attributes,bytes(layout.getInt("attributeMap"),360))||!Arrays.equals(palettes,bankBytes(layout.getInt("palettes"),128))||!Arrays.equals(header,bytes(0x100,header.length)))return null;
        return new Frame(tiles,attributes,vram,objects,palettes,vram1,kind,pocket,lcdc);
    }
    public synchronized void press(int button)throws Exception {
        JSONObject stream=layout.getJSONObject("streams").optJSONObject(Integer.toString(button));
        if(stream==null)throw new IllegalArgumentException("One native button is required");
        if(!Arrays.equals(header,bytes(0x100,header.length)))throw new IllegalStateException("Cartridge changed");
        byte[] ram=bytes(0xd000,4096);
        if((ram[0x22d]&255)!=0)throw new IllegalStateException("Native field menus are required");
        if((ram[0xed]&1)!=0&&kind(tilemap())==UNKNOWN&&button!=8)throw new IllegalStateException("Open a game menu before using its controls");
        if((bytes(layout.getInt("disable"),1)[0]&0x19)!=0||bytes(layout.getInt("paused"),1)[0]!=0)throw new IllegalStateException("Game is busy");
        int type=layout.getInt("type"),address=layout.getInt("address");
        if(bytes(type,1)[0]!=0)throw new IllegalStateException("Game already has scripted input");
        int target=stream.getInt("address"),bank=stream.getInt("bank");
        put(address,new byte[]{(byte)target,(byte)(target>>8),(byte)bank,0});
        put(type,new byte[]{(byte)255});
        long until=System.nanoTime()+2_000_000_000L;
        while(System.nanoTime()<until){byte[] state=bytes(type,5);if(state[0]==0)return;int next=(state[1]&255)|((state[2]&255)<<8);if((state[0]&255)==255&&(state[3]&255)==bank&&next==target+2&&state[4]==0){put(type,new byte[]{0});return;}Thread.sleep(8);}
        byte[] owned=bytes(type,5);int pointer=(owned[1]&255)|((owned[2]&255)<<8);
        if((owned[0]&255)==255&&(owned[3]&255)==bank&&(pointer==target||pointer==target+2))put(type,new byte[]{0});
        throw new IllegalStateException("Game did not finish the menu input");
    }
    @Override public synchronized void close(){try{close.invoke(client);}catch(Exception ignored){}try{close.invoke(banked);}catch(Exception ignored){}}
}
