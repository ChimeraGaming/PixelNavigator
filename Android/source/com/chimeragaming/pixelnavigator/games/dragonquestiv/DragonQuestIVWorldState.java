package com.chimeragaming.pixelnavigator.games.dragonquestiv;

/** Native overworld identity and coordinates, independent of its changing collision window. */
public final class DragonQuestIVWorldState {
    private static final int[] MODULE_IDS={415,499,520,523,525,966,996,1086,1180};
    private static final byte[][] HEADERS={
        hex("9f0100001800000000000000cc0e00004700000017000000000000000000000016000000000000000000000000000000"),
        hex("f30100000f00000000000000b40e00003500000016000000000000000000000015000000000000000000000000000000"),
        hex("080200001100000000000000481b0000aa00000019000000000000000000000014000000000000000000000000000000"),
        hex("0b02000004000000000000008c0300001a0000000c00000000000000000000000c000000000000000000000000000000"),
        hex("0d0200001400000008000000581200004b00000011000000020000000000000010000000000000000000000000000000"),
        hex("c603000010000000c8000000ec160000530000000d00000001000000000000000a000000000000000000000000000000"),
        hex("e40300001000000000000000dc0b00002100000012000000000000000000000012000000000000000000000000000000"),
        hex("3e0400000c00000000000000280600002c00000011000000000000000000000010000000000000000000000000000000"),
        hex("9c040000120000000000000040140000670000001c00000000000000000000001a000000000000000000000000000000"),
    };
    private DragonQuestIVWorldState(){}
    private static byte[] hex(String text){
        byte[] result=new byte[text.length()/2];for(int i=0;i<result.length;i++)result[i]=(byte)Integer.parseInt(text.substring(i*2,i*2+2),16);return result;
    }
    public static int moduleId(byte[] header){
        if(header==null||header.length!=48)return -1;int id=DragonQuestIVState.integer(header,0);
        for(int index=0;index<MODULE_IDS.length;index++)if(MODULE_IDS[index]==id){
            byte[] expected=HEADERS[index];for(int i=0;i<48;i++)if(header[i]!=expected[i])return -1;return id;
        }
        return -1;
    }
    public static String key(byte[] header){int id=moduleId(header);return id<0?null:"world:"+id;}
    public static Data decode(byte[] header,DragonQuestIVState.Snapshot source){
        int id=moduleId(header);if(id<0||source==null||source.scriptId!=id||source.player==null||source.camera==null)return null;
        DragonQuestIVState.Actor player=source.player;
        if(player.slot!=0||player.graphic==0||Math.abs((long)player.x)>1_000_000||Math.abs((long)player.y)>1_000_000||Math.abs((long)player.z)>1_000_000)return null;
        return new Data(id,player,source.camera);
    }
    public static final class Data {
        public final int scriptId,x,y,z,heading;public final String key;
        public final DragonQuestIVState.Actor player;public final DragonQuestIVState.Camera camera;
        Data(int id,DragonQuestIVState.Actor player,DragonQuestIVState.Camera camera){
            scriptId=id;key="world:"+id;this.player=player;this.camera=camera;x=player.x;y=player.y;z=player.z;heading=camera.heading;
        }
    }
}
