package com.chimeragaming.pixelnavigator.games.wizardry;

/** Maze effects classified by the original USA event handlers. */
public final class WizardryFieldEvent {
 public final int level,x,y,type,a,b,c;public final String title,code,detail;public final boolean hazard,roomGuard;
 private WizardryFieldEvent(int level,int x,int y,int type,int a,int b,int c,String title,String code,String detail,boolean hazard,boolean roomGuard){this.level=level;this.x=x;this.y=y;this.type=type;this.a=a;this.b=b;this.c=c;this.title=title;this.code=code;this.detail=detail;this.hazard=hazard;this.roomGuard=roomGuard;}
 public static WizardryFieldEvent create(int level,int x,int y,int type,int a,int b,int c,String item){
  if(level<1||level>10||x<0||x>19||y<0||y>19||a<0||a>255||b<0||b>255||c<0||c>255)throw new IllegalArgumentException("Native event bounds");
  String title,code,detail;boolean hazard=false,guard=false;
  switch(type){
   case 2:case 28:if(a>19||b>19||c>10)throw new IllegalArgumentException("Native destination");title="Teleport";code="T";detail=c==0?"Returns to the Castle.":"To level "+c+" ("+a+", "+b+").";break;
   case 8:if(a<1||b>10||a>b)throw new IllegalArgumentException("Native elevator range");title="Elevator";code="E";detail="Choose a destination from level "+a+" to level "+b+" in the game.";break;
   case 14:title="Damage trap";code="!";detail="Can damage living party members. The game checks whether each character avoids the trap.";hazard=true;break;
   case 16:title="Spinner";code="S";detail="Changes the party's facing. The live position marker follows the resulting direction.";break;
   case 18:case 36:title="Room encounter";code="!";detail="An encounter can trigger while this room's encounter is active. This is not a permanent item claim.";guard=true;break;
   case 20:title="Item gate";code="G";detail=item==null?"Requires a particular item in the current party. The item is not consumed.":"Requires "+item+" in the current party. The item is not consumed.";break;
   case 24:title="Spell-blocking area";code="M";detail="The maze effect here prevents the party's spell action.";hazard=true;break;
   case 26:title="Lethal hazard";code="!";detail="Entering this tile kills living party members.";hazard=true;break;
   case 30:title="Castle return";code="C";detail="Returns the party to the Castle.";break;
   default:return null;
  }
  return new WizardryFieldEvent(level,x,y,type,a,b,c,title,code,detail,hazard,guard);
 }
 public boolean visible(WizardryState.Snapshot state){return state!=null&&state.level==level&&(!roomGuard||c!=0&&state.encounterActive(x,y));}
 private WizardryFieldEvent(){throw new AssertionError();}
}
