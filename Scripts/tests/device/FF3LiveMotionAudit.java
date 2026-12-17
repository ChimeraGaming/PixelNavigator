package com.chimeragaming.pixelnavigator.themeaudit;

import android.app.Activity;
import android.app.ActivityOptions;
import android.app.Instrumentation;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/** Observe actual FFIII frame presentation while its existing emulator game continues normally. */
public final class FF3LiveMotionAudit extends Instrumentation {
    static final String BASE="com.chimeragaming.pixelnavigator.";
    Bundle args;Context context;ClassLoader loader;Activity activity;View tracker;
    final List<JSONObject> frames=Collections.synchronizedList(new ArrayList<>());
    final List<Long> intervals=Collections.synchronizedList(new ArrayList<>()),holds=Collections.synchronizedList(new ArrayList<>());
    final Set<String> positions=Collections.synchronizedSet(new HashSet<>());
    volatile Throwable error;Object previous;long started,lastUpdate,lastNativeChange;int previousNative=-1;
    Object field(Object owner,String name)throws Exception{for(Class<?> at=owner.getClass();at!=null;at=at.getSuperclass())try{Field f=at.getDeclaredField(name);f.setAccessible(true);return f.get(owner);}catch(NoSuchFieldException absent){}throw new NoSuchFieldException(name);}
    int number(Object owner,String name)throws Exception{return((Number)field(owner,name)).intValue();}
    Method method(Object owner,String name,int count)throws Exception{for(Method m:owner.getClass().getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
    View find(View root){if(root.getClass().getName().equals(BASE+"games.finalfantasyiii.FinalFantasyIIITrackingView"))return root;if(root instanceof ViewGroup){ViewGroup group=(ViewGroup)root;for(int i=0;i<group.getChildCount();i++){View found=find(group.getChildAt(i));if(found!=null)return found;}}return null;}
    JSONObject summary(List<Long> source)throws Exception{if(source.isEmpty())return new JSONObject().put("samples",0);List<Long> sorted=new ArrayList<>(source);Collections.sort(sorted);return new JSONObject().put("samples",sorted.size()).put("minMs",sorted.get(0)/1000000.0).put("p50Ms",sorted.get(sorted.size()/2)/1000000.0).put("p95Ms",sorted.get((sorted.size()-1)*95/100)/1000000.0).put("maxMs",sorted.get(sorted.size()-1)/1000000.0);}
    void draw(){try{
        if(!"Live".equals(field(tracker,"message"))){lastUpdate=0;lastNativeChange=0;previousNative=-1;previous=null;return;}
        Object update=field(tracker,"current");if(update==null)return;Object state=field(update,"state"),map=field(update,"map");long now=System.nanoTime();int nativeFrame=number(state,"frame"),x=number(state,"x"),y=number(state,"y");
        if(nativeFrame!=previousNative){lastNativeChange=now;previousNative=nativeFrame;}
        holds.add(now-lastNativeChange);
        if(update!=previous){if(lastUpdate!=0)intervals.add(now-lastUpdate);lastUpdate=now;previous=update;positions.add(field(map,"key")+":"+x+":"+y);
            frames.add(new JSONObject().put("elapsedMs",(now-started)/1000000.0).put("nativeFrame",nativeFrame).put("map",field(map,"key")).put("nativeX",x).put("nativeY",y).put("xTiles",x/16.0).put("yTiles",y/16.0).put("updateIdentity",System.identityHashCode(update)).put("drawings",((List<?>)field(update,"drawings")).size()));}
    }catch(Throwable failed){error=failed;}}
    @Override public void onCreate(Bundle args){this.args=args;super.onCreate(args);start();}
    @Override public void onStart(){Bundle result=new Bundle();JSONObject proof=new JSONObject();int status=Activity.RESULT_CANCELED;ViewTreeObserver.OnDrawListener listener=null;
        try{
            context=getTargetContext();loader=context.getClassLoader();int display=Integer.parseInt(args.getString("display","0")),duration=Math.max(3000,Math.min(45000,Integer.parseInt(args.getString("durationMs","15000"))));
            Intent intent=new Intent().setClassName(context.getPackageName(),BASE+"MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());
            Object registry=loader.loadClass(BASE+"GameRegistry").getField("INSTANCE").get(null),game=method(registry,"find",1).invoke(registry,"final_fantasy_iii_nes");if(game==null)throw new IllegalStateException("FFIII profile unavailable");
            Throwable[] setup={null};runOnMainSync(()->{try{method(activity,"showCompanion",1).invoke(activity,game);}catch(Throwable failed){setup[0]=failed;}});if(setup[0]!=null)throw new RuntimeException(setup[0]);
            long until=SystemClock.elapsedRealtime()+20000;while(tracker==null&&SystemClock.elapsedRealtime()<until){runOnMainSync(()->tracker=find(activity.getWindow().getDecorView()));if(tracker==null)Thread.sleep(50);}if(tracker==null)throw new IllegalStateException("Real FFIII tracker View not found");
            started=System.nanoTime();listener=this::draw;ViewTreeObserver.OnDrawListener registered=listener;runOnMainSync(()->tracker.getViewTreeObserver().addOnDrawListener(registered));Bundle ready=new Bundle();ready.putString("stream","READY real FFIII draw observer; ordinary held movement can begin. Existing emulator/save are untouched.\n");sendStatus(1,ready);
            until=SystemClock.elapsedRealtime()+duration;while(SystemClock.elapsedRealtime()<until){if(error!=null)throw new RuntimeException(error);Thread.sleep(25);}
            JSONObject updateStats=summary(intervals),holdStats=summary(holds);boolean passed=frames.size()>=20&&positions.size()>=10&&!intervals.isEmpty()&&updateStats.getDouble("p95Ms")<60&&holdStats.getDouble("p95Ms")<100;
            proof.put("passed",passed).put("gameId","final_fantasy_iii_nes").put("display",display).put("durationMs",duration).put("actualProductionWorker",true).put("syntheticPolls",0).put("observerGameMemoryRequests",0).put("observerGameMemoryWrites",0).put("emulatorLaunches",0).put("timingScope","Actual OnDraw first presentation of each production Update; native frame hold on successive draws. Intentional battle/menu/map-transition holds are excluded. No transport-to-draw capture age is claimed.").put("distinctPlayerPositions",positions.size()).put("presentedUpdateIntervals",updateStats).put("nativeFrameHold",holdStats).put("frames",new JSONArray(frames));status=passed?Activity.RESULT_OK:Activity.RESULT_CANCELED;
            result.putString("stream",(passed?"PASS":"FAIL")+" FFIII real motion: "+frames.size()+" production updates, "+positions.size()+" positions, presentation "+updateStats+", native frame hold "+holdStats+"\n");
        }catch(Throwable failed){try{proof.put("passed",false).put("error",android.util.Log.getStackTraceString(failed));}catch(Exception ignored){}result.putString("stream","FAIL FFIII live motion: "+android.util.Log.getStackTraceString(failed));}
        finally{if(listener!=null&&tracker!=null){ViewTreeObserver.OnDrawListener registered=listener;runOnMainSync(()->tracker.getViewTreeObserver().removeOnDrawListener(registered));}
            try{File folder=new File(context.getExternalFilesDir(null),"ff3-live-motion-audit");if(!folder.isDirectory()&&!folder.mkdirs())throw new IllegalStateException("Proof directory");try(FileOutputStream out=new FileOutputStream(new File(folder,"report-"+args.getString("display","0")+".json"))){out.write(proof.toString(2).getBytes(StandardCharsets.UTF_8));}}catch(Exception failed){result.putString("writeError",failed.toString());}finish(status,result);}
    }
}
