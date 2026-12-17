package com.chimeragaming.pixelnavigator.games.metroidclassic;

import android.content.Context;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** Original Classic NES room artwork and live native object animations. */
public final class ClassicMetroidTrackingView extends View implements HudTelemetrySource {
    final Paint paint=new Paint();
    final ScaleGestureDetector pinch;
    final GestureDetector gestures;
    volatile Session active;
    Update current;
    float zoom=1,panX,panY,referenceWidth,referenceHeight;
    boolean embedded,detected,following=true,overview=true;
    String message="Waiting for gameplay";
    public ClassicMetroidTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,15,23));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){
            @Override public boolean onScale(ScaleGestureDetector d){float old=scale();zoom=Math.max(.025f,Math.min(24,zoom*d.getScaleFactor()));float ratio=scale()/old;
                panX=d.getFocusX()-(d.getFocusX()-panX)*ratio;panY=d.getFocusY()-(d.getFocusY()-panY)*ratio;following=false;overview=false;invalidate();return true;}
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener(){
            @Override public boolean onDown(MotionEvent e){return true;}
            @Override public boolean onScroll(MotionEvent a,MotionEvent b,float dx,float dy){if(!pinch.isInProgress()){panX-=dx;panY-=dy;following=false;overview=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent e){fit();invalidate();return true;}
        });
    }
    @Override protected void onAttachedToWindow(){super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{try {
            session.client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
            session.reader=new ClassicMetroidState(getContext(),session.client);
            android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
            session.worker.scheduleAtFixedRate(()->poll(session),0,16667,TimeUnit.MICROSECONDS);
        }catch(Exception e){post(()->{if(active==session){message="Waiting for gameplay";invalidate();}});}});
    }
    void poll(Session session) {
        long now=android.os.SystemClock.uptimeMillis();if(active!=session || !isShown() || now<session.next)return;
        session.next=now+16;
        try {
            ClassicMetroidState.Snapshot state=session.reader.read();
            if(state==null){String status=session.reader.status;post(()->{if(active==session){message=status;detected=current!=null && ("Paused".equals(status)||"Changing rooms".equals(status));if("Different game".equals(status))current=null;invalidate();}});return;}
            if(session.bank!=state.region.bank){session.bank=state.region.bank;session.oldA=null;session.oldB=null;session.sprites.clear();session.palette=null;}
            byte[] a=Arrays.copyOfRange(state.wram,0,1024),b=Arrays.copyOfRange(state.wram,1024,2048);
            if(!Arrays.equals(a,session.oldA)){session.mapA=state.region.render(a);session.oldA=a;}
            if(!Arrays.equals(b,session.oldB)){session.mapB=state.region.render(b);session.oldB=b;}
            byte[] obj=Arrays.copyOfRange(state.palette,512,1024);
            if(!Arrays.equals(obj,session.palette)){session.sprites.clear();session.palette=obj;}
            List<Image> images=new ArrayList<>();
            for(ClassicMetroidState.Drawing d:state.drawings){int key=d.tile|(d.attr<<8);Bitmap bitmap=session.sprites.get(key);
                if(bitmap==null){bitmap=state.region.sprite(d,state.palette);session.sprites.put(key,bitmap);}images.add(new Image(d.x,d.renderY,bitmap));}
            Update update=new Update(state,session.mapA,session.mapB,images);
            for(int y=update.minY;y<=update.maxY;y++)for(int x=update.minX;x<=update.maxX;x++){
                int id=state.wram[0x1000+y*32+x]&255;if(id<state.region.rooms.length)state.region.room(id);}
            session.pending=update;
            if(session.queued.compareAndSet(false,true))postOnAnimation(()->{Update next=session.pending;session.queued.set(false);if(active==session && next!=null)apply(next);});
        }catch(Exception transition){ }
        session.next=Math.max(session.next,android.os.SystemClock.uptimeMillis());
    }
    void apply(Update update){boolean first=current==null;
        boolean moved=first || current.state.x!=update.state.x || current.state.y!=update.state.y || current.state.region!=update.state.region;
        boolean changed=!first && (current.left!=update.left || current.top!=update.top || current.width!=update.width || current.height!=update.height || current.state.region!=update.state.region);
        current=update;message="Live";detected=true;if(first)fit();else {if(changed)overview=false;if(moved)following=true;if(following)center();}invalidate();}
    void fit(){if(current==null)return;referenceWidth=current.width;referenceHeight=current.height;zoom=1;overview=true;following=true;center();}
    float dp(float n){return n*getResources().getDisplayMetrics().density;}
    float scale(){return current==null || referenceWidth<=0 || referenceHeight<=0?1:Math.min(getWidth()/referenceWidth,getHeight()/referenceHeight)*zoom;}
    void center(){if(current==null)return;float s=scale();panX=overview?(getWidth()-current.width*s)/2-current.left*s:getWidth()/2f-current.state.x*s;
        panY=overview?(getHeight()-current.height*s)/2-current.top*s:getHeight()/2f-current.state.y*s;}
    @Override protected void onSizeChanged(int w,int h,int ow,int oh){super.onSizeChanged(w,h,ow,oh);if(following)center();}
    void bitmap(Canvas canvas,Bitmap bitmap,float x,float y,float width,float height){float s=scale();canvas.drawBitmap(bitmap,null,new RectF(panX+x*s,panY+y*s,panX+(x+width)*s,panY+(y+height)*s),paint);}
    @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);if(current==null){if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextSize(dp(16));canvas.drawText(message,dp(20),getHeight()/2f,paint);}return;}
        ClassicMetroidState.Snapshot state=current.state;float s=scale();paint.setStyle(Paint.Style.FILL);paint.setAlpha(255);paint.setFilterBitmap(false);
        for(int y=current.minY;y<=current.maxY;y++)for(int x=current.minX;x<=current.maxX;x++) {
            int id=state.wram[0x1000+y*32+x]&255;
            if(id>=state.region.rooms.length)continue;
            if(x==state.a[0] && y==state.a[1])bitmap(canvas,current.a,x*256,y*240,256,240);
            else if(x==state.b[0] && y==state.b[1])bitmap(canvas,current.b,x*256,y*240,256,240);
            else bitmap(canvas,state.region.room(id),x*256,y*240,256,240);
        }
        // Loaded objects can cross a door before the overview changes to the next corridor.
        if(!current.contains(state.a[0],state.a[1]))bitmap(canvas,current.a,state.a[0]*256,state.a[1]*240,256,240);
        if(!current.contains(state.b[0],state.b[1]))bitmap(canvas,current.b,state.b[0]*256,state.b[1]*240,256,240);
        pulse(canvas,state.x,state.y+14,true);
        for(ClassicMetroidState.Actor actor:state.actors)if(actor.item)pulse(canvas,actor.x,actor.y,false);
        for(int i=current.images.size()-1;i>=0;i--){Image img=current.images.get(i);bitmap(canvas,img.bitmap,img.x,img.y,8,8);}
        for(ClassicMetroidState.Actor actor:state.actors)if(actor.hp>0) {
            float x=panX+actor.x*s,y=panY+(actor.y-actor.radius)*s-dp(8),w=dp(30),h=dp(4);
            paint.setColor(Color.rgb(8,8,13));canvas.drawRect(x-w/2-dp(1),y-dp(1),x+w/2+dp(1),y+h+dp(1),paint);
            paint.setColor(Color.rgb(75,28,30));canvas.drawRect(x-w/2,y,x+w/2,y+h,paint);
            paint.setColor(Color.rgb(245,75,54));canvas.drawRect(x-w/2,y,x-w/2+w*actor.hp/actor.max,y+h,paint);
        }
        if(isShown())postInvalidateOnAnimation();
    }
    void pulse(Canvas canvas,float x,float y,boolean player){float cycle=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(dp(1.5f));paint.setColor(player?Color.rgb(86,224,245):Color.rgb(255,210,70));paint.setAlpha((int)(90+100*cycle));
        canvas.drawCircle(panX+x*scale(),panY+y*scale(),dp(8+3*cycle),paint);paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);}
    @Override public boolean onTouchEvent(MotionEvent event){pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean enabled){embedded=enabled;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    @Override public HudTelemetry hudTelemetry(){if(current==null)return new HudTelemetry(message,"","",new boolean[0],Collections.emptyList());
        int enemies=0,items=0;for(ClassicMetroidState.Actor a:current.state.actors){if(a.item)items++;else enemies++;}
        return new HudTelemetry(message,current.state.region.name+" | Items "+items+" / Enemies "+enemies,"X "+current.state.x+"  Y "+current.state.y,new boolean[0],Collections.emptyList());}
    static final class Image {final int x;final float y;final Bitmap bitmap;Image(int x,float y,Bitmap bitmap){this.x=x;this.y=y;this.bitmap=bitmap;}}
    static final class Update {
        final ClassicMetroidState.Snapshot state;final Bitmap a,b;final List<Image> images;
        final int minX,maxX,minY,maxY;final float left,top,width,height;
        Update(ClassicMetroidState.Snapshot state,Bitmap a,Bitmap b,List<Image> images){this.state=state;this.a=a;this.b=b;this.images=images;
            int[] bounds=ClassicMetroidState.bounds(state.region,state.cpu,state.wram,state.a,state.b);int lo=bounds[0],hi=bounds[1],up=bounds[2],down=bounds[3];
            minX=lo;maxX=hi;minY=up;maxY=down;left=lo*256;top=up*240;width=(hi-lo+1)*256;height=(down-up+1)*240;
        }
        boolean contains(int x,int y){return x>=minX && x<=maxX && y>=minY && y<=maxY;}
    }
    static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        final Map<Integer,Bitmap> sprites=new HashMap<>();volatile Object client;volatile Update pending;
        ClassicMetroidState reader;long next;int bank;byte[] oldA,oldB,palette;Bitmap mapA,mapB;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
