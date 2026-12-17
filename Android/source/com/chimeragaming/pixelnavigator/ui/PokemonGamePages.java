package com.chimeragaming.pixelnavigator.ui;

import android.app.AlertDialog;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.EditText;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;

/** Shared navigation and native RAM pages; tracker rendering remains in its original page. */
public final class PokemonGamePages extends FrameLayout {
    private final ViewGroup hud;
    private final boolean pokemon,castlevania;
    private final String game;
    private final Object gameProfile;
    private final View achievementsHit;
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final List<RectF> nav=new ArrayList<>();
    private final String[] labels;
    private final Object[] tabs;
    private final PokemonRamReader reader;
    private final LinearLayout body;
    private final TextView title,status;
    private final HorizontalScrollView pocketScroll;
    private final LinearLayout pockets;
    private final ScrollView scroll;
    private final CrystalNativeMenus crystalMenu;
    private final UnboundNativeMenus unboundMenu;
    private final CloverNativeMenus cloverMenu;
    private final OdysseyNativeMenus odysseyMenu;
    private final CrownNativeMenus crownMenu;
    private final TreJohtoNativeMenus treMenu;
    private final MonomythNativeMenus monomythMenu;
    private final boolean monomythAssetsMissing;
    private final CrownNativeParty crownPartyMenu;
    private final LinearLayout column;
    private ScheduledExecutorService worker;
    private CrystalRamActions ramActions;
    private UnboundRamActions unboundActions;
    private CloverRamActions cloverActions;
    private OdysseyRamActions odysseyActions;
    private CrownRamActions crownActions;
    private TreJohtoRamActions treActions;
    private MonomythRamActions monomythActions;
    private ExecutorService treFrameWorker;
    private ExecutorService treInputWorker;
    private TreJohtoLiveFrame.Stream treFrameStream;
    private RetroArchMemoryClient treFrameClient;
    private RetroArchMemoryClient treInputFrameClient;
    private TreJohtoGameInput treGameInput;
    private TreJohtoMenuLauncher treLauncher;
    private final AtomicBoolean treInputPending=new AtomicBoolean();
    private final Runnable treFramePoll=this::pollTreFrame;
    private long treFrameRequestAt;
    private volatile int menuRequest;
    private volatile boolean actionPending;
    private volatile boolean validatedNativeMenuReady;
    private volatile long validatedNativeMenuAt;
    private volatile String mode="Bag";
    private volatile int selected=-1,pocket;
    private String rendered="";
    private int pressed=-1;
    private int controllerRow;
    private final HudContentInput controllerInput=new HudContentInput();

