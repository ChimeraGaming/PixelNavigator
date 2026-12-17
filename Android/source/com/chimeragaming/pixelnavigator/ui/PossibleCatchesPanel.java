package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.*;
import android.view.MotionEvent;
import android.view.View;
import java.util.List;
import java.util.ArrayList;
import java.util.Map;
import java.util.Collections;
import java.util.WeakHashMap;

/** A movable encounter panel whose preferences belong to the app, not the save state. */
public final class PossibleCatchesPanel {
    private static final Map<Object,Integer> speciesIds=Collections.synchronizedMap(new WeakHashMap<>());
    private final List<SpriteHit> spriteHits=new ArrayList<>();
    private SpriteHit selectedSprite;
    public interface OnPokemonSelected { void open(int species); }
    private OnPokemonSelected onPokemonSelected;
    private static final class SpriteHit {final RectF bounds;final int species;SpriteHit(RectF bounds,int species){this.bounds=bounds;this.species=species;}}
    private final float density, scaledDensity;
    private final RectF bounds = new RectF();
    private SharedPreferences preferences;
    private float x = 1f, y = .18f, size = 1f;
    private float screenWidth, screenHeight, baseWidth, baseHeight;
    private float downX, downY, startLeft, startTop, startSize;
    private float pinchSpan, pinchSize, pinchAnchorX, pinchAnchorY;
    private int pinchIdA, pinchIdB;
    private boolean collapsed, tracking, moved, resizing;

