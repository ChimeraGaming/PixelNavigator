.class public final Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;
.super Ljava/lang/Object;
.source "GameFamiliesHome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;,
        Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;
    }
.end annotation


# static fields
.field private static final ACTIVE:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final BACKGROUND:I

.field private static final BLUE:I

.field private static final DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

.field private static final FAMILIES:[Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

.field private static final MUTED:I

.field private static final SUPPLIED_LOGOS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final WHITE:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 26
    const/16 v0, 0xf6

    const/16 v1, 0xfc

    const/16 v2, 0xf1

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    .line 27
    const/16 v0, 0xc2

    const/16 v1, 0xed

    const/16 v2, 0x10

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    .line 28
    const/16 v0, 0xb4

    const/16 v1, 0xc5

    const/16 v3, 0xa6

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->MUTED:I

    .line 29
    const/4 v0, 0x2

    const/4 v1, 0x7

    const/16 v3, 0x11

    invoke-static {v0, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    sput v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BACKGROUND:I

    .line 30
    new-instance v4, Ljava/util/WeakHashMap;

    invoke-direct {v4}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->ACTIVE:Ljava/util/WeakHashMap;

    .line 31
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    sput-object v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->SUPPLIED_LOGOS:Ljava/util/Map;

    .line 32
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v5, "Dungeon Crawlers"

    const-string v6, "category_logo_dungeon_crawlers"

    const-string v7, "dungeon_crawlers"

    invoke-direct {v4, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    .line 33
    const/16 v4, 0x13

    new-array v4, v4, [Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v6, "Dragon Wars"

    const-string v7, "category_logo_dragon_wars"

    const-string v8, "dragon_wars"

    invoke-direct {v5, v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v6, "Swords and Serpents"

    const-string v7, "category_logo_swords_serpents"

    const-string v8, "swords_serpents"

    invoke-direct {v5, v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x1

    aput-object v5, v4, v6

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v6, "Advanced Dungeons & Dragons"

    const-string v7, "category_logo_advanced_dungeons_dragons"

    const-string v8, "advanced_dungeons_dragons"

    invoke-direct {v5, v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v5, v4, v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v5, "The Bard\'s Tale"

    const-string v6, "category_logo_bards_tale"

    const-string v7, "bards_tale"

    invoke-direct {v0, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x3

    aput-object v0, v4, v5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v5, "Might & Magic"

    const-string v6, "category_logo_might_magic"

    const-string v7, "might_magic"

    invoke-direct {v0, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x4

    aput-object v0, v4, v5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v5, "Mario"

    const-string v6, "category_logo_super_mario"

    const-string v7, "mario"

    invoke-direct {v0, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x5

    aput-object v0, v4, v5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v5, "Pok\u00e9mon"

    const-string v6, "category_logo_pokemon"

    const-string v7, "pokemon"

    invoke-direct {v0, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x6

    aput-object v0, v4, v5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v5, "Breath of Fire"

    const-string v6, "category_logo_breath_of_fire"

    const-string v7, "breath_of_fire"

    invoke-direct {v0, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Castlevania"

    const-string v5, "category_logo_castlevania"

    const-string v6, "castlevania"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x8

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Final Fantasy"

    const-string v5, "category_logo_final_fantasy"

    const-string v6, "final_fantasy"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x9

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Golden Sun"

    const-string v5, "category_logo_golden_sun"

    const-string v6, "golden_sun"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xa

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Jak and Daxter"

    const-string v5, "category_logo_jak_and_daxter"

    const-string v6, "jak_and_daxter"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xb

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Kingdom Hearts"

    const-string v5, "category_logo_kingdom_hearts"

    const-string v6, "kingdom_hearts"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xc

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Mega Man"

    const-string v5, "category_logo_mega_man"

    const-string v6, "megaman"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xd

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Metroid"

    const-string v5, "category_logo_metroid"

    const-string v6, "metroid"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xe

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Wizardry"

    const-string v5, "category_logo_wizardry"

    const-string v6, "wizardry"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xf

    aput-object v0, v4, v1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "The Legend of Zelda"

    const-string v5, "category_logo_zelda"

    const-string v6, "zelda"

    invoke-direct {v0, v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v4, v2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Dragon Quest"

    const-string v2, "category_logo_dragon_quest"

    const-string v5, "dragon_quest"

    invoke-direct {v0, v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v4, v3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    const-string v1, "Dragon Ball Z"

    const-string v2, "category_logo_dragon_ball"

    const-string v3, "jrpg"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x12

    aput-object v0, v4, v1

    sput-object v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->FAMILIES:[Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    .line 57
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->FAMILIES:[Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 62
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bindFamilyLogo(Landroid/app/Activity;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 2

    .line 147
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyLogo(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    .line 148
    if-nez v0, :cond_0

    return-void

    .line 149
    :cond_0
    const-string v1, "final_fantasy"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->finalFantasyLogo(Landroid/app/Activity;I)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    .line 150
    :cond_1
    const-string v1, "bards_tale"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "might_magic"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "dungeon_crawlers"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 152
    :cond_2
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 151
    :cond_3
    :goto_0
    invoke-static {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->suppliedLogo(Landroid/app/Activity;ILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 153
    :goto_1
    return-void
.end method

.method public static clear(Landroid/app/Activity;)V
    .locals 1

    .line 363
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->ACTIVE:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    return-void
.end method

.method private static crawlerFamily(Ljava/lang/String;)Z
    .locals 1

    .line 386
    const-string v0, "bards_tale"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "might_magic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "wizardry"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "swords_serpents"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "advanced_dungeons_dragons"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "dragon_wars"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static currentFamily(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    .line 359
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->ACTIVE:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 90
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static family(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;
    .locals 5

    .line 467
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    return-object p0

    .line 468
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->FAMILIES:[Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 469
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static familyCount(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;)I"
        }
    .end annotation

    .line 399
    nop

    .line 400
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    .line 401
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->category:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    .line 402
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->category:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->crawlerFamily(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 401
    :cond_1
    goto :goto_0

    .line 403
    :cond_2
    return v0
.end method

.method static familyLogo(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 0

    .line 142
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->family(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    move-result-object p1

    .line 143
    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->logoId(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;)I

    move-result p0

    :goto_0
    return p0
.end method

.method static familyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 462
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->family(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    move-result-object v0

    .line 463
    if-nez v0, :cond_0

    const/16 v0, 0x5f

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method private static familyTile(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;I)Landroid/view/View;
    .locals 9

    .line 211
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "game_family:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 213
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 215
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 216
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->logoId(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;)I

    move-result v3

    .line 217
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    if-eqz v3, :cond_0

    .line 218
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 219
    iget-object v7, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {p0, v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->bindFamilyLogo(Landroid/app/Activity;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 220
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 221
    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 222
    iget-object v7, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 223
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    goto :goto_0

    .line 225
    :cond_0
    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    const/16 v7, 0x13

    sget v8, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {p0, v3, v7, v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 226
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 227
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    :goto_0
    if-nez p3, :cond_1

    const-string v3, "X Games"

    goto :goto_2

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    if-ne p3, v1, :cond_2

    const-string v4, " Game"

    goto :goto_1

    :cond_2
    const-string v4, " Games"

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2
    const/16 v4, 0xe

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {p0, v3, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 231
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 232
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->hideGameCounts(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 233
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x17

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {v2, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    :cond_3
    if-lez p3, :cond_4

    .line 235
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " games"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 236
    new-instance p3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda4;

    invoke-direct {p3, p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 241
    :cond_4
    const p0, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 242
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", no supported games yet"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 244
    :goto_3
    return-object v0
.end method

.method private static finalFantasyLogo(Landroid/app/Activity;I)Landroid/graphics/Bitmap;
    .locals 12

    .line 188
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 189
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 190
    :cond_0
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 191
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 192
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 193
    mul-int v10, v0, v9

    new-array v11, v10, [I

    .line 194
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v11

    move v4, v0

    move v7, v0

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 195
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v10, :cond_3

    .line 196
    aget v3, v11, v2

    .line 197
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    .line 198
    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 199
    const/16 v7, 0xf2

    if-le v6, v7, :cond_1

    .line 200
    aput v1, v11, v2

    goto :goto_1

    .line 201
    :cond_1
    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/16 v7, 0x64

    if-ge v6, v7, :cond_2

    .line 202
    div-int/lit8 v4, v4, 0xa

    rsub-int v4, v4, 0xf6

    div-int/lit8 v5, v5, 0xa

    rsub-int v5, v5, 0xf6

    div-int/lit8 v3, v3, 0xa

    rsub-int v3, v3, 0xf6

    invoke-static {v4, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    aput v3, v11, v2

    .line 195
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 205
    :cond_3
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v11

    move v4, v0

    move v7, v0

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 206
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 207
    return-object p1
.end method

.method private static games(Landroid/app/Activity;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;"
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 112
    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.GameRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 113
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 114
    const-string v3, "getGames"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 115
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 116
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->sync(Landroid/content/Context;)V

    .line 117
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 118
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;-><init>()V

    .line 119
    iput-object v3, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    .line 120
    const-string v6, "getId"

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->string(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    .line 121
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    .line 122
    :cond_0
    const-string v6, "getDisplayName"

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->string(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    .line 123
    const-string v6, "getCategoryId"

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->string(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->category:Ljava/lang/String;

    .line 124
    const-string v6, "getSystemId"

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->string(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    .line 125
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getTracking"

    new-array v8, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->support:Ljava/lang/String;

    .line 126
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getArtworkRes"

    new-array v8, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->cover:I

    .line 127
    iget-object v3, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->total(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    .line 128
    iget-object v3, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->lastLaunch(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->lastLaunch:J

    .line 129
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 130
    goto :goto_0

    .line 133
    :cond_1
    goto :goto_1

    .line 131
    :catch_0
    move-exception v1

    .line 132
    const-string v2, "Could not load game families"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    :goto_1
    return-object v0
.end method

.method private static groupCrawlers(Landroid/app/Activity;)Z
    .locals 3

    .line 380
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 381
    const-string v0, "library_theme"

    const-string v2, "systems"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 382
    const-string v0, "families"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static handleBack(Landroid/app/Activity;)Z
    .locals 3

    .line 367
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->handleBack(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 368
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->currentFamily(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 369
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->groupCrawlers(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->currentFamily(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->crawlerFamily(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 371
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "body"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 372
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 373
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->showFamily(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 374
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->openHub(Landroid/app/Activity;)V

    goto :goto_0

    .line 375
    :cond_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->openHub(Landroid/app/Activity;)V

    .line 376
    :goto_0
    return v1
.end method

.method private static history(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Z)Landroid/view/View;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;Z)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 300
    move-object/from16 v0, p0

    move/from16 v1, p3

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 301
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 302
    const/16 v4, 0x9

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 303
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 304
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 305
    if-eqz v1, :cond_0

    const/16 v7, 0xf

    goto :goto_0

    :cond_0
    const/16 v7, 0x14

    :goto_0
    sget v8, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    const-string v9, "MOST PLAYED"

    invoke-static {v0, v9, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    if-eqz v1, :cond_1

    const/16 v8, 0x8

    goto :goto_1

    :cond_1
    const/16 v8, 0xa

    :goto_1
    sget v11, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    const-string v12, "VIEW PLAYTIME"

    invoke-static {v0, v12, v8, v11, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 308
    const/4 v11, 0x4

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v8, v11, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 309
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda1;

    move-object/from16 v12, p1

    invoke-direct {v11, v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x22

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-direct {v8, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 317
    nop

    .line 318
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v13, 0x0

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    .line 319
    move-object/from16 p1, v8

    iget-wide v7, v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    const-wide/16 v15, 0x0

    cmp-long v7, v7, v15

    if-lez v7, :cond_2

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 320
    :cond_2
    iget-wide v7, v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->lastLaunch:J

    cmp-long v7, v7, v15

    if-lez v7, :cond_4

    if-eqz v13, :cond_3

    iget-wide v7, v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->lastLaunch:J

    iget-wide v11, v13, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->lastLaunch:J

    cmp-long v7, v7, v11

    if-lez v7, :cond_4

    :cond_3
    move-object v13, v14

    .line 321
    :cond_4
    move-object/from16 v8, p1

    const/16 v11, 0x22

    goto :goto_2

    .line 322
    :cond_5
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$2;

    invoke-direct {v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$2;-><init>()V

    invoke-static {v4, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 328
    move v7, v5

    :goto_3
    const/4 v8, 0x3

    if-ge v7, v8, :cond_7

    .line 329
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_6

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    :goto_4
    add-int/lit8 v7, v7, 0x1

    invoke-static {v0, v8, v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->historyRow(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;IZ)Landroid/view/View;

    move-result-object v8

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    goto :goto_3

    .line 332
    :cond_7
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->separator(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v4

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-direct {v7, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    if-eqz v1, :cond_8

    const/16 v4, 0x11

    goto :goto_5

    :cond_8
    const/16 v4, 0x15

    :goto_5
    const/16 v7, 0x68

    const/16 v11, 0xea

    const/16 v12, 0xe2

    invoke-static {v12, v7, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const-string v11, "LAST PLAYED"

    invoke-static {v0, v11, v4, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 334
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x22

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-direct {v7, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    if-nez v13, :cond_9

    .line 336
    const/16 v1, 0xb

    sget v3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->MUTED:I

    const-string v4, "No recently played game"

    invoke-static {v0, v4, v1, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    .line 339
    :cond_9
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 340
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 341
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 342
    iget v7, v13, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->cover:I

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 343
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 344
    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object v11, v13, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {v0, v6, v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 345
    if-eqz v1, :cond_a

    const/16 v11, 0x3e

    goto :goto_6

    :cond_a
    const/16 v11, 0x50

    :goto_6
    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-direct {v7, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 344
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    if-eqz v1, :cond_b

    const/16 v1, 0xc

    goto :goto_7

    :cond_b
    const/16 v1, 0xe

    :goto_7
    sget v7, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {v0, v6, v1, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 347
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 348
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 349
    const/16 v6, 0xa

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 350
    invoke-virtual {v4, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    nop

    .line 352
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    :goto_8
    return-object v2
.end method

.method private static historyRow(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;IZ)Landroid/view/View;
    .locals 11

    .line 254
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 255
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 256
    const/4 v2, 0x5

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/4 v4, 0x3

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/4 v6, 0x4

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 257
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 258
    add-int/lit8 v4, p2, -0x1

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->medal(Landroid/app/Activity;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 259
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 260
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne p2, v5, :cond_0

    const-string p2, "Gold"

    goto :goto_0

    :cond_0
    if-ne p2, v4, :cond_1

    const-string p2, "Silver"

    goto :goto_0

    :cond_1
    const-string p2, "Bronze"

    :goto_0
    invoke-virtual {v3, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 261
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p3, :cond_2

    const/16 v6, 0x19

    goto :goto_1

    :cond_2
    const/16 v6, 0x1f

    :goto_1
    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {p2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    const/4 p2, 0x0

    const/16 v3, 0xb

    if-eqz p1, :cond_6

    .line 263
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 264
    iget v8, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->cover:I

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 265
    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 266
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p3, :cond_3

    const/16 v9, 0x2f

    goto :goto_2

    :cond_3
    const/16 v9, 0x3c

    :goto_2
    invoke-static {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v8, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 267
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v2

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 268
    const/16 v2, 0x9

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 269
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object v10, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {p0, v6, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 271
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 273
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    if-eqz p3, :cond_4

    move v8, v3

    goto :goto_3

    :cond_4
    const/16 v8, 0xd

    :goto_3
    sget v9, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {p0, v1, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 274
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 275
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 276
    iget-wide v8, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object v1

    if-eqz p3, :cond_5

    move v3, v2

    :cond_5
    sget p3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    invoke-static {p0, v1, v3, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 277
    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 278
    invoke-virtual {v6, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 279
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p3, p2, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    goto :goto_4

    .line 282
    :cond_6
    const-string p1, "No playtime yet"

    sget p3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->MUTED:I

    invoke-static {p0, p1, v3, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    :goto_4
    return-object v0
.end method

.method private static hubFamilies(Landroid/app/Activity;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;",
            ">;"
        }
    .end annotation

    .line 390
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 391
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->FAMILIES:[Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 392
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->groupCrawlers(Landroid/app/Activity;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->crawlerFamily(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    :cond_0
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 391
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 393
    :cond_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->groupCrawlers(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 394
    :cond_3
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda5;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 395
    return-object v0
.end method

.method static synthetic lambda$familyTile$0(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 1

    .line 237
    const-string p3, "Opened game family"

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameAction(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {p1, p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->showFamily(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method static synthetic lambda$history$2(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 310
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->clear(Landroid/app/Activity;)V

    .line 311
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ThorScreen;->bottomLayout(Landroid/app/Activity;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    goto :goto_0

    .line 312
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 313
    :goto_0
    return-void
.end method

.method static synthetic lambda$history$3(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Landroid/view/View;)V
    .locals 0

    .line 352
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->launch(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V

    return-void
.end method

.method static synthetic lambda$historyRow$1(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Landroid/view/View;)V
    .locals 0

    .line 280
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->launch(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V

    return-void
.end method

.method static synthetic lambda$hubFamilies$4(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;)I
    .locals 0

    .line 394
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showCrawlerFamilies$5(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 493
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->openHub(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$showFamily$6(ZLandroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 524
    if-eqz p0, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {p1, p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->showFamily(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto :goto_0

    .line 525
    :cond_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->openHub(Landroid/app/Activity;)V

    .line 526
    :goto_0
    return-void
.end method

.method private static launch(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V
    .locals 3

    .line 288
    const-string v0, "Requested game launch"

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameAction(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "launchGame"

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 291
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 292
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 296
    goto :goto_0

    .line 293
    :catch_0
    move-exception p1

    .line 294
    const-string v0, "Game Families launch"

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->failure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 295
    const-string v0, "Could not open this game"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    :goto_0
    return-void
.end method

.method private static logoId(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;)I
    .locals 2

    .line 138
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->logo:Ljava/lang/String;

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static openHub(Landroid/app/Activity;)V
    .locals 4

    .line 473
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->clear(Landroid/app/Activity;)V

    .line 475
    :try_start_0
    const-string v0, "com.chimeragaming.pixelnavigator.MainActivity$Page"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 476
    const-string v1, "SYSTEMS"

    invoke-static {v0, v1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    .line 477
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "showShell"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 478
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 479
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 482
    goto :goto_0

    .line 480
    :catch_0
    move-exception v0

    .line 481
    const-string v1, "Could not open game families"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    :goto_0
    return-void
.end method

.method public static render(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 19

    .line 407
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    return-void

    .line 408
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->clear(Landroid/app/Activity;)V

    .line 409
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 410
    sget v2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BACKGROUND:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 411
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->showFamiliesHubControl(Landroid/app/Activity;)V

    .line 412
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ThorScreen;->bottomLayout(Landroid/app/Activity;)Z

    move-result v2

    .line 413
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cleanTheme(Landroid/content/Context;)Z

    move-result v3

    .line 414
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->games(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v4

    .line 415
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 416
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 417
    const/16 v7, 0x8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/4 v9, 0x3

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/4 v12, 0x5

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v5, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 419
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v8

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v12, -0x1

    if-eqz v8, :cond_1

    .line 420
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->create(Landroid/app/Activity;Ljava/util/List;)Landroid/view/View;

    move-result-object v8

    goto/16 :goto_6

    .line 422
    :cond_1
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 423
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 424
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 425
    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 426
    if-eqz v2, :cond_2

    const/16 v14, 0x13

    goto :goto_0

    :cond_2
    const/16 v14, 0x19

    :goto_0
    sget v15, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    const-string v9, "GAME FAMILIES"

    invoke-static {v0, v9, v14, v15, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 427
    const/16 v14, 0x11

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 428
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v6, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    if-nez v3, :cond_4

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_3

    const/16 v15, 0x23

    goto :goto_1

    :cond_3
    const/16 v15, 0x2b

    :goto_1
    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-direct {v9, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    :cond_4
    if-eqz v3, :cond_5

    if-nez v2, :cond_5

    const/4 v9, 0x4

    goto :goto_2

    :cond_5
    const/4 v9, 0x3

    .line 432
    :goto_2
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->hubFamilies(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v13

    .line 433
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v15

    add-int/2addr v15, v9

    sub-int/2addr v15, v11

    div-int/2addr v15, v9

    .line 434
    move v11, v6

    :goto_3
    if-ge v11, v15, :cond_8

    .line 435
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 436
    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 437
    int-to-float v14, v9

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 438
    move v14, v6

    :goto_4
    if-ge v14, v9, :cond_7

    .line 439
    mul-int v16, v11, v9

    add-int v6, v16, v14

    .line 440
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v10

    if-lt v6, v10, :cond_6

    move/from16 v17, v9

    move-object/from16 v18, v13

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    goto :goto_5

    .line 441
    :cond_6
    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    .line 442
    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyCount(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Ljava/util/List;)I

    move-result v10

    .line 443
    invoke-static {v0, v1, v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyTile(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;I)Landroid/view/View;

    move-result-object v6

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v17, v9

    move-object/from16 v18, v13

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v10, v13, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    add-int/lit8 v14, v14, 0x1

    move v10, v9

    move v6, v13

    move/from16 v9, v17

    move-object/from16 v13, v18

    goto :goto_4

    :cond_7
    move/from16 v17, v9

    move v9, v10

    move-object/from16 v18, v13

    move v13, v6

    .line 446
    :goto_5
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v12, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    add-int/lit8 v11, v11, 0x1

    move/from16 v9, v17

    move-object/from16 v13, v18

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v14, 0x11

    goto :goto_3

    .line 448
    :cond_8
    nop

    .line 450
    :goto_6
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v3, :cond_9

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_9
    if-eqz v2, :cond_a

    const v9, 0x3fe66666    # 1.8f

    goto :goto_7

    :cond_a
    const v9, 0x4009999a    # 2.15f

    :goto_7
    const/4 v7, 0x0

    invoke-direct {v6, v7, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 451
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x2

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v6, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 452
    const/16 v7, 0x8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 453
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 454
    if-nez v3, :cond_b

    .line 455
    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->separator(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    invoke-static {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->history(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Z)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v2, v4, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    .line 454
    :cond_b
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 458
    :goto_8
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    return-void
.end method

.method private static separator(Landroid/app/Activity;Z)Landroid/view/View;
    .locals 0

    .line 248
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 249
    sget p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 250
    return-object p1
.end method

.method private static showCrawlerFamilies(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 10

    .line 486
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->ACTIVE:Ljava/util/WeakHashMap;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->showFamiliesHubControl(Landroid/app/Activity;)V

    .line 488
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 489
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BACKGROUND:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 490
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    const-string v1, "Back to Game Families"

    const/16 v2, 0xd

    const/4 v3, 0x1

    invoke-static {p0, v1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 491
    const-string v1, "family_back"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 492
    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 493
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 494
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x28

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    const/16 v1, 0x18

    sget v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {p0, v0, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 496
    const/16 v3, 0x2a

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 495
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 498
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 499
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->games(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v1

    .line 500
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->FAMILIES:[Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    array-length v4, v3

    move v6, v2

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->crawlerFamily(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 501
    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyCount(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Ljava/util/List;)I

    move-result v8

    invoke-static {p0, p1, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyTile(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;I)Landroid/view/View;

    move-result-object v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v2, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 503
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0xb4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-direct {v1, v5, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    return-void
.end method

.method public static showFamily(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 16

    .line 507
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    if-nez v2, :cond_0

    return-void

    .line 508
    :cond_0
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->family(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    move-result-object v3

    .line 509
    if-nez v3, :cond_1

    return-void

    .line 510
    :cond_1
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->DUNGEON_CRAWLERS:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 511
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->groupCrawlers(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->showCrawlerFamilies(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    goto :goto_0

    .line 512
    :cond_2
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->openHub(Landroid/app/Activity;)V

    .line 513
    :goto_0
    return-void

    .line 515
    :cond_3
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->ACTIVE:Ljava/util/WeakHashMap;

    invoke-virtual {v4, v1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    const/4 v4, 0x1

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->showGameCardControl(Landroid/app/Activity;Z)V

    .line 517
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 518
    sget v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BACKGROUND:I

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 519
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->groupCrawlers(Landroid/app/Activity;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->crawlerFamily(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v5, v4

    goto :goto_1

    :cond_4
    move v5, v6

    .line 520
    :goto_1
    if-eqz v5, :cond_5

    const-string v7, "Back to Dungeon Crawlers"

    goto :goto_2

    :cond_5
    const-string v7, "Back to Game Families"

    :goto_2
    sget v8, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    const/16 v9, 0xd

    invoke-static {v1, v7, v9, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 521
    const/16 v8, 0xc

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v7, v10, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 522
    const-string v10, "family_back"

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 523
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda3;

    invoke-direct {v10, v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda3;-><init>(ZLandroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 527
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x28

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v5, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    const/16 v5, 0x18

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {v1, v3, v5, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 529
    const/16 v7, 0x2a

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v5, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 528
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 531
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->games(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->category:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 532
    :cond_7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$3;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$3;-><init>()V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 537
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->hideGameCounts(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v4, :cond_8

    const-string v5, " Game"

    goto :goto_4

    :cond_8
    const-string v5, " Games"

    :goto_4
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->MUTED:I

    invoke-static {v1, v0, v8, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    :cond_9
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familyColumns(Landroid/content/Context;)I

    move-result v5

    .line 545
    :try_start_0
    const-string v0, "com.chimeragaming.pixelnavigator.GameProfile"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 546
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "gameCard"

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v10}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 547
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 548
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v8, "gridCardWidthPx"

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v10}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v0, v8, v10}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 549
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 550
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v0, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 551
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v10, "gameCardFooterDp"

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v12}, [Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v0, v10, v12}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 552
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 553
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v0, v1, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    add-int v10, v8, v0

    .line 557
    nop

    .line 558
    new-instance v12, Landroid/widget/GridLayout;

    invoke-direct {v12, v1}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {v12, v5}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 560
    invoke-virtual {v12, v6}, Landroid/widget/GridLayout;->setUseDefaultMargins(Z)V

    .line 561
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v13, -0x2

    if-eqz v0, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    .line 562
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 563
    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 565
    :try_start_1
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 566
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 569
    goto :goto_6

    .line 567
    :catch_0
    move-exception v0

    .line 568
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    sget v4, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->WHITE:I

    invoke-static {v1, v0, v9, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    :goto_6
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xb

    sget v14, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->BLUE:I

    invoke-static {v1, v0, v4, v14, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 571
    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 572
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 573
    new-instance v0, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v0}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 574
    iput v8, v0, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 575
    iput v13, v0, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 576
    const/4 v4, 0x3

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 577
    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/GridLayout$LayoutParams;->setMargins(IIII)V

    .line 578
    invoke-virtual {v12, v15, v0}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    const/4 v4, 0x1

    goto :goto_5

    .line 580
    :cond_a
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 581
    return-void

    .line 554
    :catch_1
    move-exception v0

    .line 555
    const-string v2, "Could not open family games"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    return-void
.end method

.method private static string(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static suppliedLogo(Landroid/app/Activity;ILjava/lang/String;)Landroid/graphics/Bitmap;
    .locals 16

    .line 156
    move-object/from16 v0, p2

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->SUPPLIED_LOGOS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 157
    if-eqz v1, :cond_0

    return-object v1

    .line 158
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 159
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 160
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    move/from16 v4, p1

    invoke-static {v3, v4, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 161
    if-nez v1, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 162
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    .line 163
    mul-int v4, v3, v12

    new-array v13, v4, [I

    .line 164
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object v4, v1

    move-object v5, v13

    move v7, v3

    move v10, v3

    move v11, v12

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 165
    nop

    .line 166
    move v4, v2

    move v6, v4

    move v8, v6

    move v5, v3

    move v7, v12

    :goto_0
    if-ge v4, v12, :cond_4

    move v9, v2

    :goto_1
    if-ge v9, v3, :cond_3

    .line 167
    mul-int v10, v4, v3

    add-int/2addr v10, v9

    aget v11, v13, v10

    .line 168
    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v14

    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v15

    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 169
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v14

    add-int/lit8 v2, v2, -0xc

    const/4 v15, 0x0

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v15, 0x18

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    mul-int/2addr v14, v2

    div-int/2addr v14, v15

    .line 170
    const v2, 0xffffff

    and-int/2addr v2, v11

    shl-int/lit8 v11, v14, 0x18

    or-int/2addr v2, v11

    aput v2, v13, v10

    .line 171
    if-lez v14, :cond_2

    .line 172
    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 173
    add-int/lit8 v7, v9, 0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v7, v4, 0x1

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    move v8, v7

    move v7, v5

    move v5, v2

    .line 166
    :cond_2
    add-int/lit8 v9, v9, 0x1

    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x0

    goto :goto_0

    .line 176
    :cond_4
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v3, v12, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 177
    if-ge v5, v6, :cond_6

    if-ge v7, v8, :cond_6

    .line 178
    sub-int/2addr v6, v5

    sub-int/2addr v8, v7

    invoke-static {v2, v5, v7, v6, v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 179
    if-eq v3, v2, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 180
    :cond_5
    move-object v2, v3

    .line 182
    :cond_6
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 183
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->SUPPLIED_LOGOS:Ljava/util/Map;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    return-object v2
.end method

.method private static text(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 94
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 98
    if-eqz p4, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p2, 0x1

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 99
    :cond_0
    const-string p0, "GAME FAMILIES"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "MOST PLAYED"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "LAST PLAYED"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 100
    :cond_1
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaintFlags()I

    move-result p0

    or-int/lit8 p0, p0, 0x8

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 101
    :cond_2
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 102
    return-object v0
.end method
