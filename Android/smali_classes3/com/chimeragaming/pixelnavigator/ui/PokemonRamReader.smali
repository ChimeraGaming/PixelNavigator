.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;
.super Ljava/lang/Object;
.source "PokemonRamReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;,
        Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;,
        Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;,
        Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;
    }
.end annotation


# static fields
.field private static final EMERALD_POCKETS:[Ljava/lang/String;

.field private static final POCKETS:[Ljava/lang/String;

.field private static final TRE_CONTEST_TYPES:[Ljava/lang/String;

.field private static final TRE_MOVE_TYPES:[Ljava/lang/String;


# instance fields
.field private client:Ljava/lang/Object;

.field private final cloverDescriptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private crownBagLayout:Ljava/lang/Boolean;

.field private crystalItems:Lorg/json/JSONObject;

.field private final crystalSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private descriptor:J

.field private dreamstoneLayout:Ljava/lang/Boolean;

.field private eliteReduxLayout:Ljava/lang/Boolean;

.field private extendedInlineItems:Z

.field private female:Z

.field private final game:Ljava/lang/String;

.field private final gbaSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private header:[B

.field private inlineDescriptionOffset:I

.field private inlineNameLength:I

.field private inlineNameOffset:I

.field private inlinePocketOffset:I

.field private final itemInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private itemStride:I

.field private itemTable:J

.field private monomyth:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

.field private monomythPaletteEnabled:Ljava/lang/Boolean;

.field private packedPockets:Z

.field private palimpsestBagLayout:Ljava/lang/Boolean;

.field private partyReader:Ljava/lang/Object;

.field private pocketNames:[Ljava/lang/String;

.field private read:Ljava/lang/reflect/Method;

.field private rogueBagLayout:Ljava/lang/Boolean;

.field private roguePocketNames:[Ljava/lang/String;

.field private seaglassPartyLayout:Ljava/lang/Boolean;

.field private final standardMoves:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private final standardSpecies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private final tracker:Landroid/view/View;

.field private final treAbilityDescriptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final treAbilityNames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final treContestRows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private treContestTable:Ljava/lang/Boolean;

.field private treExperienceTable:[B

.field private treGenderTable:Ljava/lang/Boolean;

.field private final treLocationNames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private treLocationTable:Ljava/lang/Boolean;

.field private final treMoveNames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final treMoveRows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private treMoveTable:Ljava/lang/Boolean;

.field private final treSpecies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private treTextTables:Ljava/lang/Boolean;

.field private final unboundExperience:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private unboundMenuLayout:Ljava/lang/Boolean;

.field private final unboundMoves:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private final unboundSpecies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private unboundTables:Ljava/lang/Boolean;


# direct methods
.method public static synthetic $r8$lambda$Hn2EXmWv-b8l4Xt_Fdxd7X3KgTo(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;[J[I)[[B
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->batchBytes([J[I)[[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YgNOJSOYdRD7LqJdbZ4NdWKL-o0(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;JI)[B
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rrtmHEsbGDcdRr10yc9Q_YbHAAQ(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;JI)[B
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 19

    .line 112
    const-string v0, "Items"

    const-string v1, "Key Items"

    const-string v2, "Pok\u00e9 Balls"

    const-string v3, "TM / HM"

    const-string v4, "Berries"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->POCKETS:[Ljava/lang/String;

    .line 113
    filled-new-array {v0, v2, v3, v4, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->EMERALD_POCKETS:[Ljava/lang/String;

    .line 356
    const-string v17, "DRAGON"

    const-string v18, "DARK"

    const-string v1, "NORMAL"

    const-string v2, "FIGHT"

    const-string v3, "FLYING"

    const-string v4, "POISON"

    const-string v5, "GROUND"

    const-string v6, "ROCK"

    const-string v7, "BUG"

    const-string v8, "GHOST"

    const-string v9, "STEEL"

    const-string v10, "???"

    const-string v11, "FIRE"

    const-string v12, "WATER"

    const-string v13, "GRASS"

    const-string v14, "ELECTR"

    const-string v15, "PSYCHIC"

    const-string v16, "ICE"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->TRE_MOVE_TYPES:[Ljava/lang/String;

    .line 357
    const-string v0, "SMART"

    const-string v1, "TOUGH"

    const-string v2, "COOL"

    const-string v3, "BEAUTY"

    const-string v4, "CUTE"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->TRE_CONTEST_TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->POCKETS:[Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDescriptions:Ljava/util/Map;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalSprites:Ljava/util/Map;

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaSprites:Ljava/util/Map;

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundSpecies:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMoves:Ljava/util/Map;

    .line 68
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardSpecies:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardMoves:Ljava/util/Map;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treSpecies:Ljava/util/Map;

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveRows:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestRows:Ljava/util/Map;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveNames:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityNames:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityDescriptions:Ljava/util/Map;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationNames:Ljava/util/Map;

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundExperience:Ljava/util/Map;

    .line 114
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    return-void
.end method

.method static applyTreBaseStats(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;[B)V
    .locals 8

    .line 423
    if-eqz p0, :cond_c

    if-eqz p1, :cond_c

    array-length v0, p1

    const/16 v1, 0x24

    if-ne v0, v1, :cond_c

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_c

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v2, 0x64

    if-le v0, v2, :cond_0

    goto/16 :goto_5

    .line 424
    :cond_0
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_2

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-nez v3, :cond_1

    return-void

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 425
    :cond_2
    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/4 v3, 0x7

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    const/16 v4, 0x15

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    .line 426
    const/16 v5, 0x17

    if-gt v2, v5, :cond_b

    if-gt v3, v5, :cond_b

    const/4 v5, 0x5

    if-le v4, v5, :cond_3

    goto :goto_4

    .line 427
    :cond_3
    const/16 v5, 0x12

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_4

    const/16 v1, 0x1c

    goto :goto_1

    :cond_4
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    if-ne v6, v1, :cond_5

    const/16 v1, 0x1a

    goto :goto_1

    :cond_5
    const/16 v1, 0x18

    .line 428
    :goto_1
    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result p1

    .line 429
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    .line 430
    if-lez p1, :cond_6

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    .line 431
    :cond_6
    const/16 p1, 0xff

    if-ne v5, p1, :cond_7

    :goto_2
    move v0, p1

    goto :goto_3

    :cond_7
    const/16 p1, 0xfe

    if-ne v5, p1, :cond_8

    goto :goto_2

    :cond_8
    if-nez v5, :cond_a

    :cond_9
    goto :goto_3

    :cond_a
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    int-to-long v3, v5

    cmp-long v1, v1, v3

    if-gez v1, :cond_9

    goto :goto_2

    :goto_3
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    .line 432
    return-void

    .line 426
    :cond_b
    :goto_4
    return-void

    .line 423
    :cond_c
    :goto_5
    return-void
.end method

.method private batchBytes([J[I)[[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    if-nez v0, :cond_0

    const-wide/32 v0, 0x3001240

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    .line 127
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "readBatch"

    const-class v3, Ljava/util/List;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    nop

    .line 129
    const-string v2, "kotlin.Pair"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/Object;

    const-class v4, Ljava/lang/Object;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 130
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v4, v0

    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_1

    aget-wide v5, p1, v4

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aget v6, p2, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 131
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    const-wide/16 v4, 0xfa

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    array-length v2, p1

    new-array v3, v2, [[B

    .line 132
    nop

    :goto_1
    if-ge v0, v2, :cond_4

    if-nez v1, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    aget-wide v4, p1, v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    :goto_2
    aput-object v4, v3, v0

    aget-object v4, v3, v0

    if-eqz v4, :cond_3

    aget-object v4, v3, v0

    array-length v4, v4

    aget v5, p2, v0

    if-ne v4, v5, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete Monomyth frame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-object v3

    .line 128
    :catch_0
    move-exception v1

    array-length v1, p1

    new-array v2, v1, [[B

    :goto_3
    if-ge v0, v1, :cond_5

    aget-wide v3, p1, v0

    aget v5, p2, v0

    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_5
    return-object v2
.end method

.method static big([BI)I
    .locals 1

    .line 983
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method private bytes(JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    const-string v1, "client"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->read:Ljava/lang/reflect/Method;

    .line 121
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->client:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 122
    if-eqz p1, :cond_1

    array-length p2, p1

    if-ne p2, p3, :cond_1

    return-object p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete memory frame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private cloverDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 611
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v1, 0xbc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v3, 0xcc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    .line 612
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v4

    if-eqz v4, :cond_d

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v5, 0x1

    if-lt v4, v5, :cond_d

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v6, 0x400

    if-le v4, v6, :cond_1

    goto/16 :goto_5

    .line 613
    :cond_1
    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v6, v4

    const-wide/16 v8, 0x1c

    mul-long/2addr v6, v8

    add-long/2addr v0, v6

    const/16 v4, 0x1c

    invoke-direct {p0, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 614
    const/4 v1, 0x0

    move v4, v1

    :goto_0
    const/4 v6, 0x6

    if-ge v4, v6, :cond_3

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    if-nez v6, :cond_2

    return-void

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 615
    :cond_3
    const/16 v4, 0x10

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    .line 616
    const/16 v7, 0xff

    if-ne v4, v7, :cond_4

    :goto_1
    goto :goto_2

    :cond_4
    const/16 v7, 0xfe

    if-ne v4, v7, :cond_5

    goto :goto_1

    :cond_5
    if-nez v4, :cond_7

    :cond_6
    move v7, v1

    goto :goto_2

    :cond_7
    iget-wide v8, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const-wide/16 v10, 0xff

    and-long/2addr v8, v10

    int-to-long v10, v4

    cmp-long v4, v8, v10

    if-gez v4, :cond_6

    goto :goto_1

    :goto_2
    iput v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    .line 617
    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    const/16 v7, 0x17

    if-gt v4, v7, :cond_8

    const/4 v4, 0x7

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    if-gt v8, v7, :cond_8

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    iput v6, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    iput v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    .line 618
    :cond_8
    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    if-ne v4, v5, :cond_9

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_3

    :cond_9
    const/16 v7, 0x16

    :goto_3
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    .line 619
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 620
    :cond_a
    nop

    :goto_4
    const/4 v0, 0x4

    if-ge v1, v0, :cond_c

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v4, v4, v1

    if-lez v4, :cond_b

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v4, v4, v1

    const/16 v5, 0x258

    if-ge v4, v5, :cond_b

    .line 621
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v4, v4, v1

    int-to-long v4, v4

    const-wide/16 v6, 0xc

    mul-long/2addr v4, v6

    add-long/2addr v4, v2

    const/16 v6, 0xc

    invoke-direct {p0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    .line 622
    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    aget v4, v4, v1

    mul-int/2addr v4, v0

    div-int/lit8 v4, v4, 0x5

    add-int/2addr v4, v0

    .line 623
    if-lez v0, :cond_b

    const/16 v5, 0x40

    if-gt v0, v5, :cond_b

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v0, v0, v1

    if-gt v0, v4, :cond_b

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aput v4, v0, v1

    .line 620
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 625
    :cond_c
    return-void

    .line 612
    :cond_d
    :goto_5
    return-void
.end method

.method private cloverSnapshot(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_clover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_2

    .line 225
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "acceptPartySnapshot"

    const-class v2, Ljava/util/List;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :goto_0
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 226
    :goto_1
    return-void

    .line 224
    :cond_2
    :goto_2
    return-void
.end method

.method private configuredSaveParty(I)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    move-object/from16 v7, p0

    move/from16 v5, p1

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    const-string v1, "config"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 245
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v8, 0x0

    new-array v2, v8, [Ljava/lang/Class;

    const-string v3, "getPartySaveCountOffset"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getPartySaveOffset"

    new-array v4, v8, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v8, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 246
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_lazarus"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v3, 0x64

    if-ne v5, v3, :cond_0

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    const-wide/16 v1, 0x234

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-wide/16 v2, 0x238

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 247
    :cond_0
    if-eqz v1, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v9, 0x0

    cmp-long v3, v3, v9

    if-ltz v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v3, v3, v9

    if-ltz v3, :cond_3

    .line 248
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getSaveBlockPointer"

    new-array v6, v8, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v8, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    const/4 v11, 0x4

    invoke-direct {v7, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    .line 249
    const-wide/32 v3, 0x2000000

    cmp-long v0, v12, v3

    if-ltz v0, :cond_2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v3, v12

    const-wide/32 v14, 0x2040000

    cmp-long v0, v3, v14

    if-gez v0, :cond_2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v3, v12

    mul-int/lit8 v0, v5, 0x6

    move-wide/from16 v16, v9

    int-to-long v8, v0

    add-long/2addr v3, v8

    cmp-long v0, v3, v14

    if-gtz v0, :cond_2

    .line 250
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    add-long v3, v12, v0

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    add-long v8, v12, v0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-wide v1, v3

    move-wide v3, v8

    move/from16 v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaParty(JJIZ)Ljava/util/List;

    move-result-object v0

    .line 251
    move-wide/from16 v1, v16

    invoke-direct {v7, v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v1

    cmp-long v1, v1, v12

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party save pointer changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid native party save pointer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 247
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Waiting for the native party layout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private crownBag()Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 663
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownBagLayout:Ljava/lang/Boolean;

    const/16 v2, 0x18

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_1

    .line 665
    const-wide/32 v5, 0x9239be8

    const/16 v1, 0x28

    invoke-direct {v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-static {v5, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 666
    const-wide/32 v5, 0x9239c8c

    invoke-direct {v0, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    new-array v5, v2, [B

    fill-array-data v5, :array_1

    invoke-static {v1, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 667
    const-wide/32 v5, 0x9239e84

    const/16 v1, 0x38

    invoke-direct {v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    new-array v1, v1, [B

    fill-array-data v1, :array_2

    invoke-static {v5, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 668
    const-wide/32 v5, 0x92039c8

    const/16 v1, 0x20

    invoke-direct {v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    new-array v1, v1, [B

    fill-array-data v1, :array_3

    invoke-static {v5, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    .line 665
    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownBagLayout:Ljava/lang/Boolean;

    .line 670
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownBagLayout:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 671
    const-wide/32 v5, 0x9b8f25c

    const/16 v1, 0x10

    invoke-direct {v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    const-wide/32 v5, 0x203b9c8

    const/16 v7, 0x508

    invoke-direct {v0, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    .line 672
    const/16 v6, 0x326

    const/16 v7, 0x378

    const/16 v8, 0x142

    const/16 v9, 0x2d4

    filled-new-array {v4, v8, v9, v6, v7}, [I

    move-result-object v6

    const/16 v7, 0x64

    const/16 v8, 0x64

    const/16 v9, 0x50

    const/16 v10, 0x14

    filled-new-array {v9, v7, v10, v10, v8}, [I

    move-result-object v7

    .line 673
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 674
    move v9, v4

    :goto_1
    const/4 v10, 0x5

    if-ge v9, v10, :cond_9

    .line 675
    if-nez v9, :cond_2

    const-wide/32 v10, 0x9b8f1f8

    goto :goto_2

    :cond_2
    add-int/lit8 v10, v9, -0x1

    mul-int/lit8 v10, v10, 0x4

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v10

    .line 676
    :goto_2
    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-direct {v0, v10, v11, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v10

    invoke-static {v10, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v10

    goto :goto_3

    :cond_3
    const/4 v10, 0x0

    .line 677
    :goto_3
    if-eqz v10, :cond_8

    .line 678
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    invoke-direct {v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 679
    move v10, v4

    :goto_4
    aget v12, v7, v9

    if-ge v10, v12, :cond_7

    .line 680
    aget v12, v6, v9

    mul-int/lit8 v13, v10, 0x4

    add-int/2addr v12, v13

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v13

    add-int/lit8 v12, v12, 0x2

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    .line 681
    if-nez v13, :cond_5

    if-nez v12, :cond_4

    goto :goto_5

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Incomplete native bag slot"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 682
    :cond_5
    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownItem(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v14

    .line 683
    if-lt v12, v3, :cond_6

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->pocket:I

    if-ne v15, v9, :cond_6

    .line 684
    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownDescription(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v13, v12, v14, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 679
    :goto_5
    add-int/lit8 v10, v10, 0x1

    const/16 v2, 0x18

    const/4 v3, 0x1

    goto :goto_4

    .line 683
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag slot"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 674
    :cond_7
    add-int/lit8 v9, v9, 0x1

    const/16 v2, 0x18

    const/4 v3, 0x1

    goto :goto_1

    .line 677
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game pocket label layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 687
    :cond_9
    const-wide/32 v1, 0x203b9c8

    const/16 v3, 0x508

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v5, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 688
    return-object v8

    .line 687
    :cond_a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native bag changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 670
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game native bag layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 1
        0x4t
        0x28t
        0x4ct
        -0x28t
        0x27t
        0x4bt
        -0x80t
        0x0t
        0x1bt
        0x58t
        -0x61t
        0x46t
        0x26t
        0x4bt
        0x19t
        0x0t
        0x0t
        0x20t
        0x50t
        0x31t
        0x1at
        -0x78t
        0x0t
        0x2at
        0x2t
        -0x30t
        0x1t
        0x30t
        0x0t
        0x4t
        0x0t
        0xct
        0x4t
        0x33t
        -0x75t
        0x42t
        -0xat
        -0x2ft
        0x70t
        0x47t
    .end array-data

    :array_1
    .array-data 1
        -0x4ct
        0x6dt
        -0x44t
        0x9t
        -0x12t
        -0x44t
        0x3t
        0x2t
        0x40t
        -0x43t
        0x3t
        0x2t
        0xat
        -0x45t
        0x3t
        0x2t
        -0x64t
        -0x44t
        0x3t
        0x2t
        -0x38t
        -0x47t
        0x3t
        0x2t
    .end array-data

    :array_2
    .array-data 1
        0x70t
        -0x4bt
        0x4t
        0x0t
        0xdt
        0x0t
        0x8t
        0x4bt
        0x1t
        0x0t
        0x8t
        0x48t
        0x0t
        -0x10t
        0x14t
        -0x8t
        0x23t
        0x1t
        0x7t
        0x48t
        0x1bt
        0x19t
        -0x65t
        0x0t
        -0x3dt
        0x18t
        -0x67t
        0x68t
        0x28t
        0x0t
        0x5t
        0x4bt
        0x0t
        -0x10t
        0xat
        -0x8t
        0x70t
        -0x43t
        -0x40t
        0x46t
        -0x7ft
        0x1ft
        0x20t
        0x9t
        0x2ct
        0x2t
        0x20t
        0x9t
        -0x30t
        0x6dt
        -0x44t
        0x9t
        -0x7bt
        -0x73t
        0x0t
        0x8t
    .end array-data

    :array_3
    .array-data 1
        0x1t
        0x38t
        0x0t
        0x6t
        0x0t
        0xet
        0x3t
        0x28t
        0x3t
        -0x28t
        0x3t
        0x4bt
        -0x80t
        0x0t
        -0x40t
        0x58t
        0x70t
        0x47t
        0x2t
        0x48t
        -0x4t
        -0x19t
        -0x40t
        0x46t
        0x5ct
        -0xet
        -0x48t
        0x9t
        -0x8t
        -0xft
        -0x48t
        0x9t
    .end array-data
.end method

.method private crownDescription(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 691
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDescriptions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 693
    :cond_0
    int-to-long v0, p1

    const-wide/16 v2, 0x44

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x9bc6dd0

    add-long/2addr v0, v2

    const/16 v2, 0x44

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->nativeDescription(J)Ljava/lang/String;

    move-result-object v0

    .line 694
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDescriptions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private crownItem(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 707
    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const/16 v0, 0xfff

    if-gt p1, v0, :cond_3

    .line 708
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    if-eqz v0, :cond_0

    return-object v0

    .line 709
    :cond_0
    int-to-long v0, p1

    const-wide/16 v2, 0x44

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x9bc6dd0

    add-long/2addr v0, v2

    const/16 v2, 0x44

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    .line 710
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x28

    invoke-direct {p0, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v1, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 711
    :goto_0
    if-eqz v1, :cond_2

    const/4 v2, 0x4

    if-gt v4, v2, :cond_2

    const/16 v2, 0xc

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x3c

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x40

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 712
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 711
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown native item layout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 707
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid native item ID"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private crownParty()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 564
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->readRecords(Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;)Ljava/util/List;

    move-result-object v0

    .line 565
    if-eqz v0, :cond_a

    .line 566
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 567
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;

    .line 568
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->species:I

    iput v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    .line 569
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->name:Ljava/lang/String;

    iput-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->level:I

    iput v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->hp:I

    iput v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    .line 570
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->gender:I

    iput v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    .line 571
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->held:I

    iput v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    .line 572
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->held:I

    if-lez v4, :cond_0

    :try_start_0
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->held:I

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownItem(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    iput-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 573
    :cond_0
    :goto_1
    :try_start_1
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->species:I

    int-to-long v4, v4

    const-wide/16 v6, 0x70

    mul-long/2addr v4, v6

    const-wide/32 v6, 0x9bd18dc

    add-long/2addr v4, v6

    const/16 v6, 0x70

    invoke-direct {p0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    .line 574
    const/16 v5, 0x29

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    const/16 v6, 0x2a

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    const/16 v7, 0x2b

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    .line 575
    if-lez v5, :cond_1

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->level:I

    mul-int/2addr v8, v5

    mul-int/lit8 v8, v8, 0x28

    div-int/lit8 v8, v8, 0x64

    add-int/2addr v5, v8

    iput v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    .line 576
    :cond_1
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->level:I

    mul-int/2addr v5, v6

    mul-int/lit8 v5, v5, 0xa

    div-int/lit8 v5, v5, 0x64

    add-int/2addr v6, v5

    iput v6, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    .line 577
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->level:I

    mul-int/2addr v5, v7

    mul-int/lit8 v5, v5, 0xa

    div-int/lit8 v5, v5, 0x64

    add-int/2addr v7, v5

    iput v7, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    .line 578
    const/16 v5, 0x2c

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    iput v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    .line 579
    const/16 v5, 0x30

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    iput v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    const/16 v5, 0x31

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    iput v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    .line 580
    const/16 v5, 0x48

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v5

    const/16 v7, 0x4c

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v7

    .line 581
    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v9

    if-eqz v9, :cond_2

    const/16 v9, 0x20

    invoke-direct {p0, v5, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMove:Ljava/lang/String;

    .line 582
    :cond_2
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-direct {p0, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->nativeDescription(J)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMoveDescription:Ljava/lang/String;

    .line 583
    :cond_3
    const-string v5, "DPS"

    const-string v6, "Tank"

    const-string v7, "Control"

    const-string v8, "Support"

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v5

    .line 584
    const/16 v6, 0x3d

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    const/16 v7, 0x3e

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    .line 585
    const/4 v8, 0x1

    if-lez v6, :cond_6

    const/16 v9, 0xc

    if-gt v6, v9, :cond_6

    const/4 v9, 0x4

    if-ge v7, v9, :cond_6

    .line 586
    if-ne v6, v8, :cond_4

    const-string v6, "Melee"

    goto :goto_2

    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " Units"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_2
    iput-object v6, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownRange:Ljava/lang/String;

    .line 587
    const/16 v6, 0x3c

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    and-int/2addr v6, v8

    if-nez v6, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Melee "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v5, v5, v7

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    goto :goto_3

    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Ranged "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v5, v5, v7

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    :goto_3
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownRole:Ljava/lang/String;

    .line 589
    :cond_6
    const/16 v5, 0x2e

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    const/16 v6, 0x2f

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    .line 590
    if-lez v5, :cond_7

    if-lez v4, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Every "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/2addr v5, v4

    sub-int/2addr v5, v8

    div-int/2addr v5, v4

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " hits"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownEnergy:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    .line 591
    :catch_1
    move-exception v4

    :cond_7
    :goto_4
    nop

    .line 592
    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->shiny:Z

    iput-boolean v2, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    iget-boolean v2, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v2, :cond_8

    const-string v2, "Shiny"

    iput-object v2, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    .line 593
    :cond_8
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaPortrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    goto/16 :goto_0

    .line 595
    :cond_9
    return-object v1

    .line 565
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Waiting for Crown party data"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private crystal()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "pokemonRam"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 136
    if-eqz v0, :cond_1

    array-length v2, v0

    const/16 v3, 0x1000

    if-ne v2, v3, :cond_1

    const/16 v2, 0x472

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    move v1, v3

    :cond_0
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->female:Z

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Waiting for gameplay"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private crystalBag([B)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 964
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 965
    const/16 v5, 0x14

    const/4 v6, 0x0

    const-string v2, "Items"

    const/16 v4, 0x892

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalPocket(Ljava/lang/String;[BIIZ)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 966
    const/16 v6, 0xc

    const/4 v7, 0x0

    const-string v3, "Pok\u00e9 Balls"

    const/16 v5, 0x8d7

    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalPocket(Ljava/lang/String;[BIIZ)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x19

    const/4 v7, 0x1

    const-string v3, "Key Items"

    const/16 v5, 0x8bc

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalPocket(Ljava/lang/String;[BIIZ)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 967
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    const-string v2, "TM / HM"

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 968
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x39

    if-ge v3, v4, :cond_5

    add-int/lit16 v4, v3, 0x859

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    if-nez v4, :cond_0

    goto :goto_5

    :cond_0
    add-int/lit16 v5, v3, 0xbf

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-lt v3, v6, :cond_1

    move v6, v7

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    add-int/2addr v5, v6

    const/16 v6, 0x1c

    if-lt v3, v6, :cond_2

    goto :goto_2

    :cond_2
    move v7, v2

    :goto_2
    add-int/2addr v5, v7

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/16 v9, 0x32

    if-ge v3, v9, :cond_3

    const-string v10, "TM%02d"

    goto :goto_3

    :cond_3
    const-string v10, "HM%02d"

    :goto_3
    if-ge v3, v9, :cond_4

    add-int/lit8 v9, v3, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v9, v3, -0x31

    :goto_4
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v5, v4, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 969
    :cond_5
    return-object v0
.end method

.method private crystalName(I)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 976
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalItems:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/maps/items.json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x1000

    new-array v2, v2, [B

    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v4, "UTF-8"

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalItems:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw p1

    .line 977
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalItems:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    return-object p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown cartridge item"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private crystalParty([B)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 471
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/16 v2, 0xcd9

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/4 v3, 0x6

    if-gt v2, v3, :cond_12

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portraits()Ljava/util/List;

    move-result-object v5

    .line 472
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "pokemonLinkMode"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v6, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ltz v6, :cond_11

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    move v6, v8

    .line 473
    :goto_0
    move v9, v8

    :goto_1
    if-ge v9, v2, :cond_10

    .line 474
    mul-int/lit8 v10, v9, 0x30

    add-int/lit16 v10, v10, 0xce1

    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;-><init>()V

    iput v9, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    mul-int/lit8 v12, v9, 0xb

    add-int/lit16 v13, v12, 0xe43

    const/16 v14, 0xb

    invoke-static {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalText([BII)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    .line 475
    add-int/lit16 v13, v9, 0xcda

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v13

    const/16 v15, 0xfd

    if-ne v13, v15, :cond_1

    const/4 v13, 0x1

    goto :goto_2

    :cond_1
    move v13, v8

    :goto_2
    iput-boolean v13, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    iput-boolean v6, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->linkMode:Z

    add-int/lit8 v13, v10, 0x1b

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    iput v8, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    add-int/lit8 v8, v10, 0x1

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    .line 476
    add-int/lit8 v15, v10, 0x1f

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/lit8 v15, v10, 0x20

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    add-int/lit8 v15, v10, 0x22

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    add-int/lit8 v15, v10, 0x24

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    .line 477
    add-int/lit8 v15, v10, 0x26

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    add-int/lit8 v15, v10, 0x28

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    add-int/lit8 v15, v10, 0x2a

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    add-int/lit8 v15, v10, 0x2c

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    add-int/lit8 v15, v10, 0x2e

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v15

    iput v15, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    .line 478
    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    if-nez v15, :cond_2

    const-string v8, "None"

    goto :goto_3

    :cond_2
    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalName(I)Ljava/lang/String;

    move-result-object v8

    :goto_3
    iput-object v8, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    .line 479
    add-int/lit8 v8, v10, 0x8

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    shl-int/lit8 v8, v8, 0x10

    add-int/lit8 v15, v10, 0x9

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v8, v15

    add-int/lit8 v15, v10, 0xa

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    or-int/2addr v8, v15

    .line 480
    iput v8, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    add-int/lit8 v15, v10, 0x6

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v7

    iput v7, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    add-int/lit16 v12, v12, 0xe01

    invoke-static {v0, v12, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalText([BII)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    add-int/lit8 v7, v10, 0x15

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v14

    iput v14, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->dvs:I

    add-int/lit8 v14, v10, 0x1e

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v14

    iput v14, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->caughtGender:I

    .line 481
    const/4 v14, 0x0

    :goto_4
    const/4 v3, 0x4

    if-ge v14, v3, :cond_3

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    add-int/lit8 v17, v10, 0x2

    move/from16 v18, v2

    add-int v2, v17, v14

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    aput v2, v3, v14

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    add-int/lit8 v3, v10, 0x17

    add-int/2addr v3, v14

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v17

    and-int/lit8 v17, v17, 0x3f

    aput v17, v2, v14

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    const/16 v16, 0x6

    shr-int/lit8 v3, v3, 0x6

    aput v3, v2, v14

    add-int/lit8 v14, v14, 0x1

    move/from16 v3, v16

    move/from16 v2, v18

    goto :goto_4

    .line 482
    :cond_3
    move/from16 v18, v2

    const/16 v16, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EXP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   Friendship "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nOT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xb

    invoke-static {v0, v12, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalText([BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   ID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->big([BI)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    .line 483
    iget-boolean v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v2, :cond_4

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->validate(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    goto :goto_5

    :cond_4
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v3, 0x1

    if-lt v2, v3, :cond_f

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v3, 0xfb

    if-gt v2, v3, :cond_f

    :goto_5
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-direct {v1, v11, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/util/List;)V

    .line 484
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    and-int/lit8 v7, v3, 0xf

    const/16 v8, 0xa

    if-ne v7, v8, :cond_5

    add-int/lit8 v10, v10, 0x16

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    const/16 v8, 0xaa

    if-ne v7, v8, :cond_5

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0x7

    const/16 v7, 0xcc

    shr-int v3, v7, v3

    const/4 v7, 0x1

    and-int/2addr v3, v7

    if-eqz v3, :cond_6

    move v3, v7

    goto :goto_6

    :cond_5
    const/4 v7, 0x1

    :cond_6
    const/4 v3, 0x0

    :goto_6
    iput-boolean v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    .line 485
    iget-boolean v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v3, :cond_7

    const/16 v15, 0xfd

    goto :goto_8

    :cond_7
    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-boolean v8, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v8, :cond_8

    const/16 v8, 0x100

    goto :goto_7

    :cond_8
    const/4 v8, 0x0

    :goto_7
    add-int v15, v3, v8

    :goto_8
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalSprites:Ljava/util/Map;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 486
    const-string v8, ""

    if-nez v3, :cond_d

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "games/pokemon_crystal_awakening/"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-boolean v12, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v12, :cond_9

    const-string v12, "menus/front/egg.png"

    goto :goto_a

    :cond_9
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "battle_dex/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-boolean v13, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v13, :cond_a

    const-string v13, "shiny/"

    goto :goto_9

    :cond_a
    move-object v13, v8

    :goto_9
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".png"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_a
    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    :try_start_0
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalSprites:Ljava/util/Map;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_b
    move-object v3, v10

    goto :goto_c

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_c

    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_b
    throw v2

    :cond_d
    :goto_c
    iput-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    .line 487
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v3, :cond_e

    const-string v8, "\nShiny"

    :cond_e
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 473
    add-int/lit8 v9, v9, 0x1

    move/from16 v3, v16

    move/from16 v2, v18

    const/4 v8, 0x0

    goto/16 :goto_1

    .line 483
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid Egg record"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 488
    :cond_10
    return-object v4

    .line 472
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for gameplay"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 471
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid party count"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private crystalPocket(Ljava/lang/String;[BIIZ)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 972
    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-gt v0, p4, :cond_5

    const/4 p4, 0x1

    add-int/2addr p3, p4

    const/4 v1, 0x2

    if-eqz p5, :cond_0

    move v2, p4

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    mul-int/2addr v2, v0

    add-int/2addr v2, p3

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/16 v3, 0xff

    if-ne v2, v3, :cond_5

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    invoke-direct {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    .line 973
    const/4 p1, 0x0

    :goto_1
    if-ge p1, v0, :cond_4

    if-eqz p5, :cond_1

    move v4, p4

    goto :goto_2

    :cond_1
    move v4, v1

    :goto_2
    mul-int/2addr v4, p1

    add-int/2addr v4, p3

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    if-eqz p5, :cond_2

    move v4, p4

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    :goto_3
    if-eqz v5, :cond_3

    if-eq v5, v3, :cond_3

    if-lt v4, p4, :cond_3

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalName(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v5, v4, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Invalid bag item"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-object v2

    .line 972
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete bag pocket"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static crystalText([BII)Ljava/lang/String;
    .locals 5

    .line 979
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_a

    add-int v2, p1, v1

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/16 v3, 0x50

    if-ne v2, v3, :cond_0

    goto :goto_4

    :cond_0
    const/16 v3, 0x80

    if-lt v2, v3, :cond_1

    const/16 v4, 0x99

    if-gt v2, v4, :cond_1

    add-int/lit8 v2, v2, 0x41

    :goto_1
    sub-int/2addr v2, v3

    int-to-char v2, v2

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_1
    const/16 v3, 0xa0

    if-lt v2, v3, :cond_2

    const/16 v4, 0xb9

    if-gt v2, v4, :cond_2

    add-int/lit8 v2, v2, 0x61

    goto :goto_1

    :cond_2
    const/16 v3, 0xf6

    if-lt v2, v3, :cond_3

    add-int/lit8 v2, v2, 0x30

    goto :goto_1

    :cond_3
    const/16 v3, 0x7f

    if-ne v2, v3, :cond_4

    const/16 v2, 0x20

    goto :goto_2

    :cond_4
    const/16 v3, 0xe8

    if-ne v2, v3, :cond_5

    const/16 v2, 0x2e

    goto :goto_2

    :cond_5
    const/16 v3, 0xe3

    if-ne v2, v3, :cond_6

    const/16 v2, 0x2d

    goto :goto_2

    :cond_6
    const/16 v3, 0xe0

    if-ne v2, v3, :cond_7

    const/16 v2, 0x27

    goto :goto_2

    :cond_7
    const/16 v3, 0xef

    if-ne v2, v3, :cond_8

    const/16 v2, 0x2642

    goto :goto_2

    :cond_8
    const/16 v3, 0xf5

    if-ne v2, v3, :cond_9

    const/16 v2, 0x2640

    goto :goto_2

    :cond_9
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_a
    :goto_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private dreamstoneLayout()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 778
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    .line 779
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->dreamstoneLayout:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 780
    const-wide/32 v0, 0x8163030

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 781
    const-wide/32 v1, 0x81538c0    # 6.6999507E-316

    const/16 v3, 0x20

    invoke-direct {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    new-array v2, v3, [B

    fill-array-data v2, :array_0

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 782
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x20320b5

    cmp-long v1, v3, v5

    if-nez v1, :cond_0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    const-wide/32 v3, 0x2032314

    cmp-long v0, v0, v3

    if-nez v0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 781
    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->dreamstoneLayout:Ljava/lang/Boolean;

    .line 783
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->dreamstoneLayout:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :array_0
    .array-data 1
        -0x2at
        0x22t
        0x3t
        0x4t
        0x1bt
        0xct
        0x14t
        0x20t
        -0x6et
        0x0t
        -0x6dt
        0x42t
        0x3t
        -0x2et
        -0x68t
        0x0t
        -0x40t
        0x18t
        0x0t
        0x1t
        0x14t
        0x30t
        0x1t
        0x4bt
        -0x40t
        0x18t
        0x70t
        0x47t
        -0x48t
        -0xat
        0x72t
        0x8t
    .end array-data
.end method

.method private eliteReduxBag()Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 761
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxLayout()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 762
    const-wide/32 v1, 0x300340c

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v6

    const-wide/16 v8, 0x40a

    add-long/2addr v8, v6

    .line 763
    const-wide/32 v10, 0x2000000

    cmp-long v6, v6, v10

    if-ltz v6, :cond_6

    const-wide/16 v6, 0x80

    add-long/2addr v6, v8

    const-wide/32 v10, 0x2040000

    cmp-long v6, v6, v10

    if-gtz v6, :cond_6

    .line 764
    const/16 v6, 0x80

    invoke-direct {v0, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    .line 765
    array-length v10, v7

    move v11, v5

    :goto_0
    if-ge v11, v10, :cond_1

    aget-byte v12, v7, v11

    if-nez v12, :cond_0

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native owned-item inventory is not supported yet"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 766
    :cond_1
    const-wide/32 v10, 0x8efc3ac

    const/16 v12, 0x20

    invoke-direct {v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v10

    const-wide/32 v13, 0x8ac3d98

    const/16 v11, 0x30

    invoke-direct {v0, v13, v14, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v11

    .line 767
    const/16 v13, 0x8

    new-array v14, v13, [I

    fill-array-data v14, :array_0

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 768
    move v6, v5

    :goto_1
    if-ge v6, v13, :cond_4

    .line 769
    mul-int/lit8 v13, v6, 0x4

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v1

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v16

    mul-int/lit8 v13, v6, 0x2

    add-int/2addr v13, v12

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v13

    .line 770
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v18

    if-eqz v18, :cond_3

    invoke-static/range {v16 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v16

    if-eqz v16, :cond_3

    aget v12, v14, v6

    if-ne v13, v12, :cond_3

    .line 771
    const/16 v12, 0x18

    invoke-direct {v0, v1, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v1, v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 772
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 768
    add-int/lit8 v6, v6, 0x1

    const-wide/32 v1, 0x300340c

    const/16 v12, 0x20

    const/16 v13, 0x8

    goto :goto_1

    .line 771
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game pocket label layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 770
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native bag categories unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 774
    :cond_4
    const-wide/32 v1, 0x300340c

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v4, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x80

    invoke-direct {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v7, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 775
    return-object v15

    .line 774
    :cond_5
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native bag changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 763
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag save pointer"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 761
    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game native bag layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :array_0
    .array-data 4
        0x97
        0x35
        0x92
        0x6c
        0x43
        0x1b
        0x59
        0x120
    .end array-data
.end method

.method private eliteReduxLayout()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 715
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    .line 716
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxLayout:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 717
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v1, 0xc0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    const-wide/32 v2, 0x8ab9674

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 718
    const-wide/32 v0, 0x81571d0

    const/16 v2, 0x24

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_0

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 719
    const-wide/32 v0, 0x815680c

    const/16 v2, 0x28

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 720
    const-wide/32 v0, 0x8166e1c

    const/16 v2, 0x40

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_2

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 717
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxLayout:Ljava/lang/Boolean;

    .line 721
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxLayout:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :array_0
    .array-data 1
        0x6t
        0x4bt
        0x0t
        0x4t
        0x0t
        0xct
        -0x68t
        0x42t
        0x6t
        -0x28t
        -0x7dt
        0x0t
        0x1bt
        0x18t
        0x4t
        0x4at
        -0x25t
        0x0t
        -0x68t
        0x58t
        0x0t
        0x28t
        0x0t
        -0x2ft
        0x2t
        0x48t
        0x70t
        0x47t
        -0x2t
        0x3t
        0x0t
        0x0t
        0x74t
        -0x6at
        -0x55t
        0x8t
    .end array-data

    :array_1
    .array-data 1
        0x3t
        0x4t
        -0x7ft
        0x20t
        -0x80t
        0x0t
        -0x7ct
        0x46t
        0x6t
        0x4at
        0x11t
        0x68t
        0x1at
        0xdt
        0x62t
        0x44t
        0x52t
        0x0t
        -0x76t
        0x18t
        0x52t
        -0x78t
        0x1bt
        0x3t
        0x1bt
        0xft
        0x1at
        0x41t
        0x1t
        0x20t
        0x10t
        0x40t
        0x70t
        0x47t
        -0x40t
        0x46t
        0xct
        0x34t
        0x0t
        0x3t
    .end array-data

    :array_2
    .array-data 1
        -0x10t
        -0x4bt
        0xct
        0x4bt
        0x1dt
        0x68t
        0xct
        0x4bt
        0x1at
        0x78t
        -0x73t
        0x23t
        -0x65t
        0x0t
        -0x16t
        0x54t
        0x4t
        0x33t
        -0x64t
        0x46t
        -0x1ct
        0x26t
        0x0t
        0x24t
        0x8t
        0x4ft
        0x65t
        0x44t
        0x76t
        0x0t
        0x39t
        0x19t
        0x28t
        0x19t
        0x4ct
        0x22t
        0x4ct
        0x34t
        0x4ft
        -0xet
        0x57t
        -0x6t
        -0x4ct
        0x42t
        -0x9t
        -0x2ft
        -0x10t
        -0x44t
        0x1t
        -0x44t
        0x0t
        0x47t
        0xct
        0x34t
        0x0t
        0x3t
        0x5t
        -0x67t
        0x3t
        0x2t
        0x8t
        -0x67t
        0x3t
        0x2t
    .end array-data
.end method

.method private eliteReduxParty()Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 724
    move-object/from16 v1, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxLayout()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 726
    const-wide/32 v2, 0x202abd8

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    .line 727
    const/4 v0, 0x6

    if-gt v6, v0, :cond_8

    .line 728
    if-nez v6, :cond_0

    new-array v0, v5, [B

    goto :goto_0

    :cond_0
    mul-int/lit8 v0, v6, 0x4c

    const-wide/32 v7, 0x202abdc

    invoke-direct {v1, v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    :goto_0
    move-object v7, v0

    .line 729
    invoke-direct {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v6, :cond_7

    .line 730
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portraits()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 731
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 732
    move v3, v5

    :goto_2
    if-ge v3, v6, :cond_6

    .line 733
    mul-int/lit8 v8, v3, 0x4c

    add-int/lit8 v9, v3, 0x1

    mul-int/lit8 v10, v9, 0x4c

    invoke-static {v7, v8, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    .line 734
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;-><init>()V

    iput v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    const/16 v3, 0x10

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    .line 735
    const/16 v11, 0x26

    const/16 v12, 0xa

    invoke-static {v8, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    .line 736
    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    iput-wide v13, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const/4 v11, 0x4

    invoke-static {v8, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    iput-wide v13, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    iget-wide v13, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    const-wide/32 v15, 0xffff

    and-long/2addr v13, v15

    long-to-int v13, v13

    iput v13, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    .line 737
    const/16 v13, 0x14

    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    .line 738
    const-wide/16 v15, 0x3ff

    and-long v3, v13, v15

    long-to-int v3, v3

    iput v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    ushr-long v3, v13, v12

    const-wide/16 v15, 0x1f

    and-long/2addr v3, v15

    long-to-int v3, v3

    iput v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    .line 739
    const/16 v3, 0xf

    ushr-long v3, v13, v3

    const-wide/16 v15, 0x1

    and-long/2addr v3, v15

    const-wide/16 v15, 0x0

    cmp-long v3, v3, v15

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_3

    :cond_1
    move v3, v5

    :goto_3
    iput-boolean v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/16 v3, 0x1a

    ushr-long v3, v13, v3

    const-wide/16 v12, 0x3

    and-long/2addr v3, v12

    cmp-long v3, v3, v15

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_4

    :cond_2
    move v3, v5

    :goto_4
    iput-boolean v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    .line 740
    const/16 v3, 0xc

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    const/16 v4, 0x16

    ushr-long/2addr v12, v4

    const-wide/16 v14, 0xff

    and-long/2addr v12, v14

    long-to-int v4, v12

    iput v4, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    .line 741
    const/16 v4, 0x8

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    const/16 v14, 0xb

    ushr-long/2addr v12, v14

    long-to-int v12, v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    .line 742
    const/16 v12, 0x38

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    long-to-int v12, v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    const/16 v12, 0x3c

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    .line 743
    const/16 v12, 0x3e

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    const/16 v12, 0x40

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    .line 744
    const/16 v12, 0x42

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    const/16 v12, 0x44

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    .line 745
    const/16 v12, 0x46

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    const/16 v12, 0x48

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    const/16 v12, 0x4a

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    iput v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    .line 746
    iget-object v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v15

    const-wide/16 v17, 0x7ff

    and-long v14, v15, v17

    long-to-int v13, v14

    aput v13, v12, v5

    .line 747
    iget-object v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    and-long v13, v13, v17

    long-to-int v13, v13

    const/4 v14, 0x1

    aput v13, v12, v14

    .line 748
    iget-object v12, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    const/16 v3, 0xb

    ushr-long v3, v13, v3

    and-long v3, v3, v17

    long-to-int v3, v3

    const/4 v4, 0x2

    aput v3, v12, v4

    .line 749
    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    const/16 v4, 0x10

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    ushr-long/2addr v12, v4

    and-long v12, v12, v17

    long-to-int v4, v12

    const/4 v12, 0x3

    aput v4, v3, v12

    .line 750
    move v3, v5

    :goto_5
    if-ge v3, v11, :cond_3

    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    add-int/lit8 v12, v3, 0x34

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    aput v12, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 751
    :cond_3
    const/16 v3, 0x1f

    const/4 v4, 0x7

    invoke-static {v8, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    if-nez v3, :cond_4

    const-string v3, ""

    iput-object v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    .line 752
    :cond_4
    const/4 v3, 0x1

    iput-boolean v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->identityAvailable:Z

    .line 753
    invoke-direct {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->heldName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 754
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EXP "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "   Friendship "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "\nOT "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "   ID "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    .line 755
    iget-boolean v4, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v4, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "\nShiny"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    .line 756
    :cond_5
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->validate(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    invoke-direct {v1, v10, v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/util/List;Z)V

    invoke-direct {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaPortrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 732
    move v4, v3

    move v3, v9

    goto/16 :goto_2

    .line 758
    :cond_6
    return-object v2

    .line 729
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed during read"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 727
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native party count"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 724
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game native party layout unavailable"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 117
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private gbaHeader()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 560
    const-wide/32 v0, 0x8000100

    const/16 v2, 0x100

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 561
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->descriptor:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->POCKETS:[Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->packedPockets:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->extendedInlineItems:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDescriptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundTables:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMenuLayout:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->roguePocketNames:[Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->dreamstoneLayout:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxLayout:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownBagLayout:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBagLayout:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationTable:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestTable:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveTable:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treTextTables:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treGenderTable:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treSpecies:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceTable:[B

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveNames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityNames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityDescriptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationNames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundSpecies:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMoves:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundExperience:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardSpecies:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardMoves:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 562
    :cond_0
    return-void
.end method

.method private gbaParty(JJIZ)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJIZ)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move/from16 v4, p5

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz p6, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portraits()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-direct {v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    :goto_0
    move v7, v0

    .line 173
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v8, "pokemon_emerald_rogue"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x68

    if-ne v4, v0, :cond_1

    move v8, v5

    goto :goto_1

    :cond_1
    move v8, v6

    .line 174
    :goto_1
    const/4 v9, 0x6

    if-gt v7, v9, :cond_24

    const/16 v0, 0x54

    const/16 v10, 0x64

    if-eq v4, v0, :cond_2

    const/16 v0, 0x60

    if-eq v4, v0, :cond_2

    if-eq v4, v10, :cond_2

    if-eqz v8, :cond_24

    .line 175
    :cond_2
    if-nez v7, :cond_3

    new-array v0, v6, [B

    goto :goto_2

    :cond_3
    mul-int v0, v7, v4

    move-wide/from16 v11, p3

    invoke-direct {v1, v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    :goto_2
    move-object v11, v0

    .line 176
    if-nez p6, :cond_5

    invoke-direct {v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v7, :cond_4

    goto :goto_3

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed during read"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :cond_5
    :goto_3
    nop

    .line 178
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_monomyth"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 179
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->partyContext()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;

    move-result-object v0

    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->palettes:Z

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomythPaletteEnabled:Ljava/lang/Boolean;

    .line 180
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomythPaletteEnabled:Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->remember(Ljava/lang/Object;Z)V

    move-object v12, v0

    goto :goto_4

    .line 178
    :cond_6
    const/4 v12, 0x0

    .line 182
    :goto_4
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 183
    :cond_7
    :goto_5
    if-eqz p6, :cond_8

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    goto :goto_6

    :cond_8
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    :goto_6
    move-object v13, v0

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    if-eqz p6, :cond_9

    const-string v14, "inspectLazarusPartyRecord"

    goto :goto_7

    :cond_9
    const-string v14, "inspect"

    :goto_7
    const-class v15, [B

    filled-new-array {v15}, [Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v0, v14, v15}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 184
    :try_start_1
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portraits()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :goto_8
    move-object v15, v0

    goto :goto_9

    :catch_1
    move-exception v0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_8

    :goto_9
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 185
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v10, "pokemon_clover"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v16, v0

    goto :goto_a

    :cond_a
    const/16 v16, 0x0

    .line 186
    :goto_a
    move v0, v6

    :goto_b
    if-ge v0, v7, :cond_21

    .line 187
    mul-int v9, v0, v4

    add-int/lit8 v17, v0, 0x1

    mul-int v5, v17, v4

    invoke-static {v11, v9, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    .line 188
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v14, v13, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_20

    .line 189
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;-><init>()V

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object/from16 p3, v11

    const-string v11, "getSpeciesId"

    move-object/from16 p1, v13

    move-object/from16 p2, v14

    const/4 v13, 0x0

    new-array v14, v13, [Ljava/lang/Class;

    invoke-virtual {v0, v11, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v11, v13, [Ljava/lang/Object;

    invoke-virtual {v0, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    .line 190
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeRecord:[B

    .line 191
    :cond_b
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->nickname([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    if-eqz v8, :cond_c

    const/16 v0, 0x50

    goto :goto_c

    :cond_c
    add-int/lit8 v0, v4, -0x14

    .line 192
    :goto_c
    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    long-to-int v11, v13

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    add-int/lit8 v11, v0, 0x4

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/lit8 v11, v0, 0x6

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    add-int/lit8 v11, v0, 0x8

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    .line 193
    add-int/lit8 v11, v0, 0xa

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    add-int/lit8 v11, v0, 0xc

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    add-int/lit8 v11, v0, 0xe

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    add-int/lit8 v11, v0, 0x10

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    iput v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    add-int/lit8 v0, v0, 0x12

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    .line 194
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v11, "isShiny"

    const/4 v13, 0x0

    new-array v14, v13, [Ljava/lang/Class;

    invoke-virtual {v0, v11, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v11, v13, [Ljava/lang/Object;

    invoke-virtual {v0, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    .line 195
    if-eqz p6, :cond_d

    const-string v0, "CUSTOM"

    goto :goto_d

    :cond_d
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    const-string v11, "format"

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    .line 196
    :goto_d
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    iget v13, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v5, v0, v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    move-result-object v11

    .line 197
    const-string v13, "   ID "

    const-wide/32 v18, 0xffff

    const-string v14, "pokemon_odyssey"

    move/from16 v20, v8

    const-string v8, ""

    move/from16 v21, v7

    if-eqz v11, :cond_19

    .line 198
    const/4 v7, 0x1

    iput-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detailsAvailable:Z

    iput-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->identityAvailable:Z

    move-object v7, v3

    iget-wide v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->personality:J

    iput-wide v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    iget-wide v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otId:J

    iput-wide v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    iget-wide v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otId:J

    and-long v3, v3, v18

    long-to-int v3, v3

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    .line 199
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    const/16 v3, 0x13

    goto :goto_e

    :cond_e
    const/16 v3, 0x14

    :goto_e
    move-object/from16 v22, v9

    const/4 v9, 0x7

    invoke-static {v5, v3, v9}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    if-nez v3, :cond_f

    iput-object v8, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    .line 200
    :cond_f
    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nativeCoat:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeCoat:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nativeExtra:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeExtra:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->heldItem:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->experience:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nature:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->friendship:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    .line 201
    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLocation:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLevel:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otGender:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otGender:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->abilitySlot:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    iget-boolean v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->egg:Z

    iput-boolean v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ball:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    .line 202
    if-eqz v12, :cond_11

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->publicId:I

    if-ne v3, v5, :cond_10

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otGender:I

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->gender:I

    if-ne v3, v5, :cond_10

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    iget-object v5, v12, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->trainer:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/4 v3, 0x1

    goto :goto_f

    :cond_10
    const/4 v3, 0x0

    :goto_f
    iput-boolean v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeOwnTrainer:Z

    .line 203
    :cond_11
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->moves:[I

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    move-object/from16 v23, v12

    const/4 v9, 0x4

    const/4 v12, 0x0

    invoke-static {v3, v12, v5, v12, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->pp:[I

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    invoke-static {v3, v12, v5, v12, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ppUps:[I

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    invoke-static {v3, v12, v5, v12, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 204
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ivs:[I

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ivs:[I

    const/4 v9, 0x6

    invoke-static {v3, v12, v5, v12, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->evs:[I

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->evs:[I

    invoke-static {v3, v12, v5, v12, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 205
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->heldName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 206
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v5, "pokemon_unbound"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    :try_start_2
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_10

    :catch_2
    move-exception v0

    goto :goto_10

    .line 207
    :cond_12
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    :try_start_3
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->details(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_10

    :catch_3
    move-exception v0

    goto :goto_10

    .line 208
    :cond_13
    const-string v3, "STANDARD_ENCRYPTED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_14
    :try_start_4
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_10

    :catch_4
    move-exception v0

    .line 209
    :cond_15
    :goto_10
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    :try_start_5
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_11

    :catch_5
    move-exception v0

    .line 210
    :cond_16
    :goto_11
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    :try_start_6
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_12

    :catch_6
    move-exception v0

    .line 211
    :cond_17
    :goto_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-ltz v3, :cond_18

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EXP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "   "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_13

    :cond_18
    move-object v3, v8

    :goto_13
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "Friendship "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nOT "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    move/from16 v3, p5

    move-object v14, v10

    const/16 v4, 0x64

    const/4 v11, 0x1

    goto/16 :goto_15

    .line 212
    :cond_19
    move-object v7, v3

    move-object/from16 v22, v9

    move-object/from16 v23, v12

    const/4 v9, 0x6

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    move/from16 v3, p5

    const/16 v4, 0x64

    if-ne v3, v4, :cond_1b

    const-string v11, "EXPANSION_COMPRESSED"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 213
    const/4 v11, 0x1

    iput-boolean v11, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->identityAvailable:Z

    move-object v14, v10

    const/4 v12, 0x0

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v9

    iput-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const/4 v0, 0x4

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v9

    iput-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    iget-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    and-long v9, v9, v18

    long-to-int v0, v9

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    iget-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const-wide/16 v18, 0x19

    rem-long v9, v9, v18

    long-to-int v0, v9

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    .line 214
    const/4 v0, 0x7

    const/16 v9, 0x14

    invoke-static {v5, v9, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    if-nez v0, :cond_1a

    iput-object v8, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    :cond_1a
    const/16 v0, 0x22

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->heldName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OT "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    goto :goto_15

    .line 212
    :cond_1b
    move-object v14, v10

    goto :goto_14

    :cond_1c
    move/from16 v3, p5

    move-object v14, v10

    const/16 v4, 0x64

    :goto_14
    const/4 v11, 0x1

    .line 217
    :goto_15
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1d

    goto :goto_16

    :cond_1d
    const-string v8, "\n"

    :goto_16
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "Shiny"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    .line 218
    :cond_1e
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->validate(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    const/4 v5, 0x0

    invoke-direct {v1, v6, v15, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/util/List;Z)V

    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaPortrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    move-object/from16 v6, v16

    if-eqz v6, :cond_1f

    move-object/from16 v8, v22

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_1f
    move-object/from16 v13, p1

    move v4, v3

    move-object/from16 v16, v6

    move-object v3, v7

    move-object v10, v14

    move/from16 v0, v17

    move/from16 v8, v20

    move/from16 v7, v21

    move-object/from16 v12, v23

    const/4 v9, 0x6

    move-object/from16 v14, p2

    move v6, v5

    move v5, v11

    move-object/from16 v11, p3

    goto/16 :goto_b

    .line 188
    :cond_20
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid party record"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 220
    :cond_21
    move/from16 v21, v7

    move-object/from16 v6, v16

    move-object v7, v3

    if-nez v21, :cond_23

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    if-eqz v6, :cond_22

    goto :goto_17

    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Incomplete party count"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 221
    :cond_23
    :goto_17
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverSnapshot(Ljava/util/List;)V

    return-object v7

    .line 174
    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid party layout"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private gbaPortrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 13

    .line 255
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_monomyth"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomythPaletteEnabled:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomythPaletteEnabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->enabled(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;)Z

    move-result v0

    :goto_0
    move v11, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->remember(Ljava/lang/Object;Z)V

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->context:Landroid/content/Context;

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->icon(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->context:Landroid/content/Context;

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-wide v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    iget-wide v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    iget v9, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeCoat:I

    iget v10, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeExtra:I

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->render(Landroid/content/Context;IJJIIZZ)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_1
    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    :goto_2
    return-void

    .line 256
    :cond_2
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v3, v0

    shl-long v2, v3, v2

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    int-to-long v4, v0

    or-long/2addr v2, v4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaSprites:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 257
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaSprites:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 258
    :cond_3
    if-nez v0, :cond_5

    const-string v4, "battleDexCatalog"

    const-string v5, "assetCatalog"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    :goto_3
    const/4 v5, 0x2

    if-ge v1, v5, :cond_5

    aget-object v5, v4, v1

    .line 259
    :try_start_1
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "sprite"

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v8, v9}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-boolean v8, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 260
    if-eqz v5, :cond_4

    move-object v0, v5

    goto :goto_5

    .line 261
    :cond_4
    move-object v0, v5

    goto :goto_4

    :catch_1
    move-exception v5

    .line 258
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 262
    :cond_5
    :goto_5
    if-nez v0, :cond_8

    :try_start_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/battle_dex/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v5, :cond_6

    const-string v5, "shiny/"

    goto :goto_6

    :cond_6
    const-string v5, ""

    :goto_6
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 263
    :try_start_3
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 264
    if-eqz v1, :cond_8

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_8

    .line 262
    :catchall_0
    move-exception v4

    if-eqz v1, :cond_7

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v4, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_7
    throw v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 264
    :catch_2
    move-exception v1

    .line 265
    :cond_8
    :goto_8
    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaSprites:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    .line 266
    :cond_9
    return-void
.end method

.method static half([BI)I
    .locals 1

    .line 982
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private heldName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 6

    .line 253
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_monomyth"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    move-result-object v0

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->itemName(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    :goto_0
    return-void

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-nez v0, :cond_1

    const-string v0, "None"

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :try_start_1
    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolveItems()V

    :cond_2
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->item(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    :goto_1
    return-void
.end method

.method private item(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 908
    const/4 v0, 0x1

    if-lt p1, v0, :cond_e

    const/16 v1, 0xfff

    if-gt p1, v1, :cond_e

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    if-eqz v1, :cond_0

    return-object v1

    .line 909
    :cond_0
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    int-to-long v3, p1

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    int-to-long v5, v5

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    invoke-direct {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    .line 910
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v3, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0x1a

    const/16 v4, 0x14

    const/16 v5, 0xe

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    .line 911
    invoke-static {v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    .line 912
    if-eqz v2, :cond_2

    if-lt v3, v0, :cond_2

    const/16 v0, 0x8

    if-gt v3, v0, :cond_2

    .line 913
    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    .line 914
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v4

    if-eqz v4, :cond_1

    const/16 v4, 0xa0

    :try_start_0
    invoke-direct {p0, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treDescription([B)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 915
    :cond_1
    const-string v0, ""

    :goto_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    invoke-direct {v1, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 912
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown TRE native item"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 917
    :cond_3
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->extendedInlineItems:Z

    const-string v7, "Unknown game item layout"

    if-eqz v2, :cond_5

    .line 918
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlineNameOffset:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlineNameLength:I

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlinePocketOffset:I

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    .line 919
    if-eqz v2, :cond_4

    if-lt v3, v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    array-length v0, v0

    if-gt v3, v0, :cond_4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlineDescriptionOffset:I

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 920
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 919
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 922
    :cond_5
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->packedPockets:Z

    if-eqz v2, :cond_8

    .line 923
    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    const/16 v0, 0x1e

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    shr-int/lit8 v0, v0, 0x3

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x18

    invoke-direct {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_6
    const/4 v2, 0x0

    .line 924
    :goto_1
    if-eqz v2, :cond_7

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_7

    const/16 v3, 0xc

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 925
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 924
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 927
    :cond_8
    invoke-static {v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    .line 928
    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v5

    .line 929
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v9, "pokemon_elysium_part_b"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/16 v9, 0x2c

    if-eqz v8, :cond_a

    iget-wide v10, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/32 v12, 0x83db028

    cmp-long v8, v10, v12

    if-nez v8, :cond_a

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    if-ne v8, v9, :cond_a

    if-nez v5, :cond_a

    const/4 v8, 0x2

    if-ne v3, v8, :cond_a

    const/16 v8, 0xe2

    if-eq p1, v8, :cond_9

    const/16 v8, 0x15b

    if-eq p1, v8, :cond_9

    const/16 v8, 0x15c

    if-ne p1, v8, :cond_a

    :cond_9
    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v1

    if-eqz v1, :cond_a

    move v1, v0

    goto :goto_2

    :cond_a
    move v1, v6

    .line 930
    :goto_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v8, "pokemon_unbound"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    iget-wide v10, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/32 v12, 0x8876200

    cmp-long v4, v10, v12

    if-nez v4, :cond_b

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    if-ne v4, v9, :cond_b

    if-lez v5, :cond_b

    const/16 v4, 0x2d8

    if-gt v5, v4, :cond_b

    move v6, v0

    .line 931
    :cond_b
    if-eq v5, p1, :cond_c

    if-nez v1, :cond_c

    if-eqz v6, :cond_d

    :cond_c
    if-eqz v2, :cond_d

    if-lt v3, v0, :cond_d

    const/4 v0, 0x5

    if-gt v3, v0, :cond_d

    .line 932
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 931
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 908
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid item ID"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private monomyth()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;)V

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    return-object v0
.end method

.method private nativeDescription(J)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 697
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 698
    :cond_0
    const/16 v0, 0x80

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 699
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_7

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    const/16 v4, 0xfe

    const/16 v5, 0xff

    if-eq v3, v4, :cond_1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-ne v3, v5, :cond_6

    .line 700
    :cond_1
    if-le v0, v2, :cond_4

    sub-int v3, v0, v2

    invoke-static {p1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    return-object v1

    :cond_2
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3

    const/16 v3, 0xa

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 701
    :cond_4
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    if-ne v2, v5, :cond_5

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 702
    :cond_5
    add-int/lit8 v2, v0, 0x1

    .line 699
    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 704
    :cond_7
    return-object v1
.end method

.method private palimpsestBag()Ljava/util/List;
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 635
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBagLayout()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 636
    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolveItems()V

    .line 637
    :cond_0
    const-wide/32 v1, 0x3004850

    const/4 v5, 0x4

    invoke-direct {v0, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v6

    const-wide/32 v7, 0x20061cc

    const/16 v9, 0x28

    invoke-direct {v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v10

    .line 638
    const/4 v11, 0x0

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    .line 639
    const-wide/32 v14, 0x2000000

    cmp-long v16, v12, v14

    if-ltz v16, :cond_11

    const-wide/16 v16, 0x1a

    add-long v16, v12, v16

    const-wide/32 v18, 0x2040000

    cmp-long v16, v16, v18

    if-gtz v16, :cond_11

    .line 640
    const-wide/16 v16, 0x18

    add-long v12, v12, v16

    const/4 v1, 0x2

    invoke-direct {v0, v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v20

    .line 641
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x5

    new-array v8, v7, [[B

    new-array v9, v7, [J

    new-array v5, v7, [I

    .line 642
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v7, :cond_c

    .line 643
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    aget-object v14, v14, v1

    invoke-direct {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 644
    mul-int/lit8 v14, v1, 0x8

    invoke-static {v10, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v3

    add-int/lit8 v15, v14, 0x4

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    .line 646
    const-wide/16 v23, 0x0

    cmp-long v25, v3, v23

    if-nez v25, :cond_1

    if-nez v15, :cond_1

    move-object/from16 v32, v6

    move-object/from16 v29, v11

    move-wide/from16 v25, v12

    const-wide/32 v21, 0x2000000

    const-wide/16 v23, 0x0

    goto/16 :goto_5

    .line 647
    :cond_1
    const-wide/32 v21, 0x2000000

    cmp-long v25, v3, v21

    if-ltz v25, :cond_b

    move-wide/from16 v25, v12

    move-object v13, v11

    int-to-long v11, v15

    const-wide/16 v27, 0x4

    mul-long v11, v11, v27

    add-long/2addr v11, v3

    cmp-long v29, v11, v18

    if-gtz v29, :cond_b

    const-wide/16 v29, 0x3

    and-long v29, v3, v29

    const-wide/16 v23, 0x0

    cmp-long v29, v29, v23

    if-nez v29, :cond_b

    if-eqz v15, :cond_b

    move-object/from16 v29, v13

    add-int/lit8 v13, v14, 0x5

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v13

    if-nez v13, :cond_b

    add-int/lit8 v13, v14, 0x6

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v13

    if-nez v13, :cond_b

    add-int/lit8 v14, v14, 0x7

    invoke-static {v10, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v13

    if-nez v13, :cond_b

    .line 648
    const/4 v13, 0x0

    :goto_1
    if-ge v13, v1, :cond_5

    aget v14, v5, v13

    if-lez v14, :cond_3

    aget-wide v30, v9, v13

    aget v14, v5, v13

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    int-to-long v6, v14

    mul-long v6, v6, v27

    add-long v30, v30, v6

    cmp-long v6, v3, v30

    if-gez v6, :cond_4

    aget-wide v6, v9, v13

    cmp-long v6, v6, v11

    if-ltz v6, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Overlapping native bag pockets"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    move-object/from16 v32, v6

    move-object/from16 v33, v7

    :cond_4
    :goto_2
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v6, v32

    move-object/from16 v7, v33

    goto :goto_1

    .line 649
    :cond_5
    move-object/from16 v32, v6

    move-object/from16 v33, v7

    aput-wide v3, v9, v1

    aput v15, v5, v1

    mul-int/lit8 v6, v15, 0x4

    invoke-direct {v0, v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    aput-object v3, v8, v1

    .line 650
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v15, :cond_a

    .line 651
    mul-int/lit8 v6, v4, 0x4

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v7

    const/4 v11, 0x2

    add-int/2addr v6, v11

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v6

    xor-int v6, v6, v20

    .line 652
    if-nez v7, :cond_7

    if-nez v6, :cond_6

    move-object/from16 v12, v33

    goto :goto_4

    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Incomplete native bag slot"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 653
    :cond_7
    const/16 v11, 0x33c

    if-gt v7, v11, :cond_9

    const/4 v11, 0x1

    if-lt v6, v11, :cond_9

    const/16 v11, 0x270f

    if-gt v6, v11, :cond_9

    .line 654
    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->item(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v11

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->pocket:I

    add-int/lit8 v13, v1, 0x1

    if-ne v12, v13, :cond_8

    .line 655
    move-object/from16 v12, v33

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    invoke-direct {v14, v7, v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;)V

    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 650
    :goto_4
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v33, v12

    goto :goto_3

    .line 654
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag pocket item"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 653
    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag item"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 642
    :cond_a
    :goto_5
    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v14, v21

    move-wide/from16 v3, v23

    move-wide/from16 v12, v25

    move-object/from16 v11, v29

    move-object/from16 v6, v32

    const/4 v7, 0x5

    goto/16 :goto_0

    .line 647
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag pocket"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 658
    :cond_c
    move-object/from16 v32, v6

    move-object/from16 v29, v11

    move-wide/from16 v25, v12

    const/4 v11, 0x0

    :goto_6
    const-string v1, "Native bag changed during read"

    const/4 v3, 0x5

    if-ge v11, v3, :cond_f

    aget-object v4, v8, v11

    if-eqz v4, :cond_e

    aget-object v4, v8, v11

    aget-wide v6, v9, v11

    aget v12, v5, v11

    const/4 v13, 0x4

    mul-int/2addr v12, v13

    invoke-direct {v0, v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_7

    :cond_d
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_e
    :goto_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 659
    :cond_f
    const/16 v3, 0x28

    const-wide/32 v4, 0x20061cc

    invoke-direct {v0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    invoke-static {v10, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_10

    const-wide/32 v3, 0x3004850

    const/4 v5, 0x4

    invoke-direct {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    move-object/from16 v4, v32

    invoke-static {v4, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_10

    move-wide/from16 v12, v25

    const/4 v3, 0x2

    invoke-direct {v0, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 660
    return-object v29

    .line 659
    :cond_10
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 639
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for native bag"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 635
    :cond_12
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game native bag layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private palimpsestBagLayout()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 627
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBagLayout:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 628
    const-wide/32 v0, 0x80dfae8

    const/16 v2, 0x20

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_0

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 629
    const-wide/32 v0, 0x80dfc18

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 630
    const-wide/32 v0, 0x80df4f0

    const/16 v2, 0x32

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_2

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 631
    const-wide/32 v0, 0x80df52c

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_3

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 628
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBagLayout:Ljava/lang/Boolean;

    .line 632
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBagLayout:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :array_0
    .array-data 1
        -0x31t
        0x22t
        0x3t
        0x4t
        0x1bt
        0xct
        0x14t
        0x20t
        -0x6et
        0x0t
        -0x6dt
        0x42t
        0x3t
        -0x28t
        -0x68t
        0x0t
        -0x40t
        0x18t
        0x0t
        0x1t
        0x14t
        0x30t
        0x1t
        0x4bt
        -0x40t
        0x18t
        0x70t
        0x47t
        -0x38t
        0x6t
        0x35t
        0x8t
    .end array-data

    :array_1
    .array-data 1
        -0x31t
        0x22t
        0x3t
        0x4t
        0x1bt
        0xct
        0x1t
        0x20t
        -0x6et
        0x0t
        -0x6dt
        0x42t
        0x4t
        -0x28t
        -0x66t
        0x0t
        -0x2dt
        0x18t
        0x2t
        0x4at
        0x1bt
        0x1t
        -0x68t
        0x5ct
        0x70t
        0x47t
        -0x40t
        0x46t
        0x9t
        0x7t
        0x35t
        0x8t
    .end array-data

    :array_2
    .array-data 1
        0xft
        0x49t
        -0x66t
        0x58t
        0xet
        0x68t
        0x0t
        0x23t
        0x5t
        -0x20t
        0x1t
        0x33t
        0x1bt
        0x6t
        0x1bt
        0xet
        0x4t
        0x32t
        -0x7dt
        0x42t
        -0x1et
        -0x30t
        0x11t
        -0x78t
        -0x5ft
        0x42t
        -0xat
        -0x2ft
        0x51t
        -0x78t
        0x37t
        -0x75t
        0x79t
        0x40t
        -0x57t
        0x42t
        0x3t
        -0x2et
        0x69t
        0x1at
        0x9t
        0x4t
        0xdt
        0xct
        -0x13t
        -0x19t
        0x1t
        0x20t
        -0x2bt
        -0x19t
    .end array-data

    nop

    :array_3
    .array-data 1
        -0x34t
        0x61t
        0x0t
        0x2t
        0x50t
        0x48t
        0x0t
        0x3t
    .end array-data
.end method

.method private pocketLayout([BI[J[I)Z
    .locals 9

    .line 949
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->packedPockets:Z

    if-nez v0, :cond_0

    invoke-static {p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pockets([BI[J[I)Z

    move-result p1

    return p1

    .line 950
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p3

    const/4 v3, 0x1

    if-ge v1, v2, :cond_5

    .line 951
    mul-int/lit8 v2, v1, 0x8

    add-int/2addr v2, p2

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    aput-wide v4, p3, v1

    add-int/lit8 v4, v2, 0x4

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v4

    and-int/lit16 v5, v4, 0x3ff

    aput v5, p4, v1

    .line 952
    shr-int/lit8 v4, v4, 0xa

    if-ne v4, v1, :cond_4

    aget v4, p4, v1

    if-lt v4, v3, :cond_4

    add-int/lit8 v3, v2, 0x6

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-nez v3, :cond_4

    add-int/lit8 v2, v2, 0x7

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    if-nez v2, :cond_4

    aget-wide v2, p3, v1

    const-wide/32 v4, 0x2000000

    cmp-long v2, v2, v4

    if-ltz v2, :cond_4

    aget-wide v2, p3, v1

    aget v4, p4, v1

    mul-int/lit8 v4, v4, 0x4

    int-to-long v4, v4

    add-long/2addr v2, v4

    const-wide/32 v4, 0x2040000

    cmp-long v2, v2, v4

    if-gtz v2, :cond_4

    aget-wide v2, p3, v1

    const-wide/16 v4, 0x3

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    goto :goto_2

    .line 953
    :cond_1
    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-wide v3, p3, v1

    aget-wide v5, p3, v2

    aget v7, p4, v2

    mul-int/lit8 v7, v7, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    aget-wide v3, p3, v2

    aget-wide v5, p3, v1

    aget v7, p4, v1

    mul-int/lit8 v7, v7, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 950
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 952
    :cond_4
    :goto_2
    return v0

    .line 954
    :cond_5
    return v3
.end method

.method static pockets([BI[J[I)Z
    .locals 9

    .line 957
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4

    .line 958
    mul-int/lit8 v2, v1, 0x8

    add-int/2addr v2, p1

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    aput-wide v4, p2, v1

    add-int/lit8 v4, v2, 0x4

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v4

    aput v4, p3, v1

    .line 959
    aget v4, p3, v1

    if-lt v4, v3, :cond_3

    aget v3, p3, v1

    const/16 v4, 0x1000

    if-gt v3, v4, :cond_3

    add-int/lit8 v3, v2, 0x6

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-nez v3, :cond_3

    add-int/lit8 v2, v2, 0x7

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    if-nez v2, :cond_3

    aget-wide v2, p2, v1

    const-wide/32 v4, 0x2000000

    cmp-long v2, v2, v4

    if-ltz v2, :cond_3

    aget-wide v2, p2, v1

    aget v4, p3, v1

    mul-int/lit8 v4, v4, 0x4

    int-to-long v4, v4

    add-long/2addr v2, v4

    const-wide/32 v4, 0x2040000

    cmp-long v2, v2, v4

    if-gtz v2, :cond_3

    aget-wide v2, p2, v1

    const-wide/16 v4, 0x3

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    goto :goto_2

    .line 960
    :cond_0
    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-wide v3, p2, v1

    aget-wide v5, p2, v2

    aget v7, p3, v2

    mul-int/lit8 v7, v7, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    aget-wide v3, p2, v2

    aget-wide v5, p2, v1

    aget v7, p3, v1

    mul-int/lit8 v7, v7, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 957
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 959
    :cond_3
    :goto_2
    return v0

    .line 961
    :cond_4
    return v3
.end method

.method private portrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 228
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->portrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/util/List;Z)V

    return-void
.end method

.method private portrait(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/util/List;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            "Ljava/util/List<",
            "*>;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 230
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 231
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSpeciesId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-eq v0, v1, :cond_1

    return-void

    .line 232
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isShiny"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 233
    if-nez p3, :cond_2

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-ne v1, v0, :cond_3

    :cond_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getSprite"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    .line 234
    :cond_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getName"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    .line 235
    :cond_5
    if-eqz p3, :cond_6

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    iget-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz p2, :cond_6

    const-string p2, "Shiny"

    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    .line 236
    :cond_6
    return-void
.end method

.method private portraits()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 227
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "hudTelemetry"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getParty"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private readParty()Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    move-object/from16 v8, p0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_crystal_awakening"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystal()[B

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalParty([B)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 143
    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_crown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownParty()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 144
    :cond_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_elite_redux"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxParty()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 145
    :cond_2
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    if-nez v0, :cond_3

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    const-string v1, "partyReader"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    .line 146
    :cond_3
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_dreamstone_mysteries"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Game native party layout unavailable"

    if-eqz v0, :cond_5

    .line 147
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->dreamstoneLayout()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 148
    const/16 v6, 0x64

    const/4 v7, 0x0

    const-wide/32 v2, 0x20320b5

    const-wide/32 v4, 0x2032314

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaParty(JJIZ)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 147
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 150
    :cond_5
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_emerald_seaglass"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 151
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->seaglassPartyLayout()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 152
    const/16 v6, 0x64

    const/4 v7, 0x0

    const-wide/32 v2, 0x2019c1d

    const-wide/32 v4, 0x2019c20

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaParty(JJIZ)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 151
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 154
    :cond_7
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    const-string v1, "countAddress"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    const-string v1, "partyAddress"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 155
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->partyReader:Ljava/lang/Object;

    const-string v1, "slotSize"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 156
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_hearth"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-direct {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->configuredSaveParty(I)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 157
    :cond_8
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_lazarus"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 158
    :try_start_0
    invoke-direct {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->configuredSaveParty(I)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 159
    :try_start_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    const-string v4, "resolvedLazarusPartyAddress"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v0, :cond_9

    .line 160
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move v6, v9

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaParty(JJIZ)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 159
    :cond_9
    throw v1

    :catch_1
    move-exception v0

    throw v1

    .line 163
    :cond_a
    const/4 v7, 0x0

    move-object/from16 v1, p0

    move v6, v9

    :try_start_2
    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaParty(JJIZ)Ljava/util/List;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    return-object v0

    :catch_2
    move-exception v0

    move-object v1, v0

    .line 164
    :try_start_3
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    const-string v2, "config"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 165
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getPartySaveCountOffset"

    const/4 v10, 0x0

    new-array v4, v10, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v10, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getPartySaveOffset"

    new-array v5, v10, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v10, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 166
    if-eqz v2, :cond_d

    if-eqz v3, :cond_d

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getSaveBlockPointer"

    new-array v6, v10, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v10, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    const/4 v0, 0x4

    invoke-direct {v8, v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v13

    .line 167
    const-wide/32 v4, 0x2000000

    cmp-long v4, v13, v4

    if-ltz v4, :cond_c

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    add-long/2addr v4, v13

    mul-int/lit8 v6, v9, 0x6

    int-to-long v6, v6

    add-long/2addr v4, v6

    const-wide/32 v6, 0x2040000

    cmp-long v4, v4, v6

    if-gtz v4, :cond_c

    .line 168
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    add-long v4, v13, v1

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    add-long v6, v13, v1

    const/4 v15, 0x0

    move-object/from16 v1, p0

    move-wide v2, v4

    move-wide v4, v6

    move v6, v9

    move v7, v15

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaParty(JJIZ)Ljava/util/List;

    move-result-object v1

    invoke-direct {v8, v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    cmp-long v0, v2, v13

    if-nez v0, :cond_b

    return-object v1

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party save pointer changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_c
    throw v1

    .line 166
    :cond_d
    throw v1

    .line 164
    :catch_3
    move-exception v0

    throw v1
.end method

.method private resolveExtendedInlineItems(J)Z
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 885
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    .line 886
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_lazarus"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x5

    const/16 v7, 0xc

    const/16 v8, 0x28

    const/4 v9, 0x2

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x14

    if-eqz v3, :cond_0

    const-wide/32 v15, 0x8868548

    cmp-long v3, v1, v15

    if-nez v3, :cond_0

    const-wide/32 v15, 0x8cf3100

    move-wide v11, v15

    const/4 v3, 0x0

    const/16 v4, 0x41

    move v15, v13

    move v13, v9

    move v9, v8

    const/16 v8, 0x50

    goto/16 :goto_0

    .line 887
    :cond_0
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v15, "pokemon_palimpsest"

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-wide/32 v15, 0x83506c8

    cmp-long v3, v1, v15

    if-nez v3, :cond_1

    const-wide/32 v15, 0x8ca3adc

    move-wide v11, v15

    const/4 v3, 0x0

    const/16 v4, 0x41

    move v15, v13

    move v13, v9

    move v9, v8

    const/16 v8, 0x50

    goto/16 :goto_0

    .line 888
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v15, "mariomon"

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v15, 0x6

    const/16 v16, 0x3

    if-eqz v3, :cond_2

    const-wide/32 v17, 0x880c8dc

    cmp-long v3, v1, v17

    if-nez v3, :cond_2

    const-wide/32 v3, 0x88855bc

    const/16 v6, 0xe

    const/16 v7, 0x19

    move v9, v6

    move v6, v15

    move v15, v11

    move-wide v11, v3

    move v4, v7

    move v7, v13

    move/from16 v13, v16

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 889
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_dreamstone_mysteries"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-wide/32 v3, 0x872f6b8

    cmp-long v3, v1, v3

    if-nez v3, :cond_3

    const/4 v3, 0x7

    new-array v4, v3, [J

    const-wide/32 v18, 0x8e99d78

    aput-wide v18, v4, v11

    const-wide/32 v18, 0x8e99d40

    aput-wide v18, v4, v12

    const-wide/32 v18, 0x8e99d38

    aput-wide v18, v4, v9

    const-wide/32 v18, 0x8e99d60

    aput-wide v18, v4, v16

    const-wide/32 v18, 0x8e99d4c

    aput-wide v18, v4, v10

    const-wide/32 v18, 0x8e99d54

    aput-wide v18, v4, v6

    const-wide/32 v18, 0x8e99d6c

    aput-wide v18, v4, v15

    const-wide/16 v15, 0x0

    move v6, v3

    move-object v3, v4

    move v9, v8

    move-wide v11, v15

    const/16 v4, 0x41

    const/16 v8, 0x50

    move v15, v13

    move v13, v10

    goto :goto_0

    .line 890
    :cond_3
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_emerald_seaglass"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    const-wide/32 v3, 0x867e768

    cmp-long v3, v1, v3

    if-nez v3, :cond_e

    .line 891
    const-wide/32 v3, 0x814deb8

    const/16 v15, 0x20

    invoke-direct {v0, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    new-array v4, v15, [B

    fill-array-data v4, :array_0

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 892
    const-wide/32 v15, 0x89619dc

    const/16 v3, 0x54

    move-wide v11, v15

    const/16 v4, 0x41

    move v15, v13

    move v13, v9

    move v9, v8

    move v8, v3

    const/4 v3, 0x0

    .line 895
    :goto_0
    const/4 v14, 0x1

    :goto_1
    if-gt v14, v10, :cond_7

    .line 896
    mul-int v10, v14, v8

    move/from16 v20, v6

    int-to-long v5, v10

    add-long/2addr v5, v1

    invoke-direct {v0, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    .line 897
    invoke-static {v5, v15, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_6

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v6

    if-ne v6, v13, :cond_6

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 898
    const/16 v6, 0x50

    if-lt v8, v6, :cond_5

    const/16 v10, 0x48

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0x4c

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game item artwork layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 895
    :cond_5
    :goto_2
    add-int/lit8 v14, v14, 0x1

    move/from16 v6, v20

    const/4 v10, 0x4

    goto :goto_1

    .line 897
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game item table layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 900
    :cond_7
    move/from16 v20, v6

    if-nez v3, :cond_8

    mul-int/lit8 v6, v20, 0x4

    invoke-direct {v0, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v14

    goto :goto_3

    :cond_8
    const/4 v14, 0x0

    :goto_3
    move/from16 v6, v20

    new-array v5, v6, [Ljava/lang/String;

    .line 901
    const/4 v10, 0x0

    :goto_4
    if-ge v10, v6, :cond_c

    .line 902
    if-nez v3, :cond_9

    mul-int/lit8 v11, v10, 0x4

    invoke-static {v14, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v11

    goto :goto_5

    :cond_9
    aget-wide v11, v3, v10

    :goto_5
    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v13

    if-eqz v13, :cond_b

    .line 903
    const/16 v13, 0x18

    invoke-direct {v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v11

    const/4 v12, 0x0

    invoke-static {v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v5, v10

    aget-object v11, v5, v10

    if-eqz v11, :cond_a

    .line 901
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 903
    :cond_a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game pocket label layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 902
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game pocket labels unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 905
    :cond_c
    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    iput v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->extendedInlineItems:Z

    iput v15, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlineNameOffset:I

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlineNameLength:I

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlinePocketOffset:I

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->inlineDescriptionOffset:I

    return v1

    .line 891
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game native item getter unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 894
    :cond_e
    const/4 v1, 0x0

    return v1

    nop

    :array_0
    .array-data 1
        -0x31t
        0x22t
        0x3t
        0x4t
        0x1bt
        0xct
        0x14t
        0x20t
        -0x6et
        0x0t
        -0x6dt
        0x42t
        0x2t
        -0x2et
        0x40t
        0x30t
        0x58t
        0x43t
        0x14t
        0x30t
        0x1t
        0x4bt
        -0x40t
        0x18t
        0x70t
        0x47t
        -0x40t
        0x46t
        0x68t
        -0x19t
        0x67t
        0x8t
    .end array-data
.end method

.method private resolveItems()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 833
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v1, 0xc8

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    .line 834
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v3, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x4

    const/16 v4, 0x2c

    const/4 v5, 0x0

    const/16 v6, 0xe

    if-eqz v2, :cond_2

    .line 835
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v1, 0xc4

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    .line 836
    const-wide/32 v7, 0x8c834f0

    cmp-long v2, v0, v7

    if-nez v2, :cond_1

    .line 837
    const-wide/16 v7, 0xb0

    add-long/2addr v7, v0

    invoke-direct {p0, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    const-wide/16 v7, 0x115c

    add-long/2addr v7, v0

    invoke-direct {p0, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    .line 838
    const-string v8, "Master Ball"

    invoke-static {v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 839
    invoke-static {v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v5

    const-string v8, "Rare Candy"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 840
    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v2

    if-ne v2, v3, :cond_0

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v2

    const/16 v3, 0x65

    if-ne v2, v3, :cond_0

    .line 842
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->EMERALD_POCKETS:[Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    .line 843
    return-void

    .line 841
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "TRE native item rows changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 836
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "TRE native item table changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 845
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v7, "pokemon_dreamstone_mysteries"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v7, "Game native item table unavailable"

    if-eqz v2, :cond_4

    .line 846
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->dreamstoneLayout()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 847
    const-wide/32 v0, 0x872f6b8

    goto :goto_0

    .line 846
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 849
    :cond_4
    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v8, "pokemon_palimpsest"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 850
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBagLayout()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 851
    const-wide/32 v0, 0x83506c8

    goto :goto_1

    .line 850
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 853
    :cond_6
    :goto_1
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 854
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolvePackedItems(J)Z

    move-result v2

    if-eqz v2, :cond_7

    return-void

    .line 855
    :cond_7
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolveExtendedInlineItems(J)Z

    move-result v2

    if-eqz v2, :cond_8

    return-void

    .line 856
    :cond_8
    const/16 v2, 0x400

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    .line 857
    move v7, v5

    :goto_2
    const/16 v8, 0x50

    const/4 v9, 0x1

    if-gt v4, v8, :cond_f

    .line 858
    add-int/lit8 v8, v4, 0x1a

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    const/4 v10, 0x2

    if-eq v8, v10, :cond_a

    const/4 v11, 0x3

    if-ne v8, v11, :cond_9

    goto :goto_3

    :cond_9
    move v11, v5

    goto :goto_4

    :cond_a
    :goto_3
    move v11, v9

    .line 859
    :goto_4
    move v12, v9

    :goto_5
    if-gt v12, v3, :cond_c

    mul-int v13, v12, v4

    add-int/lit8 v14, v13, 0xe

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v14

    if-ne v14, v12, :cond_b

    add-int/lit8 v14, v13, 0x1a

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v14

    if-ne v14, v8, :cond_b

    invoke-static {v2, v13, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_b

    move v13, v9

    goto :goto_6

    :cond_b
    move v13, v5

    :goto_6
    and-int/2addr v11, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 860
    :cond_c
    if-eqz v11, :cond_e

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    if-ne v8, v10, :cond_d

    sget-object v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->EMERALD_POCKETS:[Ljava/lang/String;

    goto :goto_7

    :cond_d
    sget-object v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->POCKETS:[Ljava/lang/String;

    :goto_7
    iput-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    add-int/lit8 v7, v7, 0x1

    .line 857
    :cond_e
    add-int/lit8 v4, v4, 0x4

    goto :goto_2

    .line 862
    :cond_f
    if-ne v7, v9, :cond_10

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    .line 863
    return-void

    .line 862
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game item table layout unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 853
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game item table unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private resolvePackedItems(J)Z
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 866
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_heart_and_soul"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    const-wide/32 v4, 0x878af84

    cmp-long v0, p1, v4

    if-nez v0, :cond_0

    const-wide/32 v4, 0x8d6bfe4

    const/4 v0, 0x6

    move v6, v3

    goto/16 :goto_0

    .line 867
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_soulgold"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/32 v4, 0x875208c

    cmp-long v0, p1, v4

    if-nez v0, :cond_1

    const-wide/32 v4, 0x8f528c0

    const/16 v0, 0x8

    move v6, v1

    goto :goto_0

    .line 868
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v4, "pokemon_hlw"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x5

    if-eqz v0, :cond_2

    const-wide/32 v5, 0x8632344

    cmp-long v0, p1, v5

    if-nez v0, :cond_2

    const-wide/32 v5, 0x8f74290

    move v0, v4

    move-wide v4, v5

    move v6, v3

    goto :goto_0

    .line 869
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v5, "pokemon_wishes_of_tomorrow"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide/32 v5, 0x86b06a0

    cmp-long v0, p1, v5

    if-nez v0, :cond_3

    const-wide/32 v5, 0x8cfc810

    move v0, v4

    move-wide v4, v5

    move v6, v3

    goto :goto_0

    .line 870
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v5, "pokemon_hearth"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-wide/32 v5, 0x86ff700

    cmp-long v0, p1, v5

    if-nez v0, :cond_9

    const-wide/32 v5, 0x8cdcd58

    move v0, v4

    move-wide v4, v5

    move v6, v3

    .line 872
    :goto_0
    mul-int/lit8 v7, v0, 0x4

    invoke-direct {p0, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    new-array v5, v0, [Ljava/lang/String;

    .line 873
    move v7, v2

    :goto_1
    const/16 v8, 0x18

    if-ge v7, v0, :cond_6

    .line 874
    mul-int/lit8 v9, v7, 0x4

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 875
    invoke-direct {p0, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v9

    invoke-static {v9, v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v7

    aget-object v8, v5, v7

    if-eqz v8, :cond_4

    .line 873
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 875
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game pocket label layout unavailable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 874
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game pocket labels unavailable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 877
    :cond_6
    move v0, v3

    :goto_2
    const/16 v4, 0x2c

    const/4 v7, 0x4

    if-gt v0, v7, :cond_8

    .line 878
    int-to-long v9, v0

    const-wide/16 v11, 0x2c

    mul-long/2addr v9, v11

    add-long/2addr v9, p1

    invoke-direct {p0, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    const/16 v7, 0x14

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v9

    .line 879
    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 v7, 0xc

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 v7, 0x24

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 v7, 0x28

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 v7, 0x1e

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    shr-int/2addr v4, v1

    if-ne v4, v6, :cond_7

    invoke-direct {p0, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    invoke-static {v4, v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 877
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 879
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game item table layout unavailable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 881
    :cond_8
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->packedPockets:Z

    return v3

    .line 871
    :cond_9
    return v2
.end method

.method private resolvePockets()V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 935
    move-object/from16 v1, p0

    const/high16 v2, 0x40000

    new-array v3, v2, [B

    const/4 v4, 0x0

    move v0, v4

    :goto_0
    const-wide/32 v5, 0x2000000

    if-ge v0, v2, :cond_0

    int-to-long v7, v0

    add-long/2addr v7, v5

    const/16 v5, 0x4000

    invoke-direct {v1, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v6

    invoke-static {v6, v4, v3, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v0, v0, 0x4000

    goto :goto_0

    .line 936
    :cond_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    array-length v7, v0

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-array v9, v7, [J

    new-array v10, v7, [I

    .line 937
    move v11, v4

    :goto_1
    mul-int/lit8 v0, v7, 0x8

    add-int/2addr v0, v11

    if-gt v0, v2, :cond_8

    invoke-direct {v1, v3, v11, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketLayout([BI[J[I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 938
    nop

    .line 939
    const/4 v0, 0x0

    move v13, v4

    move v15, v13

    const/4 v14, 0x1

    :goto_2
    if-ge v13, v7, :cond_5

    if-eqz v14, :cond_5

    move/from16 v19, v14

    move-object v14, v0

    move/from16 v0, v19

    :goto_3
    aget v12, v10, v13

    if-ge v4, v12, :cond_4

    if-eqz v0, :cond_4

    .line 940
    aget-wide v17, v9, v13

    move-object v12, v3

    sub-long v2, v17, v5

    long-to-int v2, v2

    mul-int/lit8 v3, v4, 0x4

    add-int/2addr v2, v3

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v3

    const/16 v17, 0x2

    add-int/lit8 v2, v2, 0x2

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v2

    .line 941
    if-nez v3, :cond_2

    if-eqz v14, :cond_1

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v2, :cond_1

    const/4 v0, 0x0

    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    add-int/lit8 v15, v15, 0x1

    goto :goto_4

    .line 942
    :cond_2
    :try_start_0
    invoke-direct {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->item(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v2

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->pocket:I

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->packedPockets:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v16, 0x1

    xor-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v13

    if-eq v2, v3, :cond_3

    const/4 v0, 0x0

    goto :goto_4

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    .line 939
    :cond_3
    :goto_4
    add-int/lit8 v4, v4, 0x1

    move-object v3, v12

    goto :goto_3

    :cond_4
    move-object v12, v3

    add-int/lit8 v13, v13, 0x1

    move-object v3, v12

    const/high16 v2, 0x40000

    const/4 v4, 0x0

    move-object/from16 v19, v14

    move v14, v0

    move-object/from16 v0, v19

    goto :goto_2

    :cond_5
    move-object v12, v3

    .line 944
    if-eqz v14, :cond_7

    const/4 v2, 0x2

    if-lt v15, v2, :cond_7

    int-to-long v2, v11

    add-long/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 937
    :cond_6
    move-object v12, v3

    :cond_7
    :goto_5
    add-int/lit8 v11, v11, 0x4

    move-object v3, v12

    const/high16 v2, 0x40000

    const/4 v4, 0x0

    goto/16 :goto_1

    .line 946
    :cond_8
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_9

    const/4 v2, 0x0

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->descriptor:J

    .line 947
    return-void

    .line 946
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for native bag pockets"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private rogueBag()Ljava/util/List;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 786
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    const/16 v2, 0x8

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 794
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    .line 786
    if-nez v1, :cond_5

    .line 787
    const-wide/32 v8, 0x812b9b0

    const/16 v1, 0x14

    invoke-direct {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v8

    new-array v9, v1, [B

    fill-array-data v9, :array_0

    invoke-static {v8, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_0

    const-wide/32 v8, 0x812bb10

    invoke-direct {v0, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v8

    new-array v9, v2, [B

    fill-array-data v9, :array_1

    invoke-static {v8, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v4

    goto :goto_0

    :cond_0
    move v8, v6

    :goto_0
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    .line 788
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 789
    move v8, v4

    :goto_1
    const/16 v9, 0x28

    const/16 v10, 0x10

    if-gt v8, v5, :cond_3

    .line 790
    int-to-long v11, v8

    const-wide/16 v13, 0x28

    mul-long/2addr v11, v13

    const-wide/32 v13, 0x8b935ac

    add-long/2addr v11, v13

    invoke-direct {v0, v11, v12, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v9

    .line 791
    invoke-static {v9, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1

    const/16 v10, 0x23

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v10

    const/4 v11, 0x5

    if-ne v10, v11, :cond_1

    const/16 v10, 0xc

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v9

    if-nez v9, :cond_2

    :cond_1
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    .line 789
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 793
    :cond_3
    const-wide/32 v11, 0x8b9dd54

    const/16 v8, 0x30

    invoke-direct {v0, v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v8

    .line 794
    invoke-static {v8, v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v1

    const/16 v11, 0x33b

    if-ne v1, v11, :cond_4

    const/16 v1, 0x1b

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v1

    if-ne v1, v3, :cond_4

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x2c

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v1

    if-nez v1, :cond_5

    :cond_4
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    .line 797
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBagLayout:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 798
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->roguePocketNames:[Ljava/lang/String;

    const/16 v7, 0x9

    if-nez v1, :cond_a

    .line 799
    const-wide/32 v8, 0x90ea1c8

    const/16 v1, 0x24

    invoke-direct {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    new-array v8, v7, [Ljava/lang/String;

    .line 800
    move v9, v6

    :goto_2
    if-ge v9, v7, :cond_9

    .line 801
    mul-int/lit8 v10, v9, 0x4

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v12

    if-eqz v12, :cond_8

    .line 802
    const/16 v12, 0x20

    invoke-direct {v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v10

    const/4 v11, 0x3

    if-ne v9, v11, :cond_6

    invoke-static {v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    const/16 v13, 0xfc

    if-ne v12, v13, :cond_6

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    const/4 v13, 0x6

    if-ne v12, v13, :cond_6

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    const/4 v13, 0x7

    if-ne v12, v13, :cond_6

    goto :goto_3

    :cond_6
    move v11, v6

    .line 803
    :goto_3
    array-length v12, v10

    sub-int/2addr v12, v11

    invoke-static {v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    aget-object v10, v8, v9

    if-eqz v10, :cond_7

    .line 800
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 803
    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game pocket label layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 801
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game pocket labels unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 804
    :cond_9
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->roguePocketNames:[Ljava/lang/String;

    .line 806
    :cond_a
    const-wide/32 v8, 0x3003614

    invoke-direct {v0, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v10

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    const-wide/16 v14, 0x578

    add-long/2addr v14, v10

    .line 807
    const-wide/32 v16, 0x2000000

    cmp-long v10, v10, v16

    if-ltz v10, :cond_14

    const-wide/16 v10, 0x708

    add-long/2addr v10, v14

    const-wide/32 v18, 0x2040000

    cmp-long v10, v10, v18

    if-gtz v10, :cond_14

    cmp-long v10, v12, v16

    if-ltz v10, :cond_14

    const-wide/16 v10, 0x50

    add-long/2addr v10, v12

    cmp-long v10, v10, v18

    if-gtz v10, :cond_14

    .line 808
    const-wide/16 v10, 0x4c

    add-long/2addr v12, v10

    invoke-direct {v0, v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v10

    const-wide/32 v8, 0x2026524

    const/16 v11, 0x48

    invoke-direct {v0, v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    invoke-static {v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v19

    .line 809
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 810
    move v8, v6

    move v9, v8

    :goto_4
    if-ge v8, v7, :cond_10

    .line 811
    mul-int/lit8 v7, v8, 0x8

    move-wide/from16 v20, v12

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v11

    add-int/lit8 v13, v7, 0x4

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v13

    .line 812
    add-int/lit8 v4, v7, 0x5

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    if-nez v4, :cond_f

    add-int/lit8 v4, v7, 0x6

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    if-nez v4, :cond_f

    add-int/lit8 v7, v7, 0x7

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    if-nez v4, :cond_f

    add-int v4, v9, v13

    const/16 v7, 0x1c2

    if-gt v4, v7, :cond_f

    move/from16 v22, v4

    if-nez v13, :cond_b

    move-wide v3, v14

    goto :goto_5

    :cond_b
    int-to-long v3, v9

    const-wide/16 v23, 0x4

    mul-long v3, v3, v23

    add-long/2addr v3, v14

    :goto_5
    cmp-long v3, v11, v3

    if-nez v3, :cond_f

    .line 813
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->roguePocketNames:[Ljava/lang/String;

    aget-object v4, v4, v8

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 814
    if-nez v13, :cond_c

    new-array v4, v6, [B

    goto :goto_6

    :cond_c
    mul-int/lit8 v4, v13, 0x4

    invoke-direct {v0, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v4

    .line 815
    :goto_6
    move v9, v6

    :goto_7
    if-ge v9, v13, :cond_e

    .line 816
    mul-int/lit8 v11, v9, 0x4

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    const/4 v7, 0x2

    add-int/2addr v11, v7

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v11

    xor-int v11, v11, v19

    .line 817
    const/4 v7, 0x1

    if-lt v11, v7, :cond_d

    const/16 v7, 0x270f

    if-gt v11, v7, :cond_d

    .line 818
    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-object/from16 v25, v3

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueItem(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    invoke-direct {v6, v12, v11, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;)V

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 815
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, v25

    const/4 v6, 0x0

    goto :goto_7

    .line 817
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag quantity"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 819
    :cond_e
    nop

    .line 810
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v12, v20

    move/from16 v9, v22

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x9

    const/16 v11, 0x48

    goto/16 :goto_4

    .line 812
    :cond_f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native bag pockets changed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 821
    :cond_10
    move-wide/from16 v20, v12

    const/16 v3, 0x1c2

    if-ge v9, v3, :cond_12

    int-to-long v3, v9

    const-wide/16 v6, 0x4

    mul-long/2addr v3, v6

    add-long/2addr v14, v3

    const/4 v3, 0x2

    invoke-direct {v0, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v3

    if-nez v3, :cond_11

    goto :goto_8

    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Incomplete native bag pockets"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 822
    :cond_12
    :goto_8
    const/16 v3, 0x48

    const-wide/32 v6, 0x2026524

    invoke-direct {v0, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    invoke-static {v5, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_13

    const-wide/32 v3, 0x3003614

    const/16 v5, 0x8

    invoke-direct {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_13

    move-wide/from16 v12, v20

    const/4 v1, 0x4

    invoke-direct {v0, v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v10, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 823
    return-object v2

    .line 822
    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native bag changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 807
    :cond_14
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag save pointers"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 797
    :cond_15
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game native bag layout unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 1
        0x3t
        0x4bt
        0x1bt
        0x68t
        0x2t
        -0x78t
        -0x25t
        0x6ct
        0x53t
        0x40t
        0x18t
        0x4t
        0x0t
        0xct
        0x70t
        0x47t
        0x18t
        0x36t
        0x0t
        0x3t
    .end array-data

    :array_1
    .array-data 1
        0x24t
        0x65t
        0x2t
        0x2t
        0x14t
        0x36t
        0x0t
        0x3t
    .end array-data
.end method

.method private rogueItem(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 826
    const/4 v0, 0x1

    if-lt p1, v0, :cond_9

    const/16 v1, 0x430

    if-ge p1, v1, :cond_9

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    if-eqz v1, :cond_0

    return-object v1

    .line 827
    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0x33b

    if-lt p1, v2, :cond_1

    const/16 v2, 0x403

    if-gt p1, v2, :cond_1

    move v2, v0

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    if-eqz v2, :cond_2

    add-int/lit16 v3, p1, -0x33b

    int-to-long v3, v3

    const-wide/16 v5, 0x30

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x8b9dd54

    goto :goto_1

    :cond_2
    int-to-long v3, p1

    const-wide/16 v5, 0x28

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x8b935ac

    :goto_1
    add-long/2addr v3, v5

    if-eqz v2, :cond_3

    const/16 v5, 0x30

    goto :goto_2

    :cond_3
    const/16 v5, 0x28

    :goto_2
    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    .line 828
    const/16 v4, 0x10

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    move v1, v4

    :goto_3
    invoke-static {v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v1

    if-eqz v2, :cond_5

    const/16 v5, 0x1b

    goto :goto_4

    :cond_5
    const/16 v5, 0x23

    :goto_4
    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    .line 829
    if-eqz v1, :cond_8

    if-lt v5, v0, :cond_8

    const/16 v0, 0x9

    if-gt v5, v0, :cond_8

    if-eqz v2, :cond_6

    goto :goto_5

    :cond_6
    const/16 v4, 0xc

    :goto_5
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz v2, :cond_7

    const/16 v0, 0x14

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    if-ne v0, p1, :cond_8

    .line 830
    :cond_7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 829
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown native item layout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 826
    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid native item ID"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static rom(J)Z
    .locals 2

    .line 985
    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0xa000000

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private seaglassPartyLayout()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->seaglassPartyLayout:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 239
    const-wide/32 v0, 0x815ef84

    const/16 v2, 0x40

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_0

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    const-wide/32 v0, 0x815efc4

    const/16 v2, 0x84

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const/16 v1, 0x84

    new-array v1, v1, [B

    fill-array-data v1, :array_1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 239
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->seaglassPartyLayout:Ljava/lang/Boolean;

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->seaglassPartyLayout:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :array_0
    .array-data 1
        -0x10t
        -0x4bt
        0xct
        0x4bt
        0x1dt
        0x68t
        0xct
        0x4bt
        0x1at
        0x78t
        -0x73t
        0x23t
        -0x65t
        0x0t
        -0x16t
        0x54t
        0x4t
        0x33t
        -0x64t
        0x46t
        -0x6at
        0x26t
        0x0t
        0x24t
        0x8t
        0x4ft
        0x65t
        0x44t
        -0x4at
        0x0t
        0x39t
        0x19t
        0x28t
        0x19t
        0x64t
        0x22t
        0x64t
        0x34t
        0x9t
        -0xet
        -0x5ft
        -0x1t
        -0x4ct
        0x42t
        -0x9t
        -0x2ft
        -0x10t
        -0x44t
        0x1t
        -0x44t
        0x0t
        0x47t
        -0x48t
        0x51t
        0x0t
        0x3t
        0x1dt
        -0x64t
        0x1t
        0x2t
        0x20t
        -0x64t
        0x1t
        0x2t
    .end array-data

    :array_1
    .array-data 1
        -0x10t
        -0x4bt
        0x47t
        0x46t
        -0x32t
        0x46t
        -0x73t
        0x22t
        -0x80t
        -0x4bt
        0x1bt
        0x4et
        0x31t
        0x68t
        -0x6et
        0x0t
        0x1at
        0x4bt
        -0x76t
        0x5ct
        0x1at
        0x70t
        0x64t
        0x23t
        -0x67t
        0x46t
        0xct
        0x3bt
        0x0t
        0x25t
        -0x68t
        0x46t
        0x56t
        0x27t
        0x17t
        0x4ct
        -0x7ft
        -0x50t
        0x0t
        -0x20t
        0x31t
        0x68t
        0x4bt
        0x46t
        0x6bt
        0x43t
        -0x37t
        0x18t
        -0x72t
        0x23t
        -0x65t
        0x0t
        -0x64t
        0x46t
        0x64t
        0x22t
        0x61t
        0x44t
        0x20t
        0x0t
        0x9t
        -0xet
        0x76t
        -0x1t
        0x43t
        0x46t
        -0x1et
        0x5bt
        -0x1dt
        0x5at
        0x20t
        0x0t
        -0x65t
        0x1at
        0xdt
        0x21t
        0x6at
        0x46t
        0x0t
        -0x6dt
        0x4at
        -0x10t
        0x44t
        -0x2t
        0x23t
        0x6dt
        0x20t
        0x0t
        0x6at
        0x46t
        0x1t
        0x21t
        0x1t
        0x35t
        0x0t
        -0x6dt
        0x64t
        0x34t
        0x4at
        -0x10t
        0x3bt
        -0x2t
        0x6t
        0x2dt
        -0x22t
        -0x2ft
        0x1t
        -0x50t
        -0x40t
        -0x44t
        -0x47t
        0x46t
        -0x50t
        0x46t
        -0x10t
        -0x44t
        0x1t
        -0x44t
        0x0t
        0x47t
        -0x48t
        0x51t
        0x0t
        0x3t
        0x1dt
        -0x64t
        0x1t
        0x2t
        0x20t
        -0x64t
        0x1t
        0x2t
    .end array-data
.end method

.method private standardDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 291
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    if-nez v2, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    :cond_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v3, 0xbc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v5, 0xcc

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    .line 292
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v6

    if-eqz v6, :cond_1a

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v6, :cond_1a

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    const/16 v7, 0x19

    if-lt v6, v7, :cond_1

    goto/16 :goto_a

    .line 293
    :cond_1
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardSpecies:Ljava/util/Map;

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 294
    const/16 v7, 0x1c

    if-nez v6, :cond_2

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v8, v6

    const-wide/16 v10, 0x1c

    mul-long/2addr v8, v10

    add-long/2addr v8, v2

    invoke-direct {v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardSpecies:Ljava/util/Map;

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    :cond_2
    const/4 v8, 0x6

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v9

    const/16 v10, 0x17

    if-gt v9, v10, :cond_19

    const/4 v9, 0x7

    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v11

    if-gt v11, v10, :cond_19

    const/16 v11, 0x13

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v12

    const/4 v13, 0x5

    if-le v12, v13, :cond_3

    goto/16 :goto_9

    .line 296
    :cond_3
    iget v14, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    iget v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    move/from16 v16, v12

    move/from16 v17, v10

    move/from16 v18, v7

    move/from16 v19, v11

    filled-new-array/range {v14 .. v19}, [I

    move-result-object v7

    .line 297
    const/4 v11, 0x0

    :goto_0
    const/16 v12, 0x64

    const/4 v14, 0x4

    const/4 v15, 0x1

    if-ge v11, v8, :cond_a

    .line 298
    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v10

    if-nez v10, :cond_4

    return-void

    .line 299
    :cond_4
    mul-int/lit8 v17, v10, 0x2

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ivs:[I

    aget v9, v9, v11

    add-int v17, v17, v9

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->evs:[I

    aget v9, v9, v11

    div-int/2addr v9, v14

    add-int v17, v17, v9

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    mul-int v17, v17, v9

    div-int/lit8 v17, v17, 0x64

    .line 300
    if-nez v11, :cond_6

    if-ne v10, v15, :cond_5

    goto :goto_2

    :cond_5
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int v17, v17, v9

    add-int/lit8 v15, v17, 0xa

    goto :goto_2

    .line 301
    :cond_6
    add-int/lit8 v15, v17, 0x5

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    div-int/2addr v9, v13

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    rem-int/2addr v10, v13

    if-eq v9, v10, :cond_8

    add-int/lit8 v9, v11, -0x1

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    div-int/2addr v10, v13

    if-ne v9, v10, :cond_7

    mul-int/lit8 v15, v15, 0x6e

    :goto_1
    div-int/2addr v15, v12

    goto :goto_2

    :cond_7
    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    rem-int/2addr v10, v13

    if-ne v9, v10, :cond_8

    mul-int/lit8 v15, v15, 0x5a

    goto :goto_1

    .line 302
    :cond_8
    :goto_2
    aget v9, v7, v11

    if-eq v15, v9, :cond_9

    return-void

    .line 297
    :cond_9
    add-int/lit8 v11, v11, 0x1

    const/4 v9, 0x7

    goto :goto_0

    .line 304
    :cond_a
    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    const/4 v7, 0x7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    const/16 v7, 0x13

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    .line 305
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v8, "pokemon_odyssey"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/16 v8, 0xc

    const/16 v9, 0x10

    if-eqz v7, :cond_c

    const-wide/32 v10, 0x8254784

    cmp-long v2, v2, v10

    if-nez v2, :cond_c

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ge v2, v12, :cond_c

    .line 306
    const-wide/32 v2, 0x8253ae4

    const/16 v7, 0x1c

    invoke-direct {v0, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    .line 307
    const/4 v10, 0x0

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v17

    const-wide/16 v10, 0x0

    cmp-long v10, v17, v10

    if-nez v10, :cond_b

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v10

    const-wide/16 v17, 0x1

    cmp-long v10, v10, v17

    if-nez v10, :cond_b

    const/16 v10, 0x8

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v17

    const-wide/16 v20, 0x8

    cmp-long v11, v17, v20

    if-nez v11, :cond_b

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v17

    const-wide/16 v20, 0x1b

    cmp-long v11, v17, v20

    if-nez v11, :cond_b

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v17

    const-wide/16 v20, 0x40

    cmp-long v11, v17, v20

    if-nez v11, :cond_b

    const/16 v11, 0x14

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v17

    const-wide/16 v20, 0x7d

    cmp-long v11, v17, v20

    if-nez v11, :cond_b

    const/16 v11, 0x18

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v17

    const-wide/16 v20, 0xd8

    cmp-long v7, v17, v20

    if-nez v7, :cond_b

    .line 308
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    int-to-long v12, v7

    const-wide/16 v18, 0x194

    mul-long v12, v12, v18

    add-long/2addr v12, v2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    int-to-long v2, v2

    const-wide/16 v18, 0x4

    mul-long v2, v2, v18

    add-long/2addr v12, v2

    .line 309
    invoke-direct {v0, v12, v13, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    const/4 v10, 0x0

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    long-to-int v3, v12

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    long-to-int v2, v12

    .line 310
    if-ltz v3, :cond_d

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-gt v3, v7, :cond_d

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-le v2, v7, :cond_d

    const v7, 0x1e8480

    if-gt v2, v7, :cond_d

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    goto :goto_3

    .line 307
    :cond_b
    const/4 v10, 0x0

    goto :goto_3

    .line 305
    :cond_c
    const/4 v10, 0x0

    .line 313
    :cond_d
    :goto_3
    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/16 v3, 0xff

    if-ne v2, v3, :cond_e

    :goto_4
    move v10, v3

    goto :goto_5

    :cond_e
    const/16 v3, 0xfe

    if-ne v2, v3, :cond_f

    goto :goto_4

    :cond_f
    if-nez v2, :cond_10

    goto :goto_5

    :cond_10
    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const-wide/16 v18, 0xff

    and-long v12, v12, v18

    int-to-long v10, v2

    cmp-long v2, v12, v10

    if-gez v2, :cond_11

    goto :goto_4

    :cond_11
    const/4 v10, 0x0

    :goto_5
    iput v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    .line 314
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    if-ne v2, v15, :cond_12

    const/16 v2, 0x17

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-eqz v3, :cond_12

    const/16 v2, 0x17

    goto :goto_6

    :cond_12
    const/16 v2, 0x16

    :goto_6
    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    .line 315
    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v2

    if-nez v2, :cond_13

    return-void

    .line 316
    :cond_13
    const/4 v10, 0x0

    :goto_7
    if-ge v10, v14, :cond_18

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v10

    if-lez v2, :cond_16

    .line 317
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardMoves:Ljava/util/Map;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v3, v3, v10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 318
    if-nez v2, :cond_14

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v10

    int-to-long v2, v2

    const-wide/16 v11, 0xc

    mul-long/2addr v2, v11

    add-long/2addr v2, v4

    invoke-direct {v0, v2, v3, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardMoves:Ljava/util/Map;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v6, v6, v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    :cond_14
    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    aget v6, v6, v10

    mul-int/2addr v6, v3

    const/4 v7, 0x5

    div-int/2addr v6, v7

    add-int/2addr v6, v3

    .line 320
    const/4 v9, 0x2

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v9

    const/16 v11, 0x17

    if-gt v9, v11, :cond_15

    const/4 v9, 0x3

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/16 v9, 0x64

    if-gt v2, v9, :cond_17

    if-lez v3, :cond_17

    const/16 v2, 0x40

    if-gt v3, v2, :cond_17

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v2, v2, v10

    if-gt v2, v6, :cond_17

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aput v6, v2, v10

    goto :goto_8

    :cond_15
    const/16 v9, 0x64

    goto :goto_8

    .line 316
    :cond_16
    const/4 v7, 0x5

    const/16 v9, 0x64

    const/16 v11, 0x17

    :cond_17
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 322
    :cond_18
    return-void

    .line 295
    :cond_19
    :goto_9
    return-void

    .line 292
    :cond_1a
    :goto_a
    return-void
.end method

.method private standardItemDescription(I)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 598
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDescriptions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 599
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemStride:I

    const/16 v1, 0x2c

    const-string v2, ""

    if-ne v0, v1, :cond_a

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/32 v5, 0x83db028

    cmp-long v0, v3, v5

    if-eqz v0, :cond_1

    goto :goto_1

    .line 600
    :cond_1
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    int-to-long v5, p1

    const-wide/16 v7, 0x2c

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    invoke-direct {p0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v0

    .line 601
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rom(J)Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 602
    :cond_2
    const/16 v3, 0x80

    invoke-direct {p0, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 603
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    array-length v5, v0

    if-ge v3, v5, :cond_9

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    const/16 v6, 0xfe

    const/16 v7, 0xff

    if-eq v5, v6, :cond_3

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    if-ne v5, v7, :cond_8

    .line 604
    :cond_3
    if-le v3, v4, :cond_6

    sub-int v5, v3, v4

    invoke-static {v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->text([BII)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    return-object v2

    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_5

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 605
    :cond_6
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v4

    if-ne v4, v7, :cond_7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverDescriptions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 606
    :cond_7
    add-int/lit8 v4, v3, 0x1

    .line 603
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 608
    :cond_9
    return-object v2

    .line 599
    :cond_a
    :goto_1
    return-object v2
.end method

.method static text([BII)Ljava/lang/String;
    .locals 0

    .line 980
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private treBag()Ljava/util/List;
    .locals 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 524
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    .line 525
    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolveItems()V

    .line 526
    :cond_0
    const-wide/32 v1, 0x3005250

    const/4 v5, 0x4

    invoke-direct {v0, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v6

    const-wide/32 v7, 0x203addc

    const/16 v9, 0x40

    invoke-direct {v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v10

    .line 527
    const/4 v11, 0x0

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v12

    .line 528
    const-wide/32 v14, 0x2000000

    cmp-long v16, v12, v14

    if-ltz v16, :cond_c

    const-wide/16 v16, 0xb0

    add-long v16, v12, v16

    const-wide/32 v18, 0x2040000

    cmp-long v16, v16, v18

    if-gtz v16, :cond_c

    .line 529
    const-wide/16 v16, 0xac

    add-long v12, v12, v16

    invoke-direct {v0, v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v2

    .line 530
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 531
    const-string v26, "TMs & HMs"

    const-string v27, "Key Items"

    const-string v20, "Items"

    const-string v21, "Medicines"

    const-string v22, "Pok\u00e9 Balls"

    const-string v23, "Battle Items"

    const-string v24, "Berries"

    const-string v25, "Power-Ups"

    filled-new-array/range {v20 .. v27}, [Ljava/lang/String;

    move-result-object v20

    const/4 v5, 0x0

    :goto_0
    const/16 v7, 0x8

    if-ge v5, v7, :cond_1

    aget-object v7, v20, v5

    .line 532
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 531
    add-int/lit8 v5, v5, 0x1

    const-wide/32 v7, 0x203addc

    goto :goto_0

    .line 533
    :cond_1
    new-array v5, v7, [J

    new-array v8, v7, [I

    .line 534
    const/4 v9, 0x0

    :goto_1
    if-ge v9, v7, :cond_a

    .line 535
    mul-int/lit8 v7, v9, 0x8

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v3

    add-int/lit8 v14, v7, 0x4

    invoke-static {v10, v14}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v14

    .line 536
    const/4 v15, 0x1

    if-lt v14, v15, :cond_9

    const/16 v15, 0x400

    if-gt v14, v15, :cond_9

    const-wide/32 v27, 0x2000000

    cmp-long v15, v3, v27

    if-ltz v15, :cond_9

    move-wide/from16 v29, v12

    int-to-long v12, v14

    const-wide/16 v31, 0x4

    mul-long v12, v12, v31

    add-long/2addr v12, v3

    cmp-long v15, v12, v18

    if-gtz v15, :cond_9

    const-wide/16 v33, 0x3

    and-long v33, v3, v33

    const-wide/16 v25, 0x0

    cmp-long v15, v33, v25

    if-nez v15, :cond_9

    add-int/lit8 v15, v7, 0x6

    .line 537
    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v15

    if-nez v15, :cond_9

    add-int/lit8 v7, v7, 0x7

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    if-nez v7, :cond_9

    .line 539
    const/4 v7, 0x0

    :goto_2
    if-ge v7, v9, :cond_4

    .line 540
    aget-wide v33, v5, v7

    aget v15, v8, v7

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    int-to-long v10, v15

    mul-long v10, v10, v31

    add-long v33, v33, v10

    cmp-long v10, v3, v33

    if-gez v10, :cond_3

    aget-wide v10, v5, v7

    cmp-long v10, v10, v12

    if-ltz v10, :cond_2

    goto :goto_3

    .line 541
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Overlapping native bag pockets"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 539
    :cond_3
    :goto_3
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    goto :goto_2

    .line 542
    :cond_4
    move-object/from16 v35, v10

    move-object/from16 v36, v11

    aput-wide v3, v5, v9

    aput v14, v8, v9

    .line 543
    mul-int/lit8 v7, v14, 0x4

    invoke-direct {v0, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    .line 544
    const/4 v4, 0x0

    :goto_4
    if-ge v4, v14, :cond_8

    .line 545
    mul-int/lit8 v7, v4, 0x4

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v10

    if-nez v10, :cond_5

    move/from16 v31, v2

    move-object/from16 v13, v36

    goto :goto_5

    .line 546
    :cond_5
    add-int/lit8 v7, v7, 0x2

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v7

    xor-int/2addr v7, v2

    .line 547
    const/16 v11, 0x399

    if-gt v10, v11, :cond_7

    const/4 v11, 0x1

    if-lt v7, v11, :cond_7

    const/16 v12, 0x270f

    if-gt v7, v12, :cond_7

    .line 548
    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->item(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v12

    .line 549
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->pocket:I

    add-int/lit8 v15, v9, 0x1

    if-ne v13, v15, :cond_6

    .line 550
    move-object/from16 v13, v36

    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v15, v15, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move/from16 v31, v2

    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->description:Ljava/lang/String;

    invoke-direct {v11, v10, v7, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v15, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 544
    :goto_5
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v36, v13

    move/from16 v2, v31

    goto :goto_4

    .line 549
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag pocket item"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 547
    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag item"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 534
    :cond_8
    move/from16 v31, v2

    move-object/from16 v13, v36

    add-int/lit8 v9, v9, 0x1

    move-object v11, v13

    move-wide/from16 v3, v25

    move-wide/from16 v14, v27

    move-wide/from16 v12, v29

    move-object/from16 v10, v35

    const/16 v7, 0x8

    goto/16 :goto_1

    .line 538
    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native bag pocket"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 553
    :cond_a
    move-object/from16 v35, v10

    move-wide/from16 v29, v12

    move-object v13, v11

    const/16 v2, 0x40

    const-wide/32 v3, 0x203addc

    invoke-direct {v0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    move-object/from16 v3, v35

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 554
    const-wide/32 v2, 0x3005250

    const/4 v4, 0x4

    invoke-direct {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v6, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 555
    move-wide/from16 v2, v29

    invoke-direct {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 557
    return-object v13

    .line 556
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native bag changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 528
    :cond_c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for native bag"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static treDescription([B)Ljava/lang/String;
    .locals 7

    .line 987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 988
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_5

    .line 989
    aget-byte v3, p0, v2

    const/16 v4, 0xff

    and-int/2addr v3, v4

    .line 990
    if-ne v3, v4, :cond_0

    goto :goto_2

    .line 991
    :cond_0
    const/16 v4, 0x20

    if-nez v3, :cond_1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 992
    :cond_1
    const/16 v5, 0xfe

    if-ne v3, v5, :cond_2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 993
    :cond_2
    const/16 v4, 0xfd

    if-eq v3, v4, :cond_5

    const/16 v4, 0xfc

    if-ne v3, v4, :cond_3

    goto :goto_2

    .line 994
    :cond_3
    aget-byte v3, p0, v2

    const/4 v4, 0x2

    new-array v5, v4, [B

    aput-byte v3, v5, v1

    const/4 v3, -0x1

    const/4 v6, 0x1

    aput-byte v3, v5, v6

    invoke-static {v5, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v3

    .line 995
    if-nez v3, :cond_4

    const-string p0, ""

    return-object p0

    .line 996
    :cond_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 988
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 998
    :cond_5
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, " +"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private treDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_b

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v2, 0x400

    if-le v0, v2, :cond_0

    goto/16 :goto_7

    .line 327
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treGenderTable:Ljava/lang/Boolean;

    const/4 v2, 0x0

    const/16 v3, 0x18

    const/16 v4, 0x24

    if-nez v0, :cond_2

    .line 328
    const-wide/32 v5, 0x85ad374

    invoke-direct {p0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 329
    const-wide/32 v5, 0x85ad914

    invoke-direct {p0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    .line 330
    const/16 v6, 0x8

    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    new-array v8, v6, [B

    fill-array-data v8, :array_0

    invoke-static {v7, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 331
    const/16 v7, 0x12

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    const/16 v9, 0x1f

    if-ne v8, v9, :cond_1

    const/16 v8, 0x15

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v9

    const/4 v10, 0x3

    if-ne v9, v10, :cond_1

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    const/16 v9, 0x41

    if-ne v0, v9, :cond_1

    .line 332
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    new-array v6, v6, [B

    fill-array-data v6, :array_1

    invoke-static {v0, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 333
    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/16 v6, 0x7f

    if-ne v0, v6, :cond_1

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    const/16 v5, 0x27

    if-ne v0, v5, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 330
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treGenderTable:Ljava/lang/Boolean;

    .line 335
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treGenderTable:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 336
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treSpecies:Ljava/util/Map;

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 337
    if-nez v0, :cond_4

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v5, v0

    const-wide/16 v7, 0x24

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x85ad350

    add-long/2addr v5, v7

    invoke-direct {p0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treSpecies:Ljava/util/Map;

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    :cond_4
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->applyTreBaseStats(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;[B)V

    .line 339
    :try_start_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treNames(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 340
    :goto_1
    :try_start_1
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoves(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 341
    :goto_2
    :try_start_2
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMetPlace(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 342
    :goto_3
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    if-ltz v0, :cond_a

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v4, 0x64

    if-lt v0, v4, :cond_5

    goto/16 :goto_6

    .line 343
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceTable:[B

    if-nez v0, :cond_8

    .line 344
    const-wide/32 v4, 0x85ac070

    const/16 v0, 0x12e0

    invoke-direct {p0, v4, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 345
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-nez v2, :cond_7

    const/4 v2, 0x4

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long v2, v4, v6

    if-nez v2, :cond_7

    const/16 v2, 0x14

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    const-wide/16 v6, 0x7d

    cmp-long v2, v4, v6

    if-nez v2, :cond_7

    .line 346
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    const-wide/16 v4, 0xd8

    cmp-long v2, v2, v4

    if-nez v2, :cond_7

    const/16 v2, 0x728

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    const-wide/16 v4, 0x87

    cmp-long v2, v2, v4

    if-nez v2, :cond_7

    .line 347
    const/16 v2, 0x72c

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    const-wide/16 v4, 0xb3

    cmp-long v2, v2, v4

    if-eqz v2, :cond_6

    goto :goto_4

    .line 348
    :cond_6
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceTable:[B

    goto :goto_5

    .line 347
    :cond_7
    :goto_4
    return-void

    .line 350
    :cond_8
    :goto_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceTable:[B

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-static {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceAt([BII)I

    move-result v0

    .line 351
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceTable:[B

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/2addr v4, v1

    invoke-static {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treExperienceAt([BII)I

    move-result v1

    .line 352
    if-ltz v0, :cond_9

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-gt v0, v2, :cond_9

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-le v1, v2, :cond_9

    const v2, 0x1e8480

    if-gt v1, v2, :cond_9

    .line 353
    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    .line 355
    :cond_9
    return-void

    .line 342
    :cond_a
    :goto_6
    return-void

    .line 325
    :cond_b
    :goto_7
    return-void

    :array_0
    .array-data 1
        0x2dt
        0x31t
        0x31t
        0x2dt
        0x41t
        0x41t
        0xct
        0x3t
    .end array-data

    :array_1
    .array-data 1
        0x32t
        0x37t
        0x2dt
        0x41t
        0x28t
        0x32t
        0x3t
        0x2t
    .end array-data
.end method

.method static treExperienceAt([BII)I
    .locals 2

    .line 434
    if-eqz p0, :cond_1

    array-length v0, p0

    const/16 v1, 0x12e0

    if-ne v0, v1, :cond_1

    if-ltz p1, :cond_1

    const/4 v0, 0x7

    if-gt p1, v0, :cond_1

    if-ltz p2, :cond_1

    const/16 v0, 0x96

    if-le p2, v0, :cond_0

    goto :goto_0

    .line 435
    :cond_0
    mul-int/lit16 p1, p1, 0x25c

    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p1, p2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    .line 434
    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method private treMetPlace(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 405
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationTable:Ljava/lang/Boolean;

    const/16 v1, 0x18

    const/4 v2, 0x4

    const/16 v3, 0x8

    const-wide/32 v4, 0x8cb0da8

    const/4 v6, 0x0

    if-nez v0, :cond_1

    .line 406
    invoke-direct {p0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const-wide/32 v7, 0x8cb1338

    invoke-direct {p0, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    .line 407
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v8

    const-wide/32 v10, 0x8cb026c

    cmp-long v0, v8, v10

    if-nez v0, :cond_0

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v7

    const-wide/32 v12, 0x8cb0a2d

    cmp-long v0, v7, v12

    if-nez v0, :cond_0

    .line 408
    const/16 v0, 0x14

    invoke-direct {p0, v10, v11, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    invoke-static {v7, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v7, "LITTLEROOT TOWN"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 409
    invoke-direct {p0, v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v7, "ROCKET WAREHOUSE"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v6

    .line 407
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationTable:Ljava/lang/Boolean;

    .line 411
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationTable:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    if-ltz v0, :cond_8

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    const/16 v7, 0xe6

    if-le v0, v7, :cond_2

    goto :goto_4

    .line 412
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationNames:Ljava/util/Map;

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 413
    if-nez v0, :cond_7

    .line 414
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    int-to-long v7, v0

    const-wide/16 v9, 0x8

    mul-long/2addr v7, v9

    add-long/2addr v7, v4

    invoke-direct {p0, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    .line 415
    const-wide/32 v7, 0x8cb0000

    cmp-long v0, v2, v7

    if-ltz v0, :cond_6

    cmp-long v0, v2, v4

    if-ltz v0, :cond_3

    goto :goto_2

    .line 416
    :cond_3
    const/16 v0, 0x20

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    .line 417
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_4

    goto :goto_1

    .line 418
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treLocationNames:Ljava/util/Map;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 417
    :cond_5
    :goto_1
    return-void

    .line 415
    :cond_6
    :goto_2
    return-void

    .line 420
    :cond_7
    :goto_3
    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metPlace:Ljava/lang/String;

    .line 421
    return-void

    .line 411
    :cond_8
    :goto_4
    return-void
.end method

.method private treMoves(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 362
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveTable:Ljava/lang/Boolean;

    const/4 v1, 0x0

    const/4 v2, 0x6

    const/16 v3, 0x14

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-nez v0, :cond_1

    .line 363
    const-wide/32 v6, 0x85a595c

    invoke-direct {p0, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const-wide/32 v6, 0x85a5cb8

    invoke-direct {p0, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v6

    .line 364
    const-wide/32 v7, 0x85a5d08

    invoke-direct {p0, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    const-wide/32 v8, 0x85a5ed4

    invoke-direct {p0, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v8

    .line 365
    const/4 v9, 0x2

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v10

    const/16 v11, 0x28

    if-ne v10, v11, :cond_0

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v10

    if-nez v10, :cond_0

    const/4 v10, 0x5

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v11

    const/16 v12, 0x64

    if-ne v11, v12, :cond_0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/16 v11, 0x23

    if-ne v0, v11, :cond_0

    .line 366
    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    const/16 v9, 0x3c

    if-ne v0, v9, :cond_0

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/16 v9, 0x11

    if-ne v0, v9, :cond_0

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v12, :cond_0

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/16 v6, 0x19

    if-ne v0, v6, :cond_0

    .line 367
    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/16 v9, 0x37

    if-ne v0, v9, :cond_0

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v3, :cond_0

    .line 368
    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/16 v7, 0xc

    if-ne v0, v7, :cond_0

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v12, :cond_0

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v6, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v1

    .line 365
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveTable:Ljava/lang/Boolean;

    .line 370
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveTable:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 372
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestTable:Ljava/lang/Boolean;

    const/16 v6, 0x8

    if-nez v0, :cond_4

    .line 373
    const-wide/32 v7, 0x8c92bf8

    invoke-direct {p0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    const-wide/32 v7, 0x8c92d50

    invoke-direct {p0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    .line 374
    const-wide/32 v8, 0x8c92d70

    invoke-direct {p0, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v8

    const-wide/32 v9, 0x8c92e28

    invoke-direct {p0, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v9

    .line 375
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v4, :cond_3

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v4, :cond_3

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    const/4 v7, 0x3

    if-ne v0, v7, :cond_3

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-ne v0, v7, :cond_3

    move v0, v5

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestTable:Ljava/lang/Boolean;

    .line 377
    :cond_4
    nop

    :goto_2
    if-ge v1, v4, :cond_a

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v1

    if-lez v0, :cond_9

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v1

    const/16 v7, 0x400

    if-ge v0, v7, :cond_9

    .line 378
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v1

    .line 379
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveRows:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 380
    if-nez v7, :cond_5

    int-to-long v7, v0

    const-wide/16 v9, 0x14

    mul-long/2addr v7, v9

    const-wide/32 v9, 0x85a5948

    add-long/2addr v7, v9

    invoke-direct {p0, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveRows:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    :cond_5
    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v8

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    .line 382
    sget-object v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->TRE_MOVE_TYPES:[Ljava/lang/String;

    array-length v9, v9

    if-ge v8, v9, :cond_9

    if-lt v7, v5, :cond_9

    const/16 v9, 0x40

    if-le v7, v9, :cond_6

    goto :goto_3

    .line 383
    :cond_6
    iget v9, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v7, v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treSummaryMaximumPp(III)I

    move-result v7

    .line 384
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v9, v9, v1

    if-le v9, v7, :cond_7

    goto :goto_3

    .line 385
    :cond_7
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveTypes:[Ljava/lang/String;

    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->TRE_MOVE_TYPES:[Ljava/lang/String;

    aget-object v8, v10, v8

    aput-object v8, v9, v1

    .line 386
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aput v7, v8, v1

    .line 387
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestTable:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_9

    .line 388
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestRows:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 389
    if-nez v7, :cond_8

    int-to-long v7, v0

    const-wide/16 v9, 0x8

    mul-long/2addr v7, v9

    const-wide/32 v9, 0x8c92bf0

    add-long/2addr v7, v9

    invoke-direct {p0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treContestRows:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    :cond_8
    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    .line 391
    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->TRE_CONTEST_TYPES:[Ljava/lang/String;

    array-length v7, v7

    if-ge v0, v7, :cond_9

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->contestTypes:[Ljava/lang/String;

    sget-object v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->TRE_CONTEST_TYPES:[Ljava/lang/String;

    aget-object v0, v8, v0

    aput-object v0, v7, v1

    .line 377
    :cond_9
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 394
    :cond_a
    return-void
.end method

.method private treNames(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 439
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treTextTables:Ljava/lang/Boolean;

    const/4 v1, 0x4

    const/16 v2, 0x11

    const/16 v3, 0xd

    const/4 v4, 0x0

    if-nez v0, :cond_1

    .line 440
    const-wide/32 v5, 0x859c286

    invoke-direct {p0, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Pound"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 441
    const-wide/32 v5, 0x859c4b5

    invoke-direct {p0, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Bite"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 442
    const-wide/32 v5, 0x859c614

    invoke-direct {p0, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Absorb"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 443
    const-wide/32 v5, 0x85a0fe1

    invoke-direct {p0, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Inner Focus"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 444
    const-wide/32 v5, 0x85a1751

    invoke-direct {p0, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Infiltrator"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 445
    const-wide/32 v5, 0x85a2184

    invoke-direct {p0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v5

    const-wide/32 v7, 0x85a030d

    cmp-long v0, v5, v7

    if-nez v0, :cond_0

    .line 446
    const/16 v0, 0x1a

    invoke-direct {p0, v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    invoke-static {v5, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Passes through barriers."

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v4

    .line 440
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treTextTables:Ljava/lang/Boolean;

    .line 448
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treTextTables:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 449
    :cond_2
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    if-lez v0, :cond_6

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    const/16 v5, 0x200

    if-ge v0, v5, :cond_6

    .line 450
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityNames:Ljava/util/Map;

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 451
    const-wide/32 v5, 0x85a0d4a

    if-nez v0, :cond_3

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    int-to-long v7, v0

    const-wide/16 v9, 0x11

    mul-long/2addr v7, v9

    add-long/2addr v7, v5

    invoke-direct {p0, v7, v8, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityNames:Ljava/util/Map;

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    :cond_3
    if-eqz v0, :cond_4

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityName:Ljava/lang/String;

    .line 453
    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityDescriptions:Ljava/util/Map;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 454
    if-nez v0, :cond_5

    .line 455
    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    int-to-long v7, v2

    const-wide/16 v9, 0x4

    mul-long/2addr v7, v9

    const-wide/32 v9, 0x85a1f28

    add-long/2addr v7, v9

    invoke-direct {p0, v7, v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v7

    .line 456
    const-wide/32 v9, 0x859f000

    cmp-long v2, v7, v9

    if-ltz v2, :cond_5

    cmp-long v2, v7, v5

    if-gez v2, :cond_5

    .line 457
    const/16 v0, 0x60

    invoke-direct {p0, v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treDescription([B)Ljava/lang/String;

    move-result-object v0

    .line 458
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treAbilityDescriptions:Ljava/util/Map;

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    :cond_5
    if-eqz v0, :cond_6

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityDescription:Ljava/lang/String;

    .line 463
    :cond_6
    move v0, v4

    :goto_1
    if-ge v0, v1, :cond_9

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v0

    if-lez v2, :cond_8

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v0

    const/16 v5, 0x400

    if-ge v2, v5, :cond_8

    .line 464
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveNames:Ljava/util/Map;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v5, v5, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 465
    if-nez v2, :cond_7

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v0

    int-to-long v5, v2

    const-wide/16 v7, 0xd

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x859c279

    add-long/2addr v5, v7

    invoke-direct {p0, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treMoveNames:Ljava/util/Map;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v6, v6, v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    :cond_7
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveNames:[Ljava/lang/String;

    aput-object v2, v5, v0

    .line 463
    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 468
    :cond_9
    return-void
.end method

.method static treSummaryMaximumPp(III)I
    .locals 0

    .line 398
    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 399
    mul-int/lit8 p2, p2, 0x2

    ushr-int/2addr p1, p2

    and-int/lit8 p1, p1, 0x3

    mul-int/2addr p1, p0

    div-int/lit8 p1, p1, 0x5

    add-int/2addr p0, p1

    return p0
.end method

.method static u([BI)I
    .locals 1

    .line 981
    if-ltz p1, :cond_0

    array-length v0, p0

    if-ge p1, v0, :cond_0

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private unboundDetails(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 268
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundTables()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundSpecies:Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v0, v0

    const-wide/16 v2, 0x1c

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x99e0c9c

    add-long/2addr v0, v2

    const/16 v2, 0x1c

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundSpecies:Ljava/util/Map;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    :cond_1
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 271
    :cond_3
    const/16 v2, 0x13

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v2

    const/4 v4, 0x5

    if-gt v2, v4, :cond_f

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v5

    const/16 v6, 0x17

    if-gt v5, v6, :cond_f

    const/4 v5, 0x7

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v7

    if-le v7, v6, :cond_4

    goto/16 :goto_5

    .line 272
    :cond_4
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    iput v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    iput v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iput v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    .line 273
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    const/16 v5, 0xff

    if-ne v3, v5, :cond_5

    :goto_1
    goto :goto_2

    :cond_5
    const/16 v5, 0xfe

    if-ne v3, v5, :cond_6

    goto :goto_1

    :cond_6
    if-nez v3, :cond_8

    :cond_7
    move v5, v1

    goto :goto_2

    :cond_8
    iget-wide v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const-wide/16 v9, 0xff

    and-long/2addr v7, v9

    int-to-long v9, v3

    cmp-long v3, v7, v9

    if-gez v3, :cond_7

    goto :goto_1

    :goto_2
    iput v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    .line 274
    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    const/4 v5, 0x2

    const/4 v7, 0x1

    if-ne v3, v5, :cond_9

    const/16 v6, 0x1a

    goto :goto_3

    :cond_9
    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    if-ne v3, v7, :cond_a

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_3

    :cond_a
    const/16 v6, 0x16

    :goto_3
    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    .line 275
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundExperience:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_b

    int-to-long v5, v2

    const-wide/16 v8, 0x400

    mul-long/2addr v5, v8

    const-wide/32 v8, 0x8a79560

    add-long/2addr v5, v8

    const/16 v0, 0x400

    invoke-direct {p0, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundExperience:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :cond_b
    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/4 v3, 0x4

    mul-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v5

    long-to-int v2, v5

    iput v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/2addr v2, v7

    const/16 v5, 0x64

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    mul-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v5

    long-to-int v0, v5

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    .line 277
    nop

    :goto_4
    if-ge v1, v3, :cond_e

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v1

    if-eqz v0, :cond_d

    .line 278
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMoves:Ljava/util/Map;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_c

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v1

    int-to-long v5, v0

    const-wide/16 v7, 0xc

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x8a769af

    add-long/2addr v5, v7

    const/16 v0, 0xc

    invoke-direct {p0, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMoves:Ljava/util/Map;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v5, v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    :cond_c
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->u([BI)I

    move-result v0

    if-lez v0, :cond_d

    const/16 v2, 0x40

    if-gt v0, v2, :cond_d

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    aget v5, v5, v1

    mul-int/2addr v5, v0

    div-int/2addr v5, v4

    add-int/2addr v0, v5

    aput v0, v2, v1

    .line 277
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 281
    :cond_e
    return-void

    .line 271
    :cond_f
    :goto_5
    return-void
.end method

.method private unboundTables()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 283
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundTables:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 284
    :cond_0
    const-wide/32 v2, 0x80001bc

    const/16 v0, 0x14

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 285
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x99e0c9c

    cmp-long v3, v3, v5

    if-nez v3, :cond_1

    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8a769af

    cmp-long v0, v3, v5

    if-nez v0, :cond_1

    move v2, v1

    .line 286
    :cond_1
    if-eqz v2, :cond_2

    const-wide/32 v2, 0x99e3824

    const/16 v0, 0x1c

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    .line 287
    :cond_2
    if-eqz v2, :cond_3

    const-wide/32 v2, 0x8a7a198

    const/16 v0, 0x8

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    .line 288
    :cond_3
    if-eqz v2, :cond_4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundTables:Ljava/lang/Boolean;

    :cond_4
    return v2

    :array_0
    .array-data 1
        0x28t
        0x37t
        0x50t
        0x1et
        0x23t
        0x3ct
        0x8t
        0xet
        0x3t
        0x67t
        0x10t
        0x0t
        0x0t
        0x0t
        -0x39t
        0x0t
        -0x1t
        0x28t
        0x23t
        0x3t
        0xat
        0xat
        0x1dt
        0x0t
        0x0t
        -0x80t
        -0x3dt
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x4ct
        0x6t
        0x0t
        0x0t
        -0xet
        0x7t
        0x0t
        0x0t
    .end array-data
.end method

.method private static validate(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 3

    .line 469
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v2, 0x64

    if-gt v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Pok\u00e9mon "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Incomplete party stats"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static word([BI)J
    .locals 4

    .line 984
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public bag()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 491
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_crystal_awakening"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystal()[B

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crystalBag([B)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 492
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->treBag()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 493
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_monomyth"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bag()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 494
    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->gbaHeader()V

    .line 495
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_crown"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->crownBag()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 496
    :cond_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_palimpsest"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->palimpsestBag()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 497
    :cond_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_elite_redux"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->eliteReduxBag()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 498
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v2, "pokemon_emerald_rogue"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->header:[B

    const/16 v2, 0xc8

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v1

    const-wide/32 v3, 0x8b935ac

    cmp-long v1, v1, v3

    if-nez v1, :cond_6

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->rogueBag()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 499
    :cond_6
    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->itemTable:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_7

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolveItems()V

    .line 500
    :cond_7
    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->descriptor:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->resolvePockets()V

    .line 501
    :cond_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    array-length v1, v1

    mul-int/lit8 v2, v1, 0x8

    .line 502
    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->descriptor:J

    invoke-direct {v0, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v5

    new-array v6, v1, [J

    new-array v7, v1, [I

    .line 503
    const/4 v8, 0x0

    invoke-direct {v0, v5, v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketLayout([BI[J[I)Z

    move-result v9

    if-eqz v9, :cond_17

    .line 504
    new-array v3, v1, [[B

    .line 505
    const/4 v4, 0x0

    move v9, v8

    move v10, v9

    :goto_0
    if-ge v9, v1, :cond_d

    .line 506
    aget-wide v11, v6, v9

    aget v13, v7, v9

    mul-int/lit8 v13, v13, 0x4

    invoke-direct {v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v11

    aput-object v11, v3, v9

    .line 507
    move v11, v8

    :goto_1
    aget v12, v7, v9

    if-ge v11, v12, :cond_c

    aget-object v12, v3, v9

    mul-int/lit8 v13, v11, 0x4

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    if-nez v12, :cond_b

    aget-object v12, v3, v9

    add-int/lit8 v13, v13, 0x2

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v12, :cond_9

    goto :goto_2

    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Bag changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_2
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    add-int/lit8 v10, v10, 0x1

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 505
    :cond_c
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 510
    :cond_d
    if-eqz v4, :cond_16

    const/4 v6, 0x2

    if-lt v10, v6, :cond_16

    .line 511
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 512
    move v9, v8

    :goto_3
    if-ge v9, v1, :cond_14

    .line 513
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->pocketNames:[Ljava/lang/String;

    aget-object v11, v11, v9

    invoke-direct {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    move v11, v8

    :goto_4
    aget v12, v7, v9

    if-ge v11, v12, :cond_13

    .line 515
    aget-object v12, v3, v9

    mul-int/lit8 v13, v11, 0x4

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v12

    if-nez v12, :cond_e

    move/from16 v16, v1

    goto :goto_8

    :cond_e
    aget-object v14, v3, v9

    add-int/lit8 v13, v13, 0x2

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v13

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v14

    xor-int/2addr v13, v14

    .line 516
    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->item(I)Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;

    move-result-object v14

    const/4 v15, 0x1

    if-lt v13, v15, :cond_12

    const/16 v8, 0x270f

    if-gt v13, v8, :cond_12

    iget v8, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->pocket:I

    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->packedPockets:Z

    const/16 v16, 0x1

    xor-int/lit8 v15, v15, 0x1

    add-int/2addr v15, v9

    if-ne v8, v15, :cond_12

    .line 517
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v15, "pokemon_clover"

    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_10

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v15, "pokemon_odyssey"

    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    goto :goto_5

    :cond_f
    const/4 v15, 0x0

    goto :goto_6

    :cond_10
    :goto_5
    move/from16 v15, v16

    .line 518
    :goto_6
    iget-object v8, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    move/from16 v16, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    if-eqz v15, :cond_11

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->standardItemDescription(I)Ljava/lang/String;

    move-result-object v15

    goto :goto_7

    :cond_11
    const-string v15, ""

    :goto_7
    invoke-direct {v1, v12, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    :goto_8
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, v16

    const/4 v8, 0x0

    goto :goto_4

    .line 516
    :cond_12
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid bag slot"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 512
    :cond_13
    move/from16 v16, v1

    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    goto/16 :goto_3

    .line 521
    :cond_14
    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->descriptor:J

    invoke-direct {v0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v1

    invoke-static {v5, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_15

    return-object v6

    :cond_15
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Bag pointers changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 510
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for a complete bag frame"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 503
    :cond_17
    iput-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->descriptor:J

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Bag pointers changed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public cloverRegisteredItem()I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_clover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 94
    :cond_0
    const-wide/32 v2, 0x3005008

    const/4 v0, 0x4

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v2

    .line 95
    const-wide/32 v4, 0x2000000

    cmp-long v4, v2, v4

    if-ltz v4, :cond_2

    const-wide/16 v4, 0x1e00

    add-long/2addr v4, v2

    const-wide/32 v6, 0x2040000

    cmp-long v4, v4, v6

    if-gtz v4, :cond_2

    .line 96
    const-wide/32 v4, 0x203988c

    invoke-direct {p0, v4, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    .line 97
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->word([BI)J

    move-result-wide v4

    const-wide/16 v6, 0x1850

    add-long/2addr v6, v2

    cmp-long v0, v4, v6

    if-nez v0, :cond_1

    .line 98
    const-wide/16 v4, 0x296

    add-long/2addr v2, v4

    const/4 v0, 0x2

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->half([BI)I

    move-result v0

    return v0

    .line 97
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Clover Bag layout changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Waiting for Clover save data"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isFemale()Z
    .locals 1

    .line 91
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->female:Z

    return v0
.end method

.method public monomythRegisteredItems()[I
    .locals 1

    .line 89
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomyth()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->registeredItems()[I

    move-result-object v0

    return-object v0
.end method

.method public nativeUnboundSupported()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->game:Ljava/lang/String;

    const-string v1, "pokemon_unbound"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundTables()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMenuLayout:Ljava/lang/Boolean;

    if-nez v0, :cond_4

    .line 103
    const-wide/32 v2, 0x8a36585    # 7.1603E-316

    const/16 v0, 0x11

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v2

    const-wide/32 v3, 0x88770c8

    const/16 v5, 0xe

    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bytes(JI)[B

    move-result-object v3

    .line 104
    new-array v4, v0, [B

    fill-array-data v4, :array_0

    invoke-static {v2, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    new-array v4, v5, [B

    fill-array-data v4, :array_1

    .line 105
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v6

    goto :goto_0

    :cond_1
    move v4, v1

    .line 106
    :goto_0
    new-array v0, v0, [B

    fill-array-data v0, :array_2

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_2

    new-array v0, v5, [B

    fill-array-data v0, :array_3

    .line 107
    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_2

    move v1, v6

    goto :goto_1

    :cond_2
    nop

    .line 108
    :goto_1
    if-nez v4, :cond_3

    if-eqz v1, :cond_4

    :cond_3
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMenuLayout:Ljava/lang/Boolean;

    .line 109
    :cond_4
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->unboundMenuLayout:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 101
    :cond_5
    :goto_2
    return v1

    nop

    :array_0
    .array-data 1
        -0x43t
        -0x20t
        -0x27t
        -0x2bt
        -0x1at
        0x0t
        -0x44t
        -0x1dt
        -0x28t
        -0x13t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data

    nop

    :array_1
    .array-data 1
        -0x34t
        -0x27t
        -0x1ct
        -0x27t
        -0x20t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        -0x43t
        -0x1dt
        -0x1at
        -0x1ct
        -0x19t
        0x0t
        -0x33t
        -0x2bt
        -0x23t
        -0x1et
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data

    nop

    :array_3
    .array-data 1
        -0x34t
        -0x27t
        -0x1ct
        -0x1dt
        -0x17t
        -0x19t
        -0x19t
        -0x27t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public party()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    :try_start_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->readParty()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverSnapshot(Ljava/util/List;)V

    throw v0
.end method

.method public textboxFrame()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "pokemonTextboxFrame"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->tracker:Landroid/view/View;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
