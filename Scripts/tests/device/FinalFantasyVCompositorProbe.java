package com.chimeragaming.pixelnavigator.games.finalfantasyv;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** GBA OBJ priority and color-effect cases checked independently of captured game progression. */
public final class FinalFantasyVCompositorProbe {
    static int checks;
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    static Bitmap bitmap(int width,int height,int color){Bitmap image=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);image.eraseColor(color);return image;}
    static void half(byte[] bytes,int at,int value){bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>>8);}
    static byte[] io(int control,int alpha,int brightness){byte[] io=new byte[0x60];half(io,0x50,control);half(io,0x52,alpha);half(io,0x54,brightness);return io;}
    static FinalFantasyVAtlas.MapImage map(int color,FinalFantasyVAtlas.Layer... layers){return new FinalFantasyVAtlas.MapImage(7,16,16,"Priority test",bitmap(16,16,color),Arrays.asList(layers),Collections.emptyList(),Color.BLACK);}
    static FinalFantasyVAtlas.Layer bg(int index,int priority,int color){return new FinalFantasyVAtlas.Layer(bitmap(16,16,color),index,priority,0,0);}
    static FinalFantasyVTrackingView.ActorFrame actor(int x,int y,int color,int priority,int index,boolean semi){
        Bitmap image=bitmap(8,8,color);FinalFantasyVAtlas.Part part=new FinalFantasyVAtlas.Part(image,0,0,priority,semi);
        return new FinalFantasyVTrackingView.ActorFrame(x,y,new FinalFantasyVAtlas.Frame(image,0,0,Collections.singletonList(part)),0,index);
    }
    static Bitmap draw(FinalFantasyVAtlas.MapImage map,byte[] io,FinalFantasyVTrackingView.ActorFrame... actors){
        List<FinalFantasyVTrackingView.Drawing> values=FinalFantasyVCompositor.compose(map,io,new ArrayList<>(Arrays.asList(actors)));
        Bitmap result=map.image.copy(Bitmap.Config.ARGB_8888,true);Canvas canvas=new Canvas(result);
        for(FinalFantasyVTrackingView.Drawing value:values)canvas.drawBitmap(value.image,value.x,value.y,null);return result;
    }
    public static void main(String[] args){
        FinalFantasyVAtlas.MapImage green=map(Color.GREEN,bg(2,2,Color.GREEN));
        FinalFantasyVTrackingView.ActorFrame blue=actor(0,0,Color.BLUE,1,1,false),red=actor(4,0,Color.RED,3,0,false);
        Bitmap image=draw(green,io(0,0,0),blue,red);
        check(image.getPixel(1,1)==Color.BLUE,"Visible OBJ above lower-priority BG");
        check(image.getPixel(5,1)==Color.GREEN,"First OAM pixel hides later OBJ before BG priority is tested");
        red.frame.image.setPixel(0,0,0);image=draw(green,io(0,0,0),blue,red);
        check(image.getPixel(4,0)==Color.BLUE,"Transparent first OBJ pixel exposes next OBJ");
        check(image.getPixel(5,0)==Color.GREEN,"Opaque first OBJ still blocks later OBJ");
        image=draw(green,io(0x04c0,0x0808,16),actor(0,0,Color.BLUE,1,0,true));
        check(image.getPixel(1,1)==0xff007b7b,"Semi-transparent OBJ forces alpha before brightness");
        FinalFantasyVAtlas.MapImage front=map(Color.YELLOW,bg(0,0,Color.YELLOW),bg(2,2,Color.GREEN));
        image=draw(front,io(0x1041,0x0808,0),blue);
        check(image.getPixel(1,1)==0xff7b7b7b,"BG first target blends the OBJ second target");
        front=map(0xff7bff00,bg(0,0,Color.YELLOW),bg(2,2,Color.GREEN));
        image=draw(front,io(0x0441,0x0808,0),blue);
        check(image.getPixel(1,1)==Color.YELLOW,"Intervening non-target OBJ blocks BG-to-BG alpha");
        front=map(Color.YELLOW,bg(1,1,Color.GREEN),bg(0,1,Color.YELLOW));
        image=draw(front,io(0x0150,0x0808,0),actor(0,0,Color.BLUE,1,0,false));
        check(image.getPixel(1,1)==0xff7b7b7b,"Lower BG index wins a BG priority tie");
        check(FinalFantasyVCompositor.effect(Color.RED,Color.BLUE,4,2,0x0450,0x1f1f,0,false)==Color.MAGENTA,"Alpha coefficients clamp at 16");
        check(FinalFantasyVCompositor.effect(Color.RED,Color.BLUE,4,2,0x0090,0,31,false)==Color.WHITE,"Brightness increase clamps at 16");
        check(FinalFantasyVCompositor.effect(Color.RED,Color.BLUE,4,2,0x00d0,0,31,false)==Color.BLACK,"Brightness decrease clamps at 16");
        check(FinalFantasyVCompositor.effect(Color.RED,Color.BLUE,4,2,0x0081,0,31,false)==Color.RED,"Brightness leaves non-target OBJ unchanged");
        image=draw(green,io(0,0,0),actor(-20,-20,Color.RED,1,0,false));check(image.getPixel(0,0)==Color.GREEN,"Fully clipped actor leaves map unchanged");
        System.out.println("PASS "+checks+" native OBJ/BG priority, transparent holes, alpha and brightness cases");System.exit(0);
    }
}
