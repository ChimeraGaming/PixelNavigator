package com.chimeragaming.pixelnavigator.games.bardstale;
import android.content.Context;
import android.app.AlertDialog;
import android.graphics.*;
import android.view.*;
import android.widget.TextView;
import com.chimeragaming.pixelnavigator.ui.*;
import java.util.Collections;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Complete current maze from native walls, including original directional passages. */
public final class BardsTaleTrackingView extends View implements HudTelemetrySource {
 final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);final Path direction=new Path();PathEffect oneWay;float dashCell=-1;final GameWaitingArt waitingArt;final BardsTaleBattleDex.Frame mapFrame;final RectF mapArea=new RectF();BardsTaleBattleDex battleDex;boolean legendFits;
 final GestureDetector gestures;final ScaleGestureDetector pinch;volatile Session active;BardsTaleState.Snapshot current;
 volatile boolean detected;float zoom=1,panX,panY;long readNanos,ageNanos,frames;String message="Waiting for The Bard's Tale";AlertDialog markerDialog;String markerTitle="";boolean selectedReward;BardsTaleEvents.Event selectedEvent;BardsTaleInformation.Info selectedInformation;int selectedDoorX=-1,selectedDoorY,selectedDoorFace;
 public BardsTaleTrackingView(Context context){
  super(context);mapFrame=new BardsTaleBattleDex.Frame(context);setBackgroundColor(Color.BLACK);waitingArt=new GameWaitingArt(context,"shared/bards_tale_nes/waiting.png",Color.BLACK,Color.WHITE);
  gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){@Override public boolean onDown(MotionEvent e){return true;}@Override public void onLongPress(MotionEvent e){holdMarker(e.getX(),e.getY());}@Override public boolean onScroll(MotionEvent a,MotionEvent b,float x,float y){if(!pinch.isInProgress()){panX-=x;panY-=y;invalidate();}return true;}@Override public boolean onDoubleTap(MotionEvent e){zoom=1;panX=panY=0;invalidate();return true;}});
  pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){@Override public boolean onScale(ScaleGestureDetector d){float old=zoom;zoom=Math.max(.5f,Math.min(12,zoom*d.getScaleFactor()));float ratio=zoom/old;panX=d.getFocusX()-mapArea.centerX()-(d.getFocusX()-mapArea.centerX()-panX)*ratio;panY=d.getFocusY()-mapCenterY()-(d.getFocusY()-mapCenterY()-panY)*ratio;invalidate();return true;}});
 }
 @Override protected void onAttachedToWindow(){super.onAttachedToWindow();Session session=new Session();active=session;session.worker.execute(()->{try{session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();session.reader=new BardsTaleState(session.client);session.worker.scheduleWithFixedDelay(()->poll(session),0,1,TimeUnit.MILLISECONDS);}catch(Exception error){session.close();}});}
 void poll(Session session){if(active!=session||!isShown())return;long started=System.nanoTime();BardsTaleState.Snapshot state=session.reader.readNative();long sampled=System.nanoTime();if(state==null||(!detected&&!state.frameDrawn&&!state.battle))return;session.pending=state;session.read=sampled-started;session.sampled=sampled;if(session.posted.compareAndSet(false,true))post(()->{session.posted.set(false);if(active==session&&session.pending!=null){apply(session.pending);readNanos=session.read;ageNanos=System.nanoTime()-session.sampled;}});}
 void apply(BardsTaleState.Snapshot state){if(current==null||current.level!=state.level){panX=panY=0;dismissMarker();}current=state;detected=true;if(battleDex!=null)battleDex.update(state);message=state.battle?"Battle":"Live";waitingArt.updateReadiness("");if(markerDialog!=null&&markerDialog.isShowing()){if(selectedReward){BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(state);if(reward==null)dismissMarker();else markerDialog.setMessage(rewardInfo(reward,state));}else if(selectedEvent!=null&&!selectedEvent.available(state))dismissMarker();else if(selectedInformation!=null&&!selectedInformation.available(state))dismissMarker();else if(selectedDoorX>=0&&!state.townEntrance(selectedDoorX,selectedDoorY,selectedDoorFace))dismissMarker();}invalidate();if(state.battle&&state.encounter!=null&&!state.encounter.groups.isEmpty())openBattleDex();}
 @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);if(current==null){waitingArt.draw(canvas,this);return;}
  mapFrame.setBounds(0,0,getWidth(),getHeight());mapFrame.draw(canvas);if(isBattleDexShowing())return;BardsTaleState.Snapshot state=current;configureMapArea();drawMapLegend(canvas,state);float[] geometry=mapGeometry();float cell=geometry[0],left=geometry[1],top=geometry[2];
  canvas.save();canvas.clipRect(mapArea);
  if(cell!=dashCell){oneWay=new DashPathEffect(new float[]{cell*.12f,cell*.1f},0);dashCell=cell;}paint.setStyle(Paint.Style.FILL);paint.setColor(0xff182838);canvas.drawRect(left,top,left+16*cell,top+16*cell,paint);paint.setColor(0xffe6e3d4);paint.setStrokeWidth(Math.max(1,cell*.045f));
  for(int y=0;y<16;y++)for(int x=0;x<16;x++){
   int wall=state.cell(0,x,y);float l=left+x*cell,t=top+y*cell;
   if((wall&8)!=0)boundary(canvas,l,t,l+cell,t,(state.cell(0,x,(y+15)%16)&4)!=0,0,1,cell);
   if((wall&2)!=0)boundary(canvas,l,t,l,t+cell,(state.cell(0,(x+15)%16,y)&1)!=0,1,0,cell);
   if((wall&1)!=0)boundary(canvas,l+cell,t,l+cell,t+cell,(state.cell(0,(x+1)%16,y)&2)!=0,-1,0,cell);
   if((wall&4)!=0)boundary(canvas,l,t+cell,l+cell,t+cell,(state.cell(0,x,(y+1)%16)&8)!=0,0,-1,cell);
  }
  drawEntrances(canvas,state,left,top,cell);drawPlaces(canvas,state,left,top,cell);drawEvents(canvas,state,left,top,cell);drawInformation(canvas,state,left,top,cell);
  float cx=left+(state.x+.5f)*cell,cy=top+(state.y+.5f)*cell,r=cell*.25f;paint.setColor(Color.BLACK);canvas.drawCircle(cx,cy,r+Math.max(1,cell*.04f),paint);paint.setColor(0xff6666dd);canvas.drawCircle(cx,cy,r,paint);float dx=state.facing==0?1:state.facing==1?-1:0,dy=state.facing==2?1:state.facing==3?-1:0;direction.reset();direction.moveTo(cx+dx*r*1.7f,cy+dy*r*1.7f);direction.lineTo(cx-dy*r*.7f,cy+dx*r*.7f);direction.lineTo(cx+dy*r*.7f,cy-dx*r*.7f);direction.close();paint.setColor(0xffe6e3d4);canvas.drawPath(direction,paint);drawReward(canvas,state,left,top,cell);canvas.restore();frames++;
 }
 void drawReward(Canvas canvas,BardsTaleState.Snapshot state,float left,float top,float cell){
  BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(state);if(reward==null)return;float density=getResources().getDisplayMetrics().density,x=left+(reward.x+.5f)*cell,y=top+(reward.y+.5f)*cell;boolean available=reward.available(state);int color=available?0xff4cd9ff:0xffa3a9ad;
  paint.setColor(Color.BLACK);paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(Math.max(3,cell*.08f));canvas.drawCircle(x,y,cell*.22f,paint);paint.setColor(color);paint.setStrokeWidth(Math.max(2,cell*.045f));canvas.drawCircle(x,y,cell*.22f,paint);paint.setStyle(Paint.Style.FILL);if(available)canvas.drawCircle(x,y,cell*.07f,paint);

 }
 void configureMapArea(){float d=getResources().getDisplayMetrics().density,m=Math.max(50,26*d),legend=Math.min(210*d,(getWidth()-2*m)*.25f),top=m+36*d,bottom=getHeight()-Math.max(140,60*d),size=Math.min(getWidth()-2*m-legend-12*d,bottom-top);float left=getDisplay()!=null&&getDisplay().getDisplayId()==0?(getWidth()-size)/2f:getWidth()-m-size;mapArea.set(left,top,left+size,top+size);}
 float mapCenterY(){configureMapArea();return mapArea.centerY();}
 float[] mapGeometry(){configureMapArea();float cell=Math.min(mapArea.width(),mapArea.height())*.98f/16*zoom;float left=mapArea.left+(mapArea.width()-16*cell)/2,top=mapArea.top+(mapArea.height()-16*cell)/2;if(zoom>1&&current!=null){left=mapArea.centerX()-(current.x+.5f)*cell;top=mapArea.centerY()-(current.y+.5f)*cell;}return new float[]{cell,left+panX,top+panY};}
 void legendLine(Canvas canvas,String text,float x,float y,float size,int color){float d=getResources().getDisplayMetrics().density,width=mapArea.left-x-12*d;paint.setTextSize(size);float measured=paint.measureText(text);if(measured>width)paint.setTextSize(size*width/measured);paint.setColor(color);canvas.drawText(text,x,y,paint);if(paint.getTextSize()<9*d||x+paint.measureText(text)>mapArea.left-10*d||y>getHeight()-42*d)legendFits=false;}
 java.util.List<String> legendWrap(String text,float size,float width){paint.setTextSize(size);java.util.List<String> rows=new java.util.ArrayList<>();String line="";for(String word:text.split(" ")){String next=line.isEmpty()?word:line+" "+word;if(!line.isEmpty()&&paint.measureText(next)>width){rows.add(line);line=word;}else line=next;}if(!line.isEmpty())rows.add(line);return rows;}
 void drawMapLegend(Canvas canvas,BardsTaleState.Snapshot state){
  float d=getResources().getDisplayMetrics().density,x=Math.max(50,26*d),y=x+20*d,width=mapArea.left-x-12*d;legendFits=true;paint.setStyle(Paint.Style.FILL);paint.setTextAlign(Paint.Align.LEFT);legendLine(canvas,"MAP",x,y,20*d,0xffe3edff);y+=35*d;
  String[] labels={"Entrance","U  Stairs up","D  Stairs down","TP  Teleport","E  Encounter","I  Information","G  Gate / statue","P  Puzzle","W  Changing walls","M  Magic mouth","Current position"};java.util.List<String> rows=new java.util.ArrayList<>();java.util.List<Integer> colors=new java.util.ArrayList<>();
  for(String label:labels)for(String line:legendWrap(label,12*d,width)){rows.add(line);colors.add(label.startsWith("E ")?0xffffbf50:label.equals("Entrance")||label.startsWith("U ")||label.startsWith("D ")?0xff4cd9ff:0xffc6bdff);}int servicesStart=rows.size();
  for(BardsTalePlaces.Place place:BardsTalePlaces.SOURCE)if(place.available(state))for(String line:legendWrap(place.code+"  "+place.name,12*d,width)){rows.add(line);colors.add(0xffc6bdff);}
  BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(state);float footer=(reward==null?10:34)*d,bottom=getHeight()-42*d,line=Math.min(18*d,(bottom-y-12*d-footer)/Math.max(1,rows.size())),size=Math.min(12*d,line*.8f);
  for(int i=0;i<rows.size();i++){if(i==servicesStart)y+=12*d;legendLine(canvas,rows.get(i),x,y,size,colors.get(i));y+=line;}legendLine(canvas,"Hold a marker",x,y+10*d,11*d,0xffaebccc);if(reward!=null)legendLine(canvas,reward.name,x,y+34*d,11*d,reward.available(state)?0xff4cd9ff:0xffa3a9ad);
 }

 public boolean isMapLegendFitting(){return legendFits;}
 void openBattleDex(){if(current==null||current.encounter==null||current.encounter.groups.isEmpty())return;dismissMarker();if(isBattleDexShowing())return;battleDex=new BardsTaleBattleDex(this,current);}
 public boolean isBattleDexShowing(){return battleDex!=null&&battleDex.dialog.isShowing();}
 public boolean isBattleDexContentFitting(){return battleDex!=null&&battleDex.panel.allFits;}
 public String getBattleDexText(){return battleDex==null?"":battleDex.rendered;}
 public void dismissPanels(){dismissMarker();if(battleDex!=null)battleDex.close();}
 void drawEntrances(Canvas canvas,BardsTaleState.Snapshot state,float left,float top,float cell){
  paint.setStyle(Paint.Style.STROKE);paint.setPathEffect(null);paint.setStrokeWidth(Math.max(1.5f,cell*.045f));paint.setColor(0xff4cd9ff);
  for(int y=0;y<16;y++)for(int x=0;x<16;x++)for(int face=0;face<4;face++)if(state.townEntrance(x,y,face)){
   float dx=face==0?1:face==1?-1:0,dy=face==2?1:face==3?-1:0,cx=left+(x+.5f+dx*.5f)*cell,cy=top+(y+.5f+dy*.5f)*cell,tx=dy,ty=dx,r=cell*.22f;
   canvas.drawLine(cx-tx*r,cy-ty*r,cx+tx*r,cy+ty*r,paint);for(int end=-1;end<=1;end+=2)canvas.drawLine(cx+end*tx*r-dx*cell*.08f,cy+end*ty*r-dy*cell*.08f,cx+end*tx*r+dx*cell*.08f,cy+end*ty*r+dy*cell*.08f,paint);
  }paint.setStyle(Paint.Style.FILL);
 }
 void drawPlaces(Canvas canvas,BardsTaleState.Snapshot state,float left,float top,float cell){
  for(BardsTalePlaces.Place place:BardsTalePlaces.SOURCE)if(place.available(state)){float cx=left+(place.x+.5f)*cell,cy=top+(place.y+.5f)*cell,r=cell*.29f;paint.setStyle(Paint.Style.FILL);paint.setColor(0xff182838);canvas.drawCircle(cx,cy,r,paint);paint.setStyle(Paint.Style.STROKE);paint.setColor(0xffc6bdff);paint.setStrokeWidth(Math.max(1.5f,cell*.04f));canvas.drawCircle(cx,cy,r,paint);paint.setStyle(Paint.Style.FILL);paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(cell*.33f);canvas.drawText(place.code,cx,cy+paint.getTextSize()*.34f,paint);paint.setTextAlign(Paint.Align.LEFT);}
 }
 void drawEvents(Canvas canvas,BardsTaleState.Snapshot state,float left,float top,float cell){
  BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(state);
  for(BardsTaleEvents.Event event:BardsTaleEvents.SOURCE)if(event.available(state)&&(reward==null||reward.x!=event.x||reward.y!=event.y)){float cx=left+(event.x+.5f)*cell,cy=top+(event.y+.5f)*cell,r=cell*.27f;paint.setStyle(Paint.Style.FILL);paint.setColor(0xff182838);canvas.drawCircle(cx,cy,r,paint);paint.setStyle(Paint.Style.STROKE);paint.setColor(event.kind.equals("encounter")?0xffffbf50:event.kind.equals("teleport")?0xffc6bdff:0xff4cd9ff);paint.setStrokeWidth(Math.max(1.5f,cell*.04f));canvas.drawCircle(cx,cy,r,paint);paint.setStyle(Paint.Style.FILL);paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(cell*(event.code.length()>1?.32f:.4f));canvas.drawText(event.code,cx,cy+paint.getTextSize()*.34f,paint);paint.setTextAlign(Paint.Align.LEFT);}
 }
 void drawInformation(Canvas canvas,BardsTaleState.Snapshot state,float left,float top,float cell){
  for(BardsTaleInformation.Info info:BardsTaleInformation.SOURCE)if(info.available(state)){float cx=left+(info.x+.5f)*cell,cy=top+(info.y+.5f)*cell,r=cell*.27f;paint.setStyle(Paint.Style.FILL);paint.setColor(0xff182838);canvas.drawCircle(cx,cy,r,paint);paint.setStyle(Paint.Style.STROKE);paint.setColor(0xffc6bdff);paint.setStrokeWidth(Math.max(1.5f,cell*.04f));canvas.drawCircle(cx,cy,r,paint);paint.setStyle(Paint.Style.FILL);paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(cell*.38f);canvas.drawText(info.code,cx,cy+paint.getTextSize()*.34f,paint);paint.setTextAlign(Paint.Align.LEFT);}
 }
 void holdMarker(float x,float y){
  if(current==null||pinch.isInProgress())return;float[] g=mapGeometry();float cell=g[0],left=g[1],top=g[2],radius=Math.max(cell*.4f,14*getResources().getDisplayMetrics().density),best=radius;BardsTalePlaces.Place selected=null;
  for(BardsTalePlaces.Place place:BardsTalePlaces.SOURCE)if(place.available(current)){float distance=(float)Math.hypot(x-left-(place.x+.5f)*cell,y-top-(place.y+.5f)*cell);if(distance<best){best=distance;selected=place;}}
  if(selected!=null){showMarker(selected.name,"Entrance at "+selected.x+", "+selected.y+".\n\nEnter this building in the game.");return;}
  BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(current);if(reward!=null&&Math.hypot(x-left-(reward.x+.5f)*cell,y-top-(reward.y+.5f)*cell)<radius){showMarker(reward.name,rewardInfo(reward,current));selectedReward=true;return;}
  BardsTaleEvents.Event selectedTile=null;best=radius;for(BardsTaleEvents.Event event:BardsTaleEvents.SOURCE)if(event.available(current)){float distance=(float)Math.hypot(x-left-(event.x+.5f)*cell,y-top-(event.y+.5f)*cell);if(distance<best){best=distance;selectedTile=event;}}if(selectedTile!=null){showMarker(selectedTile.name,selectedTile.description());selectedEvent=selectedTile;return;}
  BardsTaleInformation.Info selectedInfo=null;best=radius;for(BardsTaleInformation.Info info:BardsTaleInformation.SOURCE)if(info.available(current)){float distance=(float)Math.hypot(x-left-(info.x+.5f)*cell,y-top-(info.y+.5f)*cell);if(distance<best){best=distance;selectedInfo=info;}}if(selectedInfo!=null){showMarker(selectedInfo.name,selectedInfo.text);selectedInformation=selectedInfo;return;}
  int bx=-1,by=0,bf=0;best=Math.min(radius,cell*.33f);for(int yy=0;yy<16;yy++)for(int xx=0;xx<16;xx++)for(int face=0;face<4;face++)if(current.townEntrance(xx,yy,face)){float dx=face==0?1:face==1?-1:0,dy=face==2?1:face==3?-1:0,distance=(float)Math.hypot(x-left-(xx+.5f+dx*.5f)*cell,y-top-(yy+.5f+dy*.5f)*cell);if(distance<best){best=distance;bx=xx;by=yy;bf=face;}}
  if(bx>=0){showMarker("Entrance","Building entrance at "+bx+", "+by+".\nFace "+new String[]{"east","west","south","north"}[bf]+" in the game.");selectedDoorX=bx;selectedDoorY=by;selectedDoorFace=bf;}
 }
 String rewardInfo(BardsTaleRewards.Reward reward,BardsTaleState.Snapshot state){return "Reward at "+reward.x+", "+reward.y+".\n\n"+(reward.available(state)?"Available.":"Not currently available.")+"\n\nHidden while a current party member holds this item.";}
 void showMarker(String title,String info){dismissMarker();markerTitle=title;markerDialog=new AlertDialog.Builder(getContext()).setTitle(title).setMessage(info).setPositiveButton("Close",null).create();PopupTheme.show(markerDialog);performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);}
 public void dismissMarker(){if(markerDialog!=null)markerDialog.dismiss();selectedReward=false;selectedEvent=null;selectedInformation=null;selectedDoorX=-1;}
 public String getMarkerTitle(){return markerTitle;}
 public boolean isMarkerPopupShowing(){return markerDialog!=null&&markerDialog.isShowing();}
 public int getVisibleEventCount(){int count=0;BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(current);for(BardsTaleEvents.Event event:BardsTaleEvents.SOURCE)if(event.available(current)&&(reward==null||reward.x!=event.x||reward.y!=event.y))count++;return count;}
 public int getVisibleInformationCount(){int count=0;for(BardsTaleInformation.Info info:BardsTaleInformation.SOURCE)if(info.available(current))count++;return count;}
 public int getVisiblePlaceCount(){int count=0;for(BardsTalePlaces.Place place:BardsTalePlaces.SOURCE)if(place.available(current))count++;return count;}
 public int getVisibleEntranceCount(){int count=0;if(current!=null)for(int y=0;y<16;y++)for(int x=0;x<16;x++)for(int face=0;face<4;face++)if(current.townEntrance(x,y,face))count++;return count;}
 public String getRemainingRewardName(){BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(current);return reward==null?"":reward.name;}
 public boolean isRemainingRewardAvailable(){BardsTaleRewards.Reward reward=BardsTaleRewards.remaining(current);return reward!=null&&reward.available(current);}
 void boundary(Canvas canvas,float x1,float y1,float x2,float y2,boolean reciprocal,int dx,int dy,float cell){
  if(!reciprocal)paint.setPathEffect(oneWay);canvas.drawLine(x1,y1,x2,y2,paint);paint.setPathEffect(null);
  if(!reciprocal){float x=(x1+x2)/2,y=(y1+y2)/2,r=cell*.12f;canvas.drawLine(x-dx*r,y-dy*r,x+dx*r,y+dy*r,paint);canvas.drawLine(x+dx*r,y+dy*r,x-dy*r,y+dx*r,paint);canvas.drawLine(x+dx*r,y+dy*r,x+dy*r,y-dx*r,paint);}
 }
 public static void configureReadiness(View tracker,TextView message){if(tracker instanceof BardsTaleTrackingView){BardsTaleTrackingView view=(BardsTaleTrackingView)tracker;view.waitingArt.configureReadiness(view,message);view.waitingArt.updateReadiness("");}}
 public boolean hasDetectedGame(){return detected;}public long getReadNanos(){return readNanos;}public long getDrawAgeNanos(){return ageNanos;}public long getRenderedFrames(){return frames;}
 @Override public boolean onTouchEvent(MotionEvent e){pinch.onTouchEvent(e);gestures.onTouchEvent(e);if(e.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}@Override public boolean performClick(){super.performClick();return true;}
 @Override protected void onDetachedFromWindow(){dismissPanels();Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
 @Override public void setHudEmbedded(boolean value){}@Override public void onCompanionSettingsChanged(){invalidate();}@Override public HudTelemetry hudTelemetry(){return new HudTelemetry(message,"The Bard's Tale","",new boolean[0],Collections.emptyList());}
 static final class Session {final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean posted=new AtomicBoolean();Object client;BardsTaleState reader;volatile BardsTaleState.Snapshot pending;volatile long read,sampled;void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}}
}
