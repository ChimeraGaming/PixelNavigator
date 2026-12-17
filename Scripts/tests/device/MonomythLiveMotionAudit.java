package com.chimeragaming.pixelnavigator.themeaudit;

import android.app.Activity;
import android.app.ActivityOptions;
import android.app.Instrumentation;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.graphics.Rect;
import java.util.concurrent.ScheduledExecutorService;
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
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/** Observes the real companion View and its running worker without reading or writing game memory. */
public final class MonomythLiveMotionAudit extends Instrumentation {
    static final String BASE="com.chimeragaming.pixelnavigator.";
    Bundle args;Context context;ClassLoader loader;Activity activity;View tracker;Class<?> motion;
    final List<JSONObject> draws=Collections.synchronizedList(new ArrayList<>());
    final List<Long> ages=Collections.synchronizedList(new ArrayList<>());
    volatile Throwable observerError;volatile int drawCallbacks;long started;JSONObject visibleProof;
    Object field(Object owner,String name)throws Exception {
        Class<?> type=owner instanceof Class?(Class<?>)owner:owner.getClass();
        for(Class<?> at=type;at!=null;at=at.getSuperclass())try{Field f=at.getDeclaredField(name);f.setAccessible(true);return f.get(owner instanceof Class?null:owner);}catch(NoSuchFieldException absent){}
        throw new NoSuchFieldException(name);
    }
    Method method(Object owner,String name,int count)throws Exception{for(Method m:owner.getClass().getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
    Object singleton(String name)throws Exception{return loader.loadClass(BASE+name).getField("INSTANCE").get(null);}
    View find(View root){if(root.getClass().getName().equals(BASE+"games.generic.FireRedTrackingView")&&root.isAttachedToWindow()&&root.isShown()&&root.getWindowVisibility()==View.VISIBLE)return root;if(root instanceof ViewGroup){ViewGroup group=(ViewGroup)root;for(int i=0;i<group.getChildCount();i++){View found=find(group.getChildAt(i));if(found!=null)return found;}}return null;}
    Object state()throws Exception{Object table=field(motion,"STATES");synchronized(table){return((Map<?,?>)table).get(tracker);}}
    JSONObject snapshot(boolean drawn)throws Exception {
        Object state=state();if(state==null)return null;Object sample=field(state,"sample");if(sample==null)return null;
        long captured=((Number)field(sample,"capturedNanos")).longValue(),now=System.nanoTime();Map<?,?> actors=(Map<?,?>)field(sample,"actors");int key=((Number)field(sample,"playerKey")).intValue();Object player=actors.get(key);if(player==null)return null;
        JSONObject row=new JSONObject().put("elapsedMs",(now-started)/1000000.0).put("capturedNanos",captured).put("ageMs",(now-captured)/1000000.0).put("group",field(sample,"group")).put("map",field(sample,"map")).put("x",field(player,"x")).put("y",field(player,"y")).put("actors",actors.size()).put("frameIdentity",System.identityHashCode(field(player,"bitmap")));
        if(drawn)row.put("drawn",true);return row;
    }
    JSONObject summary(List<Long> source)throws Exception {
        if(source.isEmpty())return new JSONObject().put("samples",0);List<Long> sorted=new ArrayList<>(source);Collections.sort(sorted);return new JSONObject().put("samples",sorted.size()).put("minMs",sorted.get(0)/1000000.0).put("p50Ms",sorted.get(sorted.size()/2)/1000000.0).put("p95Ms",sorted.get((sorted.size()-1)*95/100)/1000000.0).put("maxMs",sorted.get(sorted.size()-1)/1000000.0);
    }
    @Override public void onCreate(Bundle args){this.args=args;super.onCreate(args);start();}
    @Override public void onStart(){Bundle result=new Bundle();int status=Activity.RESULT_CANCELED;JSONObject proof=new JSONObject();ViewTreeObserver.OnDrawListener listener=null;
        try {
            context=getTargetContext();loader=context.getClassLoader();motion=loader.loadClass(BASE+"ui.MonomythNativeMotion");
            int display=Integer.parseInt(args.getString("display","0")),duration=Math.max(3000,Math.min(45000,Integer.parseInt(args.getString("durationMs","15000"))));
            Intent intent=new Intent().setClassName(context.getPackageName(),BASE+"MainActivity").putExtra("companion_game","pokemon_monomyth").putExtra("companion_only",true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());
            if(activity.getDisplay().getDisplayId()!=display)throw new IllegalStateException("Companion Activity opened on an unexpected display");
            // onCreate consumes the explicit companion-only handoff. Starting an empty
            // intent and calling showCompanion later races the beta/welcome route.
            long until=SystemClock.elapsedRealtime()+20000;
            while(tracker==null&&SystemClock.elapsedRealtime()<until){runOnMainSync(()->tracker=find(activity.getWindow().getDecorView()));if(tracker==null)Thread.sleep(50);}
            if(tracker==null)throw new IllegalStateException("Real companion View not found");
            if(!(Boolean)motion.getMethod("isGame",Object.class).invoke(null,tracker))throw new IllegalStateException("Unexpected tracker game");
            started=System.nanoTime();listener=()->{drawCallbacks++;try{JSONObject row=snapshot(true);if(row!=null){draws.add(row);ages.add((long)(row.getDouble("ageMs")*1000000));}}catch(Throwable error){observerError=error;}};
            ViewTreeObserver.OnDrawListener registered=listener;runOnMainSync(()->tracker.getViewTreeObserver().addOnDrawListener(registered));
            until=SystemClock.elapsedRealtime()+8000;while(drawCallbacks==0&&SystemClock.elapsedRealtime()<until)Thread.sleep(10);
            final Throwable[] bindingError={null};runOnMainSync(()->{try{Rect bounds=new Rect();View latest=find(activity.getWindow().getDecorView());if(activity.isFinishing()||activity.isDestroyed()||latest!=tracker||!tracker.isAttachedToWindow()||!tracker.isShown()||!tracker.getGlobalVisibleRect(bounds)||bounds.isEmpty()||tracker.getDisplay().getDisplayId()!=display||drawCallbacks==0)throw new IllegalStateException("Observer is not bound to the actual drawn, attached companion on display"+display);ScheduledExecutorService details=(ScheduledExecutorService)field(tracker,"worker"),location=(ScheduledExecutorService)field(tracker,"locationWorker");if(details.isShutdown()||location.isShutdown())throw new IllegalStateException("Actual production tracker workers have stopped");visibleProof=new JSONObject().put("activity",activity.getClass().getName()).put("taskId",activity.getTaskId()).put("activityDisplay",activity.getDisplay().getDisplayId()).put("trackerDisplay",tracker.getDisplay().getDisplayId()).put("attached",tracker.isAttachedToWindow()).put("shown",tracker.isShown()).put("actualDrawCallbacksBeforeReady",drawCallbacks).put("visibleBounds",bounds.toShortString()).put("workerShutdown",details.isShutdown()).put("locationWorkerShutdown",location.isShutdown()).put("companionOnlyIntent",true);}catch(Throwable error){bindingError[0]=error;}});if(bindingError[0]!=null)throw new RuntimeException(bindingError[0]);proof.put("visibleProductionBinding",visibleProof);
            Bundle ready=new Bundle();ready.putString("stream","READY actual visible Monomyth companion display"+display+" task"+activity.getTaskId()+"; attached, shown, production workers running and real draw observed. Ordinary held movement can begin. No ROM launch, memory client, memory command or synthetic poll is used.\n");sendStatus(1,ready);
            JSONArray samples=new JSONArray();List<Long> intervals=new ArrayList<>();Set<String> positions=new HashSet<>();long previous=0;until=SystemClock.elapsedRealtime()+duration;
            while(SystemClock.elapsedRealtime()<until){if(!tracker.isAttachedToWindow()||!tracker.isShown()||tracker.getWindowVisibility()!=View.VISIBLE)throw new IllegalStateException("Actual companion became detached or hidden during observation");JSONObject row=snapshot(false);if(row!=null){long captured=row.getLong("capturedNanos");if(captured!=previous){if(previous!=0)intervals.add(captured-previous);previous=captured;samples.put(row);positions.add(row.getInt("group")+":"+row.getInt("map")+":"+row.getDouble("x")+":"+row.getDouble("y"));}}Thread.sleep(2);}
            if(observerError!=null)throw new RuntimeException(observerError);JSONObject intervalStats=summary(intervals),ageStats=summary(ages);
            proof.put("gameId","pokemon_monomyth").put("display",display).put("durationMs",duration).put("actualProductionWorker",true).put("syntheticPolls",0).put("gameMemoryRequests",0).put("gameMemoryWrites",0).put("distinctPlayerPositions",positions.size()).put("nativeSamples",samples).put("sampleIntervals",intervalStats).put("drawSampleAge",ageStats).put("draws",new JSONArray(draws)).put("actualDrawCallbacks",drawCallbacks).put("diagnostics",motion.getMethod("diagnostics",Object.class).invoke(null,tracker));
            boolean passed=samples.length()>=20&&positions.size()>=4&&!ages.isEmpty()&&intervalStats.getDouble("p95Ms")<60&&ageStats.getDouble("p95Ms")<80;proof.put("passed",passed);status=passed?Activity.RESULT_OK:Activity.RESULT_CANCELED;
            result.putString("stream",(passed?"PASS":"FAIL")+" Monomyth real motion: "+samples.length()+" fresh native samples, "+positions.size()+" distinct player positions, interval "+intervalStats+", draw age "+ageStats+"\n");
        }catch(Throwable error){try{proof.put("passed",false).put("error",android.util.Log.getStackTraceString(error));}catch(Exception ignored){}result.putString("stream","FAIL Monomyth live motion: "+android.util.Log.getStackTraceString(error));}
        finally {
            if(listener!=null&&tracker!=null){ViewTreeObserver.OnDrawListener registered=listener;runOnMainSync(()->tracker.getViewTreeObserver().removeOnDrawListener(registered));}
            try{File folder=new File(context.getExternalFilesDir(null),"monomyth-live-motion-audit");if(!folder.isDirectory()&&!folder.mkdirs())throw new IllegalStateException("Cannot create motion proof directory");File target=new File(folder,"report-"+args.getString("display","0")+".json");try(FileOutputStream out=new FileOutputStream(target)){out.write(proof.toString(2).getBytes(StandardCharsets.UTF_8));}}catch(Exception error){result.putString("writeError",error.toString());}
            finish(status,result);
        }
    }
}
