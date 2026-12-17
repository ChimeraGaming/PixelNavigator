package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.content.Context;
import android.graphics.*;
import android.view.MotionEvent;
import java.io.*;
import java.util.*;
import org.json.*;

/** Original battlefield presentation with current encounter and party data. */
public final class Bof4BattlePanel {
    private final Context context;
    private final Map<String,JSONObject> entries=new HashMap<>();
    private final Map<String,Bitmap> sprites=new HashMap<>();
    private final RectF switchTarget=new RectF();
    public Bof4BattlePanel(Context context) {
        this.context=context;
        try(InputStream in=context.getAssets().open("games/breath_of_fire_iv/battle_dex/enemies.json")) {
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] block=new byte[8192];int n;
            while((n=in.read(block))>0)bytes.write(block,0,n);
            JSONArray all=new JSONObject(bytes.toString("UTF-8")).getJSONArray("enemies");
            for(int i=0;i<all.length();i++){JSONObject entry=all.getJSONObject(i);entries.put(key(entry.getString("name")),entry);}
        }catch(Exception ignored){}
    }
    private static String key(String s){return s.toLowerCase(Locale.US).replaceAll("[^a-z0-9]","");}
    private static Object get(Object o,String name) {
        try{return o.getClass().getMethod("get"+name).invoke(o);}catch(Exception e){return null;}
    }
    private static String name(Object o){return String.valueOf(get(o,"Name"));}
    private static int number(Object o,String field){Object n=get(o,field);return n instanceof Number?((Number)n).intValue():0;}
    private Bitmap sprite(String path) {
        if(!sprites.containsKey(path))try(InputStream in=context.getAssets().open("games/breath_of_fire_iv/battle_dex/"+path)){sprites.put(path,BitmapFactory.decodeStream(in));}catch(Exception e){sprites.put(path,null);}
        return sprites.get(path);
    }
    private static void text(Canvas c,Paint p,String s,float x,float y,float size,float width) {
        p.setTextSize(size);p.setColor(Color.WHITE);p.setTextAlign(Paint.Align.LEFT);p.setStyle(Paint.Style.FILL);
        float measured=p.measureText(s);if(measured>width)p.setTextSize(size*width/measured);
        c.drawText(s,x,y,p);
    }
    private static void bar(Canvas c,Paint p,float x,float y,float width,float height,int hp,int max) {
        p.setColor(Color.rgb(57,62,74));c.drawRect(x,y,x+width,y+height,p);
        p.setColor(Color.rgb(75,204,116));c.drawRect(x,y,x+width*Math.max(0,Math.min(1,hp/(float)Math.max(1,max))),y+height,p);
    }
    private static void art(Canvas c,Paint p,Bitmap b,RectF box) {
        if(b==null)return;float scale=Math.min(box.width()/b.getWidth(),box.height()/b.getHeight());
        float w=b.getWidth()*scale,h=b.getHeight()*scale;p.setFilterBitmap(false);p.setColor(Color.WHITE);
        c.drawBitmap(b,null,new RectF(box.centerX()-w/2,box.bottom-h,box.centerX()+w/2,box.bottom),p);
    }
    private static void section(Canvas c,Paint p,String label,float x,float y,float size,float width) {
        text(c,p,label,x,y,size,width);p.setColor(Color.rgb(205,224,229));c.drawText(label,x,y,p);
    }
    private static void reward(Canvas c,Paint p,String label,String value,float x,float y,float width,float size) {
        float valueWidth=Math.max(size*2,p.measureText(value)+size);
        text(c,p,label,x,y,size,Math.max(size,width-valueWidth));
        text(c,p,value,x+width-valueWidth+size,y,size,valueWidth-size);
    }
    public void draw(Canvas c,Paint shared,Object battle,int selected) {
        Paint p=new Paint(Paint.ANTI_ALIAS_FLAG);p.setTypeface(Typeface.create(Typeface.MONOSPACE,Typeface.BOLD));
        float w=c.getWidth(),h=c.getHeight(),unit=Math.min(w/1240f,h/1000f);
        Bitmap background=Bof4MapAssets.arena(context);
        c.drawColor(Color.rgb(2,7,17));
        if(background!=null){
            Rect source=Bof4MapAssets.arenaCrop(background,w/h);
            float scale=Math.max(w/source.width(),h/source.height()),bw=source.width()*scale,bh=source.height()*scale;
            p.setFilterBitmap(false);c.drawBitmap(background,source,new RectF((w-bw)/2,(h-bh)/2,(w+bw)/2,(h+bh)/2),p);
        }
        List<?> enemies=(List<?>)get(battle,"Enemies"),party=(List<?>)get(battle,"Party");
        if(enemies==null||enemies.isEmpty())return;
        selected=Math.max(0,Math.min(selected,enemies.size()-1));
        Object e=enemies.get(selected);JSONObject entry=entries.get(key(name(e)));
        Bitmap enemySprite=sprite("enemies/"+(entry==null?"":entry.optString("sprite")));
        float[][] positions={{.12f,.4f},{.12f,.58f},{.12f,.76f},{.26f,.66f},{.2f,.25f},{.28f,.47f}};
        for(int i=0;i<Math.min(6,Math.max(1,number(e,"Quantity")));i++) {
            float x=w*positions[i][0],y=h*positions[i][1];
            art(c,p,enemySprite,new RectF(x-w*.0575f,y-h*.11f,x+w*.0575f,y+h*.11f));
        }
        int pc=party==null?0:Math.min(6,party.size());
        // The first three native battle slots are the current front row.
        for(int i=0;i<Math.min(3,pc);i++) {
            Object member=party.get(i);float center=w*(.31f+i*.12f),top=h*.72f,size=h*.16f;
            Bitmap bitmap=sprite("party/"+name(member).toLowerCase(Locale.US).replace('-','_')+".png");
            art(c,p,bitmap,new RectF(center-size/2,top,center+size/2,top+size));
            String label=name(member).toUpperCase(Locale.US)+"  LVL "+number(member,"Level");
            float labelWidth=w*.115f;
            text(c,p,label,center-labelWidth/2,top-8*unit,17*unit,labelWidth);
        }
        float margin=Math.min(w*.015f,12*unit);
        RectF card=new RectF(w*.655f,margin,w-margin,h-margin);
        p.setColor(Color.argb(218,24,29,31));p.setStyle(Paint.Style.FILL);
        c.drawRoundRect(card,14*unit,14*unit,p);
        p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(2*unit);p.setColor(Color.argb(165,210,210,210));
        c.drawRoundRect(card,14*unit,14*unit,p);p.setStyle(Paint.Style.FILL);
        float x=card.left+w*.012f,right=card.right-w*.012f,iw=right-x,top=card.top+h*.055f,line=h*.059f;
        String heading=name(e).toUpperCase(Locale.US)+"  |  LVL "+number(e,"Level")+(number(e,"Quantity")>1?"  x"+number(e,"Quantity"):"");
        float headingWidth=iw;
        switchTarget.setEmpty();
        if(enemies.size()>1){
            float navWidth=iw*.18f;headingWidth-=navWidth+8*unit;
            switchTarget.set(right-navWidth,card.top,right,card.top+h*.14f);
            text(c,p,(selected+1)+"/"+enemies.size(),right-navWidth,top,19*unit,navWidth);
        }
        text(c,p,heading,x,top,26*unit,headingWidth);
        text(c,p,"HP  "+number(e,"CurrentHp")+" / "+number(e,"MaxHp"),x,top+line*1.2f,19*unit,iw*.53f);
        text(c,p,"AP  "+number(e,"CurrentAp")+" / "+number(e,"MaxAp"),x+iw*.56f,top+line*1.2f,19*unit,iw*.44f);
        p.setColor(Color.rgb(232,239,229));c.drawRect(x,top+line*1.57f,right,top+line*1.65f,p);
        String[] fields={"Power","Defense","Agility","Intelligence"},labels={"PWR","DEF","AGI","INT"};
        for(int i=0;i<4;i++) {
            float sx=x+iw*i/4;
            section(c,p,labels[i],sx,top+line*2.55f,16*unit,iw/4);
            text(c,p,String.valueOf(number(e,fields[i])),sx,top+line*3.1f,19*unit,iw/4);
        }
        float y=top+line*4.5f;
        section(c,p,"DROPS",x,y,17*unit,iw);y+=line;
        JSONArray drops=entry==null?null:entry.optJSONArray("drops");
        JSONObject drop=drops==null||drops.length()==0?null:drops.optJSONObject(0);
        reward(c,p,drop==null?(entry==null?"Not mapped":"None"):drop.optString("name"),drop==null?"-":"R"+drop.optInt("rateRank"),x,y,iw,17*unit);y+=line;
        int quantity=number(e,"Quantity");
        reward(c,p,"Zenny",entry==null?"Unknown":String.valueOf(entry.optInt("zenny")*quantity),x,y,iw,17*unit);y+=line;
        int experience=entry==null?0:entry.optInt("experience")*quantity;
        reward(c,p,pc>0?"EXP EACH":"EXP POOL",entry==null?"Unknown":String.valueOf(pc>0?experience/pc:experience),x,y,iw,17*unit);
        float lower=top+line*9.05f,gap=w*.012f,half=(iw-gap)/2,skillX=x+half+gap;
        section(c,p,"STEAL",x,lower,17*unit,half);
        JSONObject steal=entry==null?null:entry.optJSONObject("steal");
        reward(c,p,steal==null?(entry==null?"Not mapped":"None"):steal.optString("name"),steal==null?"-":"R"+steal.optInt("rateRank"),x,lower+line,half,17*unit);
        p.setColor(Color.argb(160,205,205,205));c.drawRect(skillX-gap/2,lower-12*unit,skillX-gap/2+unit,card.bottom-12*unit,p);
        section(c,p,"LEARNABLE SKILLS",skillX,lower,17*unit,half);
        JSONArray skills=entry==null?null:entry.optJSONArray("learnableSkills");int n=skills==null?0:skills.length();
        y=lower+line;float skillLine=Math.min(line,(card.bottom-10*unit-y)/Math.max(1,n));
        if(n==0)text(c,p,entry!=null&&entry.optBoolean("skillsVerified",true)?"None":"Not mapped",skillX,y,17*unit,half);
        else for(int i=0;i<n;i++){text(c,p,skills.optString(i),skillX,y,Math.min(18*unit,skillLine*.8f),half);y+=skillLine;}
    }
    public boolean handles(MotionEvent event,int count) {return event.getAction()==MotionEvent.ACTION_UP&&count>1&&switchTarget.contains(event.getX(),event.getY());}
}
