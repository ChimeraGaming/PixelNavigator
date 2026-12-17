package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.util.Collections;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/** Breath of Fire II cartridge atlas with live game actors. */
public final class Bof2GbaTrackingView extends View implements HudTelemetrySource {
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final GestureDetector gestures;
    private final ScaleGestureDetector pinch;
    private final Bof2GbaCamera camera=new Bof2GbaCamera();
    private Bof2GbaStaticAtlas atlas;
    private Bof2GbaOffscreenActors offscreenActors;
    private Bof2GbaWorldLandmarks worldLandmarks;
    private Bof2GbaItems items;
    private volatile Session session;
    private volatile boolean detected,embedded;
    private Bitmap actors;
    private Bitmap battleArena;
    private Bitmap battleActors;
    private Bof2GbaState.Battle shownBattle;
    private int selectedEnemy;
    private Bof2GbaCamera.Position nativeOrigin;
    private Bof2GbaState.Snapshot current;
    private int areaId=-1;
    private String message="Waiting for Breath of Fire II";
    private float focusWorldX,focusWorldY;
    private float zoom=1,panX,panY;
    private float fieldZoom=1;
    private int pendingAreaFit=-1;
    private boolean compactZoom,roomZoomManual;
    private boolean following=true;
    private boolean gestureActive,resumeWhenGestureEnds,fitOnGestureEnd;
    private float manualAnchorX,manualAnchorY;
    private int manualAnchorArea=-1;
    private boolean monochrome;

