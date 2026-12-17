package com.chimeragaming.pixelnavigator.games.breathoffireiii;

/** Route ranges are estimates; Momo's Tower is listed as levels 10-13. */
public final class Bof3Guide {
    private static final int[][] LEVELS=new int[200][2];
    static {
        set(1,3,7,8,9,10,14,17,19,24,29,33);
        set(4,7,22,23,96);
        set(7,10,0,3,5,6,13,15,16,18,20,26,27,28,95);
        set(8,11,11,12,37,38,39,41,45,50,51,56,99);
        set(10,13,40,42,44,48,54,63,64,65,68);
        set(12,15,49,52,78,79,80,81);
        set(15,18,46,57,58,67,69,70,71,72,73,74,76,77,82,83,84,85,87,88,91,92,94,97,98,100,102,103,175);
        set(20,23,1,2,21,32,35,43,108,109,110,115,117,118,119);
        set(23,26,75,104,105,106,107,120,121,127,128,133);
        set(26,29,86,130,131,132,134,135,136,137,138,139,140,188);
        set(29,32,126,143,144,145,146,150,151,152,155,189,196);
        set(33,38,147,148,149,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,197);
        set(38,42,174,198);
    }
    private Bof3Guide() {}
    private static void set(int low,int high,int... areas){for(int id:areas){LEVELS[id][0]=low;LEVELS[id][1]=high;}}
    public static String label(int id) {
        if(id<0||id>=200||LEVELS[id][0]==0)return "SUGGESTED LEVEL --";
        int[] range=LEVELS[id];
        Bof3FieldState.Frame field=Bof3FieldState.frame;
        if(field!=null&&field.phase>=8&&(id==0||id==3||id==5||id==6||id==13||id==15||id==16||id==18||id==49))
            return "SUGGESTED LEVEL 20-23";
        return "SUGGESTED LEVEL "+range[0]+"-"+range[1];
    }
    public static int arena(int id) {
        switch(id){case 16:return 20;case 33:return 29;case 45:return 63;case 65:return 64;
            case 87:return 72;case 88:return 73;case 115:return 110;case 121:return 20;case 151:return 124;case 152:return 125;default:return id;}
    }
}
