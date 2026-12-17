package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

import android.graphics.Bitmap;
import android.graphics.Rect;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Resolve native OBJ winners against the original background planes near actors. */
final class FinalFantasyVICompositor {
    private FinalFantasyVICompositor(){}
    static List<FinalFantasyVITrackingView.Drawing> compose(FinalFantasyVIAtlas.MapImage map,FinalFantasyVIState.Snapshot state,List<FinalFantasyVITrackingView.ActorFrame> actors){
        return compose(map,state.io,actors,state.world);
    }
    static List<FinalFantasyVITrackingView.Drawing> compose(FinalFantasyVIAtlas.MapImage map,byte[] io,List<FinalFantasyVITrackingView.ActorFrame> actors){
        return compose(map,io,actors,false);
    }
    private static List<FinalFantasyVITrackingView.Drawing> compose(FinalFantasyVIAtlas.MapImage map,byte[] io,List<FinalFantasyVITrackingView.ActorFrame> actors,boolean world){
        Collections.sort(actors,(a,b)->{int order=Integer.compare(a.bucket,b.bucket);return order!=0?order:Integer.compare(b.index,a.index);});
        List<FinalFantasyVITrackingView.Drawing> result=new ArrayList<>();boolean[] used=new boolean[actors.size()];
        for(int first=0;first<actors.size();first++){
            if(used[first])continue;List<Integer> component=new ArrayList<>();component.add(first);used[first]=true;
            for(int cursor=0;cursor<component.size();cursor++){
                Rect member=actors.get(component.get(cursor)).bounds;
                for(int other=0;other<actors.size();other++)if(!used[other]&&Rect.intersects(member,actors.get(other).bounds)){used[other]=true;component.add(other);}
            }
            Collections.sort(component);Rect bounds=new Rect(actors.get(first).bounds);
            for(int member:component)bounds.union(actors.get(member).bounds);
            if(!world&&!bounds.intersect(0,0,map.width,map.height))continue;
            int width=bounds.width(),height=bounds.height(),size=width*height;
            int[] colors=new int[size],priority=new int[size];boolean[] semi=new boolean[size];Arrays.fill(priority,4);
            // Painting in reverse native order selects the first OAM pixel before BG priority.
            for(int member:component){FinalFantasyVITrackingView.ActorFrame actor=actors.get(member);
                for(FinalFantasyVIAtlas.Part part:actor.frame.parts){
                    int x=actor.x+part.x,y=actor.y+part.y,w=part.image.getWidth(),h=part.image.getHeight();
                    Rect cut=new Rect(x,y,x+w,y+h);if(!cut.intersect(bounds))continue;
                    int[] pixels=new int[cut.width()*cut.height()];part.image.getPixels(pixels,0,cut.width(),cut.left-x,cut.top-y,cut.width(),cut.height());
                    for(int py=0;py<cut.height();py++)for(int px=0;px<cut.width();px++){
                        int color=pixels[py*cut.width()+px];if((color>>>24)==0)continue;
                        int at=(cut.top-bounds.top+py)*width+cut.left-bounds.left+px;
                        colors[at]=color;priority[at]=part.priority;semi[at]=part.semiTransparent;
                    }
                }
            }
            int[] output=new int[size];
            int[] background=new int[size],backgroundPriority=new int[size],backgroundIndex=new int[size];
            int[] secondPriority=new int[size],secondIndex=new int[size];
            Arrays.fill(background,map.backdropColor);Arrays.fill(backgroundPriority,4);Arrays.fill(backgroundIndex,5);Arrays.fill(secondPriority,4);Arrays.fill(secondIndex,5);
            if(world){
                // World sprites indicate the native party position on an orthographic terrain overview.
                for(int y=0;y<height;y++)for(int x=0;x<width;x++){int at=y*width+x;background[at]=map.image.getPixel(Math.floorMod(bounds.left+x,map.width),Math.floorMod(bounds.top+y,map.height));backgroundIndex[at]=2;}
            }
            for(FinalFantasyVIAtlas.Layer layer:world?Collections.<FinalFantasyVIAtlas.Layer>emptyList():map.layers){
                int[] pixels=new int[size];layer.image.getPixels(pixels,0,width,bounds.left,bounds.top,width,height);
                int bgPriority=layer.priority;
                for(int at=0;at<size;at++)if((pixels[at]>>>24)!=0){
                    if(bgPriority<backgroundPriority[at]||(bgPriority==backgroundPriority[at]&&layer.index<backgroundIndex[at])){
                        secondPriority[at]=backgroundPriority[at];secondIndex[at]=backgroundIndex[at];background[at]=pixels[at];backgroundPriority[at]=bgPriority;backgroundIndex[at]=layer.index;
                    }else if(bgPriority<secondPriority[at]||(bgPriority==secondPriority[at]&&layer.index<secondIndex[at])){secondPriority[at]=bgPriority;secondIndex[at]=layer.index;}
                }
            }
            int control=FinalFantasyVIState.half(io,0x50),alpha=FinalFantasyVIState.half(io,0x52),brightness=FinalFantasyVIState.half(io,0x54);
            for(int at=0;at<size;at++)if((colors[at]>>>24)!=0){
                if(world)output[at]=effect(colors[at],background[at],4,2,control,alpha,brightness,semi[at]);
                else if(priority[at]<=backgroundPriority[at])output[at]=effect(colors[at],background[at],4,backgroundIndex[at],control,alpha,brightness,semi[at]);
                else if(priority[at]<=secondPriority[at])output[at]=effect(background[at],colors[at],backgroundIndex[at],4,control,alpha,brightness,false);
            }
            Bitmap patch=Bitmap.createBitmap(output,width,height,Bitmap.Config.ARGB_8888);result.add(new FinalFantasyVITrackingView.Drawing(bounds.left,bounds.top,patch,0));
        }
        return result;
    }
    static int effect(int first,int second,int firstIndex,int secondIndex,int control,int alpha,int brightness,boolean semiTransparent){
        int effect=(control>>>6)&3;
        if((semiTransparent||effect==1)&&(control&(1<<(secondIndex+8)))!=0&&(semiTransparent||(control&(1<<firstIndex))!=0)){
            int a=Math.min(16,alpha&31),b=Math.min(16,(alpha>>>8)&31);
            return rgb(Math.min(31,(((first>>>19)&31)*a+((second>>>19)&31)*b)>>>4),Math.min(31,(((first>>>11)&31)*a+((second>>>11)&31)*b)>>>4),Math.min(31,(((first>>>3)&31)*a+((second>>>3)&31)*b)>>>4));
        }
        if((control&(1<<firstIndex))!=0&&(effect==2||effect==3)){
            int amount=Math.min(16,brightness&31),r=(first>>>19)&31,g=(first>>>11)&31,b=(first>>>3)&31;
            if(effect==2){r+=((31-r)*amount)>>>4;g+=((31-g)*amount)>>>4;b+=((31-b)*amount)>>>4;}
            else{r-=(r*amount)>>>4;g-=(g*amount)>>>4;b-=(b*amount)>>>4;}return rgb(r,g,b);
        }
        return first;
    }
    private static int rgb(int r,int g,int b){return 0xff000000|(((r<<3)|(r>>>2))<<16)|(((g<<3)|(g>>>2))<<8)|(b<<3)|(b>>>2);}
}
