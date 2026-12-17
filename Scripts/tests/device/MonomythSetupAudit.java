package com.chimeragaming.pixelnavigator.themeaudit;

import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.*;
import android.provider.DocumentsContract;
import java.io.*;
import java.lang.reflect.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;

/** Inspect the shipped Monomyth catalog and exercise its actual ROM downloader. */
public final class MonomythSetupAudit extends Instrumentation {
    static final String GAME="pokemon_monomyth",SHA="9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db";
    Bundle args; Context context; ClassLoader loader; Object unit; int checks;
    void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    Object singleton(String name)throws Exception{Class<?> type=loader.loadClass("com.chimeragaming.pixelnavigator."+name);return type.getField("INSTANCE").get(null);}
    Method method(Object object,String name,int count)throws Exception{for(Method m:object.getClass().getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
    String value(Object object,String name)throws Exception{return String.valueOf(method(object,name,0).invoke(object));}
    interface Callback{void accept(Object[] values)throws Exception;}
    Object callback(int arity,Callback call)throws Exception{return Proxy.newProxyInstance(loader,new Class[]{loader.loadClass("kotlin.jvm.functions.Function"+arity)},(p,m,v)->{if(m.getName().equals("invoke")){call.accept(v);return unit;}if(m.getName().equals("hashCode"))return System.identityHashCode(p);if(m.getName().equals("equals"))return p==v[0];return "Monomyth audit callback";});}
    Uri child(Uri tree,String name)throws Exception{String id=DocumentsContract.isDocumentUri(context,tree)?DocumentsContract.getDocumentId(tree):DocumentsContract.getTreeDocumentId(tree);Uri children=DocumentsContract.buildChildDocumentsUriUsingTree(tree,id);try(Cursor rows=context.getContentResolver().query(children,new String[]{DocumentsContract.Document.COLUMN_DOCUMENT_ID,DocumentsContract.Document.COLUMN_DISPLAY_NAME},null,null,null)){while(rows!=null&&rows.moveToNext())if(name.equals(rows.getString(1)))return DocumentsContract.buildDocumentUriUsingTree(tree,rows.getString(0));}return null;}
    String hash(InputStream stream)throws Exception{try(InputStream in=stream){MessageDigest md=MessageDigest.getInstance("SHA-256");byte[] b=new byte[16384];int n;while((n=in.read(b))!=-1)md.update(b,0,n);StringBuilder out=new StringBuilder();for(byte v:md.digest())out.append(String.format(Locale.ROOT,"%02x",v&255));return out.toString();}}
    void write(JSONObject proof)throws Exception{File dir=new File(context.getExternalFilesDir(null),"monomyth-setup-audit");if(!dir.isDirectory()&&!dir.mkdirs())throw new IOException("Proof directory");String suffix=args.containsKey("display")?"-"+args.getString("display"):"";try(FileOutputStream out=new FileOutputStream(new File(dir,args.getString("step","catalog")+suffix+".json"))){out.write(proof.toString(2).getBytes("UTF-8"));}}
    File cleanupPreserved;
    void ownedPath(File allowed,File target,String ownedRoot)throws Exception{
        String parent=allowed.getCanonicalPath()+File.separator,path=target.getCanonicalPath();
        if(!path.startsWith(parent)||!path.equals(target.getAbsolutePath()))throw new SecurityException("Audit cleanup escaped its exact owned path");
        if(!path.equals(ownedRoot)&&!path.startsWith(ownedRoot+File.separator))throw new SecurityException("Audit cleanup followed an alias outside its target");
        String current=cleanupPreserved.getCanonicalPath();
        if(path.equals(current)||path.startsWith(current+File.separator)||current.startsWith(path+File.separator))throw new SecurityException("Audit cleanup would touch current r2 assets");
    }
    long[] ownedStats(File allowed,File target,String ownedRoot)throws Exception{
        ownedPath(allowed,target,ownedRoot);if(!target.exists())return new long[3];
        long[] total={target.isFile()?1:0,target.isDirectory()?1:0,target.isFile()?target.length():0};
        if(target.isDirectory()){File[] children=target.listFiles();if(children==null)throw new IOException("Cannot read owned audit directory");for(File child:children){long[] row=ownedStats(allowed,child,ownedRoot);for(int i=0;i<3;i++)total[i]+=row[i];}}
        return total;
    }
    long removeOwned(File allowed,File target)throws Exception{return removeOwned(allowed,target,target.getCanonicalPath());}
    long removeOwned(File allowed,File target,String ownedRoot)throws Exception{
        ownedPath(allowed,target,ownedRoot);if(!target.exists())return 0;long bytes=target.isFile()?target.length():0;
        if(target.isDirectory()){File[] children=target.listFiles();if(children==null)throw new IOException("Cannot read owned audit directory");for(File child:children)bytes+=removeOwned(allowed,child,ownedRoot);}
        if(!target.delete())throw new IOException("Cannot remove owned audit file");return bytes;
    }
    void cleanup(Object pack,JSONObject proof)throws Exception{
        check("true".equals(args.getString("proofsPulled","false")),"Audit reports were retrieved before cleanup");
        check("v1.0-r2".equals(value(pack,"getInstallVersion")),"Current Monomyth pack is r2");
        File data=context.getFilesDir().getCanonicalFile(),external=context.getExternalFilesDir(null).getCanonicalFile(),cache=context.getExternalCacheDir().getCanonicalFile();
        cleanupPreserved=new File(data,"game_asset_packs/pokemon_monomyth/v1.0-r2");
        Object store=singleton("assets.GameAssetPackStore");File installed=(File)method(store,"installDirectory",2).invoke(store,context,pack);
        check(installed.getCanonicalPath().equals(cleanupPreserved.getCanonicalPath()),"Registry installs to the exact current r2 directory");
        check((Boolean)method(store,"isInstalled",2).invoke(store,context,pack),"Current r2 installation verified before cleanup");
        File catalog=new File(cleanupPreserved,"native/catalog.json"),dex=new File(cleanupPreserved,"battle_dex/species.json");
        check(catalog.isFile()&&catalog.length()>0,"Current r2 native catalog exists before cleanup");check(dex.isFile()&&dex.length()>0,"Current r2 native Dex exists before cleanup");
        String catalogHash=hash(new FileInputStream(catalog)),dexHash=hash(new FileInputStream(dex));
        File[][] targets={
            {data,new File(data,"game_asset_packs/pokemon_monomyth/v1.0-r1")},
            {external,new File(external,"game_asset_pack_import/pokemon_monomyth/v1.0-r2")},
            {cache,new File(cache,"monomyth-native-fixtures.zip")},
            {external,new File(external,"monomyth-live-motion-audit")},
            {external,new File(external,"monomyth-native-audit")},
            {external,new File(external,"monomyth-setup-audit")}
        };
        long[][] counts=new long[targets.length][];for(int i=0;i<targets.length;i++)counts[i]=ownedStats(targets[i][0],targets[i][1],targets[i][1].getCanonicalPath());
        long removed=0,files=0,directories=0;int removedTargets=0;JSONArray rows=new JSONArray();
        for(int i=0;i<targets.length;i++){File target=targets[i][1];long bytes=removeOwned(targets[i][0],target);check(bytes==counts[i][2],"Owned cleanup byte count: "+target.getName());check(!target.exists(),"Owned cleanup target removed: "+target.getName());removed+=bytes;files+=counts[i][0];directories+=counts[i][1];if(counts[i][0]+counts[i][1]>0)removedTargets++;rows.put(new JSONObject().put("path",target.getAbsolutePath()).put("files",counts[i][0]).put("directories",counts[i][1]).put("removedBytes",bytes));}
        check(catalog.isFile()&&catalogHash.equals(hash(new FileInputStream(catalog))),"Current r2 catalog preserved byte for byte");check(dex.isFile()&&dexHash.equals(hash(new FileInputStream(dex))),"Current r2 Dex preserved byte for byte");
        check((Boolean)method(store,"isInstalled",2).invoke(store,context,pack),"Current r2 verified installation preserved after cleanup");
        proof.put("removedPrivateAuditBytes",removed).put("removedPrivateAuditFiles",files).put("removedPrivateAuditDirectories",directories).put("removedOwnedTargets",removedTargets).put("targets",rows).put("currentR2Preserved",true).put("currentR2CatalogSha256",catalogHash).put("currentR2DexSha256",dexHash).put("currentR2Directory",cleanupPreserved.getAbsolutePath()).put("userRomsTouched",false).put("userGameSavesTouched",false).put("userSettingsTouched",false);
    }
    @Override public void onCreate(Bundle value){args=value;super.onCreate(value);start();}
    @Override public void onStart(){Bundle result=new Bundle();int status=Activity.RESULT_CANCELED;try{
        context=getTargetContext();loader=context.getClassLoader();unit=loader.loadClass("kotlin.Unit").getField("INSTANCE").get(null);
        Object registry=singleton("GameRegistry"),game=method(registry,"find",1).invoke(registry,GAME);check(game!=null,"Monomyth profile");check("game_boy_advance".equals(value(game,"getSystemId")),"GBA system");check("pokemon".equals(value(game,"getCategoryId")),"Pokemon family");check("v1.0".equals(value(game,"getVersion")),"Exact supplied version");check("LIVE".equals(value(game,"getTracking")),"Live tracking profile");
        Object entry=method(singleton("GameRomDownloadCatalog"),"entry",1).invoke(singleton("GameRomDownloadCatalog"),GAME);check(entry!=null,"Download entry");check("monomyth_v1_0.gba".equals(value(entry,"getFileName")),"Exact output name");check("https://mega.nz/file/QxJwHa6K#BtlnIzlXorqIMjIRN6kCnJKHxCkzgx9b7KxRqv7zNz8".equals(value(entry,"getUrl")),"Supplied download URL");
        Object core=method(singleton("emulation.RetroArchCoreInstaller"),"coreForSystem",1).invoke(singleton("emulation.RetroArchCoreInstaller"),"game_boy_advance");check(core!=null,"GBA automatic core mapping");check("mgba_libretro_android.so".equals(value(core,"getFileName")),"Creator-supported mGBA core");
        Object config=method(singleton("games.generic.FireRedGameConfigs"),"find",1).invoke(singleton("games.generic.FireRedGameConfigs"),GAME);check(config!=null,"Monomyth-specific tracker config");
        Object packs=singleton("assets.GameAssetPackRegistry"),pack=method(packs,"find",2).invoke(packs,context,GAME);check(pack!=null,"Downloadable game asset pack");
        JSONObject proof=new JSONObject().put("step",args.getString("step","catalog")).put("gameId",GAME).put("core",value(core,"getFileName")).put("version",value(game,"getVersion"));
        if("cleanup".equals(args.getString("step")))cleanup(pack,proof);
        if("launch".equals(args.getString("step"))){
            int gameDisplay=Integer.parseInt(args.getString("display","4")),companionDisplay=gameDisplay==4?0:4;
            Intent intent=new Intent().setClassName(context.getPackageName(),"com.chimeragaming.pixelnavigator.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);
            ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(companionDisplay);Activity activity=startActivitySync(intent,options.toBundle());
            runOnMainSync(()->{try{method(activity,"showCompanion",1).invoke(activity,game);method(activity,"launchGameOnDisplay",2).invoke(activity,game,gameDisplay);}catch(Exception error){throw new RuntimeException(error);}});
            Object launcher=singleton("emulation.RetroArchLauncher");long until=SystemClock.elapsedRealtime()+20000;String path="";
            do{Object found=method(launcher,"getLastRomPath",0).invoke(launcher);path=found==null?"":String.valueOf(found);if(path.toLowerCase(Locale.ROOT).contains("monomyth"))break;Thread.sleep(100);}while(SystemClock.elapsedRealtime()<until);
            check(path.toLowerCase(Locale.ROOT).contains("monomyth"),"Captured launch uses Monomyth ROM");check(((Number)method(launcher,"getLastDisplayId",0).invoke(launcher)).intValue()==gameDisplay,"Requested emulator display");
            Object error=method(launcher,"getLastLaunchError",0).invoke(launcher);check(error==null||String.valueOf(error).isEmpty(),"No emulator launch error: "+error);
            Object client=loader.loadClass("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
            try{byte[] header=null;until=SystemClock.elapsedRealtime()+20000;do{header=(byte[])method(client,"read",2).invoke(client,0x080000a0L,32);if(header!=null&&header.length==32&&header[12]==77&&header[13]==79&&header[14]==78&&header[15]==69)break;Thread.sleep(100);}while(SystemClock.elapsedRealtime()<until);check(header!=null&&header.length==32&&header[12]==77&&header[13]==79&&header[14]==78&&header[15]==69,"Live mGBA cartridge identifies Monomyth MONE");
                long started=SystemClock.elapsedRealtime();byte[] code=(byte[])method(client,"read",2).invoke(client,0x08056d3aL,16);check(code!=null&&code.length==16&&code[0]==98&&code[1]==104,"Live native custom-record signature");proof.put("nativeReadMs",SystemClock.elapsedRealtime()-started).put("liveRomCode","MONE");
            }finally{method(client,"close",0).invoke(client);}
            proof.put("gameDisplay",gameDisplay).put("companionDisplay",companionDisplay).put("lastRomPath",path).put("lastTargetPackage",method(launcher,"getLastTargetPackage",0).invoke(launcher));
        }
        if("assets".equals(args.getString("step"))){
            Object manager=loader.loadClass("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager").getConstructor(Context.class).newInstance(context);
            CountDownLatch done=new CountDownLatch(1);String[] failure={null};List<String> stages=Collections.synchronizedList(new ArrayList<>());
            Class<?> listenerType=loader.loadClass("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager$Listener");
            Object listener=Proxy.newProxyInstance(loader,new Class[]{listenerType},(p,m,v)->{if(m.getName().equals("onComplete"))done.countDown();else if(m.getName().equals("onError")){failure[0]=String.valueOf(v[0]);done.countDown();}else if(m.getName().equals("onStage"))stages.add(String.valueOf(v[0]));else if(m.getName().equals("hashCode"))return System.identityHashCode(p);else if(m.getName().equals("equals"))return p==v[0];return null;});
            long started=SystemClock.elapsedRealtime();method(manager,"install",2).invoke(manager,pack,listener);check(done.await(180,TimeUnit.SECONDS),"Production asset installation completed");check(failure[0]==null,"Production asset installation succeeds: "+failure[0]);Object store=singleton("assets.GameAssetPackStore");check((Boolean)method(store,"isInstalled",2).invoke(store,context,pack),"Verified install marker accepted");
            File root=(File)method(store,"installDirectory",2).invoke(store,context,pack);check(root.isDirectory(),"Installed asset directory");File manifest=new File(context.getExternalFilesDir(null),"monomyth-setup-audit/expected-files.json");check(manifest.isFile(),"Independent source manifest supplied");byte[] json;try(FileInputStream in=new FileInputStream(manifest);ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1)out.write(b,0,n);json=out.toByteArray();}JSONObject expected=new JSONObject(new String(json,"UTF-8"));Iterator<String> names=expected.keys();int files=0;long bytes=0;String allowed=root.getCanonicalPath()+File.separator;while(names.hasNext()){String name=names.next();File file=new File(root,name);check(file.getCanonicalPath().startsWith(allowed),"Installed path confined");check(file.isFile(),"Installed file: "+name);JSONObject row=expected.getJSONObject(name);check(file.length()==row.getLong("bytes"),"Installed file size: "+name);check(row.getString("sha256").equals(hash(new FileInputStream(file))),"Installed file SHA256: "+name);files++;bytes+=file.length();}check(bytes==((Number)method(pack,"getInstalledBytes",0).invoke(pack)).longValue(),"Complete installed byte count");proof.put("filesVerified",files).put("installedBytes",bytes).put("installMs",SystemClock.elapsedRealtime()-started).put("stages",new JSONArray(stages));
        }
        if("download".equals(args.getString("step"))){
            Uri tree=(Uri)method(singleton("library.SystemRomFolderStore"),"uri",2).invoke(singleton("library.SystemRomFolderStore"),context,"game_boy_advance");check(tree!=null,"Existing selected GBA folder");Uri rom=child(tree,"monomyth_v1_0.gba");
            if(rom==null){CountDownLatch done=new CountDownLatch(1);String[] failure={null};Object progress=callback(2,v->{}),complete=callback(1,v->done.countDown()),failed=callback(1,v->{failure[0]=String.valueOf(v[0]);done.countDown();});Object downloader=singleton("library.GameRomDownloader");runOnMainSync(()->{try{method(downloader,"download",5).invoke(downloader,context,game,progress,complete,failed);}catch(Exception e){throw new RuntimeException(e);}});check(done.await(120,TimeUnit.SECONDS),"Production downloader completed");check(failure[0]==null,"Production download succeeds: "+failure[0]);rom=child(tree,"monomyth_v1_0.gba");proof.put("productionRomDownload",true);}else proof.put("existingFileVerified",true);
            check(rom!=null,"Downloaded ROM exists in selected GBA folder");String digest=hash(context.getContentResolver().openInputStream(rom));check(SHA.equals(digest),"Installed ROM exact SHA256");proof.put("romSha256",digest).put("romUri",rom.toString());
        }
        proof.put("passed",true).put("checks",checks);write(proof);result.putString("stream","PASS Monomyth "+args.getString("step","catalog")+": "+checks+" checks\n");status=Activity.RESULT_OK;
    }catch(Throwable error){result.putString("stream","FAIL Monomyth after "+checks+" checks: "+android.util.Log.getStackTraceString(error));}finally{finish(status,result);}}
}
