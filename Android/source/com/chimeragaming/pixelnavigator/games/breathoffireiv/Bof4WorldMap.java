package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.content.Context;
import android.graphics.*;
import java.io.*;
import org.json.*;

/** World travel coordinates and paths extracted from AREAE005. */
public final class Bof4WorldMap {
    private static JSONObject data,terrain;
    private static synchronized JSONObject data(Context context) {
        if(data!=null)return data;
        try(InputStream in=context.getAssets().open("games/breath_of_fire_iv/world/routes.json")) {
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] block=new byte[8192];int n;
            while((n=in.read(block))>0)bytes.write(block,0,n);
            data=new JSONObject(bytes.toString("UTF-8"));
        }catch(Exception ignored){}
        return data;
    }
    private static int coordinate(Object position,String name) {
        try{return ((Number)position.getClass().getMethod("get"+name).invoke(position)).intValue();}catch(Exception e){return -1;}
    }
    private static float offset(float desired,float size,float start,float end) {
        return size<=end-start?(start+end-size)/2:Math.max(end-size,Math.min(start,desired));
    }
    public static void draw(Canvas c,Context context,Object position,String status,float zoom) {
        JSONObject root=data(context);Paint p=new Paint(Paint.ANTI_ALIAS_FLAG);float d=context.getResources().getDisplayMetrics().density;
        float left=18*d,top=48*d,right=c.getWidth()-18*d,bottom=c.getHeight()-20*d;
        p.setColor(Color.WHITE);p.setTextSize(15*d);c.drawText("WORLD MAP",left,27*d,p);
        if(root==null||right<=left||bottom<=top)return;
        int x=coordinate(position,"X"),y=coordinate(position,"Y");
        Bitmap background=Bof4MapAssets.image(context,"world/terrain.png");
        if(background==null)return;
        try{if(terrain==null)terrain=Bof4MapAssets.json(context,"world/terrain.json");}catch(Exception e){return;}
        float nativeScale=(float)terrain.optDouble("renderScale"),margin=(float)terrain.optDouble("margin"),
              nativeMinX=(float)terrain.optDouble("projectedMinX"),nativeMinY=(float)terrain.optDouble("projectedMinY");
        float minX=(nativeMinX-margin/nativeScale)/8,maxX=minX+background.getWidth()/nativeScale/8,
              minY=(nativeMinY-margin/nativeScale)/8,maxY=minY+background.getHeight()/nativeScale/8;
        float scale=Math.min((right-left)/(maxX-minX),(bottom-top)/(maxY-minY))*zoom;
        float ox=offset((left+right)/2-(x-minX)*scale,(maxX-minX)*scale,left,right),oy=offset((top+bottom)/2-(y-minY)*scale,(maxY-minY)*scale,top,bottom);
        c.save();c.clipRect(left,top,right,bottom);
        p.setFilterBitmap(false);p.setColor(Color.WHITE);
        c.drawBitmap(background,null,new RectF(ox,oy,ox+(maxX-minX)*scale,oy+(maxY-minY)*scale),p);
        JSONArray routes=root.optJSONArray("routes"),nodes=root.optJSONArray("nodes");
        p.setColor(Color.rgb(64,87,77));p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(2*d);
        if(routes!=null)for(int i=0;i<routes.length();i++) {
            JSONArray route=routes.optJSONArray(i);Path path=new Path();
            for(int j=0;j<route.length();j++){JSONArray point=route.optJSONArray(j);float px=ox+(point.optInt(0)-minX)*scale,py=oy+(point.optInt(1)-minY)*scale;if(j==0)path.moveTo(px,py);else path.lineTo(px,py);}
            c.drawPath(path,p);
        }
        JSONObject nearest=null;double distance=Double.MAX_VALUE;
        if(nodes!=null)for(int i=0;i<nodes.length();i++) {
            JSONObject node=nodes.optJSONObject(i);int nx=node.optInt("x"),ny=node.optInt("y");double dist=Math.hypot(x-nx,y-ny);if(dist<distance){nearest=node;distance=dist;}
            float px=ox+(nx-minX)*scale,py=oy+(ny-minY)*scale;p.setStyle(Paint.Style.FILL);p.setColor(Color.rgb(203,172,109));c.drawCircle(px,py,3*d,p);
            String name=node.optString("name");
            if(zoom>=1.8f&&!name.equals("Crossroads")) {p.setTextSize(10*d);p.setColor(Color.WHITE);c.drawText(name,px+6*d,py-5*d,p);}
        }
        if(x>=0&&y>=0) {
            float px=ox+(x-minX)*scale,py=oy+(y-minY)*scale;p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(2*d);p.setColor(Color.rgb(66,221,239));c.drawCircle(px,py,8*d,p);p.setStyle(Paint.Style.FILL);c.drawCircle(px,py,3*d,p);
        }
        c.restore();p.setStyle(Paint.Style.FILL);p.setTextSize(12*d);p.setColor(Color.WHITE);
        String location=nearest!=null&&distance<3?nearest.optString("name"):"Travelling";
        p.setTextAlign(Paint.Align.RIGHT);String label=location+"  X "+x+"  Y "+y;float max=(right-left)*.65f;if(p.measureText(label)>max)p.setTextSize(p.getTextSize()*max/p.measureText(label));c.drawText(label,right,27*d,p);
    }
}
