package com.chimeragaming.pixelnavigator.games.dragonquestiv;

/** Verified English labels from the original native item-name references. */
final class DragonQuestIVItemNames {
    private static final String[] NAMES=new String[162];
    static {
        NAMES[1]="Club";
        NAMES[4]="Sickle";
        NAMES[8]="SlvrTarot";
        NAMES[11]="Crossbow";
        NAMES[12]="J. Abacus";
        NAMES[16]="Force Rod";
        NAMES[17]="Bolt Rod";
        NAMES[22]="Judge Rod";
        NAMES[28]="Seal Rod";
        NAMES[29]="Magma Rod";
        NAMES[31]="Bless Rod";
        NAMES[34]="Smile Rod";
        NAMES[42]="Clothes";
        NAMES[47]="IronApron";
        NAMES[53]="Fur Coat";
        NAMES[70]="LongJohns";
        NAMES[83]="Hairband";
        NAMES[86]="Iron Mask";
        NAMES[98]="GoldBrace";
        NAMES[99]="NetTights";
        NAMES[104]="HappyShoe";
        NAMES[107]="RabbtTail";
        NAMES[110]="Herb";
        NAMES[111]="Antidote";
        NAMES[112]="HolyWater";
        NAMES[113]="WyvrnWing";
        NAMES[114]="Moon Herb";
        NAMES[115]="Musk";
        NAMES[116]="Str Seed";
        NAMES[117]="Agi Seed";
        NAMES[118]="Wis Seed";
        NAMES[119]="Luck Seed";
        NAMES[120]="Life Nut";
        NAMES[121]="Odd Nut";
        NAMES[125]="MagicVial";
        NAMES[126]="Ra Mirror";
        NAMES[127]="Lunch Box";
        NAMES[128]="HorseDung";
        NAMES[129]="Ygg Leaf";
        NAMES[130]="Ygg Dew";
        NAMES[131]="TinyMedal";
        NAMES[132]="Talaria";
        NAMES[134]="Nectar";
        NAMES[135]="Pha Flute";
        NAMES[136]="Iron Safe";
        NAMES[139]="SlvStatue";
        NAMES[140]="Dark Lamp";
        NAMES[141]="Hush Orb";
        NAMES[142]="PowderKeg";
        NAMES[143]="BoardPass";
        NAMES[144]="TrueHeart";
        NAMES[145]="SacrdEmbr";
        NAMES[146]="World Map";
        NAMES[147]="Paq Seed";
        NAMES[148]="Paq Root";
        NAMES[149]="Dry Stone";
        NAMES[150]="Time Sand";
        NAMES[151]="Mod Rod";
        NAMES[152]="SageStone";
        NAMES[153]="Gas Pot";
        NAMES[154]="BaronHorn";
        NAMES[155]="Ygg Flwr";
        NAMES[156]="Bestiary";
        NAMES[157]="Iron Safe";
        NAMES[159]="MimicStne";
        NAMES[160]="DoomStone";
        NAMES[161]="None";
    }
    static String label(int item){return item>=0&&item<NAMES.length&&NAMES[item]!=null?NAMES[item]:"Hidden item";}
    private DragonQuestIVItemNames(){}
}
