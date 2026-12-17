package com.chimeragaming.pixelnavigator.games.bardstale;

/** Original quest rewards. Availability is separate from current-party ownership. */
public final class BardsTaleRewards {
 public static final class Reward {
  public final int level,x,y,item,prerequisite;public final String name;
  Reward(int level,int x,int y,int item,int prerequisite,String name){this.prerequisite=prerequisite;this.level=level;this.x=x;this.y=y;this.item=item;this.name=name;}
  public boolean available(BardsTaleState.Snapshot state){return state.level==level&&(prerequisite==0||state.rawOwns(prerequisite))&&state.cell(4,x,y)!=0;}
 }
 private static final Reward[] SOURCE={
  new Reward(2,1,9,88,0,"Hereticproof"),
  new Reward(5,4,6,55,0,"CrystalEye"),
  new Reward(6,5,13,58,0,"Whitemantle"),
  new Reward(7,15,3,57,0,"CrystalFig."),
  new Reward(8,7,9,54,55,"CrystalKey"),
  new Reward(10,6,7,56,0,"Jadekey")
 };
 public static Reward remaining(BardsTaleState.Snapshot state){if(state==null)return null;for(Reward reward:SOURCE)if(reward.level==state.level&&!state.owns(reward.item))return reward;return null;}
 private BardsTaleRewards(){}
}
