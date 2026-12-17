import android.content.*;
import android.graphics.*;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/** Local APK checks with copied party data and isolated preferences. No game writes. */
public class UnboundLanguageProbe {
 static final String UI="com.chimeragaming.pixelnavigator.ui.";
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static Object call(Object value,String method)throws Exception{return value.getClass().getMethod(method).invoke(value);}
 public static class SignatureMemory {
  boolean french=true;
  public byte[] read(long address,int length){
   check(address==0x0966a997L && length==11,"Unexpected signature read");
   byte[] bytes=new byte[11];Arrays.fill(bytes,(byte)255);
   String name=french?"Bulbizarre":"Bulbasaur";
   for(int i=0;i<name.length();i++){char c=name.charAt(i);bytes[i]=(byte)(Character.isUpperCase(c)?0xbb+c-'A':0xd5+c-'a');}
   return bytes;
  }
 }
 static Set<String> labels(View view){Set<String> result=new HashSet<>();collect(view,result);return result;}
 static void collect(View view,Set<String> result){if(view.getVisibility()!=View.VISIBLE)return;if(view instanceof TextView){TextView text=(TextView)view;result.add(text.getText().toString());if(text.getHint()!=null)result.add(text.getHint().toString());}if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++)collect(((ViewGroup)view).getChildAt(i),result);}
 static <T> T find(View view,Class<T> type){if(type.isInstance(view))return type.cast(view);if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++){T found=find(((ViewGroup)view).getChildAt(i),type);if(found!=null)return found;}return null;}
 static void reopen(View view)throws Exception{view.setVisibility(View.GONE);view.setVisibility(View.VISIBLE);Method changed=view.getClass().getDeclaredMethod("onVisibilityChanged",View.class,int.class);changed.setAccessible(true);changed.invoke(view,view,View.VISIBLE);}
 static void render(View view,int width,String name)throws Exception{
  int panel=width==1240?1050:1690;
  view.measure(View.MeasureSpec.makeMeasureSpec(panel,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(900,View.MeasureSpec.EXACTLY));view.layout(0,0,panel,900);
  Bitmap image=Bitmap.createBitmap(panel,900,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));
  try(FileOutputStream output=new FileOutputStream("/data/local/tmp/unbound-language-"+name+"-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,output);}image.recycle();
 }
 public static void main(String[] args){try{run(args);System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}}
 static void run(String[] args)throws Exception{
  Context base=UnboundObjectsProbe.context(args[0]);Context context=new RomVersionsProbe.MemoryContext(base,base.getAssets()){
   @Override public Context getApplicationContext(){return this;}
   @Override public File getFilesDir(){File f=new File("/data/local/tmp/unbound-language-files");f.mkdirs();return f;}
   @Override public File getCacheDir(){File f=new File("/data/local/tmp/unbound-language-cache");f.mkdirs();return f;}
  };
  Field mainLooper=android.os.Looper.class.getDeclaredField("sMainLooper");mainLooper.setAccessible(true);mainLooper.set(null,android.os.Looper.myLooper());
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  android.app.Application application=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,context);
  Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,application);Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
  Context shell=context;while(shell instanceof ContextWrapper)shell=((ContextWrapper)shell).getBaseContext();
  Field opPackage=shell.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(shell,"com.android.shell");
  Field attribution=shell.getClass().getDeclaredField("mAttributionSource");attribution.setAccessible(true);attribution.set(shell,new AttributionSource.Builder(2000).setPackageName("com.android.shell").build());
  Field systemContext=thread.getDeclaredField("mSystemContext");systemContext.setAccessible(true);systemContext.set(system,shell);
  Method activityService=android.app.ActivityManager.class.getDeclaredMethod("getService");activityService.setAccessible(true);Object manager=activityService.invoke(null);
  Method externalProvider=manager.getClass().getMethod("getContentProviderExternal",String.class,int.class,android.os.IBinder.class,String.class);externalProvider.setAccessible(true);
  Object provider=externalProvider.invoke(manager,"settings",0,new android.os.Binder(),"unbound-language-probe");Field providerField=provider.getClass().getField("provider");
  for(Class<?> settings:new Class<?>[]{android.provider.Settings.Global.class,android.provider.Settings.System.class,android.provider.Settings.Secure.class,Class.forName("android.provider.Settings$Config")}){
   Field cacheField=settings.getDeclaredField("sNameValueCache");cacheField.setAccessible(true);Object cache=cacheField.get(null);Field holderField=cache.getClass().getDeclaredField("mProviderHolder");holderField.setAccessible(true);Object holder=holderField.get(cache);Field contentProvider=holder.getClass().getDeclaredField("mContentProvider");contentProvider.setAccessible(true);contentProvider.set(holder,providerField.get(provider));
  }
  Field namespaces=Class.forName("android.provider.DeviceConfig").getDeclaredField("sNamespaces");namespaces.setAccessible(true);
  ((Map)namespaces.get(null)).put("widget",new android.util.Pair<>(null,1));
  ((Map)namespaces.get(null)).put("widget__listview",new android.util.Pair<>(null,1));
  for(Class<?> type:new Class<?>[]{Class.forName("android.provider.DeviceConfig"),AbsListView.class})for(Field field:type.getDeclaredFields())if(field.getType()==String.class && Modifier.isStatic(field.getModifiers())){field.setAccessible(true);((Map)namespaces.get(null)).put(field.get(null),new android.util.Pair<>(null,1));}
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object game=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"pokemon_unbound");
  Class<?> names=Class.forName(UI+"UnboundNames");context.getSharedPreferences("pixelnavigator_roms",0).edit().putString("pokemon_unbound.source_name","Pokemon Unbound (v2.1.1.1).gba").apply();
  names.getMethod("initialize",Context.class,Object.class).invoke(null,context,game);
  check(names.getMethod("speciesName",int.class,String.class).invoke(null,398,"Beldum").equals("Beldum"),"English species changed");
  SignatureMemory signature=new SignatureMemory();names.getMethod("refresh",Context.class,Object.class).invoke(null,context,signature);
  check(names.getMethod("speciesName",int.class,String.class).invoke(null,398,"Beldum").equals("Terhal"),"Actual running French ROM did not override English selection");
  check(names.getMethod("speciesName",int.class,String.class).invoke(null,399,"Metang").equals("Métang"),"French accented species failed");
  byte[] ram=Files.readAllBytes(Paths.get(args[1])),slot=Arrays.copyOfRange(ram,0x24284,0x24284+100);
  Class<?> clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=clientType.getConstructor().newInstance();
  Class<?> contracts=Class.forName("com.chimeragaming.pixelnavigator.games.pokemon.PokemonLiveContracts");Object contract=contracts.getMethod("find",String.class).invoke(contracts.getField("INSTANCE").get(null),"pokemon_unbound");Object partyContract=call(contract,"getParty");Object reader=partyContract.getClass().getMethod("reader",clientType).invoke(partyContract,client);
  Method inspect=reader.getClass().getDeclaredMethod("inspect",byte[].class);inspect.setAccessible(true);Object pokemon=inspect.invoke(reader,(Object)slot);
  check(call(pokemon,"getNickname").equals("Terhal"),"Saved French party name missing");
  check(names.getMethod("partyName",Object.class,String.class).invoke(null,pokemon,"Beldum").equals("Terhal"),"Party used English Dex name");
  Arrays.fill(slot,8,18,(byte)255);byte[] nickname={(byte)0xc7,(byte)0x1b,(byte)0xe8,(byte)0xd5,(byte)0xe2,(byte)0xdb,(byte)0xb4,(byte)0xb6};System.arraycopy(nickname,0,slot,8,nickname.length);
  pokemon=inspect.invoke(reader,(Object)slot);check(call(pokemon,"getNickname").equals("Métang'♀"),"Nickname accents, apostrophe or gender changed");
  Arrays.fill(slot,8,18,(byte)255);pokemon=inspect.invoke(reader,(Object)slot);check(names.getMethod("partyName",Object.class,String.class).invoke(null,pokemon,"Terhal").equals("Terhal"),"Empty nickname fallback failed");
  clientType.getMethod("close").invoke(client);
  Class<?> catalogType=Class.forName("com.chimeragaming.pixelnavigator.dex.NationalDexCatalog");Object catalog=catalogType.getConstructor(Context.class,game.getClass()).newInstance(context,game);
  List<?> entries=(List<?>)call(catalog,"getEntries");check(entries.size()==884,"Version localization changed the Dex roster");Object bulbi=catalogType.getMethod("entryForSpeciesId",int.class).invoke(catalog,1);check(call(bulbi,"getName").equals("Bulbizarre"),"French National Dex name missing");
  check(call(bulbi,"getCategory").equals("Graine") && ((String)call(bulbi,"getDescription")).startsWith("Au matin de sa vie"),"Native French description/category missing");
  List<?> evolutions=(List<?>)call(bulbi,"getEvolutions");Object target=catalogType.getMethod("evolutionTarget",evolutions.get(0).getClass()).invoke(catalog,evolutions.get(0));check(call(target,"getName").equals("Herbizarre"),"French evolution target broken");
  Object beldum=catalogType.getMethod("entryForSpeciesId",int.class).invoke(catalog,398);check(call(beldum,"getName").equals("Terhal") && ((Number)call(beldum,"getNumber")).intValue()==374,"Localized Dex changed native species/national mapping");
  check(((List<?>)call(beldum,"getAbilities")).contains("Corps Sain"),"Native French ability name missing");
  List<?> beldumEvolutions=(List<?>)call(beldum,"getEvolutions");Object metang=catalogType.getMethod("evolutionTarget",beldumEvolutions.get(0).getClass()).invoke(catalog,beldumEvolutions.get(0));check(call(metang,"getName").equals("Métang"),"French Beldum evolution mapped to "+call(metang,"getName"));
  signature.french=false;names.getMethod("refresh",Context.class,Object.class).invoke(null,context,signature);
  Object englishCatalog=catalogType.getConstructor(Context.class,game.getClass()).newInstance(context,game);List<?> englishEntries=(List<?>)call(englishCatalog,"getEntries");List<List<Integer>> expectedTargets=new ArrayList<>();
  for(Object entry:englishEntries){List<Integer> ids=new ArrayList<>();for(Object evolution:(List<?>)call(entry,"getEvolutions")){Object resolved=catalogType.getMethod("evolutionTarget",evolution.getClass()).invoke(englishCatalog,evolution);ids.add(resolved==null?null:((Number)call(resolved,"getSpeciesId")).intValue());}expectedTargets.add(ids);}call(englishCatalog,"close");
  signature.french=true;names.getMethod("refresh",Context.class,Object.class).invoke(null,context,signature);Object frenchCatalog=catalogType.getConstructor(Context.class,game.getClass()).newInstance(context,game);List<?> frenchEntries=(List<?>)call(frenchCatalog,"getEntries");
  for(int i=0;i<frenchEntries.size();i++){int j=0;Object entry=frenchEntries.get(i),original=englishEntries.get(i);for(String property:new String[]{"getNumber","getSpeciesId","getType1","getType2","getHeight","getWeight","getBaseStats"})check(Objects.equals(call(entry,property),call(original,property)),"Localization changed "+property+" for "+call(entry,"getName"));for(Object evolution:(List<?>)call(entry,"getEvolutions")){Object resolved=catalogType.getMethod("evolutionTarget",evolution.getClass()).invoke(frenchCatalog,evolution);Integer id=resolved==null?null:((Number)call(resolved,"getSpeciesId")).intValue();check(Objects.equals(id,expectedTargets.get(i).get(j++)),"Localized evolution identity changed for "+call(entry,"getName")+": "+id+" expected "+expectedTargets.get(i));}}call(frenchCatalog,"close");
  Class<?> viewType=Class.forName("com.chimeragaming.pixelnavigator.dex.NationalDexView");View dex=(View)viewType.getConstructor(Context.class,game.getClass()).newInstance(context,game);
  for(int width:new int[]{1240,1920}){
   reopen(dex);render(dex,width,"dex-fr");Set<String> seen=labels(dex);check(seen.contains("Bulbizarre") && seen.contains("Pokédex National") && seen.contains("PLANTE") && seen.contains("Rechercher par nom ou numéro"),"French index labels missing: "+seen);
   EditText search=find(dex,EditText.class);search.setText("Bulbizarre");GridView grid=find(dex,GridView.class);check(grid.getAdapter().getCount()==1,"Localized search failed");search.setText("374");check(grid.getAdapter().getCount()>0,"National number search failed");
   viewType.getMethod("showSpecies",int.class).invoke(dex,398);render(dex,width,"detail-fr");check(labels(dex).contains("Terhal") && labels(dex).contains("FORME CHROMATIQUE") && labels(dex).contains("< POKÉDEX NATIONAL"),"Localized species detail missing");
   signature.french=false;names.getMethod("refresh",Context.class,Object.class).invoke(null,context,signature);reopen(dex);render(dex,width,"dex-en");check(labels(dex).contains("Bulbasaur"),"Switching back to English retained French Dex: "+labels(dex));
   signature.french=true;names.getMethod("refresh",Context.class,Object.class).invoke(null,context,signature);
  }
  Bitmap original=BitmapFactory.decodeFile(args[2]);Class<?> layers=Class.forName(UI+"UnboundMapLayers");Bitmap repaired=(Bitmap)layers.getMethod("apply",Context.class,String.class,Bitmap.class).invoke(null,context,"games/pokemon_unbound/maps/layout_2d52fc.png",original);
  check(repaired!=original,"Old downloaded bedroom did not receive native upper-layer repair");
  for(int width:new int[]{1240,1920}){Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);canvas.drawColor(Color.rgb(2,7,17));float scale=Math.min(width/(float)repaired.getWidth(),1080f/repaired.getHeight());float left=(width-repaired.getWidth()*scale)/2;canvas.drawBitmap(repaired,null,new RectF(left,0,left+repaired.getWidth()*scale,1080),new Paint());try(FileOutputStream out=new FileOutputStream("/data/local/tmp/unbound-language-bedroom-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();}repaired.recycle();
  call(catalog,"close");System.out.println("PASS: saved party name and nicknames, accents, native French Dex names/descriptions, evolution and number lookup, French search, English/French switching, original bedroom upper layers and both Thor screen sizes. No live writes.");
 }
}