    public PossibleCatchesPanel(float density, float scaledDensity) {
        this.density = density; this.scaledDensity = scaledDensity;
    }
    public static void attach(PossibleCatchesPanel panel, View view) {
        panel.bind(view.getContext());java.lang.ref.WeakReference<View> owner=new java.lang.ref.WeakReference<>(view);
        panel.setOnPokemonSelected(species->{View tracker=owner.get();if(tracker!=null)EncounterDexNavigation.open(tracker,species);});
    }
    public static void pokemon(Object row,int species){speciesIds.put(row,species);}
    public void setOnPokemonSelected(OnPokemonSelected listener){onPokemonSelected=listener;}
    public void bind(Context context) {
        preferences = context.getApplicationContext().getSharedPreferences("encounter_panel", Context.MODE_PRIVATE);
        x = preferences.getFloat("x", 1f); y = preferences.getFloat("y", .18f);
        size = clamp(preferences.getFloat("size", 1f), .65f, 2.25f);
        collapsed = preferences.getBoolean("collapsed", false);
    }
    public RectF getBounds() { return bounds; }
    public boolean isCollapsed() { return collapsed; }
    public void hide() { bounds.setEmpty(); tracking = false; spriteHits.clear();selectedSprite=null; }
    private float dp(float value) { return value * density; }
    private float sp(float value) { return value * scaledDensity; }
    private static float clamp(float value, float min, float max) { return Math.max(min, Math.min(max, value)); }
    private void save() {
        if (preferences != null) preferences.edit().putFloat("x", x).putFloat("y", y)
                .putFloat("size", size).putBoolean("collapsed", collapsed).apply();
    }
    private void place(float left, float top) {
        float maxX = Math.max(0, screenWidth - bounds.width() - dp(4));
        float maxY = Math.max(0, screenHeight - bounds.height() - dp(4));
        left = clamp(left, dp(4), Math.max(dp(4), maxX));
        top = clamp(top, dp(4), Math.max(dp(4), maxY));
        bounds.offsetTo(left, top);
        x = maxX > dp(4) ? (left - dp(4)) / (maxX - dp(4)) : 0;
        y = maxY > dp(4) ? (top - dp(4)) / (maxY - dp(4)) : 0;
    }
    public void draw(Canvas canvas, Paint shared, String subtitle, List<PossibleCatchRow> rows) {
        spriteHits.clear();
        if (rows.isEmpty()) { hide(); return; }
        Paint paint = new Paint(shared); paint.setStyle(Paint.Style.FILL); paint.setTextAlign(Paint.Align.LEFT);
        paint.setTypeface(Typeface.DEFAULT_BOLD); paint.setTextSize(sp(13));
        float content = paint.measureText("Possible Catches")+dp(26);
        for (PossibleCatchRow row : rows) {
            paint.setTextSize(sp(10.5f)); float name = paint.measureText(row.getName());
            paint.setTypeface(Typeface.DEFAULT); paint.setTextSize(sp(8.5f));
            content = Math.max(content, dp(46) + Math.max(name, paint.measureText(row.getDetails())));
            paint.setTypeface(Typeface.DEFAULT_BOLD);
        }
        baseWidth = Math.max(dp(150), content + dp(16));
        baseHeight = collapsed ? dp(28) : dp(39 + rows.size() * 29);
        screenWidth = canvas.getWidth(); screenHeight = canvas.getHeight();
        float fit = Math.min(size, Math.min((screenWidth-dp(8))/baseWidth, (screenHeight-dp(8))/baseHeight));
        fit = Math.max(.1f, fit);
        float width = baseWidth*fit, height = baseHeight*fit;
        bounds.set(dp(4)+x*Math.max(0,screenWidth-width-dp(8)), dp(4)+y*Math.max(0,screenHeight-height-dp(8)), 0, 0);
        bounds.right=bounds.left+width; bounds.bottom=bounds.top+height;
        canvas.save(); canvas.translate(bounds.left, bounds.top); canvas.scale(fit, fit);
        paint.setColor(0xe6091720); canvas.drawRoundRect(0,0,baseWidth,baseHeight,dp(8),dp(8),paint);
        paint.setColor(Color.WHITE); paint.setTypeface(Typeface.DEFAULT_BOLD); paint.setTextSize(sp(13));
        canvas.drawText("Possible Catches",dp(8),dp(19),paint);
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(2));paint.setStrokeCap(Paint.Cap.ROUND);
        float toggleX=baseWidth-dp(16),toggleY=dp(14);
        canvas.drawLine(toggleX-dp(5),toggleY,toggleX+dp(5),toggleY,paint);
        if(collapsed)canvas.drawLine(toggleX,toggleY-dp(5),toggleX,toggleY+dp(5),paint);
        paint.setStyle(Paint.Style.FILL);
        if (!collapsed) {
            paint.setTypeface(Typeface.DEFAULT); paint.setTextSize(sp(9)); paint.setColor(0xffc2cbd0);
            canvas.drawText(subtitle,dp(8),dp(31),paint);
            float top=dp(34);
            for (PossibleCatchRow row : rows) {
                Bitmap sprite=row.getSprite();
                if(sprite!=null) { paint.setFilterBitmap(false); canvas.drawBitmap(sprite,null,new RectF(dp(8),top+dp(2),dp(32),top+dp(26)),paint); }
                Integer species=speciesIds.get(row);
                if(species!=null&&species>0)spriteHits.add(new SpriteHit(new RectF(bounds.left+dp(4)*fit,bounds.top+top*fit,bounds.right-dp(4)*fit,bounds.top+(top+dp(28))*fit),species));
                paint.setColor(Color.WHITE); paint.setTypeface(Typeface.DEFAULT_BOLD); paint.setTextSize(sp(10.5f));
                canvas.drawText(row.getName(),dp(38),top+dp(12),paint);
                paint.setTypeface(Typeface.DEFAULT); paint.setTextSize(sp(8.5f)); paint.setColor(0xffc2cbd0);
                canvas.drawText(row.getDetails(),dp(38),top+dp(23),paint);
                if(row.getCaught()) {
                    drawCaughtBall(canvas,paint,baseWidth-dp(12),top+dp(14),dp(7));
                } else {
                    paint.setColor(0xffaab6bd); paint.setStyle(Paint.Style.STROKE); paint.setStrokeWidth(dp(1));
                    canvas.drawCircle(baseWidth-dp(12),top+dp(14),dp(3),paint);
                }
                paint.setStyle(Paint.Style.FILL); top+=dp(29);
            }
        }
        paint.setStyle(Paint.Style.STROKE); paint.setColor(0xff82949f); paint.setStrokeWidth(dp(1));
        canvas.drawLine(baseWidth-dp(10),baseHeight-dp(3),baseWidth-dp(3),baseHeight-dp(10),paint);
        canvas.drawLine(baseWidth-dp(6),baseHeight-dp(3),baseWidth-dp(3),baseHeight-dp(6),paint);
        canvas.restore();
    }
    private static void drawCaughtBall(Canvas canvas, Paint paint, float cx, float cy, float radius) {
        RectF ball = new RectF(cx-radius,cy-radius,cx+radius,cy+radius);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.WHITE); canvas.drawCircle(cx,cy,radius,paint);
        paint.setColor(0xffeb4d43); canvas.drawArc(ball,180,180,true,paint);
        paint.setColor(0xff17232c); canvas.drawRect(cx-radius,cy-1,cx+radius,cy+1,paint);
        canvas.drawCircle(cx,cy,radius*.34f,paint);
        paint.setColor(Color.WHITE); canvas.drawCircle(cx,cy,radius*.18f,paint);
        paint.setColor(0xff17232c); paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1,radius*.18f)); canvas.drawCircle(cx,cy,radius,paint);
        paint.setStyle(Paint.Style.FILL);
    }
    public boolean onTouchEvent(MotionEvent event) {
        float px=event.getX(), py=event.getY();
        switch(event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                if(!bounds.contains(px,py)) return false;
                tracking=true; moved=false; downX=px; downY=py; startLeft=bounds.left; startTop=bounds.top; startSize=size;
                selectedSprite=null;for(SpriteHit hit:spriteHits)if(hit.bounds.contains(px,py)){selectedSprite=hit;break;}
                pinchSpan=0;
                float grip=collapsed?dp(8)*bounds.width()/baseWidth:dp(18);
                resizing=px>=bounds.right-grip&&py>=bounds.bottom-grip;return true;
            case MotionEvent.ACTION_POINTER_DOWN:
                if(!tracking)return false;
                if(event.getPointerCount()>=2) {
                    pinchIdA=event.getPointerId(0);pinchIdB=event.getPointerId(1);
                    pinchSpan=(float)Math.hypot(event.getX(0)-event.getX(1),event.getY(0)-event.getY(1));
                    pinchSize=size;
                    pinchAnchorX=((event.getX(0)+event.getX(1))/2-bounds.left)/bounds.width();
                    pinchAnchorY=((event.getY(0)+event.getY(1))/2-bounds.top)/bounds.height();
                    moved=true;resizing=false;
                }return true;
            case MotionEvent.ACTION_MOVE:
                if(!tracking)return false;
                if(pinchSpan>0) {
                    int a=event.findPointerIndex(pinchIdA),b=event.findPointerIndex(pinchIdB);
                    if(a>=0&&b>=0) {
                        float span=(float)Math.hypot(event.getX(a)-event.getX(b),event.getY(a)-event.getY(b));
                        size=clamp(pinchSize*span/pinchSpan,.65f,2.25f);
                        float fit=Math.min(size,Math.min((screenWidth-dp(8))/baseWidth,(screenHeight-dp(8))/baseHeight));
                        bounds.right=bounds.left+baseWidth*fit;bounds.bottom=bounds.top+baseHeight*fit;
                        place((event.getX(a)+event.getX(b))/2-bounds.width()*pinchAnchorX,(event.getY(a)+event.getY(b))/2-bounds.height()*pinchAnchorY);
                    }return true;
                }
                if(Math.hypot(px-downX,py-downY)>dp(6))moved=true;
                if(moved) {
                    if(resizing) {
                        float dx=(px-downX)/baseWidth,dy=(py-downY)/baseHeight;
                        size=clamp(startSize+(Math.abs(dx)>Math.abs(dy)?dx:dy),.65f,2.25f);
                    }
                    else place(startLeft+px-downX,startTop+py-downY);
                } return true;
            case MotionEvent.ACTION_POINTER_UP:
                if(!tracking)return false;
                if(pinchSpan>0) {
                    pinchSpan=0;int remaining=event.getActionIndex()==0?1:0;
                    downX=event.getX(remaining);downY=event.getY(remaining);startLeft=bounds.left;startTop=bounds.top;startSize=size;
                }return true;
            case MotionEvent.ACTION_UP:
                if(!tracking)return false;
                SpriteHit chosen=!moved&&!resizing&&selectedSprite!=null&&selectedSprite.bounds.contains(px,py)?selectedSprite:null;
                if(!moved&&!resizing&&chosen==null)collapsed=!collapsed;
                tracking=false;selectedSprite=null;save();
                if(chosen!=null&&onPokemonSelected!=null)onPokemonSelected.open(chosen.species);
                return true;
            case MotionEvent.ACTION_CANCEL:
                if(!tracking)return false; tracking=false;selectedSprite=null;save();return true;
            default: return tracking;
        }
    }
}
