package com.chimeragaming.pixelnavigator.games.bardstale;

/** Original town event records, service dispatch and cartridge names. */
public final class BardsTalePlaces {
 public static final class Place {
  public final int level,x,y,type;public final String code,name;
  Place(int level,int x,int y,int type,String code,String name){this.level=level;this.x=x;this.y=y;this.type=type;this.code=code;this.name=name;}
  public boolean available(BardsTaleState.Snapshot state){return state!=null&&state.level==level&&state.cell(4,x,y)!=0;}
 }
 public static final Place[] SOURCE={
  new Place(0,5,13,8,"GL","Adventurers' Guild"),
  new Place(0,0,14,9,"TV","Scarlet Bard"),
  new Place(0,4,3,9,"TV","Dragonbreath"),
  new Place(0,13,5,9,"TV","Archmage Inn"),
  new Place(0,7,13,9,"TV","Drawnblade"),
  new Place(0,10,14,22,"RC","Review Council"),
  new Place(0,6,15,15,"EQ","Garth's Equipment Shoppe"),
  new Place(0,8,15,10,"TM","Temple")
 };
 private BardsTalePlaces(){}
}
