import android.content.*;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import com.chimeragaming.pixelnavigator.games.pokemoncrystalawakening.CrystalAwakeningTrackingView;

/** Replay original field bytes and transitions using an isolated memory client. */
public final class CrystalRenderProbe {
 public static final class Client {
  final byte[] header,fixed,vram,ram;
  int writes;
  Client(java.nio.file.Path folder)throws Exception{header=Files.readAllBytes(folder.resolve("100.bin"));fixed=Files.readAllBytes(folder.resolve("c000.bin"));vram=Files.readAllBytes(folder.resolve("8000.bin"));ram=Files.readAllBytes(folder.resolve("d000.bin"));}
  public byte[] read(long at,int count){byte[] source=at>=0x100&&at<0x150?header:at>=0xd000?ram:at>=0xc000?fixed:vram;int offset=(int)(at-(source==header?0x100:source==ram?0xd000:source==fixed?0xc000:0x8000));return Arrays.copyOfRange(source,offset,offset+count);}
  public void write(long at,byte[] data){check(at==0xdcf6&&Arrays.equals(data,new byte[]{(byte)170,(byte)170}),"Only starter DVs are written");System.arraycopy(data,0,ram,0xcf6,2);writes++;}
  public void close(){}
 }
 static Field field(Class<?> type,String name)throws Exception{Field f=type.getDeclaredField(name);f.setAccessible(true);return f;}
 static Object get(Object o,String name)throws Exception{return field(o.getClass(),name).get(o);}
 static void set(Object o,String name,Object value)throws Exception{field(o.getClass(),name).set(o,value);}
 static void check(boolean condition,String text){if(!condition)throw new AssertionError(text);}
 static Method method(Class<?> type,String name,Class<?>...params)throws Exception{Method m=type.getDeclaredMethod(name,params);m.setAccessible(true);return m;}
 static final Map<String,Object> preferences=new HashMap<>();
 static SharedPreferences prefs(){return (SharedPreferences)Proxy.newProxyInstance(CrystalRenderProbe.class.getClassLoader(),new Class[]{SharedPreferences.class},(o,m,a)->{
  if(m.getName().equals("edit"))return Proxy.newProxyInstance(CrystalRenderProbe.class.getClassLoader(),new Class[]{SharedPreferences.Editor.class},(editor,action,values)->{if(action.getName().startsWith("put"))preferences.put((String)values[0],values[1]);if(action.getName().equals("commit"))return true;if(action.getName().equals("apply"))return null;return editor;});
  if(m.getName().equals("getAll"))return preferences;if(m.getName().equals("contains"))return preferences.containsKey(a[0]);
  if(m.getName().startsWith("get"))return preferences.containsKey(a[0])?preferences.get(a[0]):a[1];return null;
 });}
 public static void main(String[] args)throws Exception{
  Looper.prepareMainLooper();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> activity=Class.forName("android.app.ActivityThread");Constructor<?> constructor=activity.getDeclaredConstructor();constructor.setAccessible(true);Object thread=constructor.newInstance();
  Context systemContext=(Context)activity.getMethod("getSystemContext").invoke(thread);field(systemContext.getClass(),"mOpPackageName").set(systemContext,"com.android.shell");
  Context base=systemContext.createPackageContext("com.chimeragaming.pixelnavigator",3);
  if(args.length>2)base.getAssets().getClass().getMethod("addAssetPath",String.class).invoke(base.getAssets(),args[2]);
  field(base.getClass(),"mOpPackageName").set(base,"com.android.shell");
  android.app.Application application=new android.app.Application();method(android.app.Application.class,"attach",Context.class).invoke(application,base);
  field(activity,"mInitialApplication").set(thread,application);field(activity,"sCurrentActivityThread").set(null,thread);base.setTheme(base.getApplicationInfo().theme);
  set(get(base,"mPackageInfo"),"mApplication",application);
  bindSettingsProvider();
  // Isolated shell replay has no registered application process for content observers.
  @SuppressWarnings("unchecked") Map<String,Object> namespaces=(Map<String,Object>)field(Class.forName("android.provider.DeviceConfig"),"sNamespaces").get(null);
  namespaces.put("widget",new android.util.Pair<Object,Integer>(null,1));
  for(Field f:Class.forName("android.provider.DeviceConfig").getDeclaredFields())if(f.getName().startsWith("NAMESPACE_")&&f.getType()==String.class){f.setAccessible(true);namespaces.put((String)f.get(null),new android.util.Pair<Object,Integer>(null,1));}
  Context context=new ContextThemeWrapper(base,base.getApplicationInfo().theme){@Override public SharedPreferences getSharedPreferences(String n,int mode){return prefs();}@Override public Object getSystemService(String n){return n.equals("autofill")?null:super.getSystemService(n);}};
  if(args.length>3&&args[3].equals("actions")){checkRamActions(context,Files.readAllBytes(Paths.get(args[0])));checkTossMenus(context);checkPartyStates(context,args[1]);System.exit(0);}
  if(args.length>3&&args[3].equals("audit")){PokemonAuditProbe.run(context,args[1]);System.exit(0);}
  if(args.length>3&&args[3].equals("input")){try(com.chimeragaming.pixelnavigator.ui.CrystalNativeInput input=new com.chimeragaming.pixelnavigator.ui.CrystalNativeInput(context)){input.press(Integer.parseInt(args[4]));System.out.println("Native menu button completed");}System.exit(0);}
  if(args.length>3&&(args[3].equals("menu")||args[3].equals("native"))){try(com.chimeragaming.pixelnavigator.ui.CrystalMenuController controller=new com.chimeragaming.pixelnavigator.ui.CrystalMenuController(context)){
   if(args[3].equals("menu"))controller.open(args[4],Integer.parseInt(args[5]));else controller.adopt(args.length>4?args[4]:"Party");
   if(args.length>6)for(String action:args[6].split(",")){if(action.startsWith("tap:")){String[] part=action.split(":");controller.tap(Integer.parseInt(part[1]),Integer.parseInt(part[2]));}else controller.swipe(Integer.parseInt(action));}
   com.chimeragaming.pixelnavigator.ui.CrystalNativeInput.Frame frame=null;for(int attempt=0;attempt<8&&frame==null;attempt++){frame=controller.frame();if(frame==null)Thread.sleep(30);}check(frame!=null,"Live native menu frame");
   Files.createDirectories(Paths.get(args[1]));for(String name:new String[]{"tiles","attributes","vram","objects","palettes","vram1"})Files.write(Paths.get(args[1],name+".bin"),(byte[])get(frame,name));
   com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus menu=new com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus(context,()->{});menu.frame(frame);
   for(int width:new int[]{1240,1920}){menu.layout(0,0,width,1080);save(menu,args[1]+"/menu-"+width+".png",width);}
   Bitmap nativeImage=(Bitmap)get(menu,"live");try(OutputStream file=new FileOutputStream(args[1]+"/native160.png")){nativeImage.compress(Bitmap.CompressFormat.PNG,100,file);}
   System.out.println("Menu kind "+frame.kind+", pocket "+frame.pocket+", LCDC "+frame.lcdc);for(int y=0;y<18;y++){StringBuilder line=new StringBuilder();for(int x=0;x<20;x++)line.append(String.format("%02x ",frame.tiles[y*20+x]&255));System.out.println(line);}
  }System.exit(0);}
  CrystalAwakeningTrackingView view=new CrystalAwakeningTrackingView(context);Class<?> sessionType=Class.forName(view.getClass().getName()+"$Session");Constructor<?> sc=sessionType.getDeclaredConstructor();sc.setAccessible(true);Object session=sc.newInstance();set(view,"session",session);
  method(view.getClass(),"load",sessionType).invoke(view,session);
  Object nativeClient=get(session,"client");nativeClient.getClass().getMethod("close").invoke(nativeClient);
  Client fake=new Client(Paths.get(args[0]));set(session,"client",fake);set(session,"read",Client.class.getMethod("read",long.class,int.class));set(session,"write",Client.class.getMethod("write",long.class,byte[].class));
  Method poll=method(view.getClass(),"poll",sessionType);poll.invoke(view,session);Object fieldFrame=get(session,"lastField");check(fieldFrame!=null,"Bedroom decoded");set(view,"current",fieldFrame);set(view,"message","Live");
  check(get(fieldFrame,"key").equals("24:7"),"Bedroom map key");check(((List<?>)get(fieldFrame,"actors")).size()==1,"Only the visible player appears in the bedroom");
  check(((List<?>)get(fieldFrame,"items")).isEmpty(),"Furniture is not a pickup");
  for(int width:new int[]{1240,1920}){view.layout(0,0,width,1080);Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));try(OutputStream file=new FileOutputStream(args[1]+"-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,file);}image.recycle();}
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
  Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"pokemon_crystal_awakening");
  Object catalog=Class.forName("com.chimeragaming.pixelnavigator.dex.NationalDexCatalog").getConstructor(Context.class,profile.getClass()).newInstance(context,profile);
  List<?> dexEntries=(List<?>)catalog.getClass().getMethod("getEntries").invoke(catalog);System.out.println("Dex entries "+dexEntries.size());
  Set<Integer> numbers=new HashSet<>();for(Object entry:dexEntries)numbers.add((Integer)entry.getClass().getMethod("getSpeciesId").invoke(entry));for(int id=1;id<=251;id++)if(!numbers.contains(id))System.out.println("Missing Dex species "+id);
  check(dexEntries.size()==251,"Complete Crystal Dex roster");
  for(Object entry:dexEntries)check(((List<?>)entry.getClass().getMethod("getAbilities").invoke(entry)).isEmpty(),"Crystal does not inherit abilities from later games");
  Bitmap alphaTest=Bitmap.createBitmap(5,5,Bitmap.Config.ARGB_8888);alphaTest.eraseColor(Color.WHITE);for(int y=1;y<4;y++)for(int x=1;x<4;x++)if(x!=2||y!=2)alphaTest.setPixel(x,y,Color.BLACK);
  Bitmap cleared=com.chimeragaming.pixelnavigator.ui.SpriteBackground.clear(alphaTest);check(cleared.getPixel(0,0)==Color.TRANSPARENT&&cleared.getPixel(2,2)==Color.WHITE&&cleared.getPixel(1,1)==Color.BLACK,"Transparent edge clearing preserves enclosed sprite colors");
  View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
  Object gamePages=get(hud,"gamePages"),nativeMenu=get(gamePages,"crystalMenu"),ramReader=get(gamePages,"reader");
  for(int frame=0;frame<9;frame++){
   fake.fixed[0xfce]=(byte)frame;poll.invoke(view,session);
   check((int)ramReader.getClass().getMethod("textboxFrame").invoke(ramReader)==frame,"Textbox frame follows the tracker snapshot without a top-level client");
  }
  fake.fixed[0xfce]=0;poll.invoke(view,session);fieldFrame=get(session,"lastField");set(view,"current",fieldFrame);
  // Captured reader fixtures do not drive the live cartridge input worker.
  set(nativeMenu,"actions",null);
  check(Arrays.equals((String[])get(gamePages,"labels"),new String[]{"Bag","Party","Map","Dex","Settings"}),"Pokémon navigation has no Quests");
  for(String name:new String[]{"questsHit","mapHit","settingsHit","dexHit","hubHit"}){View hit=(View)get(hud,name);check(!hit.isFocusable()&&!hit.isFocusableInTouchMode(),"HUD target is touch-only: "+name);check(!hit.requestFocus(),"HUD target rejects controller focus: "+name);}
  byte[] shiny=Files.readAllBytes(Paths.get(args[0]).resolveSibling("crystal-shiny.bin"));
  set(view,"latestRam",shiny);set(view,"message","Game menu");
  List<?> liveParty=(List<?>)ramReader.getClass().getMethod("party").invoke(ramReader);
  check(liveParty.size()==1,"Captured party has one Pokémon");Object totodile=liveParty.get(0);
  check((int)get(totodile,"species")==158&&(int)get(totodile,"level")==5&&(boolean)get(totodile,"shiny"),"Party reads the saved shiny Totodile");
  check((int)get(totodile,"hp")==(shiny[0xd03]&255)*256+(shiny[0xd04]&255),"Party HP comes from the record");
  List<?> liveBag=(List<?>)ramReader.getClass().getMethod("bag").invoke(ramReader);
  check(liveBag.size()==4&&get(liveBag.get(1),"name").equals("Poké Balls"),"Native pocket order");
  List<?> items=(List<?>)get(liveBag.get(0),"items");check(items.size()==(shiny[0x892]&255),"Native item count");
  if(!items.isEmpty())check((int)get(items.get(0),"quantity")== (shiny[0x894]&255),"Native quantity");
  Field viewParent=field(View.class,"mParent");Object originalParent=viewParent.get(hud);
  viewParent.set(hud,Proxy.newProxyInstance(ViewParent.class.getClassLoader(),new Class[]{ViewParent.class},(o,m,a)->m.getReturnType()==boolean.class?false:m.getReturnType()==int.class?0:null));
  try{
   for(String mode:new String[]{"Party","Bag"}){
    gamePages.getClass().getMethod("show",String.class,int.class).invoke(gamePages,mode,-1);set(nativeMenu,"ready",false);
    check(((View)gamePages).isShown(),"Regression refresh uses a shown page");
    method(gamePages.getClass(),"refresh").invoke(gamePages);runPosted((View)gamePages);
    check((boolean)get(nativeMenu,"ready"),"Production "+mode+" refresh leaves Waiting for game RAM");
    check(((List<?>)get(nativeMenu,"party")).size()==1&&((List<?>)get(nativeMenu,"pockets")).size()==4,"Production refresh fills both native pages");
   }
  }finally{viewParent.set(hud,originalParent);}
  System.out.println("Production Party/Bag refresh and all nine frame styles passed");
  for(int width:new int[]{1240,1920})for(String mode:new String[]{"Bag","Party"}){
   gamePages.getClass().getMethod("show",String.class,int.class).invoke(gamePages,mode,-1);
   nativeMenu.getClass().getMethod(mode.equals("Bag")?"bag":"party",List.class).invoke(nativeMenu,mode.equals("Bag")?liveBag:liveParty);
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   save(hud,args[1]+"-"+mode.toLowerCase()+"-"+width+".png",width);
   RectF menuScreen=(RectF)get(nativeMenu,"screen");check(menuScreen.left>=0&&menuScreen.top>=0&&menuScreen.right<=((View)nativeMenu).getWidth()+1&&menuScreen.bottom<=((View)nativeMenu).getHeight()+1,"Native menu fits the page");
   Object hudLayout=get(hud,"layout");RectF header=(RectF)hudLayout.getClass().getMethod("getStatus").invoke(hudLayout);float headerBottom=(float)get(hud,"artTop")+header.bottom*(float)get(hud,"artScale");check(top((View)nativeMenu)+menuScreen.top>=headerBottom,"First native menu row stays below the HUD header");
   List<Integer> routed=new ArrayList<>();com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus menus=(com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus)nativeMenu;
   menus.actions(new com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus.Actions(){public void tap(int x,int y){}public void swipe(int button){routed.add(button);}});
   Object active=get(hud,"activeTab");int[] keys={19,20,21,22,96,97,102,103,108,109},buttons={64,128,32,16,1,2,32,16,8,4};
   for(int i=0;i<keys.length;i++){controllerKey(hud,keys[i]);check(routed.get(i)==buttons[i],"Controller button reaches active native content");check(get(hud,"activeTab")==active,"Controller does not select HUD navigation");}
   menus.actions(null);
  }
  ((View)get(hud,"dexHit")).performClick();
  for(int width:new int[]{1240,1920}){
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   android.widget.GridView grid=(android.widget.GridView)find((View)get(hud,"dexPage"),android.widget.GridView.class);android.widget.EditText search=(android.widget.EditText)find((View)get(hud,"dexPage"),android.widget.EditText.class);
   if(args.length>2)Class.forName("com.chimeragaming.pixelnavigator.ui.PokemonDexLayout").getMethod("install",android.widget.GridView.class).invoke(null,grid);
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   grid.forceLayout();grid.measure(View.MeasureSpec.makeMeasureSpec(grid.getWidth(),View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(grid.getHeight(),View.MeasureSpec.EXACTLY));grid.layout(grid.getLeft(),grid.getTop(),grid.getRight(),grid.getBottom());
   check(grid.getChildCount()>0,"Dex cards are actually laid out");
   check(top(grid)>=top(search)+search.getHeight(),"Dex rows remain below search");
   for(int i=0;i<grid.getChildCount();i++){
    ViewGroup card=(ViewGroup)grid.getChildAt(i),row=(ViewGroup)card.getChildAt(0);
    float density=card.getResources().getDisplayMetrics().density;
    check(row.getChildAt(0).getWidth()<=Math.round(20*density),"Caught markers do not crowd the sprite");
    check(row.getChildAt(1).getWidth()==Math.round(56*density),"Dex sprites have a consistent compact size");
    check(row.getChildAt(2).getWidth()>0,"Dex labels have room on both screens");
   }
   check(grid.getHeight()>0&&grid.getAdapter().getCount()==251,"Dex has a scrollable complete roster");save(hud,args[1]+"-dex-"+width+".png",width);
   controllerKey(hud,KeyEvent.KEYCODE_DPAD_RIGHT);controllerKey(hud,KeyEvent.KEYCODE_BUTTON_A);check(find((View)get(hud,"dexPage"),android.widget.GridView.class)==null,"Dex A opens the selected entry");controllerKey(hud,KeyEvent.KEYCODE_BUTTON_B);check(find((View)get(hud,"dexPage"),android.widget.GridView.class)!=null,"Dex B returns to its index");
   Object active=get(hud,"activeTab");for(int i=0;i<8;i++)controllerKey(hud,KeyEvent.KEYCODE_DPAD_LEFT);controllerKey(hud,KeyEvent.KEYCODE_BUTTON_B);check(get(hud,"activeTab")==active,"Dex boundary and B stay inside Dex");
  }
  gamePages.getClass().getMethod("show",String.class,int.class).invoke(gamePages,"Party",0);nativeMenu.getClass().getMethod("party",List.class).invoke(nativeMenu,liveParty);
  check((int)get(nativeMenu,"selected")==0,"Footer opens the selected slot's stats");
  check(((int[])get(totodile,"moves"))[0]==(shiny[0xce3]&255)&&((int[])get(totodile,"pp"))[0]==(shiny[0xcf8]&63),"Moves and PP match the captured party record");
  for(int width:new int[]{1240,1920})for(int stat=0;stat<3;stat++){set(nativeMenu,"statPage",stat);hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);save(hud,args[1]+"-stats-"+stat+"-"+width+".png",width);}
  for(int width:new int[]{1240,1920}){
   gamePages.getClass().getMethod("show",String.class,int.class).invoke(gamePages,"Bag",-1);nativeMenu.getClass().getMethod("bag",List.class).invoke(nativeMenu,liveBag);
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);save(hud,args[1]+"-swipe-bag-"+width+".png",width);
   set(nativeMenu,"pocket",0);gesture((View)nativeMenu,-60,0);check((int)get(nativeMenu,"pocket")==1,"Swipe left advances a Bag pocket");gesture((View)nativeMenu,60,0);check((int)get(nativeMenu,"pocket")==0,"Swipe right returns to the previous pocket");gesture((View)nativeMenu,60,0);check((int)get(nativeMenu,"pocket")==3,"Bag pockets wrap backwards");gesture((View)nativeMenu,-60,0);check((int)get(nativeMenu,"pocket")==0,"Bag pockets wrap forwards");gesture((View)nativeMenu,0,-45);check((int)get(nativeMenu,"pocket")==0&&(int)get(nativeMenu,"cursor")==items.size(),"Vertical Bag swipe scrolls to Cancel without changing pockets");gesture((View)nativeMenu,0,45);check((int)get(nativeMenu,"cursor")==0,"Bag scrolls back up");
   gamePages.getClass().getMethod("show",String.class,int.class).invoke(gamePages,"Party",0);nativeMenu.getClass().getMethod("party",List.class).invoke(nativeMenu,liveParty);
   for(int page=1;page<=3;page++){gesture((View)nativeMenu,-60,0);check((int)get(nativeMenu,"statPage")==page%3,"Stat swipe cycles the three cartridge pages");}
   gesture((View)nativeMenu,-60,0);check((int)get(nativeMenu,"statPage")==1,"Stat swipe opens Moves");
   gesture((View)nativeMenu,-40,-40);check((int)get(nativeMenu,"statPage")==1,"Diagonal drag does not trigger a page tap");
   RectF cancelScreen=(RectF)get(nativeMenu,"screen");long cancelTime=android.os.SystemClock.uptimeMillis();
   for(int action:new int[]{MotionEvent.ACTION_DOWN,MotionEvent.ACTION_CANCEL,MotionEvent.ACTION_UP}){MotionEvent event=MotionEvent.obtain(cancelTime,cancelTime,action,cancelScreen.centerX(),cancelScreen.centerY(),0);((View)nativeMenu).onTouchEvent(event);event.recycle();}check((int)get(nativeMenu,"statPage")==1,"A cancelled gesture does not become a page tap");
   List<Object> pair=new ArrayList<>();pair.add(totodile);pair.add(totodile);nativeMenu.getClass().getMethod("party",List.class).invoke(nativeMenu,pair);
   gesture((View)nativeMenu,0,-45);check((int)get(nativeMenu,"selected")==1&&(int)get(nativeMenu,"statPage")==1,"Vertical stats swipe chooses the next party slot and keeps Moves");gesture((View)nativeMenu,0,45);check((int)get(nativeMenu,"selected")==0,"Vertical stats swipe returns to the previous party slot");
   nativeMenu.getClass().getMethod("party",List.class).invoke(nativeMenu,liveParty);
  }
  System.out.println("Bag and party swipes passed on both display sizes");
  checkRamActions(context,shiny);
  set(view,"latestRam",fake.ram);
  System.out.println("Native menus and Dex layout passed");
  byte[] savedRam=fake.ram.clone();System.arraycopy(shiny,0,fake.ram,0,4096);
  Object caught=Class.forName("com.chimeragaming.pixelnavigator.ui.CrystalNativeDex").getMethod("read",Object.class).invoke(null,fake);
  check(caught!=null&&((Set<?>)caught.getClass().getMethod("getValues").invoke(caught)).contains(158),"Dex caught flags include the starter");System.arraycopy(savedRam,0,fake.ram,0,4096);
  System.out.println("Native caught flags passed");
  checkEncounters(view,session,fake,args[1]);
  android.widget.ScrollView page=(android.widget.ScrollView)get(hud,"settingsPage");android.widget.LinearLayout column=(android.widget.LinearLayout)page.getChildAt(0);android.widget.Switch shinySwitch=null;
  for(int i=0;i<column.getChildCount();i++)if(column.getChildAt(i) instanceof android.widget.Switch){android.widget.Switch row=(android.widget.Switch)column.getChildAt(i);check(!row.getText().toString().contains("Entrance"),"No GBC entrance setting");if(row.getText().toString().equals("Shiny starter"))shinySwitch=row;}
  check(shinySwitch!=null&&shinySwitch.isChecked(),"Native shiny switch defaults on");
  for(int width:new int[]{1240,1920}){
   ((View)get(hud,"mapHit")).performClick();hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);save(hud,args[1]+"-hud-"+width+".png",width);
   ((View)get(hud,"settingsHit")).performClick();hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);page.scrollTo(0,Math.max(0,shinySwitch.getBottom()-page.getHeight()));Rect visible=new Rect();check(shinySwitch.getGlobalVisibleRect(visible)&&visible.height()==shinySwitch.getHeight(),"Shiny setting fully visible");check(shinySwitch.getHeight()>=48,"Shiny setting touch height");save(hud,args[1]+"-settings-"+width+".png",width);
  }
  shinySwitch.setChecked(false);check(Boolean.FALSE.equals(preferences.get("game.pokemon_crystal_awakening.force_shiny_starter")),"Native shiny toggle saves Off");shinySwitch.setChecked(true);check(Boolean.TRUE.equals(preferences.get("game.pokemon_crystal_awakening.force_shiny_starter")),"Native shiny toggle saves On");preferences.clear();
  fake.ram[0xed]=0;poll.invoke(view,session);check(get(session,"lastField")==fieldFrame,"Menu keeps the last map");set(session,"lastField",null);poll.invoke(view,session);Object recovered=get(session,"lastField");check(recovered!=null&&get(recovered,"key").equals("24:7"),"Opening the tracker in a menu restores the native field");set(session,"lastField",fieldFrame);fake.ram[0xed]=1;
  fake.header[0x34]^=1;set(session,"verifiedAt",0L);poll.invoke(view,session);check(view.pokemonRam()==null,"Changing cartridges invalidates RAM pages");fake.header[0x34]^=1;set(session,"verifiedAt",0L);poll.invoke(view,session);
  Object restoredField=get(session,"lastField");fake.ram[0xcb8]=6;poll.invoke(view,session);check(get(session,"lastField")==restoredField,"Loading a new map keeps the old map");fake.ram[0xcb8]=7;
  fake.ram[0x22d]=1;int at=0x206;fake.ram[at]=16;fake.ram[at+13]=5;fake.ram[at+16]=0;fake.ram[at+17]=7;fake.ram[at+18]=0;fake.ram[at+19]=19;fake.ram[at+30]=0;fake.ram[at+31]=2;
  Object battle=method(view.getClass(),"battle",sessionType,byte[].class).invoke(view,session,fake.ram);check(battle!=null,"Native enemy record address");check((int)get(battle,"hp")==7&&(int)get(battle,"maximum")==19,"Individual current and maximum HP");
  fake.ram[at+17]=20;check(method(view.getClass(),"battle",sessionType,byte[].class).invoke(view,session,fake.ram)==null,"Reject invalid HP above maximum");
  fake.ram[0x22d]=0;check(method(view.getClass(),"battle",sessionType,byte[].class).invoke(view,session,fake.ram)==null,"Clear enemy on escape");
  Method starter=method(view.getClass(),"enforceShinyStarter",sessionType,byte[].class);
  fake.ram[0xcd9]=1;fake.ram[0xce1]=(byte)158;fake.ram[0xd00]=5;fake.ram[0xcb7]=24;fake.ram[0xcb8]=5;fake.ram[0xcf6]=0;fake.ram[0xcf7]=0;
  preferences.put("game.pokemon_crystal_awakening.force_shiny_starter",false);starter.invoke(view,session,fake.ram);check(fake.writes==0,"Disabled shiny option does not write");preferences.clear();
  fake.ram[0xce1]=(byte)161;starter.invoke(view,session,fake.ram);check(fake.writes==0,"Other species are protected");fake.ram[0xce1]=(byte)158;
  fake.ram[0xcb8]=6;starter.invoke(view,session,fake.ram);check(fake.writes==0,"Other maps are protected");fake.ram[0xcb8]=5;
  starter.invoke(view,session,fake.ram);check(fake.writes==1&&fake.ram[0xcf6]==(byte)170&&fake.ram[0xcf7]==(byte)170,"Default enabled shiny starter applies");starter.invoke(view,session,fake.ram);check(fake.writes==1,"Shiny starter is not rewritten");
  check(((org.json.JSONObject)((Map<?,?>)get(session,"species")).get(158)).getString("name").equals("Totodile"),"Totodile species lookup");
  check((int)method(view.getClass(),"type",int.class).invoke(null,21)==11,"Native Water type conversion");
  preferences.put("game.pokemon_crystal_awakening.show_hidden_items",false);view.onCompanionSettingsChanged();check(!(boolean)get(view,"showHidden"),"Hidden-item setting applies");
  Object metadata=get(fieldFrame,"metadata");int flagAddress=((org.json.JSONObject)get(session,"runtime")).getInt("eventFlags")-0xd000;
  Method collected=method(view.getClass(),"collected",sessionType,byte[].class,int.class);fake.ram[flagAddress+100/8]&=~(1<<(100%8));check(!(boolean)collected.invoke(view,session,fake.ram,100),"Uncollected item rings");fake.ram[flagAddress+100/8]|=1<<(100%8);check((boolean)collected.invoke(view,session,fake.ram,100),"Collected item stops ringing");
  ((java.util.concurrent.ExecutorService)get(session,"worker")).shutdownNow();System.out.println("Passed 1240/1920 menus, party stats, navigation, Dex, grass/fishing, field retention, enemy HP, escape and item flags");System.exit(0);
 }
 static void controllerKey(View hud,int code){for(int action:new int[]{KeyEvent.ACTION_DOWN,KeyEvent.ACTION_UP})check(hud.dispatchKeyEvent(new KeyEvent(action,code)),"Controller event is consumed inside HUD");}
 static void runPosted(View view)throws Exception{
  Object queue=method(View.class,"getRunQueue").invoke(view);int count=(int)get(queue,"mCount");Object[] pending=(Object[])get(queue,"mActions");
  set(queue,"mCount",0);set(queue,"mActions",null);
  for(int i=0;i<count;i++)((Runnable)get(pending[i],"action")).run();
 }
 static void checkRamActions(Context context,byte[] saved)throws Exception {
  byte[] header;try(InputStream in=context.getAssets().open("games/pokemon_crystal_awakening/maps/header.bin")){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] chunk=new byte[256];for(int n;(n=in.read(chunk))!=-1;)out.write(chunk,0,n);header=out.toByteArray();}
  org.json.JSONObject metadata;try(InputStream in=context.getAssets().open("games/pokemon_crystal_awakening/menus/native.json")){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] chunk=new byte[4096];for(int n;(n=in.read(chunk))!=-1;)out.write(chunk,0,n);metadata=new org.json.JSONObject(new String(out.toByteArray(),"UTF-8"));}
  final byte[] expectedHeader=header;
  final class Memory implements com.chimeragaming.pixelnavigator.ui.CrystalRamActions.Memory {
   byte[] ram=saved.clone();int writes,fullReads,failAt,mutateAt;
   Memory(){ram[0x22d]=0;ram[0xed]=1;ram[0x432]=2;ram[0x437]=0;ram[0x438]=0;}
   public byte[] read(long address,int count){if(address==0xd000&&count==4096&&++fullReads==mutateAt)ram[0x894]++;if(address==0x100)return expectedHeader.clone();if(address>=0xd000&&address+count<=0xe000)return Arrays.copyOfRange(ram,(int)address-0xd000,(int)address-0xd000+count);return new byte[count];}
   public void write(long address,byte[] data){check(address>=0xd000&&address+data.length<=0xe000,"Actions only write party/inventory state, never game input or menus");if(writes+1==failAt){failAt=0;throw new IllegalStateException("Test transport interruption");}System.arraycopy(data,0,ram,(int)address-0xd000,data.length);writes++;}
   public void close(){}
  }
  Memory memory=new Memory();com.chimeragaming.pixelnavigator.ui.CrystalRamActions actions=new com.chimeragaming.pixelnavigator.ui.CrystalRamActions(memory,header,metadata.getJSONObject("nativeActions"),metadata.getJSONArray("itemAttributes"));
  com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Mon mon=new com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Mon();int at=0xce1;mon.slot=0;mon.species=memory.ram[at]&255;mon.level=memory.ram[at+31]&255;mon.trainerId=(memory.ram[at+6]&255)*256+(memory.ram[at+7]&255);mon.dvs=(memory.ram[at+21]&255)*256+(memory.ram[at+22]&255);for(int i=0;i<4;i++)mon.moves[i]=memory.ram[at+2+i]&255;
  memory.ram[0x892]=2;memory.ram[0x893]=0x12;memory.ram[0x894]=2;memory.ram[0x895]=0x14;memory.ram[0x896]=1;memory.ram[0x897]=(byte)255;
  int maximum=(memory.ram[at+36]&255)*256+(memory.ram[at+37]&255);memory.ram[at+34]=0;memory.ram[at+35]=1;
  actions.apply("use",mon,0x12,0,0);check((memory.ram[at+35]&255)==Math.min(maximum,21)&&(memory.ram[0x894]&255)==1,"Potion heals native HP and consumes one item");
  memory.ram[at+34]=(byte)(maximum>>8);memory.ram[at+35]=(byte)maximum;int beforeWrites=memory.writes;try{actions.apply("use",mon,0x12,0,0);throw new AssertionError("Full HP potion should fail");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"No-effect item does not write or consume");
  actions.apply("use",null,0x14,0,0);check((memory.ram[0xca3]&255)==100&&(memory.ram[0xca0]&255)==0x14&&(memory.ram[0x892]&255)==1&&(memory.ram[0x895]&255)==255,"Repel sets steps/type and compacts the bag");
  memory.ram[at+23]|=(byte)0xc0;byte[] before=memory.ram.clone();int move=mon.moves[0],pp=memory.ram[at+23]&255;actions.apply("move",mon,0,0,1);check((memory.ram[at+3]&255)==move&&(memory.ram[at+24]&255)==pp,"Move swap includes its PP and PP Ups");System.arraycopy(before,0,memory.ram,0,4096);
  memory.ram[0x22d]=1;beforeWrites=memory.writes;for(String action:new String[]{"move","give","take","use","toss","switch"})try{actions.apply(action,mon,0x12,0,1);throw new AssertionError("Battle action should be blocked");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"All field mutations reject battle state");memory.ram[0x22d]=0;
  actions.apply("give",mon,0x12,0,0);check((memory.ram[at+1]&255)==0x12,"Give changes the held item");actions.apply("take",mon,0,0,0);check(memory.ram[at+1]==0,"Take returns the item to the bag");
  before=memory.ram.clone();beforeWrites=memory.writes;memory.mutateAt=memory.fullReads+2;try{actions.apply("move",mon,0,0,1);throw new AssertionError("Stale bag should fail");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"Changing inventory is rejected before any write");System.arraycopy(before,0,memory.ram,0,4096);memory.mutateAt=0;
  before=memory.ram.clone();memory.failAt=memory.writes+2;try{actions.apply("move",mon,0,0,1);throw new AssertionError("Interrupted transport should fail");}catch(IllegalStateException expected){}check(Arrays.equals(before,memory.ram),"Earlier writes roll back on an interrupted transport");
  before=memory.ram.clone();memory.ram[0x892]=2;memory.ram[0x893]=0x12;memory.ram[0x894]=5;memory.ram[0x895]=0x14;memory.ram[0x896]=3;memory.ram[0x897]=(byte)255;
  actions.apply("toss",null,0x12,3,5);check(memory.ram[0x894]==2&&memory.ram[0x896]==3,"Toss removes the requested quantity only");
  beforeWrites=memory.writes;try{actions.apply("toss",null,0x12,2,5);throw new AssertionError("Stale quantity should fail");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"Toss rejects a changed stack before writing");
  actions.apply("toss",null,0x12,2,2);check(memory.ram[0x892]==1&&memory.ram[0x893]==0x14&&memory.ram[0x894]==3&&(memory.ram[0x895]&255)==255,"Entire tossed stack compacts the native list and terminator");
  memory.ram[0x8d7]=1;memory.ram[0x8d8]=5;memory.ram[0x8d9]=4;memory.ram[0x8da]=(byte)255;actions.apply("toss",null,5,2,4);check(memory.ram[0x8d9]==2,"Ball Toss uses the ball pocket");
  beforeWrites=memory.writes;try{actions.apply("toss",null,7,1,1);throw new AssertionError("Protected item should fail");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"Protected item cannot be tossed");System.arraycopy(before,0,memory.ram,0,4096);
  memory.ram[0x437]=1;beforeWrites=memory.writes;try{actions.apply("move",mon,0,0,1);throw new AssertionError("Script action should be blocked");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"Scripted transitions reject writes");
  memory.ram[0x437]=0;memory.ram[0xcda]=(byte)253;beforeWrites=memory.writes;byte[] eggBefore=memory.ram.clone();
  try{actions.apply("give",mon,0x12,0,0);throw new AssertionError("Egg held items should fail");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites&&Arrays.equals(memory.ram,eggBefore),"Egg refuses held item changes without consuming an item");
  try{actions.apply("move",mon,0,0,1);throw new AssertionError("Egg move reordering should fail");}catch(IllegalStateException expected){}check(memory.writes==beforeWrites,"Egg move reordering is blocked");
  actions.close();System.out.println("Independent RAM replay passed: potion, no-effect, repel, moves/PP, held items, Toss quantities/compaction/balls/protection/stale stack, battle, script and Egg guards");
 }
 static void checkPartyStates(Context context,String output)throws Exception {
  com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus menu=new com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus(context,()->{});
  com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Mon mon=new com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Mon();mon.species=158;mon.name="TOTODILE";mon.level=100;mon.hp=200;mon.maxHp=250;mon.held="None";mon.moves[0]=15;mon.moves[1]=57;
  menu.party(Arrays.asList(mon));menu.show("Party",-1);menu.button(1);check(Arrays.equals((String[])get(menu,"options"),new String[]{"CUT","SURF","STATS","SWITCH","MOVE","ITEM","CANCEL"}),"Field moves follow the cartridge's Party menu order");
  mon.linkMode=true;menu.show("Party",-1);menu.button(1);check(Arrays.equals((String[])get(menu,"options"),new String[]{"STATS","SWITCH","MOVE","CANCEL"}),"Link Party menu excludes field moves and items");mon.linkMode=false;
  mon.heldItem=0x9e;menu.show("Party",-1);menu.button(1);check(Arrays.asList((String[])get(menu,"options")).contains("MAIL"),"Held Mail selects the Mail menu");mon.heldItem=0;
  for(int width:new int[]{1240,1920}){
   for(int flags:new int[]{0,7,8,16,32,64}){mon.status=flags;menu.show("Party",-1);menu.layout(0,0,width,1080);save(menu,output+"-party-status-"+flags+"-"+width+".png",width);}
   mon.hp=0;menu.show("Party",-1);save(menu,output+"-party-fainted-"+width+".png",width);
   mon.egg=true;mon.name="EGG";mon.hp=0;mon.maxHp=0;menu.show("Party",-1);menu.button(1);check(Arrays.equals((String[])get(menu,"options"),new String[]{"STATS","SWITCH","CANCEL"}),"Egg has exactly the native three actions");save(menu,output+"-party-egg-menu-"+width+".png",width);menu.button(1);
   for(int steps:new int[]{0,6,11,41}){mon.friendship=steps;save(menu,output+"-party-egg-summary-"+steps+"-"+width+".png",width);}
   check(method(menu.getClass(),"front",com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Mon.class).invoke(menu,mon)!=null,"Egg portrait exists");menu.button(16);check((int)get(menu,"statPage")==0,"Egg has one summary page");mon.egg=false;mon.name="TOTODILE";mon.hp=200;mon.maxHp=250;
  }
  System.out.println("Party status, fainting, Egg art/actions/summary, Mail and field/link menu replay passed at both widths");
 }
 static void checkTossMenus(Context context)throws Exception {
  com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus menu=new com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus(context,()->{});
  Constructor<?> pocketConstructor=com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Pocket.class.getDeclaredConstructor(String.class),itemConstructor=com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Item.class.getDeclaredConstructor(int.class,int.class,String.class);pocketConstructor.setAccessible(true);itemConstructor.setAccessible(true);
  com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Pocket pocket=(com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Pocket)pocketConstructor.newInstance("Items");pocket.items.add((com.chimeragaming.pixelnavigator.ui.PokemonRamReader.Item)itemConstructor.newInstance(0xac,99,"Berry"));
  menu.bag(Arrays.asList(pocket));menu.show("Bag",-1);final int[] request={0,0};menu.operations((action,mon,item,first,second)->{check(action.equals("toss")&&item==0xac,"Toss selects the original item");request[0]=first;request[1]=second;});
  for(int width:new int[]{1240,1920}){
   menu.show("Bag",-1);menu.button(1);menu.button(128);menu.button(1);check((int)get(menu,"tossStage")==1,"Toss opens quantity selection");
   menu.button(128);check((int)get(menu,"tossQuantity")==99,"Down wraps to the whole stack");menu.button(64);check((int)get(menu,"tossQuantity")==1,"Up wraps to one");menu.button(16);check((int)get(menu,"tossQuantity")==11,"Right adds ten");menu.button(32);check((int)get(menu,"tossQuantity")==1,"Left subtracts ten");menu.button(32);check((int)get(menu,"tossQuantity")==1,"Left clamps at one");
   menu.layout(0,0,width,1080);Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);menu.draw(new Canvas(image));image.recycle();gesture(menu,0,-45);check((int)get(menu,"tossQuantity")==2,"Upward touch swipe increments quantity");
   menu.button(1);check((int)get(menu,"tossStage")==2,"A opens Yes/No");menu.button(128);menu.button(1);check(request[0]==0&&(int)get(menu,"tossStage")==0,"No closes without a write request");
   menu.button(1);menu.button(128);menu.button(1);menu.button(64);menu.button(1);menu.button(1);check(request[0]==2&&request[1]==99,"Yes requests the selected count and captured stack");request[0]=0;menu.show("Bag",-1);
  }
  System.out.println("Quantity bounds, controller commands, touch swipes and confirmation passed at both menu widths");
 }
 static void save(View view,String name,int width)throws Exception{Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));try(OutputStream file=new FileOutputStream(name)){image.compress(Bitmap.CompressFormat.PNG,100,file);}image.recycle();}
 static void gesture(View view,float dx,float dy)throws Exception{RectF screen=(RectF)get(view,"screen");float x=screen.centerX()-dx*screen.width()/320,y=screen.centerY()-dy*screen.height()/288;long time=android.os.SystemClock.uptimeMillis();MotionEvent down=MotionEvent.obtain(time,time,MotionEvent.ACTION_DOWN,x,y,0),up=MotionEvent.obtain(time,time+120,MotionEvent.ACTION_UP,x+dx*screen.width()/160,y+dy*screen.height()/144,0);check(view.onTouchEvent(down),"Native menu accepts the gesture start");check(view.onTouchEvent(up),"Native menu accepts the gesture end");down.recycle();up.recycle();}
 static View find(View view,Class<?> kind){if(kind.isInstance(view))return view;if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++){View result=find(((ViewGroup)view).getChildAt(i),kind);if(result!=null)return result;}return null;}
 static int top(View view){int y=view.getTop();while(view.getParent() instanceof View){view=(View)view.getParent();y+=view.getTop()-view.getScrollY();}return y;}
 static void checkEncounters(CrystalAwakeningTrackingView view,Object session,Client fake,String output)throws Exception{
  org.json.JSONObject catalog=(org.json.JSONObject)get(session,"catalog"),tables=(org.json.JSONObject)get(session,"encounters");Class<?> sceneType=Class.forName(view.getClass().getName()+"$Scene");
  Method sceneMethod=method(view.getClass(),"scene",session.getClass(),String.class,org.json.JSONObject.class),collision=method(view.getClass(),"collision",sceneType,byte[].class,int.class,int.class),encounters=method(view.getClass(),"encounters",session.getClass(),String.class,byte[].class,sceneType,byte[].class,org.json.JSONObject.class);
  byte[] saved=fake.ram.clone();String route=null,town=null;for(Iterator<String> it=catalog.keys();it.hasNext();){String key=it.next(),name=catalog.getJSONObject(key).getString("name");if(name.equals("Route29"))route=key;if(name.equals("New Bark Town"))town=key;}
  check(route!=null&&town!=null,"Native field names");
  for(String key:new String[]{route,town}){System.out.println("Checking encounters "+key);
   org.json.JSONObject metadata=catalog.getJSONObject(key);Object scene=sceneMethod.invoke(view,session,key,metadata);byte[] blocks=(byte[])get(scene,"blocks");int width=metadata.getInt("width")*2,height=metadata.getInt("height")*2;boolean foundGrass=false,foundGround=false,foundFish=false;
   for(int y=0;y<height;y++)for(int x=0;x<width;x++){
    int tile=(int)collision.invoke(null,scene,blocks,x,y);fake.ram[0xcba]=(byte)x;fake.ram[0xcb9]=(byte)y;fake.ram[0x269]=1;
    if(key.equals(route)&&tile==0x18&&!foundGrass){Object list=encounters.invoke(view,session,key,fake.ram,scene,blocks,metadata);check(!((List<?>)get(list,"rows")).isEmpty(),"Grass shows native catches");foundGrass=true;}
    if(key.equals(route)&&tile==0&&!foundGround){Object list=encounters.invoke(view,session,key,fake.ram,scene,blocks,metadata);check(((List<?>)get(list,"rows")).isEmpty(),"Leaving grass removes catches");foundGround=true;}
    if(key.equals(town)&&!tables.getJSONArray("waterTiles").getBoolean(tile)&&!foundFish)for(int direction=0;direction<4;direction++){
     int facing=(int)collision.invoke(null,scene,blocks,x+(direction==2?-1:direction==3?1:0),y+(direction==0?1:direction==1?-1:0));if(facing<0||!tables.getJSONArray("waterTiles").getBoolean(facing))continue;
     fake.ram[0x4de]=(byte)(direction<<2);Object list=encounters.invoke(view,session,key,fake.ram,scene,blocks,metadata);List<?> methods=(List<?>)get(list,"methods");check(methods.containsAll(Arrays.asList("Old Rod","Good Rod","Super Rod")),"Facing water offers all fishing rods");
     @SuppressWarnings("unchecked") List<List<?>> groups=(List<List<?>>)get(list,"groups");
     for(int size:new int[]{1240,1920})for(int i=0;i<methods.size();i++){Bitmap image=Bitmap.createBitmap(size,1080,Bitmap.Config.ARGB_8888);Paint paint=new Paint();paint.setTextAlign(Paint.Align.CENTER);((Method)get(session,"drawCatches")).invoke(get(session,"catches"),new Canvas(image),paint,methods.get(i),groups.get(i));check(paint.getTextAlign()==Paint.Align.LEFT,"Encounter panel resets inherited text alignment");RectF bounds=(RectF)get(session,"catches").getClass().getMethod("getBounds").invoke(get(session,"catches"));check(bounds.top>=0&&bounds.bottom<=1080&&bounds.right<=size,"Fishing method fits either display");image.recycle();}foundFish=true;break;
    }
   }
   check(key.equals(route)?foundGrass&&foundGround:foundFish,"Native terrain coverage");
  }System.arraycopy(saved,0,fake.ram,0,4096);
 }
 static void bindSettingsProvider()throws Exception{
  Object manager=Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
  Method acquire=null;for(Method m:manager.getClass().getMethods())if(m.getName().equals("getContentProviderExternal"))acquire=m;
  Object[] params=new Object[acquire.getParameterCount()];Class<?>[] types=acquire.getParameterTypes();int strings=0;
  for(int i=0;i<params.length;i++)params[i]=types[i]==String.class?(strings++==0?"settings":"CrystalRenderProbe"):types[i]==int.class?0:types[i]==android.os.IBinder.class?new android.os.Binder():null;
  Object holder=acquire.invoke(manager,params);Object provider=get(holder,"provider");
  for(String namespace:new String[]{"Config","System","Secure","Global"}){Class<?> config=Class.forName("android.provider.Settings$"+namespace);Object cache=field(config,"sNameValueCache").get(null);Object providerHolder=get(cache,"mProviderHolder");set(providerHolder,"mContentProvider",provider);}
 }
}
