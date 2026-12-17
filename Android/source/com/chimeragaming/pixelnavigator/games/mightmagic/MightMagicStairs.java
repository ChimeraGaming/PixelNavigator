package com.chimeragaming.pixelnavigator.games.mightmagic;

/** Original stair prompts and native accept/cancel transfer behavior. */
public final class MightMagicStairs {
 public static final class Stair {
  public final int level,x,y,destLevel,destX,destY,requiredItem;public final boolean up,ladder;
  Stair(int l,int x,int y,int dl,int dx,int dy,boolean up,boolean ladder,int item){level=l;this.x=x;this.y=y;destLevel=dl;destX=dx;destY=dy;this.up=up;this.ladder=ladder;requiredItem=item;}
  public boolean visible(MightMagicState.Snapshot s){return s!=null&&s.level==level&&s.eventAvailable(x,y);}
  public boolean usable(MightMagicState.Snapshot s){return visible(s)&&(requiredItem==0||s.owns(requiredItem));}
  public String title(){return (ladder?"Ladder":"Stairs")+(up?" up":" down");}
  public String detail(){return "To "+MightMagicState.NAMES[destLevel-1]+" ("+destX+", "+destY+")."+(requiredItem==232?"\n\nRequires the RUBY WHISTLE and the stair option in the game's dialogue.":"")+"\n\nUse this entrance in the game.";}
 }
 public static final Stair[] SOURCE={
  new Stair(1,14,0,6,14,0,false,false,0),
  new Stair(2,0,15,8,8,0,false,false,0),
  new Stair(4,14,0,10,14,0,false,false,0),
  new Stair(5,15,7,9,0,7,false,false,0),
  new Stair(6,14,0,1,14,0,true,false,0),
  new Stair(8,8,0,2,0,15,true,false,0),
  new Stair(9,0,7,5,15,7,true,false,0),
  new Stair(9,15,7,19,14,1,true,false,0),
  new Stair(10,14,0,4,14,0,true,false,0),
  new Stair(12,7,5,26,7,2,true,true,0),
  new Stair(13,8,8,29,7,13,true,true,0),
  new Stair(20,9,9,48,7,1,false,false,0),
  new Stair(40,4,10,41,4,10,false,false,0),
  new Stair(41,4,10,40,4,10,true,false,0),
  new Stair(41,1,13,42,7,15,false,false,0),
  new Stair(41,4,14,42,4,14,false,false,0),
  new Stair(41,7,15,42,7,15,false,false,0),
  new Stair(42,4,14,41,4,14,true,false,0),
  new Stair(42,7,15,41,7,15,true,false,0),
  new Stair(42,8,15,43,8,15,false,false,0),
  new Stair(43,8,15,42,8,15,true,false,0),
  new Stair(44,8,8,21,14,2,true,false,0),
  new Stair(44,1,12,45,1,12,false,false,0),
  new Stair(44,14,12,45,14,12,false,false,0),
  new Stair(45,1,12,44,1,12,true,false,0),
  new Stair(45,14,12,44,14,12,true,false,0),
  new Stair(46,0,6,47,15,6,false,false,0),
  new Stair(46,0,14,47,15,14,false,false,0),
  new Stair(47,15,6,46,0,6,true,false,0),
  new Stair(47,15,14,46,0,14,true,false,0),
  new Stair(48,7,1,20,9,9,true,false,0),
  new Stair(48,8,1,49,8,1,false,false,0),
  new Stair(49,8,1,48,8,1,true,false,0),
  new Stair(50,1,3,51,1,3,false,false,0),
  new Stair(50,13,4,53,13,4,false,false,0),
  new Stair(50,13,5,52,13,5,false,false,0),
  new Stair(51,0,3,52,0,3,false,false,0),
  new Stair(51,1,3,50,1,3,true,false,0),
  new Stair(52,0,3,51,0,3,true,false,0),
  new Stair(52,13,5,50,13,5,true,false,0),
  new Stair(53,13,4,50,13,4,true,true,0),
  new Stair(21,14,2,44,8,8,false,false,232)
 };
 private MightMagicStairs(){}
}
