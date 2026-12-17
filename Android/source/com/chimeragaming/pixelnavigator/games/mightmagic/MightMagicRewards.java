package com.chimeragaming.pixelnavigator.games.mightmagic;

/** Two original rewards with independently verified native collection rules. */
public final class MightMagicRewards {
 public static final class Reward {
  public final int level,x,y,item;public final String name;final boolean cellClaim;
  Reward(int level,int x,int y,int item,String name,boolean cellClaim){this.level=level;this.x=x;this.y=y;this.item=item;this.name=name;this.cellClaim=cellClaim;}
  public boolean available(MightMagicState.Snapshot state){return state.level==level&&state.eventAvailable(x,y)&&state.hasBackpackSpace();}
  boolean remaining(MightMagicState.Snapshot state){return state.level==level&&(cellClaim?state.eventAvailable(x,y):!state.owns(item));}
 }
 private static final Reward[] SOURCE={new Reward(6,1,2,231,"VELLUM SCROLL",false),new Reward(25,6,14,242,"MAP OF DESERT",true)};
 public static Reward remaining(MightMagicState.Snapshot state){if(state!=null)for(Reward reward:SOURCE)if(reward.remaining(state))return reward;return null;}
 private MightMagicRewards(){}
}
