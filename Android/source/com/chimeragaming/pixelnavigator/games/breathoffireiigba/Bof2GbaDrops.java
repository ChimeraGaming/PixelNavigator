package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

/** Item labels for the BOF2 GBA cartridge IDs. */
final class Bof2GbaDrops {
    private static final String[] ITEMS={
        "","Herb","HelpBL","Extract",
        "Van.Ext","LifePl","MoonDrop","Antdt",
        "WFruit","Vtmn","TearDr","CureAl",
        "WiseBL","Stamina","LuckCndy","PwrFood",
        "Dinker","MisoSoup","GutsBL","Cond.Up",
        "F.Spice","ShaveIce","Frizbee","Medicate",
        "Gold","Smoke","DivideBL","TreePole",
        "StickRod","DluxPole","CharmRod","Worm",
        "Shrimp","Urchin","G8Bait","Srdine",
        "Mckrl","Bait","Tuna","Minnow",
        "Unagi","Snper","PileWm","Chkn",
        "Meat","Tendon","Beef","Liver",
        "Roast","Egg","SprRib","Charcoal",
        "DeadSoup","P.Pourri","Biscuit","Octopus",
        "PanPizza","GoldBar","FireRock","KmikzeBL",
        "Shaker","IceChunk","Tolen","HeroBT",
        "FastShoe","DmndBR","SkullBR","WiseHoop",
        "Collar","HolySF","WindBR","LoveBR",
        "GutsBT","KramerBR","D.Earing","LifeBR",
        "IronBR","Charm","ShinyBR","",
        "DreamBR","","","1C (Zenny text)",
        "100C (Zenny text)","1000C (Zenny text)","10000C (Zenny text)","OwlFruit",
        "Cake","","","Mirror",
        "BoyDR","ShortBW","BronzeSD","FalseBW",
        "TreeST","HexadST","RevetKN","IvyWP",
        "SilverDR","MagicRG","KingSD","LongRP",
        "LongSD","BusterSD","CrossBW","TwinBW",
        "BronzeST","QuartrST","IronKN","BurnKN",
        "WizardRG","FireRG","WoodenDR","MothDR",
        "NinjaDR","ShortRP","StockRP","FlameSD",
        "StarrSD","DamageSD","BreakSD","DragonSD",
        "KingOfDR","GoblinSD","EmpireSD","ElmoreSD",
        "FireBW","AutoBW","IceBW","BusterBW",
        "DeathBW","WonderRP","SnakeST","HeatST",
        "BirchST","ThndrST","RiotST","MeowST",
        "CloakKN","BlastKN","KaiserKN","FinalKN",
        "HushRG","StormRG","AmberRG","ImortlRG",
        "GradeDR","NorthDR","ChuckDR","BananaDR",
        "ShadowDR","DemonDR","PierceRP","ThndrRP",
        "EmblemRP","ThornWP","WacWP","DoubleWP",
        "NatureWP","9-TailWP","NoTwinRP","BrassST",
        "CrsntSD","HolyRP","TigerSD","SilcerDR",
        "SoleSD","HandKN","FalseRG","WorthRG",
        "BrassSD","GlassDR","LopOffWP","Fork",
        "","","","Bum'sCL",
        "HolyRB","LeotrdCL","SuedeAR","RangerCL",
        "SokletAR","MystryHT","SaladBwl","RistBand",
        "SteelAR","SilkGL","BronzeSH","IronSH",
        "Shorts","Backlaw","CharmSH","GuardSH",
        "BronzeHT","GlassRG","KnightHT","CrmsnRB",
        "RoyalHT","NationHT","MoonMask","ChainML",
        "IronAR","WiseRB","IronML","QuickCL",
        "BreathAR","OceanRB","SilverAR","FrozenAR",
        "MagmaAR","WindRB","EarthAR","BraveAR",
        "Bandana","BlndedAR","RainbwRB","SacredSH",
        "CrmsnCL","DragonAR","LifeAR","NinjaML",
        "MamothCL","MotherRB","JahAR","HeroAR",
        "Noe'sRB","WisdomRB","WhiteSH","FlameSH",
        "IceSH","BlndedML","BlndedSH","GiantSH",
        "StarSH","HolySH","DragonSH","ElemntAR",
        "MedusaSH","ShinyHT","SunMask","SilverHT",
        "DragonHT","KingHT","SpiritRB","StoneAR",
        "SlashGL","ThndrGL","ArmyGL","GoldAR",
        "MightyAR","DemonSH","Napkin","Plate"
    };
    private Bof2GbaDrops(){}
    static String itemName(int id){
        return id>0&&id<ITEMS.length?ITEMS[id]:"";
    }
    static String chance(int code){
        if(code<0||code>7)return "";
        if(code==7)return "255/256";
        return "1/"+(256>>code);
    }
}
