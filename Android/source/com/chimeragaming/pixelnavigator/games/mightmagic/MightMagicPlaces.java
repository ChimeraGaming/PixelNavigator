package com.chimeragaming.pixelnavigator.games.mightmagic;

/** Original town entrances from the native event dispatcher and service title table. */
public final class MightMagicPlaces {
 public static final class Place {
  public final int level,x,y,facing,mode;public final String name,code;
  Place(int level,int x,int y,int facing,int mode,String name,String code){this.level=level;this.x=x;this.y=y;this.facing=facing;this.mode=mode;this.name=name;this.code=code;}
  public boolean available(MightMagicState.Snapshot state){return state.level==level&&state.eventAvailable(x,y);}
 }
 static final Place[] SOURCE={new Place(1,4,1,0,132,"HOUSE","HS"),
 new Place(1,8,3,2,128,"INN","IN"),
 new Place(1,6,5,3,129,"BLACKSMITH","BS"),
 new Place(1,10,5,1,130,"MARKET","MK"),
 new Place(1,13,11,0,133,"TRAINING","TR"),
 new Place(1,2,13,1,140,"GUILD","GL"),
 new Place(1,11,14,1,131,"TAVERN","TV"),
 new Place(2,0,6,3,131,"TAVERN","TV"),
 new Place(2,14,6,1,132,"HOUSE","HS"),
 new Place(2,2,11,1,130,"MARKET","MK"),
 new Place(2,3,12,1,128,"INN","IN"),
 new Place(2,6,13,2,133,"TRAINING","TR"),
 new Place(2,12,13,2,129,"BLACKSMITH","BS"),
 new Place(3,8,5,1,131,"TAVERN","TV"),
 new Place(3,8,11,2,132,"HOUSE","HS"),
 new Place(3,10,11,2,133,"TRAINING","TR"),
 new Place(3,12,12,1,129,"BLACKSMITH","BS"),
 new Place(3,14,13,1,128,"INN","IN"),
 new Place(3,12,14,1,130,"MARKET","MK"),
 new Place(4,11,2,3,133,"TRAINING","TR"),
 new Place(4,11,4,3,129,"BLACKSMITH","BS"),
 new Place(4,11,6,3,131,"TAVERN","TV"),
 new Place(4,11,8,3,128,"INN","IN"),
 new Place(4,11,10,3,130,"MARKET","MK"),
 new Place(4,11,12,3,132,"HOUSE","HS"),
 new Place(5,4,4,2,128,"INN","IN"),
 new Place(5,6,5,2,130,"MARKET","MK"),
 new Place(5,11,5,2,132,"HOUSE","HS"),
 new Place(5,3,9,0,129,"BLACKSMITH","BS"),
 new Place(5,5,9,0,131,"TAVERN","TV"),
 new Place(5,11,9,0,133,"TRAINING","TR")};
 static final int[] SCRIPT_BANK={10,0,0,0,0,1,1,1,1,1,1,2,2,2,2,2,2,2,3,3,3,3,3,4,4,4,4,4,4,8,6,6,6,6,6,7,3,7,7,7,8,8,8,8,8,9,9,9,9,9,4,10,10,10,10};
 public static int scriptBank(int level){return SCRIPT_BANK[level-1];}
 public static int count(int level){int count=0;for(Place place:SOURCE)if(place.level==level)count++;return count;}
 public static Place at(int level,int x,int y){for(Place place:SOURCE)if(place.level==level&&place.x==x&&place.y==y)return place;return null;}
 private MightMagicPlaces(){}
}
