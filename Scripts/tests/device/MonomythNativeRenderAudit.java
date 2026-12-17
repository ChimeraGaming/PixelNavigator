package com.chimeragaming.pixelnavigator.themeaudit;

import android.app.Activity;
import android.app.ActivityOptions;
import android.app.Instrumentation;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import java.util.zip.*;
import org.json.*;

/** Exercise shipped Monomyth readers and the real tracker using unmodified native captures. */
public final class MonomythNativeRenderAudit extends Instrumentation {
    static final String BASE="com.chimeragaming.pixelnavigator.",GAME="pokemon_monomyth";
    static final String ROM_SHA="9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db";
    Context context;ClassLoader loader;Bundle args;File folder;Activity activity;int checks;
    JSONObject proof=new JSONObject();JSONArray displayProof=new JSONArray(),caseProof=new JSONArray();
    final Map<String,Fixture> fixtures=new LinkedHashMap<>();byte[] rom,oracleRecords;String oracleExpected;
    byte[] coatInputs,coatOutputs,coatRules;String coatRows,colorRows;
    Memory server;Class<?> viewType,configType,clientType;
    android.content.SharedPreferences replayPreferences;Object replayShinySetting;
    void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    void main(Runnable action){Throwable[] failed={null};runOnMainSync(()->{try{action.run();}catch(Throwable error){failed[0]=error;}});if(failed[0]!=null)throw new RuntimeException(failed[0]);waitForIdleSync();}
    Object field(Object owner,String name)throws Exception{for(Class<?> t=owner.getClass();t!=null;t=t.getSuperclass())try{Field f=t.getDeclaredField(name);f.setAccessible(true);return f.get(owner);}catch(NoSuchFieldException absent){}throw new NoSuchFieldException(name);}
    void set(Object owner,String name,Object value)throws Exception{for(Class<?> t=owner.getClass();t!=null;t=t.getSuperclass())try{Field f=t.getDeclaredField(name);f.setAccessible(true);f.set(owner,value);return;}catch(NoSuchFieldException absent){}throw new NoSuchFieldException(name);}
    Method method(Object owner,String name,int count)throws Exception{for(Method m:owner.getClass().getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
    Object call(Object owner,String name,Object... args)throws Exception{return method(owner,name,args.length).invoke(owner,args);}
    Object singleton(String name)throws Exception{return loader.loadClass(BASE+name).getField("INSTANCE").get(null);}
    int number(Object object,String name)throws Exception{return ((Number)field(object,name)).intValue();}
    int get(Object object,String name)throws Exception{return ((Number)call(object,name)).intValue();}
    byte[] bytes(InputStream source)throws Exception{try(InputStream in=source;ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] buffer=new byte[16384];int n;while((n=in.read(buffer))!=-1)out.write(buffer,0,n);return out.toByteArray();}}
    String hash(byte[] data)throws Exception{StringBuilder out=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(data))out.append(String.format(Locale.ROOT,"%02x",b&255));return out.toString();}
    void write(Bitmap image,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(new File(folder,name+".png"))){check(image.compress(Bitmap.CompressFormat.PNG,100,out),"Write image "+name);}}
    static int u(byte[] data,int at){return data[at]&255;}
    static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    static long word(byte[] data,int at){return (half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
    static final class Fixture {String id,role;JSONObject expected;Map<Long,byte[]> regions=new LinkedHashMap<>();byte[] png;}
    byte[] checked(ZipFile zip,String path,JSONObject files)throws Exception{JSONObject row=files.getJSONObject(path);ZipEntry entry=zip.getEntry(path);check(entry!=null,"Fixture entry "+path);byte[] raw=bytes(zip.getInputStream(entry));check(raw.length==row.getLong("bytes")&&hash(raw).equals(row.getString("sha256")),"Original source hash "+path);return raw;}
    void load(File path)throws Exception{
        try(ZipFile zip=new ZipFile(path)){JSONObject manifest=new JSONObject(new String(bytes(zip.getInputStream(zip.getEntry("manifest.json"))),StandardCharsets.UTF_8));
            check(GAME.equals(manifest.getString("gameId"))&&manifest.getInt("schema")==1,"Monomyth fixture schema");check(ROM_SHA.equals(manifest.getString("sourceRomSha256")),"Exact supplied v1.0 ROM");JSONObject files=manifest.getJSONObject("files");rom=checked(zip,"rom.bin",files);check(hash(rom).equals(ROM_SHA),"ROM payload SHA256");
            oracleRecords=checked(zip,"codec/records.bin",files);oracleExpected=new String(checked(zip,"codec/expected.tsv",files),StandardCharsets.UTF_8);checked(zip,"codec/oracle.json",files);
            coatInputs=checked(zip,"coats/inputs.bin",files);coatOutputs=checked(zip,"coats/outputs.bin",files);coatRules=checked(zip,"coats/coats.bin",files);coatRows=new String(checked(zip,"coats/palettes.tsv",files),StandardCharsets.UTF_8);colorRows=new String(checked(zip,"coats/colors.tsv",files),StandardCharsets.UTF_8);checked(zip,"coats/oracle.json",files);
            JSONArray rows=manifest.getJSONArray("cases");String[] regions={"ewram","iwram","io","palette","vram","oam"};long[] bases={0x02000000L,0x03000000L,0x04000000L,0x05000000L,0x06000000L,0x07000000L};
            for(int i=0;i<rows.length();i++){JSONObject row=rows.getJSONObject(i);Fixture f=new Fixture();f.id=row.getString("id");f.role=row.getString("role");f.expected=row.getJSONObject("expected");JSONObject paths=row.getJSONObject("files");for(int r=0;r<regions.length;r++)f.regions.put(bases[r],checked(zip,paths.getString(regions[r]),files));f.png=checked(zip,paths.getString("png"),files);fixtures.put(f.id,f);}
            proof.put("fixtureZipSha256",hash(bytes(new FileInputStream(path)))).put("sourceRomSha256",ROM_SHA).put("nativeCases",rows.length());
            File manifestCopy=new File(folder,"fixture-manifest.json");try(FileOutputStream out=new FileOutputStream(manifestCopy)){out.write(manifest.toString(2).getBytes(StandardCharsets.UTF_8));}
        }
    }
    /** Only this private alternate UDP port is used by the injected production clients. */
    public final class Memory implements AutoCloseable {
        final DatagramSocket socket;final Thread thread;volatile Fixture fixture;volatile boolean running=true,unavailable;
        volatile int reads,writes,unmapped;volatile Throwable failure;
        Memory()throws Exception{socket=new DatagramSocket(0,InetAddress.getByName("127.0.0.1"));socket.setSoTimeout(300);thread=new Thread(this::serve,"Monomyth native fixture UDP");thread.start();}
        public byte[] read(long address,int count){
            if(count<0||count>16384)return null;if(unavailable)return null;
            if(address>=0x08000000L&&address+count<=0x0e000000L){int offset=(int)((address-0x08000000L)%0x02000000L);if(offset+count<=rom.length)return Arrays.copyOfRange(rom,offset,offset+count);}
            Fixture current=fixture;if(current==null)return null;
            for(Map.Entry<Long,byte[]> region:current.regions.entrySet()){long offset=address-region.getKey();if(offset>=0&&offset+count<=region.getValue().length)return Arrays.copyOfRange(region.getValue(),(int)offset,(int)offset+count);}
            return null;
        }
        void serve(){byte[] packetBytes=new byte[65507];char[] hex="0123456789ABCDEF".toCharArray();while(running)try{
            DatagramPacket packet=new DatagramPacket(packetBytes,packetBytes.length);socket.receive(packet);String text=new String(packet.getData(),packet.getOffset(),packet.getLength(),StandardCharsets.US_ASCII).trim();
            for(String command:text.split("\\r?\\n")){String[] fields=command.trim().split("\\s+");if(fields.length!=3||!fields[0].equals("READ_CORE_MEMORY")){writes++;continue;}
                long address=Long.parseLong(fields[1].replace("0x",""),16);int count=Integer.parseInt(fields[2]);byte[] value=read(address,count);reads++;
                StringBuilder answer=new StringBuilder(count*3+40).append("READ_CORE_MEMORY ").append(Long.toHexString(address));
                if(value==null){unmapped++;answer.append(" -1");}else for(byte b:value)answer.append(' ').append(hex[(b&255)>>>4]).append(hex[b&15]);answer.append('\n');byte[] response=answer.toString().getBytes(StandardCharsets.US_ASCII);socket.send(new DatagramPacket(response,response.length,packet.getSocketAddress()));
            }
        }catch(SocketTimeoutException idle){}catch(Throwable error){if(running)failure=error;}}
        public void close(){running=false;socket.close();try{thread.join(1000);}catch(InterruptedException ignored){Thread.currentThread().interrupt();}}
    }
    Object newClient()throws Exception {Class<?> space=loader.loadClass(BASE+"emulation.RetroArchMemoryAddressSpace");return clientType.getConstructor(int.class,space).newInstance(server.socket.getLocalPort(),space.getField("SYSTEM_MEMORY").get(null));}
    void requestWorkerStop(Object tracker)throws Exception{for(String name:new String[]{"worker","locationWorker"})((ScheduledExecutorService)field(tracker,name)).shutdownNow();}
    void stopWorkers(Object tracker)throws Exception{requestWorkerStop(tracker);for(String name:new String[]{"worker","locationWorker"}){ScheduledExecutorService executor=(ScheduledExecutorService)field(tracker,name);check(executor.awaitTermination(4,TimeUnit.SECONDS),"Unattached tracker scheduler stopped "+name);}main(()->{});}
    void forget(String type,String mapName,Object key)throws Exception{Field f=loader.loadClass(BASE+"ui."+type).getDeclaredField(mapName);f.setAccessible(true);Map<?,?> cache=(Map<?,?>)f.get(null);synchronized(cache){cache.remove(key);}}
    void resetReplay(Object tracker)throws Exception{
        // The production constructor schedules immediately. Await both executors and drain
        // posted callbacks before clearing only this new, unattached test instance.
        for(String name:new String[]{"location","rawLocation","mapBitmap","objectLayerBitmap","playerBitmap","loadedDataMap","loadedMapPath","loadedObjectLayerPath","mapPaletteRefs","liveMapPaletteSignature","flags","caughtSnapshot","encounterSurface","lastKnownObjectMap"})set(tracker,name,null);
        for(String name:new String[]{"mapSprites","mapObjects","mapItems","unclaimedMapItems","party","battleOpponents","pendingBattleOpponents","encounters","lastCenteredPlayer"})set(tracker,name,Collections.emptyList());
        set(tracker,"lastKnownObjectPositions",Collections.emptyMap());set(tracker,"badges",new boolean[8]);
        for(String name:new String[]{"gameplayStarted","overworldPlayerDetected","panning"})set(tracker,name,false);
        for(String name:new String[]{"pendingBattleConfirmations","pollsWithoutPlayer","battleVisualMisses","selectedOpponent","objectLayerLeft","objectLayerTop"})set(tracker,name,0);
        set(tracker,"pollNumber",0L);set(tracker,"mapPanX",0f);set(tracker,"mapPanY",0f);set(tracker,"mapZoom",1f);set(tracker,"message","Start Pokémon Monomyth and enable Network Commands.");
        Class<?> function=loader.loadClass("kotlin.jvm.functions.Function1");Object unit=loader.loadClass("kotlin.Unit").getField("INSTANCE").get(null);
        set(tracker,"shinyStarterPoller",java.lang.reflect.Proxy.newProxyInstance(loader,new Class<?>[]{function},(proxy,method,args)->method.getName().equals("invoke")?unit:null));
        Object scene=field(tracker,"sceneReader");forget("MonomythNativeMotion","STATES",tracker);forget("MonomythPortrait","SETTINGS",tracker);forget("MonomythMapLayers","MAPS",tracker);forget("MonomythActorScene","LAST",scene);
        proof.put("privateReplaySetup","Both private View executors terminated; main callbacks drained; only this View and its per-instance caches reset before fake UDP injection and attachment");
    }
    void inject(Object target,Object client,Set<Object> visited,int depth)throws Exception{
        if(target==null||depth>3||visited.contains(target))return;visited.add(target);
        for(Field f:target.getClass().getDeclaredFields()){if(Modifier.isStatic(f.getModifiers()))continue;f.setAccessible(true);Object value=f.get(target);
            if(f.getType()==clientType){if(value!=null&&value!=client)try{call(value,"close");}catch(Exception ignored){}f.set(target,client);}
            else if(value!=null&&value.getClass().getName().startsWith(BASE)&&f.getName().toLowerCase(Locale.ROOT).contains("reader"))inject(value,client,visited,depth+1);
        }
    }
    void oracle()throws Exception{
        Class<?> codec=loader.loadClass(BASE+"ui.MonomythPokemonCodec");String[] rows=oracleExpected.trim().split("\\r?\\n");check(oracleRecords.length==rows.length*100,"Native oracle length");
        for(int n=0;n<rows.length;n++){byte[] raw=Arrays.copyOfRange(oracleRecords,n*100,n*100+100);Object record=codec.getMethod("decode",byte[].class).invoke(null,(Object)raw);check(record!=null,"Shipped codec accepts native record "+n);int species=number(record,"species");Object d=codec.getMethod("details",byte[].class,int.class).invoke(null,raw,species);List<Integer> actual=new ArrayList<>();
            for(int v:new int[]{species,number(record,"level"),number(record,"hp"),number(record,"maxHp"),half(raw,90),half(raw,92),half(raw,94),half(raw,96),half(raw,98),number(d,"heldItem"),number(d,"experience"),number(d,"friendship"),number(d,"ball"),number(record,"coat"),number(d,"abilitySlot"),(Boolean)field(d,"egg")?1:0})actual.add(v);
            for(String name:new String[]{"moves","pp","evs","ivs"})for(int v:(int[])field(d,name))actual.add(v);actual.add((Boolean)field(record,"shiny")?1:0);String[] expected=rows[n].split("\\t");check(actual.size()==expected.length,"Native field vector size");for(int i=0;i<actual.size();i++)check(actual.get(i)==Integer.parseInt(expected[i]),"Native getter "+n+" field "+i);raw[32]^=1;check(codec.getMethod("decode",byte[].class).invoke(null,(Object)raw)==null,"Corrupt checksum rejected "+n);
        }
        proof.put("nativeOracleRecords",rows.length).put("nativeGetterFieldsPerRecord",37).put("nativeChecksumCorruptionRejected",true);
    }
    void nativeIdentity()throws Exception {
        Class<?> codec=loader.loadClass(BASE+"ui.MonomythPokemonCodec"),party=loader.loadClass(BASE+"games.gba.Gen3PartyReader$PartyPokemon"),opponent=loader.loadClass(BASE+"games.gba.Gen3BattleOpponent");byte[] ew=fixtures.get("battle").regions.get(0x02000000L),a=Arrays.copyOfRange(ew,0x25b60,0x25b60+100),b=Arrays.copyOfRange(ew,0x25b60+300,0x25b60+400);
        Object first=codec.getMethod("inspect",byte[].class).invoke(null,(Object)a),second=codec.getMethod("inspect",byte[].class).invoke(null,(Object)b);check(first!=null&&second!=null&&!first.equals(second),"Same-species individual coat snapshots remain distinct");Object copy=party.getMethod("copy",int.class,boolean.class).invoke(first,94,false);check(first.equals(copy)&&Arrays.equals((byte[])field(copy,"nativeRecord"),a),"Party copy preserves native coat identity");
        Object enemy1=opponent.getConstructor(int.class,int.class,int.class,int.class,boolean.class).newInstance(94,6,3,2,false),enemy2=opponent.getConstructor(int.class,int.class,int.class,int.class,boolean.class).newInstance(94,6,3,2,false);check(enemy1.equals(enemy2),"Other-game opponent equality unchanged without native records");set(enemy1,"nativeRecord",a);set(enemy2,"nativeRecord",b);check(!enemy1.equals(enemy2),"Same-species enemy coat changes remain distinct");Object enemyCopy=opponent.getMethod("copy",int.class,int.class,int.class,int.class,boolean.class).invoke(enemy1,94,6,3,2,false);check(enemy1.equals(enemyCopy)&&Arrays.equals((byte[])field(enemyCopy,"nativeRecord"),a),"Enemy copy preserves native coat identity");proof.put("individualNativeCoatIdentity",true);
    }
    void coatOracle()throws Exception {
        Class<?> type=loader.loadClass(BASE+"ui.MonomythPortrait");Method adjust=type.getMethod("adjust",int.class,int.class,int.class,int.class),transform=type.getMethod("transform",byte[].class,byte[].class,int.class,long.class,long.class,int.class,int.class,boolean.class);
        int colors=0,palettes=0;for(String line:colorRows.trim().split("\\r?\\n")){String[] row=line.split("\\t");int actual=(Integer)adjust.invoke(null,Integer.parseInt(row[0]),Integer.parseInt(row[1]),Integer.parseInt(row[2]),Integer.parseInt(row[3]));check(actual==Integer.parseInt(row[4]),"Native HSL color "+colors);colors++;}
        for(String line:coatRows.trim().split("\\r?\\n")){String[] row=line.split("\\t");byte[] actual=(byte[])transform.invoke(null,Arrays.copyOfRange(coatInputs,palettes*32,palettes*32+32),coatRules,Integer.parseInt(row[0]),Long.parseLong(row[1]),Long.parseLong(row[2]),Integer.parseInt(row[3]),Integer.parseInt(row[4]),row[5].equals("1"));for(int n=0;n<32;n++)check(actual[n]==coatOutputs[palettes*32+n],"Native coat palette "+palettes+" byte "+n);palettes++;}
        proof.put("nativeHslColors",colors).put("nativeCoatPalettes",palettes).put("nativeCoatMismatches",0);
    }
    byte[] own(String path)throws Exception {return bytes((InputStream)loader.loadClass(BASE+"ui.GameAssetOpener").getMethod("open",android.content.res.AssetManager.class,String.class).invoke(null,context.getAssets(),"games/"+GAME+"/"+path));}
    void battlePalettes(Object view,Fixture fixture)throws Exception {
        Class<?> type=loader.loadClass(BASE+"ui.MonomythPortrait"),codec=loader.loadClass(BASE+"ui.MonomythPokemonCodec");byte[] ew=fixture.regions.get(0x02000000L),pal=fixture.regions.get(0x05000000L);int matched=0;
        for(int at:new int[]{0x25908,0x25b60,0x25b60+300}){byte[] raw=Arrays.copyOfRange(ew,at,at+100);Object record=codec.getMethod("decode",byte[].class).invoke(null,(Object)raw);check(record!=null,"Natural battle coat record");int species=number(record,"species"),coat=number(record,"coat"),extra=number(record,"extra");long pid=((Number)field(record,"personality")).longValue(),ot=((Number)field(record,"otId")).longValue();boolean shiny=(Boolean)field(record,"shiny");
            byte[] base=own("native/creatures/"+species+(shiny?"-shiny.pal":"-normal.pal"));byte[] transformed=(byte[])type.getMethod("transform",byte[].class,byte[].class,int.class,long.class,long.class,int.class,int.class,boolean.class).invoke(null,base,coatRules,species,ot,pid,coat,extra,true);int bank=-1;
            for(int b=0;b<16;b++){boolean same=true;for(int n=2;n<32;n++)if(transformed[n]!=pal[512+b*32+n])same=false;if(same){check(bank<0,"Native creature palette bank unique");bank=b;}}
            check(bank>=0,"Exact natural native OBJ coat palette species "+species);if(at==0x25908)check(bank==0&&extra==1,"Natural starter field93 and OBJ palette");if(at==0x25b60)check(bank==1&&extra==0,"Natural enemy variation and OBJ palette");
            Bitmap portrait=(Bitmap)type.getMethod("render",Context.class,int.class,long.class,long.class,int.class,int.class,boolean.class,boolean.class).invoke(null,context,species,ot,pid,coat,extra,true,at==0x25908);byte[] indexed=own("native/creatures/"+species+(at==0x25908?"-back.bin":"-front.bin"));int colored=0;
            for(int y=0;y<64;y++)for(int x=0;x<64;x++){int offset=((y>>>3)*8+(x>>>3))*32+(y&7)*4+((x&7)>>>1),index=(indexed[offset]>>>((x&1)*4))&15,color=portrait.getPixel(x,y);if(index==0){check(Color.alpha(color)==0,"Native transparent creature pixel");continue;}int expected=half(pal,512+bank*32+index*2);check((Color.red(color)>>3)==(expected&31)&&(Color.green(color)>>3)==((expected>>>5)&31)&&(Color.blue(color)>>3)==((expected>>>10)&31),"Rendered individual coat channels");colored++;}
            check(colored>200,"Native creature portrait opaque coverage");matched++;
        }proof.put("naturalBattleCoatPalettes",matched).put("naturalBattleCoatMismatches",0);
    }
    void background(Object view,Fixture fixture,int display)throws Exception {
        Bitmap map=(Bitmap)field(view,"mapBitmap"),nativeFrame=BitmapFactory.decodeByteArray(fixture.png,0,fixture.png.length);check(map!=null,"Production map background exists");JSONArray offset=fixture.expected.getJSONArray("screenOffset");int ox=offset.getInt(0),oy=offset.getInt(1);byte[] oam=fixture.regions.get(0x07000000L),vram=fixture.regions.get(0x06000000L);boolean[] actor=new boolean[240*160];
        int[][][] sizes={{{8,8},{16,16},{32,32},{64,64}},{{16,8},{32,8},{32,16},{64,32}},{{8,16},{8,32},{16,32},{32,64}}};
        for(int at=0;at<1024;at+=8){int a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4),shape=a0>>>14;if((a0&0x300)==0x200||shape==3||(a0&0x2000)!=0)continue;check((a0&0x100)==0,"Native background fixture has no affine mask ambiguity");int w=sizes[shape][a1>>>14][0],h=sizes[shape][a1>>>14][1],xx=a1&511,yy=a0&255;if(xx>=256)xx-=512;if(yy>=160)yy-=256;
            for(int y=0;y<h;y++)for(int x=0;x<w;x++){int sx=(a1&0x1000)!=0?w-1-x:x,sy=(a1&0x2000)!=0?h-1-y:y,address=0x10000+(a2&1023)*32+((sy>>>3)*(w>>>3)+(sx>>>3))*32+(sy&7)*4+((sx&7)>>>1);if(address>=vram.length)continue;int index=(vram[address]>>>((sx&1)*4))&15;if(index!=0&&xx+x>=0&&xx+x<240&&yy+y>=0&&yy+y<160)actor[(yy+y)*240+xx+x]=true;}
        }
        int compared=0,mismatch=0;Bitmap expected=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);for(int y=0;y<160;y++)for(int x=0;x<240;x++){int mx=x-ox,my=y-oy,color=mx<0||my<0||mx>=map.getWidth()||my>=map.getHeight()?Color.BLACK:map.getPixel(mx,my);expected.setPixel(x,y,color);if(actor[y*240+x])continue;compared++;int actual=nativeFrame.getPixel(x,y);if((Color.red(color)>>3)!=(Color.red(actual)>>3)||(Color.green(color)>>3)!=(Color.green(actual)>>3)||(Color.blue(color)>>3)!=(Color.blue(actual)>>3))mismatch++;}
        write(expected,fixture.id+"-production-background-"+display);check(compared>35000,"Native background coverage "+fixture.id);caseProof.put(new JSONObject().put("backgroundFixture",fixture.id).put("display",display).put("nativeBackgroundPixels",compared).put("mismatchedRgb5Pixels",mismatch));check(mismatch==0,"Production native background mismatch "+fixture.id+": "+mismatch);expected.recycle();nativeFrame.recycle();
    }
    void poll(Object view,int attempts)throws Exception {for(int i=0;i<attempts;i++){call(view,"pollLocation");call(view,"pollDetails");main(()->{});}}
    void location(Object view,Fixture fixture)throws Exception{Object raw=field(view,"rawLocation");check(raw!=null,"Native raw location "+fixture.id);JSONObject e=fixture.expected;check(get(raw,"getMapGroup")==e.getInt("group")&&get(raw,"getMapNumber")==e.getInt("map"),"Native map identity "+fixture.id);check(get(raw,"getX")==e.getInt("x")&&get(raw,"getY")==e.getInt("y"),"Native tile coordinates "+fixture.id);}
    Bitmap draw(View view,int width,int height){Bitmap[] result={null};main(()->{view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);result[0]=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.draw(new Canvas(result[0]));});return result[0];}
    void helperReaders(Object view,Fixture fixture)throws Exception{
        JSONObject expected=fixture.expected;Object ram=loader.loadClass(BASE+"ui.PokemonRamReader").getConstructor(Context.class,View.class,String.class).newInstance(context,(View)view,GAME);
        List<?> party=(List<?>)call(ram,"party");check(party.size()==expected.getInt("partyCount"),"Production native party count "+fixture.id);
        JSONArray partyRows=new JSONArray();for(Object mon:party){int species=number(mon,"species");check(species>=1&&species<=404,"Own-ROM species bound");check((Boolean)field(mon,"detailsAvailable"),"Native secure details decoded");check(number(mon,"experienceAtLevel")>=0&&number(mon,"experienceNextLevel")>=number(mon,"experienceAtLevel"),"Native experience table");check(field(mon,"sprite")!=null,"Own-ROM portrait available");
            if(species==173&&number(mon,"level")==5){check(number(mon,"maxHp")==19&&number(mon,"attack")==9&&number(mon,"defense")==10&&number(mon,"speed")==12&&number(mon,"spAttack")==12&&number(mon,"spDefense")==10,"Natural Crackliss stats");check(Arrays.equals((int[])field(mon,"moves"),new int[]{132,43,35,0}),"Natural native move IDs");check(number(mon,"experienceAtLevel")==135,"Custom native level-five experience");check(number(mon,"ball")==4,"Native ball bits");check(!(Boolean)field(mon,"shiny"),"Native coat15 suppresses shiny");}
            partyRows.put(new JSONObject().put("species",species).put("name",field(mon,"name")).put("level",number(mon,"level")).put("hp",number(mon,"hp")).put("ability",field(mon,"abilityName")));
        }
        List<?> bag=(List<?>)call(ram,"bag");check(bag.size()==8,"Eight native bag pockets");JSONArray pockets=expected.getJSONArray("bag");int items=0;
        for(int p=0;p<8;p++){List<?> contents=(List<?>)field(bag.get(p),"items");JSONArray rows=pockets.getJSONArray(p);check(contents.size()==rows.length(),"Native pocket count "+p);check(field(bag.get(p),"name")!=null,"Native pocket name "+p);for(int n=0;n<contents.size();n++){Object item=contents.get(n);JSONArray row=rows.getJSONArray(n);check(number(item,"id")==row.getInt(0)&&number(item,"quantity")==row.getInt(1),"Native item and encrypted quantity");check(field(item,"name")!=null&&!String.valueOf(field(item,"name")).isEmpty(),"Own-ROM item name");items++;}}
        if(fixture.id.equals("medicine")||fixture.id.equals("pokeballs")){Object medicine=bag.get(1),balls=bag.get(2);check("Medicine".equals(field(medicine,"name")),"Native Medicine pocket label");boolean potion=false,ball=false;for(Object item:(List<?>)field(medicine,"items"))if(number(item,"id")==32){check(number(item,"quantity")==2&&"Potion".equals(field(item,"name")),"Natural Potion name and encrypted quantity2");potion=true;}for(Object item:(List<?>)field(balls,"items"))if(number(item,"id")==4){check(number(item,"quantity")==6&&"Pok\u00e9Ball".equals(field(item,"name")),"Natural PokéBall name and encrypted quantity6");ball=true;}check(potion&&ball,"Natural nonempty bag pickups match native menu");}
        boolean[] badges=(boolean[])call(field(view,"badgeReader"),"readOrNull");check(badges!=null&&badges.length==8,"Native badge flags");for(int n=0;n<8;n++)check(badges[n]==expected.getJSONArray("badges").getBoolean(n),"Native badge "+n);
        Object caught=call(field(view,"caughtReader"),"read");check(caught!=null,"Native caught plane read");Set<?> values=(Set<?>)call(caught,"getValues");Set<Integer> expectedCaught=new HashSet<>();JSONArray numbers=expected.getJSONArray("caught");for(int n=0;n<numbers.length();n++)expectedCaught.add(numbers.getInt(n));check(values.equals(expectedCaught),"Exact native caught bitset");
        List<?> opponents=(List<?>)call(field(view,"battleDexReader"),"read");check(opponents.isEmpty()==!expected.getBoolean("inBattle"),"Native battle-state gate "+fixture.id);if(expected.getBoolean("inBattle")){check(opponents.size()==2,"Native double wild battle");for(Object opponent:opponents)check(get(opponent,"getSpecies")==94&&get(opponent,"getLevel")==2&&get(opponent,"getType1")==6&&get(opponent,"getType2")==3,"Native Spinarak species/level/Bug/Poison");}
        caseProof.put(new JSONObject().put("fixture",fixture.id).put("party",partyRows).put("bagItems",items).put("pockets",8).put("caught",values.size()).put("battleOpponents",opponents.size()));
    }
    void productionFrame(Object view,Fixture fixture,int display)throws Exception {
        Bitmap bitmap=(Bitmap)field(view,"mapBitmap"),expected=BitmapFactory.decodeByteArray(fixture.png,0,fixture.png.length),actual=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);JSONArray offset=fixture.expected.getJSONArray("screenOffset");float left=offset.getInt(0),top=offset.getInt(1);Object location=field(view,"location"),sprites=field(view,"mapSprites");Canvas canvas=new Canvas(actual);canvas.drawColor(Color.BLACK);canvas.drawBitmap(bitmap,null,new android.graphics.RectF(left,top,left+bitmap.getWidth(),top+bitmap.getHeight()),null);
        main(()->{try{call(view,"drawSprites",canvas,location,sprites,left,top,1f);}catch(Exception error){throw new RuntimeException(error);}});int mismatch=0;for(int y=0;y<160;y++)for(int x=0;x<240;x++){int a=actual.getPixel(x,y),b=expected.getPixel(x,y);if((Color.red(a)>>3)!=(Color.red(b)>>3)||(Color.green(a)>>3)!=(Color.green(b)>>3)||(Color.blue(a)>>3)!=(Color.blue(b)>>3))mismatch++;}
        write(actual,fixture.id+"-production-native-frame-"+display);write(expected,fixture.id+"-native-video-"+display);caseProof.put(new JSONObject().put("fullFrameFixture",fixture.id).put("display",display).put("nativePixels",38400).put("nativeRgb5Mismatches",mismatch));check(mismatch==0,"Production drawSprites and native foreground composition "+fixture.id+": "+mismatch);actual.recycle();expected.recycle();
    }
    void nativeMotion(Object view,Fixture fixture)throws Exception {
        Class<?> motion=loader.loadClass(BASE+"ui.MonomythNativeMotion");Object location=motion.getMethod("readLocation",Object.class).invoke(null,view);check(location!=null,"Native fast location sample "+fixture.id);
        android.graphics.PointF player=(android.graphics.PointF)motion.getMethod("position",Object.class,Object.class,Object.class).invoke(null,view,null,location);check(player!=null,"Native subpixel player position "+fixture.id);float x=fixture.id.equals("held-2")?4f:fixture.id.equals("held-10")?4.125f:5.125f;
        check(Math.abs(player.x-x)<0.0001f&&Math.abs(player.y-5f)<0.0001f,"Exact native held movement pixels "+fixture.id+" "+player.x+","+player.y);caseProof.put(new JSONObject().put("motionFixture",fixture.id).put("nativeX",player.x).put("nativeY",player.y).put("noExtrapolation",true));
    }
    void nativeActors(Object view,Fixture fixture)throws Exception {
        List<?> sprites=(List<?>)field(view,"mapSprites");byte[] ew=fixture.regions.get(0x02000000L),vram=fixture.regions.get(0x06000000L),pal=fixture.regions.get(0x05000000L);JSONArray actors=fixture.expected.getJSONArray("actors");int matched=0,offscreen=0,pixels=0;
        for(int n=0;n<actors.length();n++){JSONObject nativeActor=actors.getJSONObject(n);if(nativeActor.getBoolean("invisible"))continue;Object actor=null;for(Object candidate:sprites)if(get(candidate,"getLocalId")==nativeActor.getInt("localId")&&get(candidate,"getGraphicsId")==nativeActor.getInt("graphics")){actor=candidate;break;}check(actor!=null,"Full native actor retained "+nativeActor.getInt("localId"));matched++;
            check(get(actor,"getMapX")==nativeActor.getInt("x")&&get(actor,"getMapY")==nativeActor.getInt("y"),"Full native actor map coordinates");if(nativeActor.getBoolean("offscreen"))offscreen++;
            Bitmap glyph=(Bitmap)call(actor,"getBitmap");check(glyph!=null,"Native indexed animation frame available");int at=0x214d0+nativeActor.getInt("spriteId")*68,a0=half(ew,at),a1=half(ew,at+2),a2=half(ew,at+4),w=glyph.getWidth(),h=glyph.getHeight(),bank=(a2>>>12)&15;
            for(int y=0;y<h;y++)for(int x=0;x<w;x++){int sx=(a1&0x1000)!=0?w-1-x:x,sy=(a1&0x2000)!=0?h-1-y:y,pos=0x10000+(a2&1023)*32+((sy>>>3)*(w>>>3)+(sx>>>3))*32+(sy&7)*4+((sx&7)>>>1),index=(vram[pos]>>>((sx&1)*4))&15,color=glyph.getPixel(x,y);if(index==0){check(Color.alpha(color)==0,"Native actor transparent index");continue;}int expected=half(pal,512+bank*32+index*2);check((Color.red(color)>>3)==(expected&31)&&(Color.green(color)>>3)==((expected>>>5)&31)&&(Color.blue(color)>>3)==((expected>>>10)&31),"Native actor frame and palette pixels "+nativeActor.getInt("localId"));pixels++;}
        }
        check(matched==actors.length(),"All natural active visible actors retained");if(fixture.id.equals("outside")){Class<?> motion=loader.loadClass(BASE+"ui.MonomythNativeMotion");Object nativeLocation=motion.getMethod("readLocation",Object.class).invoke(null,view);for(Object actor:sprites)if(get(actor,"getLocalId")==5){android.graphics.PointF position=(android.graphics.PointF)motion.getMethod("position",Object.class,Object.class,Object.class).invoke(null,view,actor,nativeLocation);check(position!=null&&Math.abs(position.x-32f)<0.0001f&&Math.abs(position.y-31f)<0.0001f,"Exact native offscreen actor fast position");}}if(fixture.id.equals("outside"))check(offscreen>0,"Actual offscreen town NPC retained");caseProof.put(new JSONObject().put("actorFixture",fixture.id).put("actors",matched).put("offscreenActors",offscreen).put("nativeOpaquePixels",pixels).put("nativeFrameMismatches",0));
    }
    void npc(Object view,Fixture fixture,int display)throws Exception{
        List<?> sprites=(List<?>)field(view,"mapSprites");JSONArray nativeActors=fixture.expected.getJSONArray("actors");int matched=0;Object mother=null;
        for(int n=0;n<nativeActors.length();n++){JSONObject actor=nativeActors.getJSONObject(n);if(actor.getBoolean("player"))continue;for(Object sprite:sprites)if(get(sprite,"getLocalId")==actor.getInt("localId")){check(get(sprite,"getMapX")==actor.getInt("x")&&get(sprite,"getMapY")==actor.getInt("y"),"Native NPC coordinates");check(get(sprite,"getGraphicsId")==actor.getInt("graphics"),"Native NPC graphics ID");if(actor.getInt("x")==8&&actor.getInt("y")==7)mother=sprite;matched++;break;}}
        check(matched>0&&mother!=null,"Native Mother NPC rendered at8,7");int slot=get(mother,"getLiveOamSlot");check(slot>=0&&slot<128,"NPC uses actual native OAM frame");byte[] oam=fixture.regions.get(0x07000000L);Object scene=field(view,"sceneReader");Bitmap glyph=(Bitmap)call(mother,"getBitmap");check(glyph!=null,"Production NPC animation frame decoded");
        int x=half(oam,slot*8+2)&511,y=half(oam,slot*8)&255;if(x>=256)x-=512;if(y>=160)y-=256;Bitmap video=BitmapFactory.decodeByteArray(fixture.png,0,fixture.png.length);int pixels=0,mismatches=0;
        for(int yy=0;yy<glyph.getHeight();yy++)for(int xx=0;xx<glyph.getWidth();xx++){int color=glyph.getPixel(xx,yy);if(Color.alpha(color)==0||x+xx<0||y+yy<0||x+xx>=240||y+yy>=160)continue;pixels++;int nativeColor=video.getPixel(x+xx,y+yy);if((Color.red(color)>>3)!=(Color.red(nativeColor)>>3)||(Color.green(color)>>3)!=(Color.green(nativeColor)>>3)||(Color.blue(color)>>3)!=(Color.blue(nativeColor)>>3))mismatches++;}
        write(glyph,"mother-native-frame-"+display);write(video,"mother-reference-"+display);check(pixels>=100,"NPC opaque native pixels compared");proof.put("npcOpaquePixels",pixels).put("npcRgb5Mismatches",mismatches).put("npcComparison","Exact native 5-bit channels; mGBA PNG RGB565 green expansion is quantized back to its original 5-bit source");check(mismatches==0,"NPC sprite matches actual native video, mismatches="+mismatches);
    }
    void screen(int display)throws Exception{
        Intent intent=new Intent().setClassName(context.getPackageName(),BASE+"MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());check(activity.getDisplay().getDisplayId()==display,"Real Thor display "+display);
        Object config=call(singleton("games.generic.FireRedGameConfigs"),"find",GAME);check(config!=null,"Monomyth-specific config");View[] made={null};main(()->{try{made[0]=(View)viewType.getConstructor(Context.class,configType).newInstance(activity,config);requestWorkerStop(made[0]);made[0].setVisibility(View.INVISIBLE);}catch(Exception error){throw new RuntimeException(error);}});View view=made[0];stopWorkers(view);Object client=newClient();inject(view,client,Collections.newSetFromMap(new IdentityHashMap<>()),0);main(()->{try{resetReplay(view);}catch(Exception error){throw new RuntimeException(error);}});
        FrameLayout[] frame={null};TextView[] readiness={null};main(()->{frame[0]=new FrameLayout(activity);frame[0].addView(view,new FrameLayout.LayoutParams(-1,-1));readiness[0]=new TextView(activity);readiness[0].setText("Waiting for a walkable area...");frame[0].addView(readiness[0]);activity.setContentView(frame[0]);view.setVisibility(View.VISIBLE);try{loader.loadClass(BASE+"ui.MonomythTrackerConfig").getMethod("configureReadiness",View.class,TextView.class).invoke(null,view,readiness[0]);}catch(Exception error){throw new RuntimeException(error);}});
        android.util.DisplayMetrics metrics=new android.util.DisplayMetrics();activity.getDisplay().getRealMetrics(metrics);int width=metrics.widthPixels,height=metrics.heightPixels;
        try{
            server.fixture=fixtures.get("initial");check(!(Boolean)call(view,"hasDetectedGame"),"Initial tracker waits for native gameplay");Bitmap waiting=draw(view,width,height);write(waiting,"waiting-screen-"+display);check(Color.red(waiting.getPixel(0,height/2))==0&&Color.green(waiting.getPixel(0,height/2))==0&&Color.blue(waiting.getPixel(0,height/2))==0,"Artwork black side fill");waiting.recycle();
            server.fixture=fixtures.get("opening");poll(view,5);location(view,server.fixture);background(view,server.fixture,display);productionFrame(view,server.fixture,display);check((Boolean)call(view,"hasDetectedGame"),"Native first field detected");check(field(view,"mapBitmap")!=null,"Own native map loaded");main(()->readiness[0].setVisibility(View.GONE));Bitmap opening=draw(view,width,height);write(opening,"opening-screen-"+display);opening.recycle();
            int lastX=-1;for(String id:new String[]{"held-2","held-10","held-26"}){Fixture held=fixtures.get(id);server.fixture=held;check((held.expected.getInt("heldKeys")&0xf0)!=0,"Fixture controls held "+id);poll(view,2);location(view,held);nativeMotion(view,held);int x=get(field(view,"location"),"getX");check(x>lastX,"Production map advances while controls stay held");lastX=x;}
            Bitmap retained=(Bitmap)field(view,"mapBitmap");Object retainedLocation=field(view,"location");server.unavailable=true;call(view,"pollLocation");check(field(view,"mapBitmap")==retained&&field(view,"location")==retainedLocation,"Unavailable transition retains last map");server.unavailable=false;
            server.fixture=fixtures.get("next-room");poll(view,5);location(view,server.fixture);background(view,server.fixture,display);productionFrame(view,server.fixture,display);check(field(view,"mapBitmap")!=retained,"Next native map replaces old bitmap");Bitmap downstairs=draw(view,width,height);write(downstairs,"downstairs-screen-"+display);downstairs.recycle();
            server.fixture=fixtures.get("mother");poll(view,5);location(view,server.fixture);background(view,server.fixture,display);productionFrame(view,server.fixture,display);nativeActors(view,server.fixture);npc(view,server.fixture,display);Bitmap withNpc=draw(view,width,height);write(withNpc,"mother-screen-"+display);withNpc.recycle();
            server.fixture=fixtures.get("outside");poll(view,5);location(view,server.fixture);nativeActors(view,server.fixture);Bitmap town=draw(view,width,height);write(town,"town-offscreen-npcs-"+display);town.recycle();
            server.fixture=fixtures.get("starter");set(view,"pollNumber",24L);poll(view,5);helperReaders(view,server.fixture);Bitmap starter=draw(view,width,height);write(starter,"starter-screen-"+display);starter.recycle();
            server.fixture=fixtures.get("battle");helperReaders(view,server.fixture);battlePalettes(view,server.fixture);poll(view,5);check(!((List<?>)field(view,"battleOpponents")).isEmpty(),"Production battle panel recognizes actual double battle");Bitmap battle=draw(view,width,height);write(battle,"battle-screen-"+display);battle.recycle();
            server.fixture=fixtures.get("bag");helperReaders(view,server.fixture);poll(view,5);location(view,server.fixture);check(((List<?>)call(field(view,"battleDexReader"),"read")).isEmpty(),"Stale battle records rejected after returning to field");Bitmap after=draw(view,width,height);write(after,"after-battle-screen-"+display);after.recycle();
            for(String id:new String[]{"medicine","pokeballs"}){server.fixture=fixtures.get(id);helperReaders(view,server.fixture);}
            displayProof.put(new JSONObject().put("display",display).put("width",width).put("height",height).put("heldSamples",3).put("mapTransition",true).put("nativeNpc",true).put("partyBagDexBattle",true).put("passed",true));
        }finally{main(activity::finish);activity=null;try{call(client,"close");}catch(Exception ignored){}}
    }
    @Override public void onCreate(Bundle args){this.args=args;super.onCreate(args);start();}
    @Override public void onStart(){Bundle result=new Bundle();int status=Activity.RESULT_CANCELED;try{
        context=getTargetContext();loader=context.getClassLoader();replayPreferences=context.getSharedPreferences("pixelnavigator_settings",0);replayShinySetting=replayPreferences.getAll().get("game.pokemon_monomyth.force_shiny_starter");replayPreferences.edit().putBoolean("game.pokemon_monomyth.force_shiny_starter",false).commit();folder=new File(context.getExternalFilesDir(null),"monomyth-native-audit");check(folder.isDirectory()||folder.mkdirs(),"Private audit folder");loader.loadClass(BASE+"ui.GameAssetOpener").getMethod("initialize",Context.class).invoke(null,context);
        viewType=loader.loadClass(BASE+"games.generic.FireRedTrackingView");configType=loader.loadClass(BASE+"games.generic.FireRedGameConfig");clientType=loader.loadClass(BASE+"emulation.RetroArchMemoryClient");load(new File(args.getString("fixtureZip",new File(context.getExternalCacheDir(),"monomyth-native-fixtures.zip").getAbsolutePath())));oracle();nativeIdentity();coatOracle();server=new Memory();server.fixture=fixtures.get("initial");
        screen(0);screen(4);check(server.failure==null,"Private UDP responder healthy");check(server.writes==0,"Production tracker issues no write/action commands");proof.put("passed",true).put("udpReads",server.reads).put("unmappedReads",server.unmapped).put("writeCommands",server.writes).put("displays",displayProof).put("cases",caseProof).put("checks",checks);status=Activity.RESULT_OK;result.putString("stream","PASS Monomyth native production replay: "+checks+" checks on both Thor screens\n");
    }catch(Throwable error){try{proof.put("passed",false).put("checks",checks).put("error",android.util.Log.getStackTraceString(error)).put("displays",displayProof).put("cases",caseProof);}catch(Exception ignored){}result.putString("stream","FAIL Monomyth native after "+checks+" checks: "+android.util.Log.getStackTraceString(error));}
    finally{if(replayPreferences!=null){android.content.SharedPreferences.Editor edit=replayPreferences.edit();if(replayShinySetting==null)edit.remove("game.pokemon_monomyth.force_shiny_starter");else edit.putBoolean("game.pokemon_monomyth.force_shiny_starter",(Boolean)replayShinySetting);edit.commit();}if(server!=null)server.close();if(activity!=null)try{main(activity::finish);}catch(Exception ignored){}try(FileOutputStream out=new FileOutputStream(new File(folder,"report.json"))){out.write(proof.toString(2).getBytes(StandardCharsets.UTF_8));}catch(Exception ignored){}finish(status,result);}}
}
