import com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunBlend;

public final class GoldenSunBlendTests {
    private static int gray(int channel){return channel|(channel<<5)|(channel<<10);}
    private static void equal(int actual,int expected,String label){if(actual!=expected)throw new AssertionError(label+": "+actual+" != "+expected);}
    public static void main(String[] args) {
        // Vale room capture: BG1 is the source, all layers can be the target,
        // with additive weights 6/16 and 16/16. Black mask pixels must leave
        // the room unchanged, rather than draw opaque dark lamp shapes.
        for(int source=0;source<32;source++)for(int destination=0;destination<32;destination++) {
            int expected=Math.min(31,(source*6+destination*16)>>4);
            equal(GoldenSunBlend.color(gray(source),gray(destination),1,2,false,0x3f42,0x1006,0),gray(expected),"captured room lighting");
        }
        for(int channel=0;channel<32;channel++) {
            equal(GoldenSunBlend.color(0,gray(channel),1,2,false,0x3f42,0x1006,0),gray(channel),"black light mask");
            equal(GoldenSunBlend.nativeColor(GoldenSunBlend.argb(gray(channel))),gray(channel),"palette round trip");
        }
        equal(GoldenSunBlend.color(gray(20),gray(4),1,2,false,0x2042,0x1006,0),gray(20),"excluded destination layer");
        equal(GoldenSunBlend.color(gray(31),gray(16),1,2,false,0x3f42,0x0304,0),gray(10),"independent alpha weights");
        equal(GoldenSunBlend.color(gray(12),gray(7),1,2,false,0x82,0,16),gray(31),"maximum brightness");
        equal(GoldenSunBlend.color(gray(12),gray(7),1,2,false,0xc2,0,16),0,"maximum darkness");
        equal(GoldenSunBlend.color(gray(12),gray(7),1,2,false,0x82,0,0),gray(12),"zero brightness");
        equal(GoldenSunBlend.color(gray(16),gray(8),4,2,true,0x0400,0x0808,0),gray(12),"semi-transparent object");
        System.out.println("PASS: 1,024 captured-light combinations, black masks, alpha targets, independent weights, brightness, semi-transparent objects and palette conversion");
    }
}