    public Bof2GbaTrackingView(Context context){
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        paint.setFilterBitmap(false);
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector detector){
                float old=scale();
                float minimum=atlas==null?0.02f:atlas.minimumZoom(areaId,getWidth(),getHeight(),old/zoom);
                zoom=Math.max(minimum,Math.min(12,zoom*detector.getScaleFactor()));
                if(compactZoom)roomZoomManual=true;
                fitOnGestureEnd=zoom<=minimum+0.0001f;
                float ratio=scale()/old;
                panX=detector.getFocusX()-getWidth()/2f
                        -(detector.getFocusX()-getWidth()/2f-panX)*ratio;
                panY=detector.getFocusY()-getHeight()/2f
                        -(detector.getFocusY()-getHeight()/2f-panY)*ratio;
                pauseFollowing();invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent event){return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float x,float y){
                if(!pinch.isInProgress()){panX-=x;panY-=y;pauseFollowing();invalidate();}return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event){
                zoom=compactZoom&&atlas!=null&&atlas.hasArea(areaId)
                        ?atlas.fitZoom(areaId,getWidth(),getHeight(),baseScale()):1;
                roomZoomManual=false;
                panX=panY=0;following=true;resumeWhenGestureEnds=false;
                invalidate();return true;
            }
        });
    }

    private void pauseFollowing(){
        if(following){
            Bof2GbaState.Snapshot snapshot=current;
            manualAnchorX=snapshot!=null?snapshot.worldX:focusWorldX;
            manualAnchorY=snapshot!=null?snapshot.worldY:focusWorldY;
            manualAnchorArea=snapshot!=null?snapshot.areaId:areaId;
        }
        following=false;
    }

    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();
        atlas=new Bof2GbaStaticAtlas(getContext(),this);
        offscreenActors=new Bof2GbaOffscreenActors(getContext());
        worldLandmarks=new Bof2GbaWorldLandmarks(getContext(),offscreenActors.poseTable());
        items=new Bof2GbaItems(getContext());
        Session next=new Session();session=next;
        next.worker.execute(()->{
            try{
                next.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient")
                        .getConstructor().newInstance();
                next.reader=new Bof2GbaState(next.client,
                        offscreenActors==null?null:offscreenActors.poseTable());
                if(session==next)next.worker.scheduleWithFixedDelay(()->poll(next),0,8,TimeUnit.MILLISECONDS);
            }catch(Exception error){publish(next,null,"Connection interrupted");}
        });
    }
    private void poll(Session next){
        if(session!=next||next.reader==null)return;
        Bof2GbaState.Snapshot value=next.reader.readNative();
        if(value==null){
            if(next.reader.battle()!=null)detected=true;
            publish(next,null,next.reader.status);return;
        }
        detected=true;
        publish(next,value,"Live");
    }
    private void publish(Session next,Bof2GbaState.Snapshot value,String status){
        next.pending=value;next.pendingBattle=next.reader==null?null:next.reader.battle();
        next.status=status;
        if(next.queued.compareAndSet(false,true))postOnAnimation(()->{
            next.queued.set(false);if(session!=next)return;
            Bof2GbaState.Snapshot latest=next.pending;
            Bof2GbaState.Battle latestBattle=next.pendingBattle;
            message=next.status;
            if(latestBattle!=shownBattle){
                int previousSlot=-1;
                if(shownBattle!=null&&selectedEnemy<shownBattle.enemies.size())
                    previousSlot=shownBattle.enemies.get(selectedEnemy).slot;
                selectedEnemy=0;
                if(previousSlot>=0&&latestBattle!=null&&!latestBattle.enemies.isEmpty()){
                    boolean found=false;
                    for(int i=0;i<latestBattle.enemies.size();i++){
                        if(latestBattle.enemies.get(i).slot==previousSlot){
                            selectedEnemy=i;found=true;break;
                        }
                    }
                    if(!found){
                        for(int i=0;i<latestBattle.enemies.size();i++){
                            if(latestBattle.enemies.get(i).slot>previousSlot){
                                selectedEnemy=i;break;
                            }
                        }
                    }
                }
                shownBattle=latestBattle;
                battleArena=latestBattle==null?null:Bitmap.createBitmap(latestBattle.arena,
                        Bof2GbaNativeFrame.WIDTH,Bof2GbaNativeFrame.HEIGHT,
                        Bitmap.Config.ARGB_8888);
                battleActors=latestBattle==null?null:Bitmap.createBitmap(latestBattle.actors,
                        Bof2GbaNativeFrame.WIDTH,Bof2GbaNativeFrame.HEIGHT,
                        Bitmap.Config.ARGB_8888);
            }
            if(latest!=null){
                current=latest;
                if(areaId!=latest.areaId){
                    if(areaId>=0&&!compactZoom)fieldZoom=zoom;
                    pendingAreaFit=latest.areaId;
                    following=true;resumeWhenGestureEnds=false;
                    panX=panY=0;
                }
                areaId=latest.areaId;
                if(actors==null){
                    actors=Bitmap.createBitmap(Bof2GbaNativeFrame.WIDTH,
                            Bof2GbaNativeFrame.HEIGHT,Bitmap.Config.ARGB_8888);
                }
                nativeOrigin=camera.locate(latest);
                if(nativeOrigin!=null&&offscreenActors!=null)
                    offscreenActors.suppressNativeDoors(latest.frame,latest.landmarkPool,
                            latest.globalPaletteByte,latest.oam,nativeOrigin.x,nativeOrigin.y);
                int[] pixels=latest.areaId==609?latest.frame.composite:latest.frame.objects;
                actors.setPixels(pixels,0,Bof2GbaNativeFrame.WIDTH,
                        0,0,Bof2GbaNativeFrame.WIDTH,Bof2GbaNativeFrame.HEIGHT);
                if(latest.monochrome!=null)monochrome=latest.monochrome;
                if(!following&&(latest.areaId!=manualAnchorArea
                        ||Math.abs(latest.worldX-manualAnchorX)>1f
                        ||Math.abs(latest.worldY-manualAnchorY)>1f)){
                    if(gestureActive)resumeWhenGestureEnds=true;
                    else following=true;
                }
                if(following){
                    // The atlas and live OAM must use one visual frame while the
                    // world coordinate advances through a walking animation.
                    focusWorldX=nativeOrigin.x+latest.playerFootX;
                    focusWorldY=nativeOrigin.y+latest.playerFootY;
                    panX=panY=0;
                }
            }else if(message.equals("Waiting for Breath of Fire II")||message.equals("Different Breath of Fire II patch")){
                actors=null;nativeOrigin=null;current=null;detected=false;
                areaId=-1;pendingAreaFit=-1;compactZoom=false;
            }
            invalidate();
        });
    }
    private float baseScale(){
        float base=Math.min(getWidth()/480f,getHeight()/320f);
        return Math.max(1,Math.round(base));
    }
    private float scale(){
        return zoom*baseScale();
    }
    @Override protected void onSizeChanged(int width,int height,int oldWidth,int oldHeight){
        super.onSizeChanged(width,height,oldWidth,oldHeight);
        if(compactZoom&&!roomZoomManual&&atlas!=null&&atlas.hasArea(areaId))
            zoom=atlas.fitZoom(areaId,width,height,baseScale());
    }
    private void fitEnteredArea(){
        if(pendingAreaFit!=areaId||atlas==null||!atlas.hasArea(areaId)
                ||getWidth()<=0||getHeight()<=0)return;
        boolean compact=atlas.isCompactArea(areaId)&&current!=null
                &&atlas.contains(areaId,current.worldX,current.worldY,32);
        if(compact)zoom=atlas.fitZoom(areaId,getWidth(),getHeight(),baseScale());
        else if(compactZoom)zoom=fieldZoom;
        compactZoom=compact;
        roomZoomManual=false;
        pendingAreaFit=-1;
    }
    @Override protected void onDraw(Canvas canvas){
        super.onDraw(canvas);
        if(battleArena!=null){
            float panelLeft=battlePanelLeft();
            float battleScale=Math.max(getWidth()/(float)Bof2GbaNativeFrame.WIDTH,
                    getHeight()/(float)Bof2GbaNativeFrame.HEIGHT);
            float width=Bof2GbaNativeFrame.WIDTH*battleScale;
            float height=Bof2GbaNativeFrame.HEIGHT*battleScale;
            float left=(getWidth()-width)/2f,top=(getHeight()-height)/2f;
            paint.setColor(Color.WHITE);paint.setFilterBitmap(false);
            canvas.drawBitmap(battleArena,null,new RectF(left,top,left+width,top+height),paint);
            paint.setColor(Color.argb(38,0,0,0));
            canvas.drawRect(0,0,getWidth(),getHeight(),paint);
            float actorScale=Math.min(panelLeft/(float)Bof2GbaNativeFrame.WIDTH,
                    getHeight()/(float)Bof2GbaNativeFrame.HEIGHT);
            float actorWidth=Bof2GbaNativeFrame.WIDTH*actorScale;
            float actorHeight=Bof2GbaNativeFrame.HEIGHT*actorScale;
            float actorLeft=(panelLeft-actorWidth)/2f;
            float actorTop=(getHeight()-actorHeight)/2f;
            paint.setColor(Color.WHITE);paint.setAlpha(255);paint.setFilterBitmap(false);
            if(battleActors!=null)
                canvas.drawBitmap(battleActors,null,new RectF(actorLeft,actorTop,
                        actorLeft+actorWidth,actorTop+actorHeight),paint);
            drawBattlePartyLabels(canvas,actorLeft,actorTop,actorScale);
            drawBattlePanel(canvas,panelLeft);
            return;
        }
        if(current!=null&&current.areaId==609&&actors!=null){
            float fishingScale=Math.max(1f,(float)Math.floor(Math.min(
                    getWidth()/(float)Bof2GbaNativeFrame.WIDTH,
                    getHeight()/(float)Bof2GbaNativeFrame.HEIGHT)));
            float width=Bof2GbaNativeFrame.WIDTH*fishingScale;
            float height=Bof2GbaNativeFrame.HEIGHT*fishingScale;
            float left=(getWidth()-width)/2f,top=(getHeight()-height)/2f;
            paint.setColor(Color.WHITE);paint.setFilterBitmap(false);
            canvas.drawBitmap(actors,null,new RectF(left,top,left+width,top+height),paint);
            return;
        }
        fitEnteredArea();
        if(actors==null||nativeOrigin==null||atlas==null){
            paint.setColor(Color.LTGRAY);paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(16*getResources().getDisplayMetrics().density);
            canvas.drawText(message,getWidth()/2f,getHeight()/2f,paint);
            return;
        }
        float scale=scale(),centerX=getWidth()/2f+panX,centerY=getHeight()/2f+panY;
        boolean nearContent=current!=null
                &&atlas.contains(areaId,current.worldX,current.worldY,32);
        boolean fit=following&&nearContent
                &&atlas.areaFits(areaId,scale,getWidth(),getHeight());
        float drawFocusX=fit?atlas.areaCenterX(areaId):focusWorldX;
        float drawFocusY=fit?atlas.areaCenterY(areaId):focusWorldY;
        int mapSave=canvas.save();
        if(compactZoom&&nearContent)
            atlas.clipCompactArea(canvas,areaId,drawFocusX,drawFocusY,scale,centerX,centerY);
        boolean mapReady=atlas.draw(canvas,areaId,drawFocusX,drawFocusY,scale,
                centerX,centerY,monochrome,current==null?null:current.palette);
        Bof2GbaState.Snapshot snapshot=current;
        if(mapReady&&items!=null&&snapshot!=null)
            items.draw(canvas,areaId,snapshot.itemFlags,drawFocusX,drawFocusY,
                    scale,centerX,centerY);
        canvas.restoreToCount(mapSave);
        if(!mapReady){
            paint.setColor(Color.LTGRAY);paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(14*getResources().getDisplayMetrics().density);
            canvas.drawText(atlas.hasArea(areaId)?"Loading area map":"Area map unavailable",
                    getWidth()/2f,getHeight()/2f,paint);
            return;
        }
        if(offscreenActors!=null&&snapshot!=null){
            offscreenActors.draw(canvas,snapshot.actorPool,snapshot.spriteResources,
                    snapshot.globalPaletteByte,snapshot.palette,snapshot.vram,snapshot.oam,
                    nativeOrigin.x,nativeOrigin.y,
                    drawFocusX,drawFocusY,scale,centerX,centerY);
            offscreenActors.drawSpecial(canvas,snapshot.specialActors,
                    snapshot.globalPaletteByte,snapshot.palette,snapshot.vram,
                    nativeOrigin.x,nativeOrigin.y,
                    drawFocusX,drawFocusY,scale,centerX,centerY);
            offscreenActors.drawDoors(canvas,snapshot.landmarkPool,
                    snapshot.globalPaletteByte,snapshot.palette,snapshot.vram,
                    nativeOrigin.x,nativeOrigin.y,
                    drawFocusX,drawFocusY,scale,centerX,centerY);
        }
        if(worldLandmarks!=null&&snapshot!=null){
            worldLandmarks.draw(canvas,snapshot.landmarkPool,snapshot.globalPaletteByte,
                    snapshot.palette,snapshot.vram,nativeOrigin.x,nativeOrigin.y,
                    drawFocusX,drawFocusY,scale,centerX,centerY);
        }
        float left=centerX+(nativeOrigin.x-drawFocusX)*scale;
        float top=centerY+(nativeOrigin.y-drawFocusY)*scale;
        RectF rect=new RectF(left,top,left+Bof2GbaNativeFrame.WIDTH*scale,
                top+Bof2GbaNativeFrame.HEIGHT*scale);
        paint.setColor(Color.WHITE);paint.setFilterBitmap(false);
        canvas.drawBitmap(actors,null,rect,paint);
    }
    private float battleUnit(){return Math.max(.7f,Math.min(getWidth()/800f,getHeight()/480f));}
    private float battlePanelLeft(){
        return getWidth()-Math.min(285*battleUnit(),getWidth()*.36f);
    }
    private void drawBattlePartyLabels(Canvas canvas,float left,float top,float scale){
        if(shownBattle==null)return;
        float unit=battleUnit();
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(10*unit);
        paint.setStyle(Paint.Style.FILL);
        for(Bof2GbaState.BattlePartyMember member:shownBattle.party){
            String label=member.name.toUpperCase(java.util.Locale.US)+"  LVL "+member.level;
            float x=left+member.x*scale;
            float y=Math.max(13*unit,top+(member.y-3)*scale);
            paint.setColor(Color.BLACK);
            canvas.drawText(label,x+unit,y+unit,paint);
            paint.setColor(Color.WHITE);
            canvas.drawText(label,x,y,paint);
        }
    }
    private void battleText(Canvas canvas,String value,float x,float y,float size,int color){
        paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));
        paint.setTextAlign(Paint.Align.LEFT);paint.setTextSize(size*battleUnit());
        paint.setColor(color);canvas.drawText(value,x,y,paint);
    }
    private void drawBattlePanel(Canvas canvas,float left){
        float u=battleUnit(),x=left+22*u,right=getWidth()-22*u;
        int white=Color.WHITE,muted=Color.rgb(188,204,210);
        RectF card=new RectF(left+8*u,8*u,getWidth()-8*u,getHeight()-8*u);
        paint.setStyle(Paint.Style.FILL);paint.setColor(Color.argb(218,24,29,31));
        canvas.drawRoundRect(card,10*u,10*u,paint);
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(1.5f*u);
        paint.setColor(Color.argb(170,210,210,210));
        canvas.drawRoundRect(card,10*u,10*u,paint);
        paint.setStyle(Paint.Style.FILL);
        Bof2GbaState.Battle battle=shownBattle;
        if(battle==null||battle.enemies.isEmpty()){
            battleText(canvas,"BATTLE ENDING",x,42*u,16,muted);return;
        }
        int size=battle.enemies.size();
        selectedEnemy=Math.min(selectedEnemy,size-1);
        Bof2GbaState.BattleEnemy enemy=battle.enemies.get(selectedEnemy);
        battleText(canvas,enemy.name.toUpperCase(java.util.Locale.US),x,42*u,20,white);
        if(size>1){
            battleText(canvas,"<",right-85*u,42*u,20,white);
            battleText(canvas,(selectedEnemy+1)+"/"+size,right-59*u,42*u,14,muted);
            battleText(canvas,">",right-14*u,42*u,20,white);
        }
        battleText(canvas,"HP  "+enemy.hp+" / "+enemy.maxHp,x,82*u,16,white);
        float barY=96*u,barWidth=right-x;
        paint.setColor(Color.rgb(57,62,74));
        canvas.drawRect(x,barY,right,barY+7*u,paint);
        paint.setColor(Color.rgb(75,204,116));
        canvas.drawRect(x,barY,x+barWidth*Math.max(0,Math.min(1,
                enemy.hp/(float)enemy.maxHp)),barY+7*u,paint);
        paint.setColor(Color.rgb(205,224,229));
        canvas.drawRect(x,120*u,right,121*u,paint);
        float statWidth=(right-x)/3f;
        battleText(canvas,"PWR",x,150*u,13,muted);
        battleText(canvas,"DEF",x+statWidth,150*u,13,muted);
        battleText(canvas,"AGI",x+statWidth*2,150*u,13,muted);
        battleText(canvas,String.valueOf(enemy.power),x,177*u,18,white);
        battleText(canvas,String.valueOf(enemy.defense),x+statWidth,177*u,18,white);
        battleText(canvas,String.valueOf(enemy.agility),x+statWidth*2,177*u,18,white);
        paint.setColor(Color.rgb(205,224,229));
        canvas.drawRect(x,204*u,right,205*u,paint);
        battleText(canvas,"EXP BASE",x,229*u,13,muted);
        battleText(canvas,"ZENNY",x+statWidth*1.5f,229*u,13,muted);
        battleText(canvas,String.valueOf(enemy.experience),x,254*u,18,white);
        battleText(canvas,String.valueOf(enemy.zenny),x+statWidth*1.5f,254*u,18,white);
        paint.setColor(Color.rgb(205,224,229));
        canvas.drawRect(x,278*u,right,279*u,paint);
        battleText(canvas,"DROPS",x,299*u,14,muted);
        battleText(canvas,"NORMAL  "+(enemy.normalDrop.isEmpty()?"Unknown":enemy.normalDrop),
                x,321*u,12,white);
        battleText(canvas,"RARE    "+(enemy.rareDrop.isEmpty()?"Unknown":enemy.rareDrop),
                x,342*u,12,white);
        battleText(canvas,"RATE    "+(enemy.dropChance.isEmpty()?"Unknown":enemy.dropChance),
                x,363*u,12,muted);
        paint.setColor(Color.rgb(205,224,229));
        canvas.drawRect(x,377*u,right,378*u,paint);
        battleText(canvas,"ENEMIES",x,396*u,13,muted);
        for(int i=0;i<size;i++){
            Bof2GbaState.BattleEnemy listed=battle.enemies.get(i);
            int color=i==selectedEnemy?white:muted;
            battleText(canvas,(i==selectedEnemy?"> ":"  ")+listed.name,
                    x,412*u+i*11*u,11,color);
        }
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        int action=event.getActionMasked();
        if(battleArena!=null){
            if(action==MotionEvent.ACTION_UP){
                if(shownBattle!=null&&shownBattle.enemies.size()>1){
                    float u=battleUnit(),right=getWidth()-22*u;
                    float x=event.getX(),y=event.getY();
                    if(y>=10*u&&y<=58*u&&x>=right-96*u&&x<=right+10*u){
                        int count=shownBattle.enemies.size();
                        selectedEnemy=(selectedEnemy+(x<right-48*u?count-1:1))%count;
                        invalidate();
                    }
                }
                performClick();
            }
            return true;
        }
        if(action==MotionEvent.ACTION_DOWN)gestureActive=true;
        pinch.onTouchEvent(event);gestures.onTouchEvent(event);
        if(action==MotionEvent.ACTION_UP||action==MotionEvent.ACTION_CANCEL){
            gestureActive=false;
            if(resumeWhenGestureEnds&&current!=null){
                following=true;resumeWhenGestureEnds=false;
                focusWorldX=current.worldX;focusWorldY=current.worldY;
                panX=panY=0;invalidate();
            }else if(fitOnGestureEnd&&atlas!=null&&atlas.areaFits(areaId,scale(),getWidth(),getHeight())){
                panX=(focusWorldX-atlas.areaCenterX(areaId))*scale();
                panY=(focusWorldY-atlas.areaCenterY(areaId))*scale();
                invalidate();
            }
            fitOnGestureEnd=false;
        }
        if(action==MotionEvent.ACTION_UP)performClick();
        return true;
    }
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){
        Session old=session;session=null;if(old!=null)old.close();
        Bof2GbaStaticAtlas oldAtlas=atlas;atlas=null;if(oldAtlas!=null)oldAtlas.close();
        Bof2GbaOffscreenActors oldActors=offscreenActors;offscreenActors=null;
        if(oldActors!=null)oldActors.close();
        Bof2GbaWorldLandmarks oldLandmarks=worldLandmarks;worldLandmarks=null;
        if(oldLandmarks!=null)oldLandmarks.close();
        items=null;
        battleArena=null;battleActors=null;shownBattle=null;
        super.onDetachedFromWindow();
    }
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean value){embedded=value;invalidate();}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){
        return new HudTelemetry(message,shownBattle!=null?"BattleDex":detected?"Area "+areaId:"", "",
                new boolean[0],Collections.emptyList());
    }

    private static final class Session{
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();
        final AtomicBoolean queued=new AtomicBoolean();
        Object client;Bof2GbaState reader;volatile Bof2GbaState.Snapshot pending;
        volatile Bof2GbaState.Battle pendingBattle;
        volatile String status="Waiting for Breath of Fire II";
        void close(){worker.shutdownNow();if(client!=null)try{
            client.getClass().getMethod("close").invoke(client);
        }catch(Exception ignored){}}
    }
}
