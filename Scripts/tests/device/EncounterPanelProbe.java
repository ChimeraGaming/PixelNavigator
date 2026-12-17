import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.view.MotionEvent;
import com.chimeragaming.pixelnavigator.ui.PossibleCatchesPanel;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;

/** Headless gestures and reloads using isolated preferences. No emulator writes. */
public final class EncounterPanelProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static void event(PossibleCatchesPanel panel,int action,float x,float y){MotionEvent event=MotionEvent.obtain(0,10,action,x,y,0);check(panel.onTouchEvent(event),"Panel gesture escaped to map");event.recycle();}
    static void tap(PossibleCatchesPanel panel)throws Exception{RectF r=panel.getBounds();Field base=PossibleCatchesPanel.class.getDeclaredField("baseWidth");base.setAccessible(true);float fit=r.width()/base.getFloat(panel);float x=r.right-16*2.3f*fit,y=r.top+14*2.3f*fit;event(panel,0,x,y);event(panel,1,x,y);}
    static RectF spriteHit(PossibleCatchesPanel panel,int index)throws Exception{
        Field hits=PossibleCatchesPanel.class.getDeclaredField("spriteHits");hits.setAccessible(true);Object hit=((List)hits.get(panel)).get(index);
        Field bounds=hit.getClass().getDeclaredField("bounds");bounds.setAccessible(true);return new RectF((RectF)bounds.get(hit));
    }
    static Bitmap render(PossibleCatchesPanel panel,int width,List rows){Bitmap bitmap=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);panel.draw(new Canvas(bitmap),new Paint(3),"Land encounters",rows);return bitmap;}
    static void pinch(PossibleCatchesPanel panel,int action,float x1,float y1,float x2,float y2){
        MotionEvent.PointerProperties[] properties={new MotionEvent.PointerProperties(),new MotionEvent.PointerProperties()};
        MotionEvent.PointerCoords[] points={new MotionEvent.PointerCoords(),new MotionEvent.PointerCoords()};
        properties[0].id=3;properties[1].id=9;
        for(int n=0;n<2;n++){properties[n].toolType=MotionEvent.TOOL_TYPE_FINGER;points[n].pressure=1;points[n].size=1;}
        points[0].x=x1;points[0].y=y1;points[1].x=x2;points[1].y=y2;
        MotionEvent event=MotionEvent.obtain(0,10,action,2,properties,points,0,0,1,1,0,0,0,0);
        check(panel.onTouchEvent(event),"Pinch escaped to map");event.recycle();
    }
    public static void main(String[] args)throws Exception{
        Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        AssetManager assets=AssetManager.class.getConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,args[1]);
        RomVersionsProbe.MemoryContext context=new RomVersionsProbe.MemoryContext(null,assets){@Override public Context getApplicationContext(){return this;}};
        Class<?> row=Class.forName("com.chimeragaming.pixelnavigator.ui.PossibleCatchRow");Constructor<?> create=row.getConstructor(String.class,String.class,Bitmap.class,boolean.class);
        Bitmap sprite;try(InputStream input=com.chimeragaming.pixelnavigator.ui.PokemonBundleInput.open(assets,"games/pokemon_unbound/hud/native/front/820.png")){sprite=BitmapFactory.decodeStream(input);}
        check(sprite!=null,"Original sprite missing");
        List rows=Arrays.asList(create.newInstance("Spheal","Lv 8-10 | 30%",sprite,false),create.newInstance("Bergmite","Lv 9-10 | 5%",sprite,true));
        PossibleCatchesPanel.pokemon(rows.get(0),395);PossibleCatchesPanel.pokemon(rows.get(1),820);
        PossibleCatchesPanel panel=new PossibleCatchesPanel(2.3f,2.3f);panel.bind(context);render(panel,1920,rows);
        Field icon=PossibleCatchesPanel.class.getDeclaredField("caughtBall");icon.setAccessible(true);check(icon.get(panel)!=null,"Original Poké Ball asset is unavailable");
        tap(panel);render(panel,1920,rows);check(panel.isCollapsed(),"Tap did not collapse");check(panel.getBounds().height()<70,"Collapsed panel retained rows");
        RectF before=new RectF(panel.getBounds());event(panel,0,before.left+12,before.top+12);event(panel,2,before.left-200,before.top+120);event(panel,1,before.left-200,before.top+120);render(panel,1920,rows);
        check(panel.isCollapsed()&&panel.getBounds().left<before.left,"Dragging changed collapse or failed to move");
        tap(panel);render(panel,1920,rows);before=new RectF(panel.getBounds());event(panel,0,before.right-3,before.bottom-3);event(panel,2,before.right+90,before.bottom+80);event(panel,1,before.right+90,before.bottom+80);render(panel,1920,rows);check(panel.getBounds().width()>before.width(),"Resize failed");
        int[] selected={0};panel.setOnPokemonSelected(species->selected[0]=species);
        RectF hit=spriteHit(panel,1);event(panel,0,hit.centerX(),hit.centerY());render(panel,1920,rows);event(panel,1,hit.centerX(),hit.centerY());
        check(selected[0]==820&&!panel.isCollapsed(),"Sprite tap lost the native species identifier or collapsed the panel");selected[0]=0;
        event(panel,0,hit.centerX(),hit.centerY());event(panel,2,hit.centerX()-60,hit.centerY()+30);event(panel,1,hit.centerX()-60,hit.centerY()+30);render(panel,1920,rows);
        check(selected[0]==0&&!panel.isCollapsed(),"Sprite drag opened the Dex or collapsed the panel");
        hit=spriteHit(panel,0);event(panel,0,hit.centerX(),hit.centerY());event(panel,3,hit.centerX(),hit.centerY());check(selected[0]==0,"Cancelled sprite tap opened the Dex");
        before=new RectF(panel.getBounds());event(panel,0,before.left+20,before.top+20);
        pinch(panel,MotionEvent.ACTION_POINTER_DOWN|(1<<8),before.left+20,before.top+20,before.left+120,before.top+20);
        pinch(panel,MotionEvent.ACTION_MOVE,before.left-5,before.top+20,before.left+145,before.top+20);render(panel,1920,rows);
        check(panel.getBounds().width()>before.width(),"Pinch did not enlarge panel");
        pinch(panel,MotionEvent.ACTION_POINTER_UP|(1<<8),before.left-5,before.top+20,before.left+145,before.top+20);
        event(panel,1,before.left-5,before.top+20);render(panel,1920,rows);check(!panel.isCollapsed(),"Pinch toggled collapse");
        Map prefs=context.getSharedPreferences("encounter_panel",0).getAll();panel.hide();render(panel,1920,rows);check(!panel.isCollapsed(),"Leaving encounter reset collapse");
        PossibleCatchesPanel reloaded=new PossibleCatchesPanel(2.3f,2.3f);reloaded.bind(context);Bitmap narrow=render(reloaded,1240,rows);check(!reloaded.isCollapsed()&&reloaded.getBounds().right<=1240&&reloaded.getBounds().bottom<=1080,"Other screen clipped saved panel");check(context.getSharedPreferences("encounter_panel",0).getAll().equals(prefs),"Display resize overwrote saved placement");
        tap(reloaded);render(reloaded,1240,rows);PossibleCatchesPanel reopened=new PossibleCatchesPanel(2.3f,2.3f);reopened.bind(context);Bitmap wide=render(reopened,1920,rows);check(reopened.isCollapsed(),"New instance lost collapsed state");
        try(FileOutputStream output=new FileOutputStream(args[0]+"-bottom.png")){narrow.compress(Bitmap.CompressFormat.PNG,100,output);}try(FileOutputStream output=new FileOutputStream(args[0]+"-top.png")){wide.compress(Bitmap.CompressFormat.PNG,100,output);}
        System.out.println("PASS: minus/plus toggle, native species sprite tap, drag/cancel guards, original Poké Ball, resize, pinch, hidden-area retention, cross-screen bounds, preference and instance reload.");
    }
}
