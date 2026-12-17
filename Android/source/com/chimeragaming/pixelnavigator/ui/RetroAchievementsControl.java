package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import android.widget.*;

/** Companion access to the site's read-only achievement list. */
public final class RetroAchievementsControl {
    private static Bitmap logo;
    private RetroAchievementsControl() {}
    public static boolean available(Context context,Object game) {
        try { return RetroAchievementsView.mapped(context,(String)game.getClass().getMethod("getId").invoke(game))>0; }
        catch(Exception unavailable) { return false; }
    }
    public static String label(Context context,Object game) {
        return available(context,game)?"RetroAchievements":"No RetroAchievements";
    }
    public static View hit(Context context,Object game) {
        View button=new View(context);
        button.setTag("ingame_achievements");
        button.setContentDescription(label(context,game));
        button.setEnabled(available(context,game));
        button.setClickable(true);button.setFocusable(true);
        button.setOnClickListener(view->{if(button.isEnabled())RetroAchievementsView.showInGame((Activity)context,game);});
        return button;
    }
    private static Bitmap logo(Context context) {
        if(logo==null) {
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
            logo=BitmapFactory.decodeResource(context.getResources(),context.getResources().getIdentifier("retroachievements_plain","drawable",context.getPackageName()),options);
        }
        return logo;
    }
    public static View row(Context context,Object game) {
        boolean enabled=available(context,game);
        LinearLayout row=new LinearLayout(context);row.setGravity(Gravity.CENTER_VERTICAL);
        row.setTag("ingame_achievements");row.setContentDescription(label(context,game));
        row.setEnabled(enabled);row.setClickable(enabled);row.setFocusable(enabled);
        ImageView icon=new ImageView(context);icon.setImageBitmap(logo(context));icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int size=Math.round(34*context.getResources().getDisplayMetrics().density);
        LinearLayout.LayoutParams art=new LinearLayout.LayoutParams(size,size);art.rightMargin=size/3;row.addView(icon,art);
        TextView title=new TextView(context);title.setText(label(context,game));title.setTextColor(enabled?Color.WHITE:0xff929ca9);title.setTextSize(17);row.addView(title,new LinearLayout.LayoutParams(0,-2,1));
        icon.setAlpha(enabled?1f:.4f);
        if(enabled) { TextView open=new TextView(context);open.setText("VIEW");open.setTextColor(0xff58aaff);open.setTextSize(15);row.addView(open);row.setOnClickListener(view->RetroAchievementsView.showInGame((Activity)context,game)); }
        return row;
    }
    public static void draw(Canvas canvas,Context context,Object game,RectF bounds,float textSize) {
        Paint p=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);
        if(available(context,game)) {
            Bitmap image=logo(context);if(image==null)return;
            float width=bounds.width()*.72f,height=bounds.height()*.65f,scale=Math.min(width/image.getWidth(),height/image.getHeight());
            float w=image.getWidth()*scale,h=image.getHeight()*scale;
            canvas.drawBitmap(image,null,new RectF(bounds.centerX()-w/2,bounds.centerY()-h/2,bounds.centerX()+w/2,bounds.centerY()+h/2),p);
        } else {
            p.setTypeface(Typeface.DEFAULT);p.setColor(0xff929ca9);p.setTextAlign(Paint.Align.CENTER);
            p.setTextSize(Math.min(textSize,bounds.width()/9));
            float baseline=bounds.centerY()-(p.ascent()+p.descent())/2;
            canvas.drawText("No Retro",bounds.centerX(),baseline-p.getTextSize()*.56f,p);
            canvas.drawText("Achievements",bounds.centerX(),baseline+p.getTextSize()*.56f,p);
        }
    }
}
