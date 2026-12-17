package com.chimeragaming.pixelnavigator.games.dragonquestv;

import java.io.IOException;
import java.util.Arrays;

/** Bounded read-only state for the verified English PS2 executable. */
public final class DragonQuestVState {
    private static final int SCENE_ROOT = 0x72b694;
    private static final int PLAYER_POINT = 0x7abd40;
    private static final int CAMERA_VIEW = 0x72bbb0;
    private static final byte[] ENTRY = hex("280c007028140070281c007028240070282c007028340070283c007028440070");
    private static final int[] PATCH_ADDRESSES = {0x4a2960, 0x4a3bc0, 0x4a3cc0};
    private static final byte[][] PATCH_BYTES = {hex("09004016000262300400928e0000938e000000001b7a1b086e00023cfaff4012"), hex("faff40100800e7242d18e000ffffc624ffff02240800c2102d204000986a1b08"), hex("0000e3fcfaff40100800e7242d18e000ffffc624ffff022440d71b0800000000")};
    private DragonQuestVState() { }

    public interface Memory { byte[] read(int address, int count) throws IOException; }

    public static final class Field {
        public final String sceneId,nativeIdentity;
        public final int sceneAddress, meshCount;
        public final float playerX, playerY, playerZ;
        private final float[] ambient, camera;
        private final byte[] flags;
        private Field(String id, int address, int count, float x, float y, float z, float[] light, float[] view, byte[] eventFlags,String identity) {
            sceneId=id; sceneAddress=address; meshCount=count;
            playerX=x; playerY=y; playerZ=z; ambient=light; camera=view; flags=eventFlags;nativeIdentity=identity;
        }
        public float[] ambient() { return ambient.clone(); }
        public float[] camera() { return camera.clone(); }
        public boolean isClaimed(int index) { return index>=0&&index<10240&&(flags[index>>>3]&(1<<(index&7)))!=0; }
    }

    private static byte[] hex(String value) {
        byte[] out=new byte[value.length()/2];
        for(int i=0;i<out.length;i++)out[i]=(byte)Integer.parseInt(value.substring(i*2,i*2+2),16);
        return out;
    }
    private static int word(byte[] b,int p) {
        return (b[p]&255)|((b[p+1]&255)<<8)|((b[p+2]&255)<<16)|(b[p+3]<<24);
    }
    static String identity(byte[] scene,int address){byte[] copy=scene.clone();for(int at:new int[]{4,92}){int value=word(copy,at)&0x7fffffff;for(int c=0;c<4;c++)copy[at+c]=(byte)(value>>>(8*c));}for(int at:new int[]{40,68,76,84,88}){int value=word(copy,at);if(value!=0)value-=address;for(int c=0;c<4;c++)copy[at+c]=(byte)(value>>>(8*c));}StringBuilder out=new StringBuilder(192);final char[] hex="0123456789abcdef".toCharArray();for(byte value:copy){out.append(hex[(value>>>4)&15]);out.append(hex[value&15]);}return out.toString();}
    private static float number(byte[] b,int p) { return Float.intBitsToFloat(word(b,p)); }
    private static byte[] block(Memory memory,int address,int count)throws IOException {
        byte[] value=memory.read(address,count);
        if(value==null||value.length!=count)throw new IOException("Incomplete PS2 memory read");
        return value;
    }
    public static boolean matchesExecutable(Memory memory)throws IOException {
        if(!Arrays.equals(ENTRY,block(memory,0x480008,ENTRY.length)))return false;
        for(int i=0;i<PATCH_ADDRESSES.length;i++)
            if(!Arrays.equals(PATCH_BYTES[i],block(memory,PATCH_ADDRESSES[i],PATCH_BYTES[i].length)))return false;
        return true;
    }
    public static boolean validCamera(float[] view) {
        if(view==null||view.length!=16)return false;
        for(float value:view)if(!Float.isFinite(value)||Math.abs(value)>10000000)return false;
        if(Math.abs(view[3])+Math.abs(view[7])+Math.abs(view[11])+Math.abs(view[15]-1)>.001f)return false;
        for(int a=0;a<3;a++)for(int b=a;b<3;b++){
            float dot=0;for(int c=0;c<3;c++)dot+=view[a*4+c]*view[b*4+c];
            if(Math.abs(dot-(a==b?1:0))>.002f)return false;
        }
        float determinant=view[0]*(view[5]*view[10]-view[6]*view[9])-view[4]*(view[1]*view[10]-view[2]*view[9])+view[8]*(view[1]*view[6]-view[2]*view[5]);
        return Math.abs(determinant-1)<.002f;
    }
    public static Field readField(Memory memory)throws IOException {
        int address=word(block(memory,SCENE_ROOT,4),0);
        if(address<0x100000||address>0x2000000-112||(address&15)!=0)return null;
        byte[] scene=block(memory,address,96);
        if(word(scene,0)!=0x43534c46||word(scene,4)!=0x80020004)return null;
        StringBuilder id=new StringBuilder();
        for(int i=8;i<36;i++){
            int ch=scene[i]&255;
            if(ch==0)break;
            if(!((ch>='a'&&ch<='z')||(ch>='0'&&ch<='9')||ch=='_'))return null;
            id.append((char)ch);
        }
        if(id.length()==0||scene[35]!=0)return null;
        int resources=word(scene,64),meshes=word(scene,72);
        if(resources<1||resources>4096||meshes<resources||meshes>4096)return null;
        float[] ambient=new float[4];
        for(int i=0;i<4;i++){
            ambient[i]=number(scene,48+i*4);
            if(!Float.isFinite(ambient[i])||Math.abs(ambient[i])>16)return null;
        }
        byte[] point=block(memory,PLAYER_POINT,16);
        float x=number(point,0),y=number(point,4),z=number(point,8),w=number(point,12);
        if(!Float.isFinite(x)||!Float.isFinite(y)||!Float.isFinite(z)||Math.abs(x)>1000000
                ||Math.abs(y)>1000000||Math.abs(z)>1000000||!Float.isFinite(w)||Math.abs(w-1)>0.0001f)return null;
        byte[] rawView=block(memory,CAMERA_VIEW,64);float[] view=new float[16];
        for(int i=0;i<16;i++)view[i]=number(rawView,i*4);
        if(!validCamera(view))return null;
        byte[] flags=new byte[1280];System.arraycopy(block(memory,0x84ca80,1024),0,flags,0,1024);System.arraycopy(block(memory,0x84ce80,256),0,flags,1024,256);
        if(word(block(memory,SCENE_ROOT,4),0)!=address)return null;
        return new Field(id.toString(),address,meshes,x,y,z,ambient,view,flags,identity(scene,address));
    }
}
