package com.chimeragaming.pixelnavigator.ui;

/** Menu choices and bounds from the original cartridge's pack and party menus. */
public final class CrystalBagRules {
    private CrystalBagRules(){}
    public static String[] options(int pocket,int permissions,int help){
        boolean protectedItem=(permissions&128)!=0,selectable=(permissions&64)==0,usable=(help>>4)!=0;
        if(pocket==3)return protectedItem?new String[]{"USE","QUIT"}:new String[]{"USE","GIVE","QUIT"};
        if(protectedItem)return selectable?new String[]{"USE","SEL","QUIT"}:new String[]{"USE","QUIT"};
        if(usable)return selectable?new String[]{"USE","GIVE","TOSS","SEL","QUIT"}:new String[]{"USE","GIVE","TOSS","QUIT"};
        return selectable?new String[]{"GIVE","TOSS","SEL","QUIT"}:new String[]{"GIVE","TOSS","QUIT"};
    }
    static int bagTop(int count){return 88-count*16;}
    static int partyTop(int count){return 128-count*16;}
}
