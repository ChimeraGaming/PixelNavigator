package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import java.util.Locale;

/** Native Bag art and menu geometry for Team Rocket Edition Johto. */
final class TreJohtoBagLayer {
    interface MenuPainter {
        void box(Canvas canvas,int x,int y,int width,int height);
        void text(Canvas canvas,String value,float x,float baseline,int color,int size);
    }

    private static final int INK=0xff626262;

    private TreJohtoBagLayer() {}

    static String title(int pocket,String name) {
        // The cartridge's last two words use mixed case, and the battle pocket
        // uses the singular form even though its RAM collection is plural.
        if(pocket==3)return "BATTLE ITEM";
        if(pocket==6)return "TMs & HMs";
        return (name==null||name.isEmpty()?"ITEMS":name).toUpperCase(Locale.ROOT);
    }

    static String selectedDescription(String itemName) {
        return (itemName==null||itemName.isEmpty()?"Item":itemName)+" is selected.";
    }

    static void drawBackpack(Canvas canvas,Paint paint,Bitmap standard,Bitmap keyItems,int pocket) {
        Bitmap image=pocket==7&&keyItems!=null?keyItems:standard;
        if(image==null)return;
        paint.setColor(Color.WHITE);
        canvas.drawBitmap(image,null,new Rect(43,34,91,98),paint);
    }

    static void drawBackArrow(Canvas canvas,Paint paint,Bitmap arrow,boolean closeSelected) {
        if(!closeSelected||arrow==null)return;
        paint.setColor(Color.WHITE);
        canvas.drawBitmap(arrow,null,new Rect(4,70,36,98),paint);
    }

    static boolean isGrid(String[] choices) {
        if(choices==null||choices.length!=4)return false;
        for(String choice:choices)if(choice==null||choice.length()>7||choice.indexOf(' ')>=0)return false;
        return true;
    }

    static void drawContext(Canvas canvas,String[] choices,int selected,MenuPainter painter) {
        if(choices==null||choices.length==0)return;
        if(isGrid(choices)) {
            drawGridFrame(canvas);
            for(int i=0;i<4;i++) {
                int column=i&1,row=i>>1;
                int x=column==0?128:184;
                int y=row==0?133:149;
                if(i==selected)painter.text(canvas,">",x-7,y,INK,10);
                painter.text(canvas,choices[i].toUpperCase(Locale.ROOT),x,y,INK,10);
            }
            return;
        }
        int height=choices.length*18+8,top=160-height;
        painter.box(canvas,124,top,113,height);
        for(int i=0;i<choices.length;i++)
            painter.text(canvas,(selected==i?"> ":"  ")+choices[i],132,top+16+i*18,INK,10);
    }

    static int contextHit(float x,float y,String[] choices) {
        if(choices==null||choices.length==0)return -1;
        if(isGrid(choices)) {
            // Use the cartridge's choice cells, excluding the decorated frame.
            if(x<120||x>=237||y<118||y>=153)return -1;
            return (y>=137?2:0)+(x>=177?1:0);
        }
        int top=160-(choices.length*18+8);
        if(x<124||x>=237||y<top||y>=160)return -1;
        int row=((int)y-top-4)/18;
        return Math.max(0,Math.min(choices.length-1,row));
    }

    static int nextContext(int selected,int button,String[] choices) {
        if(choices==null||choices.length==0)return 0;
        int current=Math.max(0,Math.min(choices.length-1,selected));
        if(isGrid(choices)) {
            if(button==64||button==128)return current^2;
            if(button==16||button==32)return current^1;
            return current;
        }
        if(button==64)return (current+choices.length-1)%choices.length;
        if(button==128)return (current+1)%choices.length;
        return current;
    }

    private static void drawGridFrame(Canvas canvas) {
        // Palette and one-pixel insets measured from the captured GBA Bag
        // popup. Keep the frame in the 240x160 game grid.
        Paint paint=new Paint();
        paint.setAntiAlias(false);
        fill(canvas,paint,0xff293131,114,113,238,159);
        fill(canvas,paint,0xff293131,113,114,239,158);
        fill(canvas,paint,0xff4a4a6a,114,114,238,158);
        fill(canvas,paint,0xff736a83,115,115,237,157);
        fill(canvas,paint,0xffded5de,118,117,234,155);
        fill(canvas,paint,0xffded5de,117,118,235,154);
        fill(canvas,paint,Color.WHITE,118,118,234,154);
        fill(canvas,paint,0xff8b8bcd,116,114,236,115);
        fill(canvas,paint,0xff7373ac,115,114,116,115);
        fill(canvas,paint,0xff7373ac,236,114,237,115);
        fill(canvas,paint,0xff626294,114,115,115,116);
        fill(canvas,paint,0xff626294,237,115,238,116);
        fill(canvas,paint,0xffacbdac,118,117,119,118);
        fill(canvas,paint,0xffacbdac,233,117,234,118);
        fill(canvas,paint,0xffacbdac,117,118,118,119);
        fill(canvas,paint,0xffacbdac,234,118,235,119);
        fill(canvas,paint,0xffacbdac,117,153,118,154);
        fill(canvas,paint,0xffacbdac,234,153,235,154);
        fill(canvas,paint,0xffacbdac,118,154,119,155);
        fill(canvas,paint,0xffacbdac,233,154,234,155);
        fill(canvas,paint,0xff626294,115,155,116,156);
        fill(canvas,paint,0xff626294,236,155,237,156);
        fill(canvas,paint,0xff7373ac,115,156,116,157);
        fill(canvas,paint,0xff7373ac,236,156,237,157);
        fill(canvas,paint,0xff626294,116,156,117,157);
        fill(canvas,paint,0xff626294,235,156,236,157);
        fill(canvas,paint,0xff4a4a6a,115,157,237,158);
        fill(canvas,paint,0xff293131,114,158,238,159);
    }

    private static void fill(Canvas canvas,Paint paint,int color,int left,int top,int right,int bottom) {
        paint.setColor(color);
        canvas.drawRect(left,top,right,bottom,paint);
    }
}