    public static void install(View view){try{
        ViewGroup hud=(ViewGroup)view;PokemonGamePages page=new PokemonGamePages(hud);
        Field holder=view.getClass().getDeclaredField("gamePages");holder.setAccessible(true);holder.set(view,page);
        for(String name:new String[]{"questsHit","mapHit","settingsHit","dexHit","hubHit"}){View hit=(View)field(view,name);hit.setFocusable(false);hit.setFocusableInTouchMode(false);hit.clearFocus();}
        hud.setFocusable(true);hud.setFocusableInTouchMode(true);hud.setDefaultFocusHighlightEnabled(false);
        View old=(View)field(view,"questPage");ViewGroup parent=(ViewGroup)old.getParent();int index=parent.indexOfChild(old);parent.removeView(old);
        Field slot=view.getClass().getDeclaredField("questPage");slot.setAccessible(true);slot.set(view,page);parent.addView(page,index,new FrameLayout.LayoutParams(-1,-1));page.setVisibility(GONE);
    }catch(Exception error){throw new IllegalStateException("Shared game navigation unavailable",error);}}
    private PokemonGamePages(ViewGroup hud)throws Exception {
        super(hud.getContext());this.hud=hud;Object profile=field(hud,"game");gameProfile=profile;game=(String)call(profile,"getId");pokemon="pokemon".equals(call(profile,"getCategoryId"));castlevania=game.startsWith("castlevania_");
        Class<?> tab=Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView$Tab");Object bag=tab.getField("QUESTS").get(null),map=tab.getField("MAP").get(null),settings=tab.getField("SETTINGS").get(null),dex=tab.getField("DEX").get(null);
        labels=pokemon?new String[]{"Bag","Party","Map","Dex","Settings","Achievements"}:castlevania?new String[]{"Hub","Map","Settings","Achievements"}:new String[]{"Map","Settings","Achievements"};
        tabs=pokemon?new Object[]{bag,bag,map,dex,settings,null}:castlevania?new Object[]{bag,map,settings,null}:new Object[]{map,settings,null};
        achievementsHit=RetroAchievementsControl.hit(getContext(),profile);hud.addView(achievementsHit);
        setBackgroundColor(Color.rgb(2,7,17));column=new LinearLayout(getContext());column.setOrientation(LinearLayout.VERTICAL);int padding=dp(18);column.setPadding(padding,padding,padding,padding);addView(column,new LayoutParams(-1,-1));
        title=text("Bag",23,true);column.addView(title);status=text("Reading game RAM...",14,false);status.setTextColor(Color.rgb(149,186,194));column.addView(status);
        pocketScroll=new HorizontalScrollView(getContext());pocketScroll.setHorizontalScrollBarEnabled(false);pockets=new LinearLayout(getContext());pockets.setOrientation(LinearLayout.HORIZONTAL);pocketScroll.addView(pockets);column.addView(pocketScroll,new LinearLayout.LayoutParams(-1,dp(56)));
        scroll=new ScrollView(getContext());scroll.setFillViewport(true);body=new LinearLayout(getContext());body.setOrientation(LinearLayout.VERTICAL);scroll.addView(body);column.addView(scroll,new LinearLayout.LayoutParams(-1,0,1));
        View tracker=(View)field(hud,"telemetrySource");reader=pokemon?new PokemonRamReader(getContext(),tracker,game):null;
        crystalMenu=game.equals("pokemon_crystal_awakening")?new CrystalNativeMenus(getContext(),()->hud.invalidate()):null;
        unboundMenu=game.equals("pokemon_unbound")?new UnboundNativeMenus(getContext(),()->hud.invalidate()):null;
        cloverMenu=game.equals("pokemon_clover")?new CloverNativeMenus(getContext(),()->hud.invalidate()):null;
        odysseyMenu=game.equals("pokemon_odyssey")?new OdysseyNativeMenus(getContext(),()->hud.invalidate()):null;
        if(crystalMenu!=null){column.setVisibility(GONE);addView(crystalMenu,new LayoutParams(-1,-1));}
        if(unboundMenu!=null){column.setVisibility(GONE);addView(unboundMenu,new LayoutParams(-1,-1));}
        if(cloverMenu!=null){column.setVisibility(GONE);addView(cloverMenu,new LayoutParams(-1,-1));}
        if(odysseyMenu!=null){column.setVisibility(GONE);addView(odysseyMenu,new LayoutParams(-1,-1));}
        MonomythNativeMenus nativeMonomyth=null;
        if(game.equals("pokemon_monomyth"))try{nativeMonomyth=new MonomythNativeMenus(getContext(),()->hud.invalidate());}
        catch(Exception unavailable){android.util.Log.w("MonomythMenus","Native game assets unavailable",unavailable);}
        monomythMenu=nativeMonomyth;monomythAssetsMissing=game.equals("pokemon_monomyth")&&monomythMenu==null;
        if(monomythMenu!=null){
            column.setVisibility(GONE);addView(monomythMenu,new LayoutParams(-1,-1));
            monomythMenu.onClose(this::closeTreMenu);
            monomythMenu.operations((action,mon,item,first,second)->nativeAction(()->{
                final int request=menuRequest;
                if(monomythActions==null)monomythActions=new MonomythRamActions(getContext());
                String result=monomythActions.apply(action,mon,item,first,second);
                List<PokemonRamReader.Mon> members=null;List<PokemonRamReader.Pocket> inventory=null;int[] registered=null;
                try{members=reader.party();}catch(Exception waiting){}
                try{inventory=reader.bag();registered=reader.monomythRegisteredItems();}catch(Exception waiting){}
                final List<PokemonRamReader.Mon> nextMembers=members;final List<PokemonRamReader.Pocket> nextInventory=inventory;final int[] nextRegistered=registered;
                post(()->{if(request==menuRequest&&isShown()){
                    if(nextMembers!=null)monomythMenu.party(nextMembers);if(nextInventory!=null)monomythMenu.bag(nextInventory);if(nextRegistered!=null)monomythMenu.registeredItems(nextRegistered);
                    monomythMenu.result(result);hud.invalidate();
                }});
            }));
        }
        crownMenu=game.equals("pokemon_crown")?new CrownNativeMenus(getContext(),()->hud.invalidate()):null;
        crownPartyMenu=game.equals("pokemon_crown")?new CrownNativeParty(getContext()):null;
        if(crownMenu!=null){column.setVisibility(GONE);addView(crownMenu,new LayoutParams(-1,-1));}
        if(crownPartyMenu!=null){crownPartyMenu.setVisibility(GONE);addView(crownPartyMenu,new LayoutParams(-1,-1));}
        if(crownMenu!=null)crownMenu.operations((action,item,slot,amount)->nativeAction(()->{
            if(crownActions==null)crownActions=new CrownRamActions();
            String result=crownActions.apply(action,item,slot,amount);
            List<PokemonRamReader.Pocket> inventory=reader.bag();List<CrownRamActions.Member> members=crownActions.party();
            post(()->{crownMenu.bag(inventory);crownMenu.party(members);crownMenu.result(result,action.equals("give")||action.equals("use"));});
        }));
        treMenu=game.equals("pokemon_team_rocket_edition_dragonsden")?new TreJohtoNativeMenus(getContext(),()->hud.invalidate()):null;
        if(treMenu!=null){column.setVisibility(GONE);addView(treMenu,new LayoutParams(-1,-1));}
        if(treMenu!=null)treMenu.onClose(this::closeTreMenu);
        if(treMenu!=null)treMenu.operations((action,mon,item,first,second)->nativeAction(()->{
            if(action.equals("fieldMove")){
                if(!treInputPending.compareAndSet(false,true))
                    throw new IllegalStateException("Game input is busy. Try again.");
                try{
                    String result=TreJohtoFieldMoveAction.use(mon,first);
                    post(()->treMenu.result(result));
                }finally{treInputPending.set(false);}
                return;
            }
            if(treActions==null)treActions=new TreJohtoRamActions(getContext());
            String result=treActions.apply(action,mon,item,first,second);
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> inventory=reader.bag();
            post(()->{treMenu.party(party);treMenu.bag(inventory);treMenu.result(result);});
        }));
        if(crownPartyMenu!=null)crownPartyMenu.actions((action,slot)->{
            if(action.equals("give")){
                try{show("Bag",-1);crownMenu.giveTo(slot);}
                catch(Exception unavailable){crownPartyMenu.result("Bag unavailable.");}
            }else if(action.equals("nickname"))nickname(slot);
        });
        if(crystalMenu!=null)crystalMenu.operations((action,mon,item,first,second)->nativeAction(()->{
            if(ramActions==null)ramActions=new CrystalRamActions(getContext());
            String result=ramActions.apply(action,mon,item,first,second);
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> inventory=reader.bag();
            post(()->{crystalMenu.party(party);crystalMenu.bag(inventory);crystalMenu.result(result);});
        }));
        if(unboundMenu!=null)unboundMenu.operations((action,mon,item,first,second)->nativeAction(()->{
            if(!reader.nativeUnboundSupported())throw new IllegalStateException("This cartridge layout is unavailable.");
            if(unboundActions==null)unboundActions=new UnboundRamActions(getContext());
            String result=unboundActions.apply(action,mon,item,first,second);
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> inventory=reader.bag();
            post(()->{unboundMenu.party(party);unboundMenu.bag(inventory);unboundMenu.result(result);});
        }));
        if(cloverMenu!=null)cloverMenu.operations((action,mon,item,first,second)->nativeAction(()->{
            if(cloverActions==null)cloverActions=new CloverRamActions(getContext());
            String result=cloverActions.apply(action,mon,item,first,second);
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> inventory=reader.bag();int registered=reader.cloverRegisteredItem();
            post(()->{cloverMenu.party(party);cloverMenu.bag(inventory);cloverMenu.registeredItem(registered);cloverMenu.result(result);});
        }));
        if(odysseyMenu!=null)odysseyMenu.operations((action,mon,item,first,second)->nativeAction(()->{
            if(odysseyActions==null)odysseyActions=new OdysseyRamActions(getContext());
            String result=odysseyActions.apply(action,mon,item,first,second);
            post(()->odysseyMenu.result(result));
        }));
    }
    private void closeTreMenu(){
        try{
            Method method=hud.getClass().getDeclaredMethod("showTab",tabs[2].getClass());
            method.setAccessible(true);method.invoke(hud,tabs[2]);hud.invalidate();
        }catch(Exception unavailable){}
    }
    private void closeTreOwned(){
        ExecutorService queue=treInputWorker;
        if(queue==null)return;
        try{queue.execute(()->{
            if(treLauncher!=null&&treLauncher.isOwned())
                try{treLauncher.closeOwned();}catch(Exception ignored){}
        });}catch(java.util.concurrent.RejectedExecutionException ignored){}
    }
    private void openTreNativeMenu(String requested,int request){
        ExecutorService queue=treInputWorker;
        if(queue==null||treMenu==null||!(requested.equals("Bag")||requested.equals("Party")))return;
        try{queue.execute(()->{
            if(request!=menuRequest||!isShown())return;
            treInputPending.set(true);
            try{
                if(treInputFrameClient==null)treInputFrameClient=new RetroArchMemoryClient();
                if(treGameInput==null)treGameInput=new TreJohtoGameInput();
                if(treLauncher==null)treLauncher=new TreJohtoMenuLauncher(treGameInput,treInputFrameClient);
                boolean opened=treLauncher.open(requested.equals("Bag")?
                        TreJohtoMenuLauncher.Target.BAG:TreJohtoMenuLauncher.Target.PARTY);
                post(()->{
                    if(request!=menuRequest||!isShown())return;
                    treMenu.nativeHint(opened?"Reading game menu...":"Open this menu in the game.");
                    treFrameRequestAt=0;
                });
            }catch(Exception failure){
                post(()->{
                    if(request!=menuRequest||!isShown())return;
                    treMenu.nativeHint("Game menu unavailable.");
                    AlertDialog dialog=new AlertDialog.Builder(getContext()).setTitle("Game menu unavailable")
                            .setMessage(failure.getMessage()==null?"Could not open the game menu.":failure.getMessage())
                            .setPositiveButton("Close",null).create();
                    PopupTheme.show(dialog);
                });
            }finally{treInputPending.set(false);}
        });}catch(java.util.concurrent.RejectedExecutionException ignored){}
    }
    private void sendTreButtons(TreJohtoNativeMenuDetector.Kind expected,int[] buttons){
        ExecutorService queue=treInputWorker;
        if(queue==null||expected==null||expected==TreJohtoNativeMenuDetector.Kind.OTHER||
                buttons==null||buttons.length!=1||!treInputPending.compareAndSet(false,true))return;
        int[] requested=buttons.clone();
        final int request=menuRequest;
        try{queue.execute(()->{
            try{
                if(request!=menuRequest||!isShown())return;
                if(treInputFrameClient==null)treInputFrameClient=new RetroArchMemoryClient();
                TreJohtoLiveFrame.Frame before=TreJohtoLiveFrame.capture(treInputFrameClient);
                int[] pixels=TreJohtoLiveFrame.renderArgb(before);
                long callback2=TreJohtoNativeMenuDetector.callback2(treInputFrameClient);
                TreJohtoNativeMenuDetector.Kind current=TreJohtoNativeMenuDetector.detect(before,callback2,pixels);
                if(current!=expected||request!=menuRequest||!isShown())return;
                if(treGameInput==null)treGameInput=new TreJohtoGameInput();
                boolean rootBack=requested[0]==TreJohtoGameInput.B&&
                        (expected==TreJohtoNativeMenuDetector.Kind.BAG||
                         expected==TreJohtoNativeMenuDetector.Kind.PARTY)&&
                        TreJohtoTouchMapper.currentIndex(expected,pixels,treMenu.partyCount())>=0;
                if(rootBack&&treLauncher!=null&&treLauncher.isOwned()){
                    if(!treLauncher.closeOwned())
                        throw new IllegalStateException("The game menu did not close.");
                    post(()->{if(request==menuRequest&&isShown())closeTreMenu();});
                    return;
                }
                if(!treGameInput.pressSequence(requested))throw new IllegalStateException("The game did not accept that button press.");
                if(rootBack&&treRootMenuExited(expected,callback2))
                    post(()->{if(request==menuRequest&&isShown())closeTreMenu();});
            }catch(Exception failure){
                post(()->{
                    if(!isShown())return;
                    String detail=failure.getMessage()==null?"Game input is unavailable.":failure.getMessage();
                    AlertDialog dialog=new AlertDialog.Builder(getContext()).setTitle("Game input unavailable")
                            .setMessage(detail).setPositiveButton("Close",null).create();
                    PopupTheme.show(dialog);
                });
            }finally{treInputPending.set(false);}
        });}catch(java.util.concurrent.RejectedExecutionException ignored){treInputPending.set(false);}
    }
    private boolean treRootMenuExited(TreJohtoNativeMenuDetector.Kind before,long beforeCallback){
        long deadline=android.os.SystemClock.uptimeMillis()+1000;
        int stable=0;
        long lastCallback=0;
        while(android.os.SystemClock.uptimeMillis()<deadline){
            long first=TreJohtoNativeMenuDetector.callback2(treInputFrameClient);
            TreJohtoLiveFrame.Frame frame=TreJohtoLiveFrame.capture(treInputFrameClient);
            long second=TreJohtoNativeMenuDetector.callback2(treInputFrameClient);
            int[] pixels=TreJohtoLiveFrame.renderArgb(frame);
            if(first==0||first!=second||pixels==null){stable=0;continue;}
            TreJohtoNativeMenuDetector.Kind now=TreJohtoNativeMenuDetector.detect(frame,second,pixels);
            if(now==before||(second==beforeCallback&&
                    TreJohtoStartMenuPixels.detect(pixels)==null)){stable=0;continue;}
            stable=second==lastCallback?stable+1:1;
            lastCallback=second;
            if(stable>=2)return true;
        }
        return false;
    }
    private int[] treNativePixels(TreJohtoNativeMenuDetector.Kind expected){
        TreJohtoLiveFrame.Frame frame=TreJohtoLiveFrame.capture(treInputFrameClient);
        int[] pixels=TreJohtoLiveFrame.renderArgb(frame);
        if(pixels==null)return null;
        long callback2=TreJohtoNativeMenuDetector.callback2(treInputFrameClient);
        return TreJohtoNativeMenuDetector.detect(frame,callback2,pixels)==expected?pixels:null;
    }
    private static boolean sameTreBagTarget(int[] source,int[] current,int target){
        if(source==null||current==null||source.length<240*160||current.length<240*160)return false;
        for(int y=6;y<19;y++)for(int x=25;x<91;x++)
            if(source[y*240+x]!=current[y*240+x])return false;
        int top=20+target*16;
        for(int y=top;y<top+10;y++)for(int x=121;x<202;x++)
            if(source[y*240+x]!=current[y*240+x])return false;
        return true;
    }
    private static boolean sameTreBagPopup(int[] source,int[] current){
        if(source==null||current==null||source.length<240*160||current.length<240*160)return false;
        for(int y=6;y<19;y++)for(int x=25;x<91;x++)
            if(source[y*240+x]!=current[y*240+x])return false;
        for(int y=101;y<143;y++)for(int x=0;x<105;x++)
            if(source[y*240+x]!=current[y*240+x])return false;
        return true;
    }
    private boolean selectTrePopup(TreJohtoNativeMenuDetector.Kind kind,int target,int partyCount,
                                   int[] sourcePixels,int[] pixels,int request)throws Exception{
        int source=TreJohtoTouchMapper.popupCurrentIndex(kind,sourcePixels,partyCount);
        if(source<0)return false;
        int cursor=TreJohtoTouchMapper.popupCurrentIndex(kind,pixels,partyCount);
        if(cursor<0||kind==TreJohtoNativeMenuDetector.Kind.BAG&&
                !sameTreBagPopup(sourcePixels,pixels))return true;
        if(treGameInput==null)treGameInput=new TreJohtoGameInput();
        for(int step=0;step<5;step++){
            if(request!=menuRequest||!isShown())return true;
            int button=TreJohtoTouchMapper.popupButtonToward(kind,cursor,target);
            if(button==0)return true;
            if(button==TreJohtoGameInput.A||button==TreJohtoGameInput.B){
                if(!treGameInput.press(button))
                    throw new IllegalStateException("The game did not accept that menu choice.");
                return true;
            }
            if(!treGameInput.press(button))
                throw new IllegalStateException("The game did not accept popup navigation.");
            int previous=cursor;
            long deadline=android.os.SystemClock.uptimeMillis()+450;
            do{
                pixels=treNativePixels(kind);
                if(pixels==null||request!=menuRequest||!isShown())return true;
                cursor=TreJohtoTouchMapper.popupCurrentIndex(kind,pixels,partyCount);
                if(cursor<0)return true;
            }while(cursor==previous&&android.os.SystemClock.uptimeMillis()<deadline);
            if(cursor==previous)
                throw new IllegalStateException("The game popup did not move.");
        }
        return true;
    }
    private void selectTreTarget(TreJohtoNativeMenuDetector.Kind expected,int target,int partyCount,int[] sourcePixels){
        ExecutorService queue=treInputWorker;
        if(queue==null||(expected!=TreJohtoNativeMenuDetector.Kind.BAG&&
                expected!=TreJohtoNativeMenuDetector.Kind.PARTY&&
                expected!=TreJohtoNativeMenuDetector.Kind.SUMMARY)||
                target<0||target>6||!treInputPending.compareAndSet(false,true))return;
        final int request=menuRequest;
        try{queue.execute(()->{
            try{
                if(treInputFrameClient==null)treInputFrameClient=new RetroArchMemoryClient();
                int[] pixels=treNativePixels(expected);
                if(pixels==null||request!=menuRequest||!isShown())return;
                if(selectTrePopup(expected,target,partyCount,sourcePixels,pixels,request))return;
                if(expected==TreJohtoNativeMenuDetector.Kind.BAG&&
                        !sameTreBagTarget(sourcePixels,pixels,target))return;
                int cursor=expected==TreJohtoNativeMenuDetector.Kind.SUMMARY?
                        TreJohtoTouchMapper.pageCurrentIndex(pixels):
                        TreJohtoTouchMapper.currentIndex(expected,pixels,partyCount);
                if(expected==TreJohtoNativeMenuDetector.Kind.SUMMARY&&
                        cursor!=TreJohtoTouchMapper.pageCurrentIndex(sourcePixels))return;
                if(cursor<0)return;
                if(treGameInput==null)treGameInput=new TreJohtoGameInput();
                for(int step=0;step<8&&cursor!=target;step++){
                    if(request!=menuRequest||!isShown())return;
                    int direction;
                    if(expected==TreJohtoNativeMenuDetector.Kind.PARTY&&cursor==0)
                        direction=TreJohtoGameInput.RIGHT;
                    else if(expected==TreJohtoNativeMenuDetector.Kind.PARTY&&target==0)
                        direction=TreJohtoGameInput.LEFT;
                    else if(expected==TreJohtoNativeMenuDetector.Kind.SUMMARY)
                        direction=target>cursor?TreJohtoGameInput.RIGHT:TreJohtoGameInput.LEFT;
                    else direction=target>cursor?TreJohtoGameInput.DOWN:TreJohtoGameInput.UP;
                    if(!treGameInput.press(direction))throw new IllegalStateException("The game did not accept menu navigation.");
                    int previous=cursor;
                    long deadline=android.os.SystemClock.uptimeMillis()+450;
                    do{
                        pixels=treNativePixels(expected);
                        if(pixels==null||request!=menuRequest||!isShown())return;
                        cursor=expected==TreJohtoNativeMenuDetector.Kind.SUMMARY?
                                TreJohtoTouchMapper.pageCurrentIndex(pixels):
                                TreJohtoTouchMapper.currentIndex(expected,pixels,partyCount);
                        if(cursor<0)return;
                    }while(cursor==previous&&android.os.SystemClock.uptimeMillis()<deadline);
                    if(cursor==previous)throw new IllegalStateException("The game menu did not move.");
                }
                if(cursor!=target||request!=menuRequest||!isShown())return;
                if(expected==TreJohtoNativeMenuDetector.Kind.SUMMARY)return;
                pixels=treNativePixels(expected);
                if(pixels==null||TreJohtoTouchMapper.currentIndex(expected,pixels,partyCount)!=target)return;
                if(!treGameInput.press(TreJohtoGameInput.A))
                    throw new IllegalStateException("The game did not accept that selection.");
            }catch(Exception failure){
                post(()->{
                    if(!isShown())return;
                    String detail=failure.getMessage()==null?"Game menu selection is unavailable.":failure.getMessage();
                    AlertDialog dialog=new AlertDialog.Builder(getContext()).setTitle("Game menu selection unavailable")
                            .setMessage(detail).setPositiveButton("Close",null).create();
                    PopupTheme.show(dialog);
                });
            }finally{treInputPending.set(false);}
        });}catch(java.util.concurrent.RejectedExecutionException ignored){treInputPending.set(false);}
    }
    private interface NativeAction {void run()throws Exception;}
    private void nativeAction(NativeAction action){
        ScheduledExecutorService queue=worker;if(queue==null||actionPending||getVisibility()!=VISIBLE)return;
        final int request=menuRequest;actionPending=true;
        queue.execute(()->{try{if(request==menuRequest&&isShown())action.run();}catch(Exception unavailable){post(()->{String message=unavailable.getMessage()==null?"Game is busy.":unavailable.getMessage();if(monomythMenu!=null)monomythMenu.result(message);else if(crystalMenu!=null)crystalMenu.result(message);else if(unboundMenu!=null)unboundMenu.result(message);else if(cloverMenu!=null)cloverMenu.result(message);else if(odysseyMenu!=null)odysseyMenu.result(message);else if(treMenu!=null)treMenu.result(message);else if(crownPartyMenu!=null&&mode.equals("Party"))crownPartyMenu.result(message);else if(crownMenu!=null)crownMenu.result(message,false);});}finally{actionPending=false;}});
    }
    private void nickname(int slot){
        EditText input=new EditText(getContext());input.setSingleLine(true);input.setText(crownPartyMenu.name(slot));input.setSelectAllOnFocus(true);
        input.setTextColor(Color.WHITE);input.setHintTextColor(0xff8faebc);input.setHint("Nickname");
        LinearLayout content=new LinearLayout(getContext());content.setPadding(dp(20),dp(8),dp(20),dp(8));content.addView(input,new LinearLayout.LayoutParams(-1,-2));
        AlertDialog dialog=new AlertDialog.Builder(getContext()).setTitle("Nickname").setView(content)
            .setNegativeButton("Back",null).setPositiveButton("Save",(choice,which)->{
                String value=input.getText().toString().trim();
                nativeAction(()->{
                    if(crownActions==null)crownActions=new CrownRamActions();
                    String result=crownActions.rename(slot,value);
                    List<PokemonRamReader.Mon> party=reader.party();
                    post(()->{crownPartyMenu.party(party);crownPartyMenu.result(result);});
                });
            }).create();
        PopupTheme.show(dialog);
    }
    static Object field(Object object,String name)throws Exception{return PokemonRamReader.field(object,name);}
    static Object call(Object object,String method)throws Exception{return object.getClass().getMethod(method).invoke(object);}
    private int dp(float value){return Math.round(value*getResources().getDisplayMetrics().density);}
    @Override protected void onLayout(boolean changed,int left,int top,int right,int bottom){
        super.onLayout(changed,left,top,right,bottom);
        if(crystalMenu!=null||unboundMenu!=null||cloverMenu!=null||odysseyMenu!=null||crownMenu!=null||treMenu!=null||monomythMenu!=null)try{
            Rect content=(Rect)field(hud,"contentRect");
            RectF header=art((RectF)call(field(hud,"layout"),"getStatus"));
            int inset=Math.max(0,Math.round(header.bottom-content.top))+dp(6);
            View menu=crystalMenu!=null?crystalMenu:unboundMenu!=null?unboundMenu:cloverMenu!=null?cloverMenu:odysseyMenu!=null?odysseyMenu:crownMenu!=null?crownMenu:treMenu!=null?treMenu:monomythMenu;
            menu.layout(0,inset,getWidth(),Math.max(inset,getHeight()-dp(6)));
            if(crownPartyMenu!=null)crownPartyMenu.layout(0,inset,getWidth(),Math.max(inset,getHeight()-dp(6)));
        }catch(Exception error){throw new IllegalStateException("Native menu layout unavailable",error);}
    }
    private TextView text(String value,int size,boolean bold){TextView text=new TextView(getContext());text.setText(value);text.setTextColor(Color.rgb(235,234,225));text.setTextSize(size);if(bold)text.setTypeface(Typeface.DEFAULT,Typeface.BOLD);text.setPadding(0,dp(8),0,dp(8));return text;}
    private static PokemonGamePages page(View hud)throws Exception{return (PokemonGamePages)field(hud,"gamePages");}
    public static String nativeMenuStatus(View hud,String status){
        try{PokemonGamePages page=page(hud);if(page!=null)return nativeMenuStatus(page.game,page.mode,page.getVisibility()==VISIBLE&&page.isShown(),page.validatedNativeMenuReady,page.validatedNativeMenuAt,android.os.SystemClock.uptimeMillis(),status);}catch(Exception unavailable){}
        return status;
    }
    static String nativeMenuStatus(String game,String mode,boolean visible,boolean ready,long frameAt,long now,String status){
        long age=now-frameAt;
        if(("Bag".equals(mode)||"Party".equals(mode))&&visible&&ready&&age>=0&&age<=800){
            if("pokemon_unbound".equals(game)&&"Start Unbound in RetroArch and enable Network Commands".equals(status))return "Connected";
            if("pokemon_odyssey".equals(game)&&"Waiting for Odyssey gameplay…".equals(status))return "Connected";
            if("pokemon_team_rocket_edition_dragonsden".equals(game)&&age<=350&&"Transition".equals(status))return "Live";
        }
        return status;
    }
    public static void geometry(View hud){try{PokemonGamePages page=page(hud);if(page!=null)page.layoutNavigation();}catch(Exception error){throw new IllegalStateException("Game navigation geometry unavailable",error);}}
    private RectF art(RectF original)throws Exception{float scale=(Float)field(hud,"artScale"),left=(Float)field(hud,"artLeft"),top=(Float)field(hud,"artTop");return new RectF(left+original.left*scale,top+original.top*scale,left+original.right*scale,top+original.bottom*scale);}
    private void layoutNavigation()throws Exception {
        Object layout=field(hud,"layout");boolean wide=(Boolean)call(layout,"getWide");@SuppressWarnings("unchecked") List<RectF> original=(List<RectF>)call(layout,"getNav");RectF union=new RectF(original.get(0));for(RectF rect:original)union.union(rect);
        if(pokemon&&wide){union.top=15;union.bottom=808;}else if(pokemon){union.set(9,10,1333,74);}
        if(castlevania){@SuppressWarnings("unchecked") List<RectF> expanded=CastlevaniaHud.navigationBounds(hud);union=new RectF(expanded.get(0));for(RectF rect:expanded)union.union(rect);}
        RectF actual=art(union);float scale=(Float)field(hud,"artScale"),gap=10*scale;nav.clear();
        for(int i=0;i<labels.length;i++){if(wide){float height=(actual.height()-gap*(labels.length-1))/labels.length;nav.add(new RectF(actual.left,actual.top+i*(height+gap),actual.right,actual.top+i*(height+gap)+height));}else{float width=(actual.width()-gap*(labels.length-1))/labels.length;nav.add(new RectF(actual.left+i*(width+gap),actual.top,actual.left+i*(width+gap)+width,actual.bottom));}}
        for(String name:new String[]{"questsRect","mapRect","settingsRect","dexRect"})((Rect)field(hud,name)).setEmpty();
        for(int i=0;i<labels.length;i++){String name=labels[i].equals("Bag")||labels[i].equals("Hub")?"questsRect":labels[i].equals("Map")?"mapRect":labels[i].equals("Dex")?"dexRect":labels[i].equals("Settings")?"settingsRect":null;if(name!=null)nav.get(i).roundOut((Rect)field(hud,name));}
        ((View)field(hud,"questsHit")).setVisibility(pokemon||castlevania?VISIBLE:GONE);
        RectF ra=nav.get(nav.size()-1);achievementsHit.setVisibility(GameMapShell.isMapOnly(hud)?GONE:VISIBLE);
        achievementsHit.measure(View.MeasureSpec.makeMeasureSpec(Math.round(ra.width()),View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(Math.round(ra.height()),View.MeasureSpec.EXACTLY));
        achievementsHit.layout(Math.round(ra.left),Math.round(ra.top),Math.round(ra.right),Math.round(ra.bottom));
    }
    public static void drawNavigation(Canvas canvas,View hud){try{PokemonGamePages page=page(hud);if(page!=null)page.drawNav(canvas);}catch(Exception error){throw new IllegalStateException("Game navigation drawing unavailable",error);}}
    private void drawNav(Canvas canvas)throws Exception {
        if(nav.isEmpty())layoutNavigation();Object layout=field(hud,"layout");@SuppressWarnings("unchecked") List<RectF> old=(List<RectF>)call(layout,"getNav");RectF cover=art(old.get(0));for(RectF rect:old)cover.union(art(rect));for(RectF rect:nav)cover.union(rect);cover.inset(-dp(5),-dp(5));paint.setStyle(Paint.Style.FILL);paint.setColor(Color.rgb(2,7,17));canvas.drawRect(cover,paint);
        Object active=field(hud,"activeTab");boolean wide=(Boolean)call(layout,"getWide");float scale=(Float)field(hud,"artScale");
        for(int i=0;i<nav.size();i++){
            RectF rect=nav.get(i);boolean selected=active==tabs[i]&&(!pokemon||i>1||labels[i].equals(mode));
            paint.setColor(selected?Color.rgb(85,21,9):Color.rgb(13,15,15));canvas.drawRoundRect(rect,8*scale,8*scale,paint);paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(Math.max(1,2*scale));paint.setColor(selected?Color.rgb(231,68,25):Color.rgb(97,56,36));canvas.drawRoundRect(rect,8*scale,8*scale,paint);paint.setStyle(Paint.Style.FILL);
            if(labels[i].equals("Achievements")){RetroAchievementsControl.draw(canvas,getContext(),gameProfile,rect,(wide?24:21)*scale);continue;}
            paint.setTypeface(Typeface.DEFAULT_BOLD);paint.setTextSize((wide?24:21)*scale);paint.setTextAlign(Paint.Align.CENTER);paint.setColor(Color.rgb(227,220,191));float baseline=rect.centerY()-(paint.ascent()+paint.descent())/2;canvas.drawText(labels[i],rect.centerX(),baseline,paint);
        }paint.setTextAlign(Paint.Align.LEFT);
    }
    public static boolean touch(View hud,MotionEvent event){try{PokemonGamePages page=page(hud);return page!=null&&page.handle(event);}catch(Exception error){return false;}}
    public static boolean key(View hud,KeyEvent event){try{PokemonGamePages page=page(hud);return page!=null&&page.controllerInput.key(page,event);}catch(Exception unavailable){return HudContentInput.button(event.getKeyCode())!=0;}}
    public static boolean motion(View hud,MotionEvent event){try{PokemonGamePages page=page(hud);return page!=null&&page.controllerInput.motion(page,event);}catch(Exception unavailable){return false;}}
    void controllerButton(int button)throws Exception {
        Object active=field(hud,"activeTab");
        if(pokemon&&active==tabs[0]){
            if(crystalMenu!=null){crystalMenu.button(button);return;}
            if(unboundMenu!=null){unboundMenu.button(button);return;}
            if(cloverMenu!=null){cloverMenu.button(button);return;}
            if(odysseyMenu!=null){odysseyMenu.button(button);return;}
            if(treMenu!=null){treMenu.button(button);return;}
            if(monomythMenu!=null){monomythMenu.button(button);return;}
            if(crownMenu!=null&&mode.equals("Bag")){crownMenu.button(button);return;}
            if(crownPartyMenu!=null&&mode.equals("Party")){if(button==2&&!crownPartyMenu.back()){Method method=hud.getClass().getDeclaredMethod("showTab",tabs[2].getClass());method.setAccessible(true);method.invoke(hud,tabs[2]);}else if(button!=2)crownPartyMenu.button(button);return;}
            if(mode.equals("Bag")){
                if(button==16||button==32){int count=pockets.getChildCount();if(count>0){pocket=(pocket+(button==16?1:count-1))%count;rendered="";}}
                else if(button==64||button==128)scroll.smoothScrollBy(0,button==64?-dp(52):dp(52));
            }else if(selected>=0){if(button==2){selected=-1;rendered="";title.setText("Party");}}
            else{int count=body.getChildCount();if(count==0)return;controllerRow=Math.min(count-1,controllerRow);if(button==64||button==128)controllerRow=Math.max(0,Math.min(count-1,controllerRow+(button==64?-1:1)));if(button==1)body.getChildAt(controllerRow).performClick();else highlightParty();}
        }else if(pokemon&&active==tabs[3])controllerInput.dex((ViewGroup)field(hud,"dexPage"),button);
    }
    /** Crown's Bag changes pockets with L and R while the directions move through the item grid. */
    boolean shoulderButtons()throws Exception {return (monomythMenu!=null||crownMenu!=null&&mode.equals("Bag"))&&field(hud,"activeTab")==tabs[0];}
    private void highlightParty(){for(int i=0;i<body.getChildCount();i++)body.getChildAt(i).setBackgroundColor(i==controllerRow?Color.rgb(31,58,70):Color.TRANSPARENT);if(controllerRow<body.getChildCount())scroll.smoothScrollTo(0,body.getChildAt(controllerRow).getTop());}
    private boolean handle(MotionEvent event)throws Exception {
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){pressed=-1;for(int i=0;i<nav.size();i++)if(nav.get(i).contains(event.getX(),event.getY()))pressed=i;
            if(pressed<0&&pokemon){Object layout=field(hud,"layout");RectF party=art((RectF)call(layout,"getParty"));float gap=4*(Float)field(hud,"artScale"),width=(party.width()-7*gap)/6;
                if(event.getY()>=party.top&&event.getY()<=party.bottom)for(int slot=0;slot<6;slot++){float left=party.left+gap+slot*(width+gap);if(event.getX()>=left&&event.getX()<=left+width)pressed=100+slot;}}
            return pressed>=0;
        }
        if(pressed<0)return false;
        if(event.getActionMasked()==MotionEvent.ACTION_UP){int hit=pressed;pressed=-1;if(hit>=100){show("Party",hit-100);}else if(nav.get(hit).contains(event.getX(),event.getY())){if(labels[hit].equals("Achievements")){if(achievementsHit.isEnabled())achievementsHit.performClick();return true;}if(pokemon&&hit<2)show(labels[hit],-1);else if(castlevania&&hit==0)((View)field(hud,"hubHit")).performClick();else{if(labels[hit].equals("Map")){UnboundMapBrowser.returnToLive((View)field(hud,"mapPage"));CrownMapBrowser.returnToLive((View)field(hud,"mapPage"));if(game.equals("pokemon_clover"))CloverMapBrowser.returnToLive((View)field(hud,"mapPage"));if(game.equals("pokemon_crystal_awakening"))((com.chimeragaming.pixelnavigator.games.pokemoncrystalawakening.CrystalAwakeningTrackingView)field(hud,"telemetrySource")).returnToLive();}Method method=hud.getClass().getDeclaredMethod("showTab",tabs[hit].getClass());method.setAccessible(true);method.invoke(hud,tabs[hit]);}}hud.performClick();}
        else if(event.getActionMasked()==MotionEvent.ACTION_CANCEL)pressed=-1;return true;
    }
    public void show(String mode,int slot)throws Exception {
        validatedNativeMenuReady=false;
        treFrameRequestAt=0;
        if(treFrameStream!=null)treFrameStream.cancelPending();
        this.mode=mode;selected=slot;controllerRow=0;rendered="";title.setText(mode.equals("Party")&&slot>=0?"Pokémon stats":""+mode);status.setText("Reading game RAM...");body.removeAllViews();pocketScroll.setVisibility(mode.equals("Bag")?VISIBLE:GONE);
        if(crystalMenu!=null)crystalMenu.show(mode,slot);
        if(unboundMenu!=null)unboundMenu.show(mode,slot);
        if(cloverMenu!=null)cloverMenu.show(mode,slot);
        if(odysseyMenu!=null)odysseyMenu.show(mode,slot);
        if(monomythMenu!=null)monomythMenu.show(mode,slot);
        if(treMenu!=null){treMenu.live(null,TreJohtoNativeMenuDetector.Kind.OTHER);treMenu.show(mode,slot);}
        if(crownMenu!=null){boolean bag=mode.equals("Bag"),party=mode.equals("Party");crownMenu.setVisibility(bag?VISIBLE:GONE);crownPartyMenu.setVisibility(party?VISIBLE:GONE);column.setVisibility(bag||party?GONE:VISIBLE);if(bag)crownMenu.show();if(party)crownPartyMenu.show(slot);}
        menuRequest++;
        Method method=hud.getClass().getDeclaredMethod("showTab",tabs[0].getClass());method.setAccessible(true);method.invoke(hud,tabs[0]);hud.requestFocus();hud.invalidate();
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();
        if(reader!=null){worker=Executors.newSingleThreadScheduledExecutor();worker.scheduleWithFixedDelay(this::refresh,0,crystalMenu!=null||monomythMenu!=null?16:160,TimeUnit.MILLISECONDS);}
    }
    private void pollTreFrame(){
        if(treMenu==null||treFrameStream==null||treFrameClient==null||!isAttachedToWindow())return;
        long now=android.os.SystemClock.uptimeMillis();
        boolean nativeMenu=treMenu.liveKind()!=TreJohtoNativeMenuDetector.Kind.OTHER;
        if(getVisibility()==VISIBLE&&isShown()&&(mode.equals("Bag")||mode.equals("Party"))&&
                (nativeMenu||now-treFrameRequestAt>=120)){
            final int request=menuRequest;
            if(treFrameStream.requestDetailed(treFrameClient,(memory,pixels,bitmap,callback2)->{
                if(request!=menuRequest||getVisibility()!=VISIBLE||!isShown()){
                    if(bitmap!=null)bitmap.recycle();return;
                }
                if(memory==null||pixels==null||bitmap==null)return;
                TreJohtoNativeMenuDetector.Kind kind=TreJohtoNativeMenuDetector.detect(memory,callback2,pixels);
                if(kind==TreJohtoNativeMenuDetector.Kind.OTHER&&
                        treMenu.liveKind()!=TreJohtoNativeMenuDetector.Kind.OTHER&&
                        android.os.SystemClock.uptimeMillis()-validatedNativeMenuAt<250){
                    bitmap.recycle();return;
                }
                treMenu.live(bitmap,kind,pixels);
                boolean matches=mode.equals("Bag")?
                        kind==TreJohtoNativeMenuDetector.Kind.BAG:
                        kind==TreJohtoNativeMenuDetector.Kind.PARTY||
                        kind==TreJohtoNativeMenuDetector.Kind.SUMMARY;
                if(matches){
                    validatedNativeMenuAt=android.os.SystemClock.uptimeMillis();
                    validatedNativeMenuReady=true;
                }else validatedNativeMenuReady=false;
            }))treFrameRequestAt=now;
        }
        postDelayed(treFramePoll,16);
    }
    @Override protected void onVisibilityChanged(View changed,int visibility){
        super.onVisibilityChanged(changed,visibility);
        if(visibility!=VISIBLE){validatedNativeMenuReady=false;if(treFrameStream!=null)treFrameStream.cancelPending();if(treMenu!=null)treMenu.live(null,TreJohtoNativeMenuDetector.Kind.OTHER);}
        else treFrameRequestAt=0;
    }
    @Override protected void onDetachedFromWindow(){
        validatedNativeMenuReady=false;
        removeCallbacks(treFramePoll);
        if(treFrameStream!=null){treFrameStream.cancelPending();treFrameStream=null;}
        if(treMenu!=null)treMenu.live(null,TreJohtoNativeMenuDetector.Kind.OTHER);
        if(treFrameWorker!=null){
            ExecutorService frames=treFrameWorker;treFrameWorker=null;
            RetroArchMemoryClient client=treFrameClient;treFrameClient=null;
            frames.execute(()->{if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}});
            frames.shutdown();
        }
        if(treInputWorker!=null){
            ExecutorService input=treInputWorker;treInputWorker=null;
            input.execute(()->{
                if(treLauncher!=null)try{treLauncher.closeOwned();}catch(Exception ignored){}finally{treLauncher=null;}
                if(treGameInput!=null)try{treGameInput.close();}catch(Exception ignored){}finally{treGameInput=null;}
                if(treInputFrameClient!=null)try{treInputFrameClient.getClass().getMethod("close").invoke(treInputFrameClient);}catch(Exception ignored){}finally{treInputFrameClient=null;}
            });
            input.shutdown();
        }
        if(worker!=null){ScheduledExecutorService queue=worker;worker=null;queue.execute(()->{if(ramActions!=null){ramActions.close();ramActions=null;}if(unboundActions!=null){unboundActions.close();unboundActions=null;}if(cloverActions!=null){cloverActions.close();cloverActions=null;}if(odysseyActions!=null){odysseyActions.close();odysseyActions=null;}if(treActions!=null){treActions.close();treActions=null;}if(monomythActions!=null){monomythActions.close();monomythActions=null;}if(crownActions!=null){crownActions.close();crownActions=null;}});queue.shutdown();}
        super.onDetachedFromWindow();
    }
    private void refresh(){if(getVisibility()!=VISIBLE||!isShown())return;String requested=mode;int slot=selected,which=pocket;
        if(monomythAssetsMissing){post(()->{status.setText("Download this game's updated assets to use its native menus.");pocketScroll.setVisibility(GONE);});return;}
        if(monomythMenu!=null){final int request=menuRequest;try{
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> bag=reader.bag();int[] registered=reader.monomythRegisteredItems();
            post(()->{if(menuRequest==request&&isShown()){monomythMenu.party(party);monomythMenu.bag(bag);monomythMenu.registeredItems(registered);validatedNativeMenuAt=android.os.SystemClock.uptimeMillis();validatedNativeMenuReady=true;hud.invalidate();}});
        }catch(Exception unavailable){post(()->{if(menuRequest==request)monomythMenu.waiting();});}return;}
        if(crystalMenu!=null){final int request=menuRequest;try{
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> bag=reader.bag();boolean female=reader.isFemale();int frame=reader.textboxFrame();
            post(()->{if(menuRequest==request&&isShown()){crystalMenu.gender(female);crystalMenu.frameStyle(frame);crystalMenu.party(party);crystalMenu.bag(bag);}});
        }catch(Exception unavailable){post(()->{if(menuRequest==request)crystalMenu.waiting();});}return;}
        if(unboundMenu!=null){final int request=menuRequest;try{
            if(!reader.nativeUnboundSupported()){
                post(()->{if(menuRequest==request){validatedNativeMenuReady=false;unboundMenu.unsupported();hud.invalidate();}});
                return;
            }
        }catch(Exception unavailable){post(()->{if(menuRequest==request){validatedNativeMenuReady=false;unboundMenu.waiting();hud.invalidate();}});return;}
            List<PokemonRamReader.Mon> party=null;List<PokemonRamReader.Pocket> bag=null;
            try{party=reader.party();}catch(Exception unavailable){}
            try{bag=reader.bag();}catch(Exception unavailable){}
            final List<PokemonRamReader.Mon> nextParty=party;final List<PokemonRamReader.Pocket> nextBag=bag;
            post(()->{if(menuRequest==request&&isShown()){
                if(nextParty!=null)unboundMenu.party(nextParty);
                if(nextBag!=null)unboundMenu.bag(nextBag);
                if((requested.equals("Party")?nextParty:nextBag)!=null){validatedNativeMenuAt=android.os.SystemClock.uptimeMillis();validatedNativeMenuReady=true;}
                else{validatedNativeMenuReady=false;unboundMenu.waiting();}
                hud.invalidate();
            }});return;}
        if(cloverMenu!=null){final int request=menuRequest;try{
            List<PokemonRamReader.Mon> party=reader.party();List<PokemonRamReader.Pocket> bag=reader.bag();int registered=reader.cloverRegisteredItem();
            post(()->{if(menuRequest==request&&isShown()){cloverMenu.party(party);cloverMenu.bag(bag);cloverMenu.registeredItem(registered);}});
        }catch(Exception unavailable){post(()->{if(menuRequest==request)cloverMenu.waiting();});}return;}
        if(odysseyMenu!=null){final int request=menuRequest;
            List<PokemonRamReader.Mon> party=null;List<PokemonRamReader.Pocket> bag=null;
            try{party=reader.party();}catch(Exception unavailable){}
            try{bag=reader.bag();}catch(Exception unavailable){}
            final List<PokemonRamReader.Mon> nextParty=party;final List<PokemonRamReader.Pocket> nextBag=bag;
            post(()->{if(menuRequest==request&&isShown()){
                if(nextParty!=null)odysseyMenu.party(nextParty);
                if(nextBag!=null)odysseyMenu.bag(nextBag);
                if((requested.equals("Party")?nextParty:nextBag)!=null){validatedNativeMenuAt=android.os.SystemClock.uptimeMillis();validatedNativeMenuReady=true;}
                else{validatedNativeMenuReady=false;odysseyMenu.waiting();}
                hud.invalidate();
            }});return;}
        if(treMenu!=null){final int request=menuRequest;
            List<PokemonRamReader.Mon> party=null;List<PokemonRamReader.Pocket> bag=null;
            try{party=reader.party();}catch(Exception unavailable){}
            try{bag=reader.bag();}catch(Exception unavailable){}
            final List<PokemonRamReader.Mon> nextParty=party;final List<PokemonRamReader.Pocket> nextBag=bag;
            post(()->{if(menuRequest==request&&isShown()){
                if(nextParty!=null)treMenu.party(nextParty);
                if(nextBag!=null)treMenu.bag(nextBag);
                treMenu.availability(nextParty!=null,nextBag!=null);
                if((requested.equals("Party")?nextParty:nextBag)!=null){
                    validatedNativeMenuAt=android.os.SystemClock.uptimeMillis();
                    validatedNativeMenuReady=true;
                }else validatedNativeMenuReady=false;
                hud.invalidate();
            }});return;}
        if(crownMenu!=null&&requested.equals("Bag")){final int request=menuRequest;try{
            List<PokemonRamReader.Pocket> bag=reader.bag();
            post(()->{if(menuRequest==request&&isShown())crownMenu.bag(bag);});
        }catch(Exception unavailable){post(()->{if(menuRequest==request)crownMenu.waiting();});}
            try{if(crownActions==null)crownActions=new CrownRamActions();List<CrownRamActions.Member> members=crownActions.party();post(()->{if(menuRequest==request&&isShown())crownMenu.party(members);});}catch(Exception partyUnavailable){}
            return;}
        if(crownPartyMenu!=null&&requested.equals("Party")){final int request=menuRequest;try{
            List<PokemonRamReader.Mon> party=reader.party();
            post(()->{if(menuRequest==request&&isShown())crownPartyMenu.party(party);});
        }catch(Exception unavailable){post(()->{if(menuRequest==request)crownPartyMenu.waiting();});}return;}
        try{if(requested.equals("Bag")){List<PokemonRamReader.Pocket> data=reader.bag();post(()->{if(mode.equals(requested))renderBag(data,which);});}else{List<PokemonRamReader.Mon> data=reader.party();post(()->{if(mode.equals(requested)&&selected==slot)renderParty(data,slot);});}}
        catch(Exception unavailable){post(()->{if(mode.equals(requested)){status.setText("Waiting for a complete game RAM update...");if(crystalMenu!=null)crystalMenu.waiting();else{rendered="";body.removeAllViews();}}});}
    }
    private void renderBag(List<PokemonRamReader.Pocket> data,int which){if(crystalMenu!=null){crystalMenu.gender(reader.isFemale());crystalMenu.bag(data);return;}status.setText("Live inventory");if(which>=data.size()){pocket=0;which=0;}StringBuilder signature=new StringBuilder("Bag "+which);for(PokemonRamReader.Pocket p:data){signature.append(p.name);for(PokemonRamReader.Item item:p.items)signature.append(item.id).append(':').append(item.quantity).append(';');}if(signature.toString().equals(rendered))return;rendered=signature.toString();
        pockets.removeAllViews();for(int i=0;i<data.size();i++){final int index=i;TextView tab=text(data.get(i).name,16,i==which);tab.setPadding(dp(12),dp(8),dp(12),dp(8));tab.setTextColor(i==which?Color.rgb(245,139,74):Color.LTGRAY);tab.setOnClickListener(v->{pocket=index;rendered="";});pockets.addView(tab,new LinearLayout.LayoutParams(-2,-1));}
        int position=scroll.getScrollY();body.removeAllViews();List<PokemonRamReader.Item> items=data.get(which).items;
        if(items.isEmpty())body.addView(text("This pocket is empty.",18,false));else for(PokemonRamReader.Item item:items){LinearLayout row=new LinearLayout(getContext());row.setGravity(Gravity.CENTER_VERTICAL);row.setMinimumHeight(dp(52));TextView name=text(item.name,18,false);row.addView(name,new LinearLayout.LayoutParams(0,-2,1));TextView quantity=text("× "+item.quantity,18,true);row.addView(quantity);body.addView(row,new LinearLayout.LayoutParams(-1,-2));}scroll.post(()->scroll.scrollTo(0,position));
    }
    private void renderParty(List<PokemonRamReader.Mon> data,int slot){if(crystalMenu!=null){crystalMenu.gender(reader.isFemale());crystalMenu.party(data);return;}status.setText("Live party stats");StringBuilder signature=new StringBuilder("Party "+slot);for(PokemonRamReader.Mon mon:data){signature.append(mon.species).append(mon.name).append(mon.level).append(':').append(mon.hp).append('/').append(mon.maxHp).append(':').append(mon.attack).append(':').append(mon.defense).append(':').append(mon.speed).append(':').append(mon.spAttack).append(':').append(mon.spDefense).append(':').append(mon.status).append(mon.held).append(mon.detail).append(':').append(mon.shiny).append(':').append(mon.egg).append(':').append(mon.sprite!=null);if(game.equals("pokemon_monomyth"))signature.append(":native:").append(mon.nativeCoat).append(':').append(mon.nativeExtra).append(':').append(mon.personality).append(':').append(mon.otId).append(':').append(mon.sprite==null?0:mon.sprite.getGenerationId());}if(signature.toString().equals(rendered))return;rendered=signature.toString();
        int position=scroll.getScrollY();body.removeAllViews();if(slot>=data.size()){body.addView(text("That party slot is empty.",18,false));return;}if(data.isEmpty()){body.addView(text("Your party is empty.",18,false));return;}
        if(slot<0){for(PokemonRamReader.Mon mon:data){LinearLayout row=new LinearLayout(getContext());row.setGravity(Gravity.CENTER_VERTICAL);android.graphics.Bitmap portrait=partySprite(mon);if(portrait!=null){ImageView sprite=new ImageView(getContext());sprite.setImageBitmap(portrait);sprite.setScaleType(ImageView.ScaleType.FIT_CENTER);row.addView(sprite,new LinearLayout.LayoutParams(dp(72),dp(72)));}String health=mon.maxHp>0?"HP "+mon.hp+" / "+mon.maxHp:"HP "+mon.hp;String labelText=mon.egg?"Egg":mon.name+"  Lv. "+mon.level+"\n"+health+(mon.shiny?"  ★":"");TextView label=text(labelText,18,true);row.addView(label,new LinearLayout.LayoutParams(0,-2,1));row.setOnClickListener(v->{selected=mon.slot;rendered="";title.setText(mon.egg?"Egg":"Pokémon stats");});body.addView(row,new LinearLayout.LayoutParams(-1,-2));}}
        else{PokemonRamReader.Mon mon=data.get(slot);TextView back=text("Party",16,false);back.setOnClickListener(v->{selected=-1;rendered="";title.setText("Party");});body.addView(back);android.graphics.Bitmap portrait=partySprite(mon);if(portrait!=null){ImageView sprite=new ImageView(getContext());sprite.setImageBitmap(portrait);sprite.setScaleType(ImageView.ScaleType.FIT_CENTER);body.addView(sprite,new LinearLayout.LayoutParams(dp(128),dp(128)));}if(mon.egg){body.addView(text("Egg",23,true));scroll.post(()->scroll.scrollTo(0,0));return;}
            body.addView(text(mon.name+"   Lv. "+mon.level+(mon.shiny?"  ★":""),23,true));
            if(game.equals("pokemon_crown")){body.addView(text(mon.maxHp>0?"HP  "+mon.hp+" / "+mon.maxHp:"HP  "+mon.hp,19,false));if(!mon.detail.isEmpty())body.addView(text(mon.detail,16,false));}
            else{body.addView(text("HP  "+mon.hp+" / "+mon.maxHp+"\nAttack  "+mon.attack+"\nDefense  "+mon.defense+"\nSpeed  "+mon.speed+"\nSp. Atk  "+mon.spAttack+"\nSp. Def  "+mon.spDefense,19,false));body.addView(text("Status  "+statusName(mon.status),18,false));if(!mon.held.isEmpty())body.addView(text("Held item  "+mon.held,18,false));if(!mon.detail.isEmpty())body.addView(text(mon.detail,16,false));}}
        scroll.post(()->scroll.scrollTo(0,position));
    }
    private android.graphics.Bitmap partySprite(PokemonRamReader.Mon mon){return mon.egg?PokemonEggArtwork.load(getContext(),game):mon.sprite;}
    private static String statusName(int flags){if((flags&7)!=0)return "Sleep";if((flags&0x88)!=0)return "Poison";if((flags&16)!=0)return "Burn";if((flags&32)!=0)return "Freeze";if((flags&64)!=0)return "Paralysis";return "OK";}
}
