package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.util.Arrays;

/** Routes companion touches through the original cartridge menus. */
public final class CrystalMenuController implements AutoCloseable {
    private final CrystalNativeInput input;
    private String mode="Bag";
    private boolean opened;
    public CrystalMenuController(Context context)throws Exception{input=new CrystalNativeInput(context);}
    private int waitFor(int expected)throws Exception {long deadline=System.nanoTime()+2_000_000_000L;do{int kind=input.currentKind();if(kind==expected)return kind;Thread.sleep(12);}while(System.nanoTime()<deadline);throw new IllegalStateException("Waiting for the requested game menu");}
    private void button(int value)throws Exception {byte[] before=input.tilemap();input.press(value);long deadline=System.nanoTime()+500_000_000L;do{byte[] after=input.tilemap();if(!Arrays.equals(before,after)&&CrystalNativeInput.kind(after)!=CrystalNativeInput.UNKNOWN)return;Thread.sleep(12);}while(System.nanoTime()<deadline);}
    private static int cursorRow(byte[] tiles,int column){for(int cursor:new int[]{0xed,0xec})for(int y=0;y<18;y++)for(int x=Math.max(0,column-1);x<=Math.min(19,column+1);x++)if((tiles[y*20+x]&255)==cursor)return y;return -1;}
    private void choose(int target,int column)throws Exception {
        if(target<0||target>=18)throw new IllegalStateException("That option is absent from the game menu");
        for(int count=0;count<12;count++){int current=cursorRow(input.tilemap(),column);if(current<0){long deadline=System.nanoTime()+800_000_000L;do{Thread.sleep(12);current=cursorRow(input.tilemap(),column);}while(current<0&&System.nanoTime()<deadline);}if(current==target){button(1);return;}if(current<0||(Math.abs(current-target)&1)!=0)throw new IllegalStateException("Game menu cursor is changing");button(current<target?128:64);}
        throw new IllegalStateException("Game menu did not select the requested row");
    }
    private static int column(byte[] tiles,String name){int y=CrystalNativeInput.row(tiles,name);if(y<0)return -1;for(int x=0;x+name.length()<=20;x++){boolean match=true;for(int n=0;n<name.length();n++)if((tiles[y*20+x+n]&255)!=0x80+name.charAt(n)-'A')match=false;if(match)return x;}return -1;}
    private void option(String name)throws Exception {byte[] tiles=input.tilemap();int x=column(tiles,name);if(x<0)throw new IllegalStateException("That option is absent from the game menu");choose(CrystalNativeInput.row(tiles,name),x-1);}
    public void open(String requested,int slot)throws Exception {
        mode=requested;int target=requested.equals("Bag")?CrystalNativeInput.BAG:CrystalNativeInput.PARTY,kind=input.currentKind();
        for(int count=0;kind!=target&&kind!=CrystalNativeInput.START&&kind!=CrystalNativeInput.FIELD;count++){
            if(count>=6||(kind==CrystalNativeInput.UNKNOWN&&!opened))throw new IllegalStateException("Close the current game dialog to open this menu");
            button(2);kind=input.currentKind();
        }
        if(kind==CrystalNativeInput.FIELD){button(8);kind=waitFor(CrystalNativeInput.START);}
        if(kind==CrystalNativeInput.START){if(target==CrystalNativeInput.BAG)option("PACK");else{byte[] tiles=input.tilemap();int row=CrystalNativeInput.row(tiles,"MON");choose(row,11);}waitFor(target);}
        opened=true;
        if(slot>=0&&slot<input.partyCount()&&target==CrystalNativeInput.PARTY){choose(1+slot*2,0);waitFor(CrystalNativeInput.DIALOG);option("STATS");waitFor(CrystalNativeInput.STATS);}
    }
    public CrystalNativeInput.Frame frame()throws Exception{return input.frame();}
    public void adopt(String value){mode=value;opened=true;}
    public void swipe(int button)throws Exception {if(!opened)open(mode,-1);if(input.currentKind()==CrystalNativeInput.FIELD)throw new IllegalStateException("Open a game menu before changing pages");button(button);}
    public void tap(int x,int y)throws Exception {
        if(!opened||input.currentKind()==CrystalNativeInput.FIELD)open(mode,-1);
        byte[] tiles=input.tilemap();int kind=CrystalNativeInput.kind(tiles);
        if(kind==CrystalNativeInput.STATS){if(x<56&&y<56){button(2);return;}if(y>=40&&y<56){if(x<104){button(32);return;}if(x>=152){button(16);return;}int wanted=Math.max(0,Math.min(2,(x-104)/16)),current=0;for(int page=0;page<3;page++)if((tiles[5*20+13+page*2]&255)==0x3a)current=page;for(int count=0;count<(wanted-current+3)%3;count++)button(16);return;}
            if(y>=64&&y<72&&CrystalNativeInput.row(tiles,"ITEM")==8){button(2);waitFor(CrystalNativeInput.PARTY);button(1);waitFor(CrystalNativeInput.DIALOG);option("ITEM");return;}
            if(y>=80&&CrystalNativeInput.row(tiles,"MOVE")==10){button(2);waitFor(CrystalNativeInput.PARTY);button(1);waitFor(CrystalNativeInput.DIALOG);option("MOVE");return;}button(1);return;}
        if(kind==CrystalNativeInput.BAG&&y<8){button(x<80?32:16);return;}
        int column=kind==CrystalNativeInput.PARTY?0:kind==CrystalNativeInput.BAG?7:-1;
        if(column<0){int best=1000;for(int row=0;row<18;row++)for(int col=0;col<20;col++)if((tiles[row*20+col]&255)==0xed){int distance=Math.abs(col*8-x);if(distance<best){best=distance;column=col;}}}
        if(column<0){button(1);return;}
        int current=cursorRow(tiles,column);int target=Math.max(0,Math.min(17,y/8));if(((current-target)&1)!=0)target--;
        choose(target,column);
    }
    public void selectMove(int row)throws Exception {if(row<0||row>3)throw new IllegalArgumentException();choose(3+row*2,1);}
    @Override public void close(){input.close();}
}
