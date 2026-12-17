package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.WeakHashMap;

/** Native Monomyth indexed portraits and the cartridge's integer HSL coat transform. */
public final class MonomythPortrait {
    private static byte[] rules;
    private static final Map<String,Bitmap> CACHE=new LinkedHashMap<String,Bitmap>(48,0.75f,true){protected boolean removeEldestEntry(Map.Entry<String,Bitmap> row){return size()>48;}};
    private static final WeakHashMap<Object,Boolean> SETTINGS=new WeakHashMap<>();
    private MonomythPortrait() {}
    public static int adjust(int color,int dh,int ds,int dl) {
        int r=(color&31)<<3,g=((color>>>5)&31)<<3,b=((color>>>10)&31)<<3;
        int max=Math.max(r,Math.max(g,b)),min=Math.min(r,Math.min(g,b)),light=(max+min)>>>1,hue=0,saturation=0;
        if(max!=min){int delta=max-min;saturation=Math.min(255,((delta<<8)-1)/(light<128?max+min:510-min-max));
            if(r==max)hue=43*(g-b)/delta;else if(g==max)hue=85+43*(b-r)/delta;else hue=-85+43*(r-g)/delta;}
        hue=(hue+dh)&255;saturation=clamp((short)(saturation+ds));light=clamp((short)(light+dl));
        int chroma=((light<128?2*(light+1):512-2*(light+1))*saturation)>>>8;
        int h6=hue*6,rem=(h6&255)+1,second=(((h6&256)==0?rem:256-rem)*chroma)>>>8;
        int floor=light-(chroma>>>1);switch(h6>>>8){
            case 0:r=chroma;g=second;b=0;break;case 1:r=second;g=chroma;b=0;break;
            case 2:r=0;g=chroma;b=second;break;case 3:r=0;g=second;b=chroma;break;
            case 4:r=second;g=0;b=chroma;break;default:r=chroma;g=0;b=second;break;}
        r=(r+floor)&255;g=(g+floor)&255;b=(b+floor)&255;return(r>>>3)|((g>>>3)<<5)|((b>>>3)<<10);
    }
    private static int clamp(int value){return Math.max(0,Math.min(255,value));}
    public static byte[] transform(byte[] base,byte[] table,int species,long ot,long pid,int coat,int extra,boolean enabled) {
        if(base==null||base.length!=32||table==null||table.length!=405*168||species<0||species>404)throw new IllegalArgumentException("Native portrait data");
        byte[] result=base.clone();if(!enabled||extra!=0||MonomythPokemonCodec.isShiny(ot,pid,species,coat))return result;
        for(int group=0;group<4;group++){int at=species*168+group*42,mask=half(table,at);if(mask==0)continue;
            int selector=(int)(pid>>>(8+group*6))&7,magnitude=((int)(pid>>>(11+group*6))&7)+1;
            for(int choice=0;choice<4;choice++){int row=at+2+choice*10;if(selector>=(table[row]&255))continue;
                int dh=(short)(half(table,row+4)+table[row+1]*magnitude),ds=(short)(half(table,row+6)+table[row+2]*magnitude),dl=(short)(half(table,row+8)+table[row+3]*magnitude);
                for(int i=1;i<16;i++)if((mask&(1<<i))!=0){int color=adjust(half(result,i*2),dh,ds,dl);result[i*2]=(byte)color;result[i*2+1]=(byte)(color>>>8);}break;
            }
        }return result;
    }
    public static boolean enabled(MonomythRamData.Reader reader)throws Exception {
        byte[] ptr=reader.read(MonomythTrackerConfig.SAVE1,8);long s1=word(ptr,0),s2=word(ptr,4);
        if(s1<0x02000000L||s1+0x19ea>0x02040000L||s2<0x02000000L||s2+0x16>0x02040000L)throw new IllegalStateException("Waiting for native palette settings");
        boolean value=(reader.read(s2+0x15,1)[0]&0x10)!=0&&(reader.read(s1+0x19e9,1)[0]&0x80)==0;
        if(!java.util.Arrays.equals(ptr,reader.read(MonomythTrackerConfig.SAVE1,8)))throw new IllegalStateException("Native palette settings changed");return value;
    }
    public static void remember(Object tracker,boolean enabled){synchronized(SETTINGS){SETTINGS.put(tracker,enabled);}}
    public static void refresh(Object tracker) {
        try {Object config=PokemonRamReader.field(tracker,"config");if(!MonomythTrackerConfig.GAME.equals(config.getClass().getMethod("getGameId").invoke(config)))return;
            Object client=PokemonRamReader.field(tracker,"client");remember(tracker,enabled((a,n)->(byte[])client.getClass().getMethod("read",long.class,int.class).invoke(client,a,n)));
        }catch(Exception unavailable){}
    }
    public static Bitmap party(Object tracker,Object pokemon,Bitmap fallback) {
        try {Object config=PokemonRamReader.field(tracker,"config");if(!MonomythTrackerConfig.GAME.equals(config.getClass().getMethod("getGameId").invoke(config)))return fallback;
            byte[] raw=(byte[])pokemon.getClass().getField("nativeRecord").get(pokemon);MonomythPokemonCodec.Record record=MonomythPokemonCodec.decode(raw);Boolean enabled;synchronized(SETTINGS){enabled=SETTINGS.get(tracker);}if(record==null||enabled==null)return null;
            if(record.egg)return MonomythPartyMenu.icon(((View)tracker).getContext(),record.species,0,true);
            return render(((View)tracker).getContext(),record.species,record.otId,record.personality,record.coat,record.extra,enabled,false);
        }catch(Exception unavailable){return null;}
    }
    public static void attachOpponent(Object reader,Object opponent,int battler) {
        try {if(!MonomythTrackerConfig.GAME.equals(reader.getClass().getField("gameId").get(reader))||battler<0||battler>3||(battler&1)==0)return;
            Object client=PokemonRamReader.field(reader,"client");MonomythRamData.Reader read=(a,n)->(byte[])client.getClass().getMethod("read",long.class,int.class).invoke(client,a,n);
            int slot=half(read.read(0x02025400L+battler*2L,2),0);if(slot>5)return;
            byte[] raw=read.read(0x02025b60L+slot*100L,100),battle=read.read(0x0202541cL+battler*88L,88);MonomythPokemonCodec.Record mon=MonomythPokemonCodec.decode(raw);
            if(mon==null||mon.species!=half(battle,12)||mon.personality!=word(battle,64)||mon.otId!=word(battle,56))return;
            opponent.getClass().getField("nativeRecord").set(opponent,raw.clone());
        }catch(Exception unavailable){}
    }
    public static Bitmap opponent(Object tracker,Object opponent,Bitmap fallback) {return party(tracker,opponent,fallback);}
    public static synchronized Bitmap render(Context context,int species,long ot,long pid,int coat,int extra,boolean enabled,boolean back)throws Exception {
        boolean shiny=MonomythPokemonCodec.isShiny(ot,pid,species,coat);String key=species+":"+ot+":"+pid+":"+coat+":"+extra+":"+enabled+":"+back;Bitmap cached=CACHE.get(key);if(cached!=null)return cached;
        String root="games/pokemon_monomyth/native/creatures/";if(rules==null)rules=read(context,root+"coats.bin");
        byte[] pixels=read(context,root+species+(back?"-back.bin":"-front.bin")),base=read(context,root+species+(shiny?"-shiny.pal":"-normal.pal"));
        byte[] pal=transform(base,rules,species,ot,pid,coat,extra,enabled);if(pixels.length<2048)throw new IllegalStateException("Incomplete native creature frame");
        int[] colors=new int[16],output=new int[4096];for(int i=1;i<16;i++){int c=half(pal,i*2);colors[i]=0xff000000|((c&31)*255/31<<16)|(((c>>>5)&31)*255/31<<8)|(((c>>>10)&31)*255/31);}
        for(int y=0;y<64;y++)for(int x=0;x<64;x++){int index=((y>>>3)*8+(x>>>3))*32+(y&7)*4+((x&7)>>>1),value=(pixels[index]>>>((x&1)*4))&15;output[y*64+x]=colors[value];}
        Bitmap bitmap=Bitmap.createBitmap(output,64,64,Bitmap.Config.ARGB_8888);CACHE.put(key,bitmap);return bitmap;
    }
    private static byte[] read(Context context,String path)throws Exception {try(InputStream in=GameAssetOpener.open(context.getAssets(),path);ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[4096];int n;while((n=in.read(b))!=-1)out.write(b,0,n);return out.toByteArray();}}
    private static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    private static long word(byte[] data,int at){return(half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
}
