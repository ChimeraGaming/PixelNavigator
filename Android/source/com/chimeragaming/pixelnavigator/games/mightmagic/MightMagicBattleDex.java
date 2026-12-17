package com.chimeragaming.pixelnavigator.games.mightmagic;
import android.app.Dialog;
import android.content.Context;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.view.*;
import java.io.InputStream;
import java.util.*;
/** Current battle only, fitted inside the original supplied frame. */
final class MightMagicBattleDex {
 final Dialog dialog;final Panel panel;String rendered="";MightMagicState.Snapshot state;
 MightMagicBattleDex(View owner,MightMagicState.Snapshot snapshot){
  dialog=new Dialog(owner.getContext());dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);panel=new Panel(owner.getContext());panel.setTag("might_battledex");dialog.setCancelable(false);dialog.setContentView(panel);Window window=dialog.getWindow();window.setBackgroundDrawableResource(android.R.color.transparent);window.setWindowAnimations(0);dialog.show();int width=owner.getRootView().getWidth(),height=owner.getRootView().getHeight();window.setLayout(Math.round(width*(width>height*1.4f?.88f:.98f)),Math.round(height*.92f));window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);window.setDimAmount(1f);update(snapshot);
 }
 void update(MightMagicState.Snapshot value){boolean ended=state!=null&&state.encounter!=null&&value!=null&&!value.battle;state=value;String next=value!=null&&value.encounter!=null?value.encounter.describe()+value.encounter.bribe(value):"No active battle.";if(!next.equals(rendered)){rendered=next;panel.invalidate();}if(ended)close();}
 void close(){dialog.dismiss();}
 public boolean fits(){return panel.allFits;}
 final class Panel extends View {
  final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG),pixels=new Paint();final Frame frame;final RectF close=new RectF(),mapArea=new RectF();final Bitmap[] art=new Bitmap[196];final boolean[] attempted=new boolean[196];boolean allFits,mapTouch;float downX,downY;
  Panel(Context context){super(context);frame=new Frame(context);pixels.setFilterBitmap(false);setContentDescription("Current battle enemies, HP and bribe rules.");}
  Bitmap sprite(int id){if(!attempted[id]){attempted[id]=true;try(InputStream in=getContext().getAssets().open(String.format(java.util.Locale.ROOT,"shared/might_and_magic_nes/enemies/%03d.png",id))){BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;art[id]=BitmapFactory.decodeStream(in,null,options);}catch(Exception ignored){}}return art[id];}
  void text(Canvas canvas,String value,float x,float y,float size,int color){paint.setStyle(Paint.Style.FILL);paint.setTextSize(size);paint.setColor(color);paint.setTypeface(Typeface.DEFAULT);canvas.drawText(value,x,y,paint);}
  void centered(Canvas canvas,String value,float x,float y,float size,int color){paint.setTextAlign(Paint.Align.CENTER);text(canvas,value,x,y,size,color);paint.setTextAlign(Paint.Align.LEFT);}
  ArrayList<String> wrap(String text,float width,float size){paint.setTextSize(size);ArrayList<String> out=new ArrayList<>();String line="";for(String word:text.split(" ")){String next=line.isEmpty()?word:line+" "+word;if(paint.measureText(next)>width&&!line.isEmpty()){out.add(line);line=word;}else line=next;}out.add(line);return out;}
  void outline(Canvas canvas,RectF area){paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(1.5f);paint.setColor(0xff50677d);canvas.drawRect(area,paint);paint.setStyle(Paint.Style.FILL);}
  void enemy(Canvas canvas,MightMagicBattle.Enemy enemy,RectF box,float d,boolean large){
   paint.setTextSize((large?20:13)*d);float size=Math.min(paint.getTextSize(),(box.width()-12*d)/Math.max(1,paint.measureText(enemy.name()))*paint.getTextSize());centered(canvas,enemy.name(),box.centerX(),box.top+size,size,0xffe3edff);if(size<9*d)allFits=false;
   Bitmap image=sprite(enemy.id);float title=size+6*d,footer=(large?20:15)*d,space=box.height()-title-footer;
   if(image!=null&&space>16*d){float scale=Math.min((box.width()-14*d)/image.getWidth(),space/image.getHeight());if(scale>=1)scale=(float)Math.floor(scale);float w=image.getWidth()*scale,h=image.getHeight()*scale;canvas.drawBitmap(image,null,new RectF(box.centerX()-w/2,box.top+title+(space-h)/2,box.centerX()+w/2,box.top+title+(space+h)/2),pixels);}
   String condition=enemy.hp==0&&enemy.condition==255?"Defeated":enemy.condition();centered(canvas,"HP "+enemy.hp+(condition.isEmpty()?"":"   "+condition),box.centerX(),box.bottom-3*d,(large?16:12)*d,0xff8fc8ff);
  }
  float rows(Canvas canvas,RectF area,float size,float d,boolean measure){
   MightMagicBattle battle=state.encounter;String timing=battle.mode==0x42?"Unavailable after combat starts.":battle.mode==0x41?"This forced encounter skips Bribe.":"Available before choosing Attack.";
   String[][] values={{"Gems","Guaranteed if the first character has gems."},{"Gold","Roll 1 or 2; succeeds on 1."},{"Food","Roll 1 to 100; succeeds below "+battle.foodThreshold+"."},{"Success","Uses ALL of that resource from EVERY party member."},{"Failure / Cancel","Spends nothing."}};
   float line=size*1.2f,label=Math.min(area.width()*.28f,100*d),y=area.top+size;
   if(!measure){text(canvas,"BRIBE",area.left,y,size,0xff8fc8ff);}y+=line;
   for(String value:wrap(timing,area.width(),size)){if(!measure)text(canvas,value,area.left,y,size,0xffaebccc);y+=line;}y+=5*d;
   for(String[] row:values){ArrayList<String> wrapped=wrap(row[1],area.width()-label-12*d,size);int labelLines=wrap(row[0],label-8*d,size).size();float height=Math.max(labelLines,wrapped.size())*line+8*d;if(!measure){outline(canvas,new RectF(area.left,y-size,area.right,y-size+height));int i=0;for(String value:wrap(row[0],label-8*d,size))text(canvas,value,area.left+5*d,y+(i++)*line,size,0xff8fc8ff);i=0;for(String value:wrapped)text(canvas,value,area.left+label,y+(i++)*line,size,0xffe3e9f3);}y+=height;}
   return y-area.top;
  }
  @Override protected void onDraw(Canvas canvas){
   frame.setBounds(0,0,getWidth(),getHeight());frame.draw(canvas);float d=getResources().getDisplayMetrics().density,m=Math.max(50,26*d),gap=14*d,w=getWidth()-2*m,bottom=getHeight()-Math.max(90,42*d);allFits=true;mapArea.setEmpty();close.setEmpty();
   if(state==null||state.encounter==null){centered(canvas,state!=null&&state.battle?"Reading enemy data...":"No active battle.",getWidth()/2f,getHeight()/2f,18*d,0xffd4deea);return;}
   java.util.List<MightMagicBattle.Enemy> visible=state.encounter.visibleEnemies();int count=visible.size();centered(canvas,count==1?visible.get(0).name():"Enemies",getWidth()/2f,m+25*d,22*d,0xffe3edff);float bodyTop=m+46*d,footer=bottom-8*d;RectF body=new RectF(m,bodyTop,getWidth()-m,footer-30*d);float portraitWidth=w*(count==1?.28f:.49f);RectF portraits=new RectF(body.left,body.top,body.left+portraitWidth,body.bottom),table=new RectF(portraits.right+gap,body.top,body.right,body.bottom);
   if(count==1){outline(canvas,portraits);Bitmap image=sprite(visible.get(0).id);if(image!=null){float scale=Math.min((portraits.width()-20*d)/image.getWidth(),(portraits.height()-50*d)/image.getHeight());if(scale>=1)scale=(float)Math.floor(scale);float iw=image.getWidth()*scale,ih=image.getHeight()*scale,cy=portraits.centerY()-10*d;canvas.drawBitmap(image,null,new RectF(portraits.centerX()-iw/2,cy-ih/2,portraits.centerX()+iw/2,cy+ih/2),pixels);}centered(canvas,"HP "+visible.get(0).hp+(visible.get(0).condition().isEmpty()?"":"   "+visible.get(0).condition()),portraits.centerX(),portraits.bottom-14*d,17*d,0xff8fc8ff);}
   else{int cols=2,rr=(count+1)/2;float cw=portraits.width()/cols,ch=portraits.height()/rr;for(int i=0;i<count;i++)enemy(canvas,visible.get(i),new RectF(portraits.left+i%cols*cw,portraits.top+i/cols*ch,portraits.left+(i%cols+1)*cw,portraits.top+(i/cols+1)*ch),d,false);if(ch<36*d)allFits=false;}
   float size=15*d;while(rows(canvas,table,size,d,true)>table.height()&&size>10*d)size-=.5f*d;float height=rows(canvas,table,size,d,false);if(height>table.height()+2)allFits=false;
   String balance="First character: "+state.resource(0x21,2)+" gems, "+state.resource(0x29,3)+" gold, "+state.resource(0x2f,1)+" food.";centered(canvas,balance,getWidth()/2f,footer,13*d,0xffaebccc);
  }
  @Override public boolean onTouchEvent(android.view.MotionEvent e){return true;}
  @Override public boolean performClick(){super.performClick();return true;}
 }
 static final class Frame extends Drawable {
  final Bitmap bitmap;final float density;final Paint paint=new Paint(Paint.FILTER_BITMAP_FLAG);
  Frame(Context context){density=context.getResources().getDisplayMetrics().density;Bitmap image=null;try(InputStream in=context.getAssets().open("shared/might_and_magic_nes/battledex_frame.png")){BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;image=BitmapFactory.decodeStream(in,null,options);}catch(Exception ignored){}bitmap=image;}
  @Override public void draw(Canvas canvas){Rect b=getBounds();canvas.drawColor(Color.BLACK);if(bitmap==null)return;int source=140,corner=Math.min(140,Math.min(Math.round(70*density),Math.min(b.width(),b.height())/4));int[] sx={0,source,bitmap.getWidth()-source,bitmap.getWidth()},sy={0,source,bitmap.getHeight()-source,bitmap.getHeight()},dx={b.left,b.left+corner,b.right-corner,b.right},dy={b.top,b.top+corner,b.bottom-corner,b.bottom};for(int y=0;y<3;y++)for(int x=0;x<3;x++)canvas.drawBitmap(bitmap,new Rect(sx[x],sy[y],sx[x+1],sy[y+1]),new Rect(dx[x],dy[y],dx[x+1],dy[y+1]),paint);}
  @Override public void setAlpha(int alpha){paint.setAlpha(alpha);}@Override public void setColorFilter(ColorFilter filter){paint.setColorFilter(filter);}@Override public int getOpacity(){return PixelFormat.OPAQUE;}
 }
}
