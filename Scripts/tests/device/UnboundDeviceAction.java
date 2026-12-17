import com.chimeragaming.pixelnavigator.ui.*;
import java.lang.reflect.*;
import java.util.*;

/** Audits one guarded action against the backed-up Unbound field session. */
public final class UnboundDeviceAction {
    static int half(byte[] b,int n){return (b[n]&255)|(b[n+1]&255)<<8;}
    static long word(byte[] b,int n){return half(b,n)|((long)half(b,n+2)<<16);}
    public static void main(String[] args)throws Exception{
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Method read=client.getClass().getMethod("read",long.class,int.class),write=client.getClass().getMethod("write",long.class,byte[].class);
        UnboundRamActions.Memory memory=new UnboundRamActions.Memory(){
            public byte[] read(long at,int size)throws Exception{return (byte[])read.invoke(client,at,size);}
            public void write(long at,byte[] data)throws Exception{boolean ok=Boolean.TRUE.equals(write.invoke(client,at,data));System.out.println("Write "+Long.toHexString(at)+" length "+data.length+" acknowledged "+ok);if(!ok)throw new IllegalStateException("Write not acknowledged");}
            public void close(){try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
        };
        try{
            if(args.length>0&&args[0].equals("fixture_status")){memory.write(0x02024284L+80,new byte[]{8,0,0,0});System.out.println("Temporary poison status; restore slot 94348 after audit.");return;}
            if(args.length>0&&args[0].equals("fixture_fairy")){byte[] species=memory.read(0x02024284L+32,2);int value=(half(species,0)&~2047)|35;memory.write(0x02024284L+32,new byte[]{(byte)value,(byte)(value>>8)});System.out.println("Temporary Fairy species; restore slot 94348 after audit.");return;}
            if(args.length>0&&args[0].equals("fixture_egg")){byte[] value=memory.read(0x02024284L+75,1);value[0]|=64;memory.write(0x02024284L+75,value);System.out.println("Temporary Egg flag; restore slot 94348 after audit.");return;}
            if(args.length>0&&args[0].equals("fixture")){
                for(int id:new int[]{13,34,364,365,289,139}){
                    byte[] row=memory.read(0x08876200L+id*44L,44);int pocket=(row[26]&255)-1;
                    byte[] layout=memory.read(0x0203988cL+pocket*8,8);long pointer=word(layout,0);int capacity=half(layout,4);
                    for(int n=0;n<capacity;n++){byte[] slot=memory.read(pointer+n*4,4);if(half(slot,0)==id)break;if(half(slot,0)==0){int key=half(slot,2);byte[] value={(byte)id,(byte)(id>>8),(byte)(3^key),(byte)((3^key)>>8)};memory.write(pointer+n*4,value);break;}}
                }System.out.println("Temporary native-menu fixture loaded; restore slot 94348 after audit.");return;
            }
            if(args.length==0){long save=word(memory.read(0x03005008L,4),0);System.out.println("Save "+Long.toHexString(save)+" Repel "+half(memory.read(save+0x1040,2),0)+" Last "+half(memory.read(0x0203c748L,2),0));return;}
            int slot=Integer.parseInt(args[1]);PokemonRamReader.Mon mon=null;
            if(slot>=0){byte[] b=memory.read(0x02024284L+slot*100,100);mon=new PokemonRamReader.Mon();mon.slot=slot;mon.personality=word(b,0);mon.otId=word(b,4);mon.species=half(b,32)&2047;mon.level=b[84]&255;mon.hp=half(b,86);mon.maxHp=half(b,88);mon.status=(int)word(b,80);mon.heldItem=half(b,34);for(int n=0;n<4;n++){mon.moves[n]=half(b,44+n*2);mon.pp[n]=b[52+n]&255;}}
            System.out.println(new UnboundRamActions(memory).apply(args[0],mon,Integer.parseInt(args[2]),Integer.parseInt(args[3]),Integer.parseInt(args[4])));
        }finally{memory.close();}
    }
}
