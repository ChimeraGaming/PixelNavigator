package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.widget.FrameLayout;
import java.util.List;

/** Independent companion navigation using Monomyth's original menu layers. */
public final class MonomythNativeMenus extends FrameLayout {
    public interface Operations {void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second);}
    private final MonomythBagMenu bag;
    private final MonomythPartyMenu party;
    private Operations operations;
    private Runnable onClose;
    private boolean showingBag=true,targetFromBag,giveFromParty;
    private PokemonRamReader.Mon giving;
    public MonomythNativeMenus(Context context,Runnable changed)throws Exception {
        super(context);bag=new MonomythBagMenu(context,changed);party=new MonomythPartyMenu(context,changed);
        addView(bag,new LayoutParams(-1,-1));addView(party,new LayoutParams(-1,-1));party.setVisibility(GONE);
        bag.operations((action,mon,item,first,second)->{
            if(mon==null&&(action.equals("give")||action.equals("use"))){
                if(action.equals("use")&&!MonomythRamActions.canUseOnParty(item)){bag.result("Use this item in the game.");return;}
                targetFromBag=true;giveFromParty=false;activate(false);party.chooseTarget(action,item);return;
            }
            perform(action,mon,item,first,second);
        });
        party.operations(this::perform);
        party.onGive(mon->{giving=mon;giveFromParty=true;targetFromBag=false;activate(true);bag.giveTo(mon);});
        bag.onBack(()->{
            if(giveFromParty){giveFromParty=false;bag.cancelGive();activate(false);party.show(giving==null?-1:giving.slot);giving=null;}
            else close();
        });
        party.onBack(()->{if(targetFromBag){targetFromBag=false;activate(true);bag.show();}else close();});
    }
    private void activate(boolean value){showingBag=value;bag.setVisibility(value?VISIBLE:GONE);party.setVisibility(value?GONE:VISIBLE);}
    private void perform(String action,PokemonRamReader.Mon mon,int item,int first,int second){
        if(operations!=null)operations.perform(action,mon,item,first,second);else result("This action is unavailable.");
    }
    private void close(){if(onClose!=null)onClose.run();}
    public void onClose(Runnable value){onClose=value;}
    public void operations(Operations value){operations=value;}
    public void show(String mode,int slot){targetFromBag=false;giveFromParty=false;giving=null;bag.cancelGive();activate(!mode.equals("Party"));if(showingBag)bag.show();else party.show(slot);}
    public void bag(List<PokemonRamReader.Pocket> value){bag.bag(value);}
    public void party(List<PokemonRamReader.Mon> value){party.party(value);}
    public void registeredItems(int[] value){bag.registeredItems(value);}
    public void button(int value){if(showingBag)bag.button(value);else party.button(value);}
    public void waiting(){if(showingBag)bag.waiting();else party.waiting();}
    public void result(String message){
        if(giveFromParty&&"Item was given.".equals(message)){
            giveFromParty=false;bag.cancelGive();activate(false);party.show(giving==null?-1:giving.slot);giving=null;party.result(message);
        }else if(showingBag)bag.result(message);else party.result(message);
    }
}
