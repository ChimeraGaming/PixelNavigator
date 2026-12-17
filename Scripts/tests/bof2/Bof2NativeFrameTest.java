import com.chimeragaming.pixelnavigator.games.breathoffireiigba.Bof2GbaNativeFrame;

/** Synthetic GBA register fixture for layer order and transparent OBJ pixels. */
public final class Bof2NativeFrameTest {
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>8);}
    private static void check(boolean valid,String label){if(!valid)throw new AssertionError(label);}
    public static void main(String[] args){
        byte[] io=new byte[0x60],palette=new byte[0x400],vram=new byte[0x18000],oam=new byte[0x400];
        half(io,0,0x1140);
        half(io,8,0x0100);
        half(palette,2,31);
        half(palette,0x202,31<<10);
        half(vram,0x800,1);
        vram[0x20]=0x11;
        vram[0x10000]=1;
        for(int slot=1;slot<128;slot++)half(oam,slot*8,0x200);
        Bof2GbaNativeFrame frame=Bof2GbaNativeFrame.decode(io,palette,vram,oam);
        check(frame!=null,"mode 0 decoded");
        check(frame.background[0]==0xffff0000,"background red");
        check(frame.objects[0]==0xff0000ff,"object blue");
        check(frame.composite[0]==0xff0000ff,"object is in front at equal priority");
        check(frame.composite[1]==0xffff0000,"transparent object reveals background");
        check(frame.objSlots[0]==0&&frame.objSlots[1]==-1,"object slot attribution");
        java.util.Arrays.fill(frame.background,0xffff0000);
        check(Boolean.FALSE.equals(frame.monochrome()),"colored field detected");
        java.util.Arrays.fill(frame.background,0xff888888);
        check(Boolean.TRUE.equals(frame.monochrome()),"monochrome field detected");
        java.util.Arrays.fill(frame.background,0xff000000);
        check(frame.monochrome()==null,"dark transition leaves palette mode undecided");
        // Dialogue sprites follow active actors. A fixed slot range misses the panel.
        int[] panelX={16,80,144,208,8,72,136,200};
        int[] panelTile={528,536,784,792,16,17,17,22};
        for(int index=0;index<8;index++){
            int offset=(8+index)*8;
            half(oam,offset,(index<4?104:96)|(index==3||index==7?0x8000:0));
            half(oam,offset+2,0xc000|panelX[index]);
            half(oam,offset+4,0x8000|panelTile[index]);
        }
        vram[0x10000+528*32]=1;
        Bof2GbaNativeFrame gameDialogue=Bof2GbaNativeFrame.decode(io,palette,vram,oam);
        Bof2GbaNativeFrame atlasDialogue=Bof2GbaNativeFrame.decodeActors(io,palette,vram,oam);
        int panelPixel=104*Bof2GbaNativeFrame.WIDTH+16;
        check(gameDialogue.objSlots[panelPixel]==8,"shifted dialogue present in game");
        check(atlasDialogue.objSlots[panelPixel]==-1,"shifted dialogue absent from atlas");
        check(atlasDialogue.objSlots[0]==0,"actor before dialogue remains on atlas");
        int[] portraitX={218,210,218,210,210,210,218,226};
        int[] portraitY={64,72,72,80,88,104,120,120};
        int[] portraitShape={0,0,0,0,1,1,0,0};
        int[] portraitSize={0,0,1,0,2,2,0,0};
        int[] portraitTiles={203,206,192,204,194,198,202,205};
        for(int index=0;index<8;index++){
            int offset=index*8;
            half(oam,offset,portraitY[index]|portraitShape[index]<<14);
            half(oam,offset+2,portraitX[index]|portraitSize[index]<<14);
            half(oam,offset+4,0x7000|portraitTiles[index]);
        }
        vram[0x10000+203*32]=1;
        half(palette,0x200+7*32+2,31<<10);
        half(oam,16*8,0);
        half(oam,16*8+2,0);
        half(oam,16*8+4,0);
        Bof2GbaNativeFrame gamePortrait=Bof2GbaNativeFrame.decode(io,palette,vram,oam);
        Bof2GbaNativeFrame atlasPortrait=Bof2GbaNativeFrame.decodeActors(io,palette,vram,oam);
        int portraitPixel=64*Bof2GbaNativeFrame.WIDTH+218;
        check(gamePortrait.objSlots[portraitPixel]==0,"portrait present in game");
        check(atlasPortrait.objSlots[portraitPixel]==-1,"portrait absent from atlas");
        check(atlasPortrait.objSlots[0]==16,"actor after dialogue remains on atlas");
        for(int index=0;index<16;index++)half(oam,index*8,0x200);
        half(oam,8*8,132);
        half(oam,8*8+2,0xc010);
        half(oam,8*8+4,0x8000|528);
        Bof2GbaNativeFrame gameEntering=Bof2GbaNativeFrame.decode(io,palette,vram,oam);
        Bof2GbaNativeFrame atlasEntering=Bof2GbaNativeFrame.decodeActors(io,palette,vram,oam);
        int enteringPixel=132*Bof2GbaNativeFrame.WIDTH+16;
        check(gameEntering.objSlots[enteringPixel]==8,"entering panel visible in game");
        check(atlasEntering.objSlots[enteringPixel]==-1,"entering panel absent from atlas");
        check(atlasEntering.objSlots[0]==16,"actor survives entering panel");
        half(oam,8*8,70);
        half(oam,8*8+2,0xc000|30);
        half(oam,8*8+4,0x8000|529);
        vram[0x10000+529*32]=1;
        Bof2GbaNativeFrame earlyPanelGame=Bof2GbaNativeFrame.decode(io,palette,vram,oam);
        Bof2GbaNativeFrame earlyPanelAtlas=Bof2GbaNativeFrame.decodeActors(io,palette,vram,oam);
        int earlyPixel=70*Bof2GbaNativeFrame.WIDTH+30;
        check(earlyPanelGame.objSlots[earlyPixel]==8,"early window piece present in game");
        check(earlyPanelAtlas.objSlots[earlyPixel]==-1,"early window piece absent from atlas");
        check(earlyPanelAtlas.objSlots[0]==16,"field actor survives early window");
        half(io,0,0x1180);
        check(Bof2GbaNativeFrame.decode(io,palette,vram,oam)==null,"forced blank rejected");
        System.out.println("BOF2 native display fixture passed");
    }
}
