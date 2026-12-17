.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;
.super Ljava/lang/Object;
.source "KingdomHeartsComAuthoredSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;,
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKingdomHeartsComAuthoredSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KingdomHeartsComAuthoredSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,223:1\n1611#2,9:224\n1863#2:233\n1864#2:235\n1620#2:236\n1557#2:237\n1628#2,3:238\n1863#2,2:241\n1611#2,9:243\n1863#2:252\n1864#2:255\n1620#2:256\n1611#2,9:257\n1863#2:266\n1864#2:269\n1620#2:270\n1611#2,9:271\n1863#2:280\n1864#2:283\n1620#2:284\n1611#2,9:285\n1863#2:294\n1864#2:296\n1620#2:297\n1611#2,9:298\n1863#2:307\n1864#2:309\n1620#2:310\n774#2:311\n865#2,2:312\n1863#2,2:314\n1611#2,9:316\n1863#2:325\n1864#2:327\n1620#2:328\n1611#2,9:329\n1863#2:338\n1864#2:340\n1620#2:341\n1863#2,2:343\n1#3:234\n1#3:253\n1#3:254\n1#3:267\n1#3:268\n1#3:281\n1#3:282\n1#3:295\n1#3:308\n1#3:326\n1#3:339\n1#3:342\n*S KotlinDebug\n*F\n+ 1 KingdomHeartsComAuthoredSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader\n*L\n22#1:224,9\n22#1:233\n22#1:235\n22#1:236\n28#1:237\n28#1:238,3\n31#1:241,2\n45#1:243,9\n45#1:252\n45#1:255\n45#1:256\n50#1:257,9\n50#1:266\n50#1:269\n50#1:270\n58#1:271,9\n58#1:280\n58#1:283\n58#1:284\n62#1:285,9\n62#1:294\n62#1:296\n62#1:297\n69#1:298,9\n69#1:307\n69#1:309\n69#1:310\n109#1:311\n109#1:312,2\n110#1:314,2\n117#1:316,9\n117#1:325\n117#1:327\n117#1:328\n142#1:329,9\n142#1:338\n142#1:340\n142#1:341\n164#1:343,2\n22#1:234\n45#1:254\n50#1:268\n58#1:282\n62#1:295\n69#1:308\n117#1:326\n142#1:339\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0010\u0005\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0005\u0018\u0000 \u001b2\u00020\u0001:\u0003\u0019\u001a\u001bB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007J\u000e\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007H\u0002J\"\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\rH\u0002J\u000c\u0010\u0010\u001a\u00020\u0011*\u00020\u0012H\u0002J\u0014\u0010\u0013\u001a\u00020\u0011*\u00020\r2\u0006\u0010\u0014\u001a\u00020\u0011H\u0002J\u0014\u0010\u0015\u001a\u00020\u0011*\u00020\r2\u0006\u0010\u0014\u001a\u00020\u0011H\u0002J\u0014\u0010\u0016\u001a\u00020\u0017*\u00020\r2\u0006\u0010\u0014\u001a\u00020\u0011H\u0002J\u0014\u0010\u0018\u001a\u00020\u0011*\u00020\r2\u0006\u0010\u0014\u001a\u00020\u0011H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
        "readDoors",
        "decode",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;",
        "gfx",
        "",
        "tiles",
        "palette",
        "u8",
        "",
        "",
        "u16",
        "o",
        "s16",
        "u32",
        "",
        "s32",
        "Part",
        "Decoded",
        "Companion",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Companion;

.field private static final DIMENSIONS:[[Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[[",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final DOOR_CLOSED_TILE_OFFSETS:[I

.field public static final DOOR_ENTRIES_POINTER:J = 0x2034f24L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final DOOR_GFX:[J

.field public static final DOOR_THEME_COUNT:I = 0xe
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DOOR_THEME_SIZE:I = 0x24
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DOOR_THEME_TABLE:J = 0x984b968L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DOOR_TILE_BYTES:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final EWRAM:Lkotlin/ranges/LongRange;

.field public static final MAX_BITMAP_SIDE:I = 0xc0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_PARTS:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_SPAWNS:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_TILE_BYTES:I = 0x3ff0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final ROM:Lkotlin/ranges/LongRange;

.field public static final ROOM_THEME:J = 0x203c594L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPAWN_COUNT:J = 0x2034f78L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPAWN_POINTER:J = 0x203c7b8L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPAWN_SIZE:I = 0x18
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TAG:Ljava/lang/String; = "KhComAuthoredSprites"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TEMPLATE_SIZE:I = 0x28
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Companion;

    .line 212
    const/4 v0, 0x4

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_GFX:[J

    .line 213
    const/16 v1, 0x14

    const/16 v2, 0xc

    const/16 v3, 0x1c

    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_CLOSED_TILE_OFFSETS:[I

    .line 214
    new-instance v1, Lkotlin/ranges/LongRange;

    const-wide/32 v2, 0x2000000

    const-wide/32 v4, 0x203ffff

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    .line 215
    new-instance v1, Lkotlin/ranges/LongRange;

    const-wide/32 v2, 0x8000000

    const-wide/32 v4, 0x9ffffff

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    .line 216
    nop

    .line 217
    const/4 v1, 0x3

    new-array v2, v1, [[Lkotlin/Pair;

    new-array v3, v0, [Lkotlin/Pair;

    const/16 v4, 0x8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    const/16 v5, 0x10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v3, v8

    const/16 v7, 0x20

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x2

    aput-object v9, v3, v10

    const/16 v9, 0x40

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v1

    aput-object v3, v2, v6

    .line 218
    new-array v3, v0, [Lkotlin/Pair;

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v6

    invoke-static {v7, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v8

    invoke-static {v7, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v10

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v1

    aput-object v3, v2, v8

    .line 217
    nop

    .line 219
    new-array v0, v0, [Lkotlin/Pair;

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v0, v6

    invoke-static {v4, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v0, v8

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v0, v10

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v0, v1

    aput-object v0, v2, v10

    .line 217
    nop

    .line 216
    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-void

    :array_0
    .array-data 8
        0x98a94a0
        0x98a94b4
        0x98a94c8
        0x98a948c
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getDIMENSIONS$cp()[[Lkotlin/Pair;
    .locals 1

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-object v0
.end method

.method public static final synthetic access$getDOOR_CLOSED_TILE_OFFSETS$cp()[I
    .locals 1

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_CLOSED_TILE_OFFSETS:[I

    return-object v0
.end method

.method public static final synthetic access$getDOOR_GFX$cp()[J
    .locals 1

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_GFX:[J

    return-object v0
.end method

.method public static final synthetic access$getEWRAM$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getROM$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method private final decode([B[B[B)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    .locals 37
    .param p1, "gfx"    # [B
    .param p2, "tiles"    # [B
    .param p3, "palette"    # [B

    .line 140
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v5

    .line 141
    .local v5, "count":I
    const/4 v6, 0x1

    if-gt v6, v5, :cond_0

    const/16 v7, 0x21

    if-ge v5, v7, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    move v7, v4

    :goto_0
    if-eqz v7, :cond_26

    array-length v7, v1

    mul-int/lit8 v9, v5, 0x6

    add-int/lit8 v9, v9, 0x2

    if-ge v7, v9, :cond_1

    move/from16 v23, v5

    goto/16 :goto_15

    .line 142
    :cond_1
    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 329
    .local v9, "$i$f$mapNotNull":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v7

    .local v11, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 337
    .local v12, "$i$f$mapNotNullTo":I
    move-object v13, v11

    .local v13, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 338
    .local v14, "$i$f$forEach":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_9

    move-object/from16 v16, v15

    check-cast v16, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v16 .. v16}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v16

    .local v16, "element$iv$iv$iv":I
    move/from16 v17, v16

    .local v17, "element$iv$iv":I
    const/16 v18, 0x0

    .line 337
    .local v18, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v19, v17

    .local v19, "i":I
    const/16 v20, 0x0

    .line 143
    .local v20, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$decode$parts$1":I
    mul-int/lit8 v21, v19, 0x6

    add-int/lit8 v4, v21, 0x2

    .line 144
    .local v4, "offset":I
    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v6

    .line 145
    .local v6, "a0":I
    add-int/lit8 v8, v4, 0x2

    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v8

    .line 146
    .local v8, "a1":I
    move/from16 v23, v5

    .end local v5    # "count":I
    .local v23, "count":I
    add-int/lit8 v5, v4, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x3ff

    .line 147
    .local v5, "tile":I
    ushr-int/lit8 v24, v6, 0xe

    const/4 v1, 0x3

    move/from16 v32, v4

    .end local v4    # "offset":I
    .local v32, "offset":I
    and-int/lit8 v4, v24, 0x3

    .line 148
    .local v4, "shape":I
    if-eq v4, v1, :cond_7

    and-int/lit16 v1, v6, 0x2000

    if-eqz v1, :cond_2

    move/from16 v33, v4

    move/from16 v35, v6

    move-object/from16 v34, v7

    goto :goto_4

    .line 149
    :cond_2
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    aget-object v1, v1, v4

    ushr-int/lit8 v25, v8, 0xe

    const/16 v24, 0x3

    and-int/lit8 v24, v25, 0x3

    aget-object v1, v1, v24

    .line 150
    .local v1, "size":Lkotlin/Pair;
    move/from16 v33, v4

    .end local v4    # "shape":I
    .local v33, "shape":I
    and-int/lit16 v4, v8, 0x1ff

    .line 151
    .local v4, "x":I
    move-object/from16 v34, v7

    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v34, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    and-int/lit16 v7, v6, 0xff

    .line 152
    .local v7, "y":I
    move/from16 v35, v6

    .end local v6    # "a0":I
    .local v35, "a0":I
    const/16 v6, 0x100

    if-lt v4, v6, :cond_3

    add-int/lit16 v4, v4, -0x200

    .line 153
    :cond_3
    const/16 v6, 0x80

    if-lt v7, v6, :cond_4

    add-int/lit16 v7, v7, -0x100

    .line 154
    :cond_4
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Ljava/lang/Number;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Number;->intValue()I

    move-result v27

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Ljava/lang/Number;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Number;->intValue()I

    move-result v28

    .line 155
    move-object/from16 v36, v1

    .end local v1    # "size":Lkotlin/Pair;
    .local v36, "size":Lkotlin/Pair;
    and-int/lit16 v1, v8, 0x1000

    if-eqz v1, :cond_5

    const/16 v30, 0x1

    goto :goto_2

    :cond_5
    const/16 v30, 0x0

    :goto_2
    and-int/lit16 v1, v8, 0x2000

    if-eqz v1, :cond_6

    const/16 v31, 0x1

    goto :goto_3

    :cond_6
    const/16 v31, 0x0

    .line 154
    :goto_3
    move-object/from16 v24, v6

    move/from16 v25, v4

    move/from16 v26, v7

    move/from16 v29, v5

    invoke-direct/range {v24 .. v31}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;-><init>(IIIIIZZ)V

    .line 155
    goto :goto_5

    .line 148
    .end local v33    # "shape":I
    .end local v34    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v35    # "a0":I
    .end local v36    # "size":Lkotlin/Pair;
    .local v4, "shape":I
    .restart local v6    # "a0":I
    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_7
    move/from16 v33, v4

    move/from16 v35, v6

    move-object/from16 v34, v7

    .end local v4    # "shape":I
    .end local v6    # "a0":I
    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v33    # "shape":I
    .restart local v34    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v35    # "a0":I
    :goto_4
    const/4 v6, 0x0

    .line 337
    .end local v5    # "tile":I
    .end local v8    # "a1":I
    .end local v19    # "i":I
    .end local v20    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$decode$parts$1":I
    .end local v32    # "offset":I
    .end local v33    # "shape":I
    .end local v35    # "a0":I
    :goto_5
    if-eqz v6, :cond_8

    move-object v1, v6

    .line 339
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 337
    .local v4, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v10, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 338
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v17    # "element$iv$iv":I
    .end local v18    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_8
    move-object/from16 v1, p1

    move/from16 v5, v23

    move-object/from16 v7, v34

    const/4 v4, 0x0

    const/4 v6, 0x1

    .end local v16    # "element$iv$iv$iv":I
    goto/16 :goto_1

    .line 340
    .end local v23    # "count":I
    .end local v34    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v5, "count":I
    .restart local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_9
    move/from16 v23, v5

    move-object/from16 v34, v7

    .line 341
    .end local v5    # "count":I
    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v13    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$forEach":I
    .restart local v23    # "count":I
    .restart local v34    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapNotNullTo":I
    move-object v1, v10

    check-cast v1, Ljava/util/List;

    .line 329
    nop

    .line 142
    .end local v9    # "$i$f$mapNotNull":I
    .end local v34    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .line 157
    .local v1, "parts":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a

    const/4 v4, 0x0

    return-object v4

    .line 158
    :cond_a
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_25

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v6, 0x0

    .line 158
    .local v6, "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$left$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getX()I

    move-result v5

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v6    # "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$left$1":I
    :cond_b
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v7, 0x0

    .line 158
    .local v7, "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$left$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getX()I

    move-result v6

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v7    # "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$left$1":I
    if-le v5, v6, :cond_b

    move v5, v6

    goto :goto_6

    :cond_c
    move v4, v5

    .line 159
    .local v4, "left":I
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .restart local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v7, 0x0

    .line 159
    .local v7, "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$top$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getY()I

    move-result v6

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v7    # "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$top$1":I
    :cond_d
    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .local v7, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v8, 0x0

    .line 159
    .local v8, "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$top$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getY()I

    move-result v7

    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v8    # "$i$a$-minOf-KingdomHeartsComAuthoredSpriteReader$decode$top$1":I
    if-le v6, v7, :cond_d

    move v6, v7

    goto :goto_7

    :cond_e
    move v5, v6

    .line 160
    .local v5, "top":I
    move-object v6, v1

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_23

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .restart local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v8, 0x0

    .line 160
    .local v8, "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$right$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getX()I

    move-result v9

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getWidth()I

    move-result v10

    add-int/2addr v9, v10

    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v8    # "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$right$1":I
    :cond_f
    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .restart local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v8, 0x0

    .line 160
    .restart local v8    # "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$right$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getX()I

    move-result v10

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getWidth()I

    move-result v11

    add-int v7, v10, v11

    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v8    # "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$right$1":I
    if-ge v9, v7, :cond_f

    move v9, v7

    goto :goto_8

    :cond_10
    move v6, v9

    .line 161
    .local v6, "right":I
    move-object v7, v1

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_22

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v9, 0x0

    .line 161
    .local v9, "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$bottom$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getY()I

    move-result v10

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getHeight()I

    move-result v11

    add-int/2addr v10, v11

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v9    # "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$bottom$1":I
    :cond_11
    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .line 342
    .restart local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v9, 0x0

    .line 161
    .restart local v9    # "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$bottom$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getY()I

    move-result v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getHeight()I

    move-result v12

    add-int v8, v11, v12

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v9    # "$i$a$-maxOf-KingdomHeartsComAuthoredSpriteReader$decode$bottom$1":I
    if-ge v10, v8, :cond_11

    move v10, v8

    goto :goto_9

    :cond_12
    move v7, v10

    .line 162
    .local v7, "bottom":I
    sub-int v8, v6, v4

    const/16 v9, 0xc1

    const/4 v10, 0x1

    if-gt v10, v8, :cond_13

    if-ge v8, v9, :cond_13

    const/4 v8, 0x1

    goto :goto_a

    :cond_13
    const/4 v8, 0x0

    :goto_a
    if-eqz v8, :cond_21

    sub-int v8, v7, v5

    const/4 v10, 0x1

    if-gt v10, v8, :cond_14

    if-ge v8, v9, :cond_14

    const/4 v8, 0x1

    goto :goto_b

    :cond_14
    const/4 v8, 0x0

    :goto_b
    if-nez v8, :cond_15

    move-object/from16 v16, v1

    goto/16 :goto_14

    .line 163
    :cond_15
    sub-int v8, v6, v4

    sub-int v9, v7, v5

    mul-int/2addr v8, v9

    new-array v8, v8, [I

    .line 164
    .local v8, "pixels":[I
    move-object v9, v1

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 343
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_20

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;

    .local v13, "part":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    const/4 v14, 0x0

    .line 165
    .local v14, "$i$a$-forEach-KingdomHeartsComAuthoredSpriteReader$decode$1":I
    const/4 v15, 0x0

    move-object/from16 v16, v1

    .end local v1    # "parts":Ljava/util/List;
    .local v15, "py":I
    .local v16, "parts":Ljava/util/List;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getHeight()I

    move-result v1

    :goto_d
    if-ge v15, v1, :cond_1f

    const/16 v17, 0x0

    move/from16 v18, v1

    .local v17, "px":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getWidth()I

    move-result v1

    move-object/from16 v19, v9

    move/from16 v9, v17

    .end local v17    # "px":I
    .local v9, "px":I
    .local v19, "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_e
    if-ge v9, v1, :cond_1e

    .line 166
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getFlipX()Z

    move-result v17

    if-eqz v17, :cond_16

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getWidth()I

    move-result v17

    const/16 v20, 0x1

    add-int/lit8 v17, v17, -0x1

    sub-int v17, v17, v9

    goto :goto_f

    :cond_16
    move/from16 v17, v9

    .line 167
    .local v17, "sx":I
    :goto_f
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getFlipY()Z

    move-result v20

    if-eqz v20, :cond_17

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getHeight()I

    move-result v20

    const/16 v21, 0x1

    add-int/lit8 v20, v20, -0x1

    sub-int v20, v20, v15

    goto :goto_10

    :cond_17
    const/16 v21, 0x1

    move/from16 v20, v15

    .line 168
    .local v20, "sy":I
    :goto_10
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getTile()I

    move-result v22

    div-int/lit8 v24, v20, 0x8

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getWidth()I

    move-result v25

    div-int/lit8 v25, v25, 0x8

    mul-int v24, v24, v25

    add-int v22, v22, v24

    div-int/lit8 v24, v17, 0x8

    add-int v22, v22, v24

    .line 169
    .local v22, "tileNumber":I
    and-int/lit8 v24, v20, 0x7

    mul-int/lit8 v24, v24, 0x8

    and-int/lit8 v25, v17, 0x7

    add-int v24, v24, v25

    .line 170
    .local v24, "pixel":I
    mul-int/lit8 v25, v22, 0x20

    div-int/lit8 v26, v24, 0x2

    move/from16 v27, v1

    add-int v1, v25, v26

    .line 171
    .local v1, "address":I
    if-ltz v1, :cond_18

    move/from16 v25, v10

    .end local v10    # "$i$f$forEach":I
    .local v25, "$i$f$forEach":I
    array-length v10, v2

    if-ge v1, v10, :cond_19

    move/from16 v10, v21

    goto :goto_11

    .end local v25    # "$i$f$forEach":I
    .restart local v10    # "$i$f$forEach":I
    :cond_18
    move/from16 v25, v10

    .end local v10    # "$i$f$forEach":I
    .restart local v25    # "$i$f$forEach":I
    :cond_19
    const/4 v10, 0x0

    :goto_11
    if-eqz v10, :cond_1d

    .line 172
    aget-byte v10, v2, v1

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v10

    .line 173
    .local v10, "packed":I
    and-int/lit8 v26, v24, 0x1

    if-nez v26, :cond_1a

    and-int/lit8 v26, v10, 0xf

    goto :goto_12

    :cond_1a
    ushr-int/lit8 v26, v10, 0x4

    .line 174
    .local v26, "color":I
    :goto_12
    if-eqz v26, :cond_1c

    .line 175
    move/from16 v28, v1

    .end local v1    # "address":I
    .local v28, "address":I
    mul-int/lit8 v1, v26, 0x2

    .line 176
    .local v1, "paletteOffset":I
    add-int/lit8 v2, v1, 0x1

    move/from16 v29, v10

    .end local v10    # "packed":I
    .local v29, "packed":I
    array-length v10, v3

    if-ge v2, v10, :cond_1b

    .line 177
    invoke-direct {v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v2

    .line 178
    .local v2, "value":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getY()I

    move-result v10

    sub-int/2addr v10, v5

    add-int/2addr v10, v15

    sub-int v30, v6, v4

    mul-int v10, v10, v30

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;->getX()I

    move-result v30

    add-int v10, v10, v30

    sub-int/2addr v10, v4

    add-int/2addr v10, v9

    .line 179
    and-int/lit8 v0, v2, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 180
    ushr-int/lit8 v30, v2, 0x5

    move/from16 v31, v1

    .end local v1    # "paletteOffset":I
    .local v31, "paletteOffset":I
    and-int/lit8 v1, v30, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 181
    ushr-int/lit8 v30, v2, 0xa

    move/from16 v32, v2

    .end local v2    # "value":I
    .local v32, "value":I
    and-int/lit8 v2, v30, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 178
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    aput v0, v8, v10

    goto :goto_13

    .line 176
    .end local v31    # "paletteOffset":I
    .end local v32    # "value":I
    .restart local v1    # "paletteOffset":I
    :cond_1b
    move/from16 v31, v1

    .end local v1    # "paletteOffset":I
    .restart local v31    # "paletteOffset":I
    goto :goto_13

    .line 174
    .end local v28    # "address":I
    .end local v29    # "packed":I
    .end local v31    # "paletteOffset":I
    .local v1, "address":I
    .restart local v10    # "packed":I
    :cond_1c
    move/from16 v28, v1

    move/from16 v29, v10

    .end local v1    # "address":I
    .end local v10    # "packed":I
    .restart local v28    # "address":I
    .restart local v29    # "packed":I
    goto :goto_13

    .line 171
    .end local v26    # "color":I
    .end local v28    # "address":I
    .end local v29    # "packed":I
    .restart local v1    # "address":I
    :cond_1d
    move/from16 v28, v1

    .line 165
    .end local v1    # "address":I
    .end local v17    # "sx":I
    .end local v20    # "sy":I
    .end local v22    # "tileNumber":I
    .end local v24    # "pixel":I
    :goto_13
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move/from16 v10, v25

    move/from16 v1, v27

    goto/16 :goto_e

    .end local v25    # "$i$f$forEach":I
    .local v10, "$i$f$forEach":I
    :cond_1e
    move/from16 v25, v10

    const/16 v21, 0x1

    .end local v9    # "px":I
    .end local v10    # "$i$f$forEach":I
    .restart local v25    # "$i$f$forEach":I
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move/from16 v1, v18

    move-object/from16 v9, v19

    goto/16 :goto_d

    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$forEach":I
    .local v9, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$forEach":I
    :cond_1f
    move-object/from16 v19, v9

    move/from16 v25, v10

    const/16 v21, 0x1

    .line 184
    .end local v9    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    .end local v15    # "py":I
    .restart local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v25    # "$i$f$forEach":I
    nop

    .line 343
    .end local v13    # "part":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Part;
    .end local v14    # "$i$a$-forEach-KingdomHeartsComAuthoredSpriteReader$decode$1":I
    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v1, v16

    .end local v12    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_c

    .line 344
    .end local v16    # "parts":Ljava/util/List;
    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$forEach":I
    .local v1, "parts":Ljava/util/List;
    .restart local v9    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$forEach":I
    :cond_20
    move-object/from16 v16, v1

    move-object/from16 v19, v9

    .line 185
    .end local v1    # "parts":Ljava/util/List;
    .end local v9    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    .restart local v16    # "parts":Ljava/util/List;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    sub-int v1, v6, v4

    sub-int v2, v7, v5

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v1, v2, v9}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "createBitmap(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;-><init>(Landroid/graphics/Bitmap;II)V

    return-object v0

    .line 162
    .end local v8    # "pixels":[I
    .end local v16    # "parts":Ljava/util/List;
    .restart local v1    # "parts":Ljava/util/List;
    :cond_21
    move-object/from16 v16, v1

    .end local v1    # "parts":Ljava/util/List;
    .restart local v16    # "parts":Ljava/util/List;
    :goto_14
    const/4 v0, 0x0

    return-object v0

    .line 161
    .end local v7    # "bottom":I
    .end local v16    # "parts":Ljava/util/List;
    .restart local v1    # "parts":Ljava/util/List;
    :cond_22
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 160
    .end local v6    # "right":I
    :cond_23
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 159
    .end local v5    # "top":I
    :cond_24
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 158
    .end local v4    # "left":I
    :cond_25
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 141
    .end local v1    # "parts":Ljava/util/List;
    .end local v23    # "count":I
    .local v5, "count":I
    :cond_26
    move/from16 v23, v5

    .end local v5    # "count":I
    .restart local v23    # "count":I
    :goto_15
    const/4 v0, 0x0

    return-object v0
.end method

.method private final readDoors()Ljava/util/List;
    .locals 47
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;"
        }
    .end annotation

    .line 100
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v2, 0x2

    new-array v2, v2, [Lkotlin/Pair;

    const-wide/32 v3, 0x2034f24

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v2, v6

    const-wide/32 v7, 0x203c594

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v5, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v2, v7

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-wide/16 v8, 0xf0

    invoke-virtual {v1, v2, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 101
    .local v1, "roots":Ljava/util/Map;
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-eqz v2, :cond_14

    invoke-direct {v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v2

    .line 102
    .local v2, "entryPointer":J
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    invoke-virtual {v8}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v9

    invoke-virtual {v8}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v11

    cmp-long v8, v2, v11

    if-gtz v8, :cond_0

    cmp-long v8, v9, v2

    if-gtz v8, :cond_0

    move v8, v7

    goto :goto_0

    :cond_0
    move v8, v6

    :goto_0
    if-nez v8, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 103
    :cond_1
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v9, 0x20

    invoke-virtual {v8, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-nez v8, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 104
    .local v8, "entries":[B
    :cond_2
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_13

    invoke-static {v5}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v5

    if-eqz v5, :cond_13

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v5

    .line 105
    .local v5, "theme":I
    if-ltz v5, :cond_3

    const/16 v10, 0xe

    if-ge v5, v10, :cond_3

    move v10, v7

    goto :goto_1

    :cond_3
    move v10, v6

    :goto_1
    if-nez v10, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 106
    :cond_4
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v11, v5, 0x24

    int-to-long v11, v11

    const-wide/32 v13, 0x984b968

    add-long/2addr v11, v13

    const/16 v13, 0x24

    invoke-virtual {v10, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    if-nez v10, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 107
    .local v10, "table":[B
    :cond_5
    invoke-direct {v0, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v11

    .line 108
    .local v11, "palettePointer":J
    new-array v13, v7, [Lkotlin/Pair;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v14, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v13, v6

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 109
    .local v9, "requests":Ljava/util/List;
    invoke-static {v6, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 311
    .local v14, "$i$f$filter":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v13

    .local v16, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 312
    .local v17, "$i$f$filterTo":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_2
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    const/16 v20, 0x8

    if-eqz v19, :cond_8

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v21, v6

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->intValue()I

    move-result v21

    .local v21, "it":I
    const/16 v22, 0x0

    .line 109
    .local v22, "$i$a$-filter-KingdomHeartsComAuthoredSpriteReader$readDoors$enabled$1":I
    mul-int/lit8 v4, v21, 0x8

    invoke-direct {v0, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v4

    and-int/2addr v4, v7

    if-eqz v4, :cond_6

    mul-int/lit8 v4, v21, 0x8

    invoke-direct {v0, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x8

    if-nez v4, :cond_6

    move v4, v7

    goto :goto_3

    :cond_6
    const/4 v4, 0x0

    .line 312
    .end local v21    # "it":I
    .end local v22    # "$i$a$-filter-KingdomHeartsComAuthoredSpriteReader$readDoors$enabled$1":I
    :goto_3
    if-eqz v4, :cond_7

    invoke-interface {v15, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7
    const/4 v4, 0x4

    const/4 v6, 0x0

    goto :goto_2

    .line 313
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$filterTo":I
    move-object v4, v15

    check-cast v4, Ljava/util/List;

    .line 311
    nop

    .line 109
    .end local v13    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$filter":I
    nop

    .line 110
    .local v4, "enabled":Ljava/util/List;
    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 314
    .local v13, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v16

    .local v16, "index":I
    const/16 v17, 0x0

    .line 111
    .local v17, "$i$a$-forEach-KingdomHeartsComAuthoredSpriteReader$readDoors$1":I
    mul-int/lit8 v18, v16, 0x8

    add-int/lit8 v18, v18, 0x6

    aget-byte v7, v8, v18

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v7

    .line 112
    .local v7, "direction":I
    move-object/from16 v18, v1

    .end local v1    # "roots":Ljava/util/Map;
    .local v18, "roots":Ljava/util/Map;
    move-object v1, v9

    check-cast v1, Ljava/util/Collection;

    sget-object v22, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_GFX:[J

    aget-wide v24, v22, v7

    move-wide/from16 v26, v2

    .end local v2    # "entryPointer":J
    .local v26, "entryPointer":J
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 113
    move-object v1, v9

    check-cast v1, Ljava/util/Collection;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_CLOSED_TILE_OFFSETS:[I

    aget v2, v2, v7

    invoke-direct {v0, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x400

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 114
    nop

    .line 314
    .end local v7    # "direction":I
    .end local v16    # "index":I
    .end local v17    # "$i$a$-forEach-KingdomHeartsComAuthoredSpriteReader$readDoors$1":I
    move-object/from16 v1, v18

    move-wide/from16 v2, v26

    const/4 v7, 0x1

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 315
    .end local v18    # "roots":Ljava/util/Map;
    .end local v26    # "entryPointer":J
    .restart local v1    # "roots":Ljava/util/Map;
    .restart local v2    # "entryPointer":J
    :cond_9
    move-object/from16 v18, v1

    move-wide/from16 v26, v2

    .line 115
    .end local v1    # "roots":Ljava/util/Map;
    .end local v2    # "entryPointer":J
    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    .restart local v18    # "roots":Ljava/util/Map;
    .restart local v26    # "entryPointer":J
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object v2, v9

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    const-wide/16 v6, 0x190

    invoke-virtual {v1, v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 116
    .local v1, "reads":Ljava/util/Map;
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-nez v2, :cond_a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 117
    .local v2, "palette":[B
    :cond_a
    move-object v3, v4

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 316
    .local v6, "$i$f$mapNotNull":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v3

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 324
    .local v14, "$i$f$mapNotNullTo":I
    move-object v15, v13

    .local v15, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 325
    .local v16, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_12

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v22, v20

    .local v22, "element$iv$iv":Ljava/lang/Object;
    const/16 v24, 0x0

    .line 324
    .local v24, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v25, v22

    check-cast v25, Ljava/lang/Number;

    move-object/from16 v28, v3

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v28, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->intValue()I

    move-result v3

    .local v3, "index":I
    const/16 v25, 0x0

    .line 118
    .local v25, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$readDoors$2":I
    mul-int/lit8 v29, v3, 0x8

    .line 119
    .local v29, "offset":I
    add-int/lit8 v30, v29, 0x6

    move-object/from16 v31, v4

    .end local v4    # "enabled":Ljava/util/List;
    .local v31, "enabled":Ljava/util/List;
    aget-byte v4, v8, v30

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v4

    .line 120
    .local v4, "direction":I
    if-ltz v4, :cond_b

    move/from16 v30, v5

    const/4 v5, 0x4

    .end local v5    # "theme":I
    .local v30, "theme":I
    if-ge v4, v5, :cond_c

    const/16 v23, 0x1

    goto :goto_6

    .end local v30    # "theme":I
    .restart local v5    # "theme":I
    :cond_b
    move/from16 v30, v5

    const/4 v5, 0x4

    .end local v5    # "theme":I
    .restart local v30    # "theme":I
    :cond_c
    const/16 v23, 0x0

    :goto_6
    const/16 v32, 0x0

    if-nez v23, :cond_d

    move-object/from16 v33, v1

    move-object/from16 v36, v2

    move/from16 v34, v6

    goto/16 :goto_8

    .line 121
    :cond_d
    sget-object v23, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_GFX:[J

    aget-wide v33, v23, v4

    invoke-static/range {v33 .. v34}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-nez v5, :cond_e

    move-object/from16 v33, v1

    move-object/from16 v36, v2

    move/from16 v34, v6

    goto/16 :goto_8

    .line 122
    .local v5, "gfx":[B
    :cond_e
    sget-object v33, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->DOOR_CLOSED_TILE_OFFSETS:[I

    move/from16 v34, v6

    .end local v6    # "$i$f$mapNotNull":I
    .local v34, "$i$f$mapNotNull":I
    aget v6, v33, v4

    invoke-direct {v0, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v35

    invoke-static/range {v35 .. v36}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-nez v6, :cond_f

    move-object/from16 v33, v1

    move-object/from16 v36, v2

    goto :goto_8

    .line 123
    .local v6, "tiles":[B
    :cond_f
    invoke-direct {v0, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->decode([B[B[B)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    move-result-object v33

    if-nez v33, :cond_10

    move-object/from16 v33, v1

    move-object/from16 v36, v2

    goto :goto_8

    :cond_10
    move-object/from16 v32, v33

    .line 124
    .local v32, "decoded":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    move-object/from16 v33, v1

    .end local v1    # "reads":Ljava/util/Map;
    .local v33, "reads":Ljava/util/Map;
    add-int/lit8 v1, v29, 0x2

    invoke-direct {v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v1

    int-to-float v1, v1

    const/high16 v35, 0x42000000    # 32.0f

    mul-float v1, v1, v35

    const/high16 v35, 0x41800000    # 16.0f

    add-float v1, v1, v35

    .line 125
    .local v1, "anchorX":F
    move-object/from16 v36, v2

    .end local v2    # "palette":[B
    .local v36, "palette":[B
    add-int/lit8 v2, v29, 0x4

    invoke-direct {v0, v8, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v35

    sparse-switch v4, :sswitch_data_0

    const/high16 v35, 0x40c00000    # 6.0f

    goto :goto_7

    :sswitch_0
    const/high16 v35, 0x41200000    # 10.0f

    :goto_7
    add-float v2, v2, v35

    .line 126
    .local v2, "anchorY":F
    new-instance v35, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .line 127
    add-int/lit16 v0, v3, 0x7d0

    .line 128
    move/from16 v46, v4

    .end local v4    # "direction":I
    .local v46, "direction":I
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getLeft()I

    move-result v4

    int-to-float v4, v4

    add-float v39, v1, v4

    .line 129
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getTop()I

    move-result v4

    int-to-float v4, v4

    add-float v40, v2, v4

    .line 130
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v41

    .line 131
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v42

    .line 132
    add-int/lit8 v43, v3, 0x20

    .line 133
    nop

    .line 134
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v45

    .line 126
    const/16 v44, 0x0

    move-object/from16 v37, v35

    move/from16 v38, v0

    invoke-direct/range {v37 .. v45}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;-><init>(IFFIIIZLandroid/graphics/Bitmap;)V

    .line 135
    move-object/from16 v32, v35

    .line 324
    .end local v1    # "anchorX":F
    .end local v2    # "anchorY":F
    .end local v3    # "index":I
    .end local v5    # "gfx":[B
    .end local v6    # "tiles":[B
    .end local v25    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$readDoors$2":I
    .end local v29    # "offset":I
    .end local v32    # "decoded":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    .end local v46    # "direction":I
    :goto_8
    if-eqz v32, :cond_11

    move-object/from16 v0, v32

    .line 326
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 324
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 325
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v22    # "element$iv$iv":Ljava/lang/Object;
    .end local v24    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_11
    move-object/from16 v0, p0

    move-object/from16 v3, v28

    move/from16 v5, v30

    move-object/from16 v4, v31

    move-object/from16 v1, v33

    move/from16 v6, v34

    move-object/from16 v2, v36

    .end local v20    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_5

    .line 327
    .end local v28    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v30    # "theme":I
    .end local v31    # "enabled":Ljava/util/List;
    .end local v33    # "reads":Ljava/util/Map;
    .end local v34    # "$i$f$mapNotNull":I
    .end local v36    # "palette":[B
    .local v1, "reads":Ljava/util/Map;
    .local v2, "palette":[B
    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v4, "enabled":Ljava/util/List;
    .local v5, "theme":I
    .local v6, "$i$f$mapNotNull":I
    :cond_12
    nop

    .line 328
    .end local v15    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$forEach":I
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapNotNullTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 316
    nop

    .line 117
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNull":I
    return-object v0

    .line 104
    .end local v4    # "enabled":Ljava/util/List;
    .end local v5    # "theme":I
    .end local v9    # "requests":Ljava/util/List;
    .end local v10    # "table":[B
    .end local v11    # "palettePointer":J
    .end local v18    # "roots":Ljava/util/Map;
    .end local v26    # "entryPointer":J
    .local v1, "roots":Ljava/util/Map;
    .local v2, "entryPointer":J
    :cond_13
    move-object/from16 v18, v1

    move-wide/from16 v26, v2

    .end local v1    # "roots":Ljava/util/Map;
    .end local v2    # "entryPointer":J
    .restart local v18    # "roots":Ljava/util/Map;
    .restart local v26    # "entryPointer":J
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 101
    .end local v8    # "entries":[B
    .end local v18    # "roots":Ljava/util/Map;
    .end local v26    # "entryPointer":J
    .restart local v1    # "roots":Ljava/util/Map;
    :cond_14
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x3 -> :sswitch_0
    .end sparse-switch
.end method

.method private final s16([BI)I
    .locals 1
    .param p1, "$this$s16"    # [B
    .param p2, "o"    # I

    .line 192
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v0

    int-to-short v0, v0

    return v0
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "$this$s32"    # [B
    .param p2, "o"    # I

    .line 194
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "o"    # I

    .line 191
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "o"    # I

    .line 193
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 190
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final read()Ljava/util/List;
    .locals 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;"
        }
    .end annotation

    .line 15
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v2, 0x2

    new-array v3, v2, [Lkotlin/Pair;

    const-wide/32 v4, 0x2034f78

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-wide/32 v8, 0x203c7b8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v8, 0x4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    aput-object v10, v3, v5

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-wide/16 v10, 0xdc

    invoke-virtual {v1, v3, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 16
    .local v1, "roots":Ljava/util/Map;
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_39

    invoke-static {v3}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v3

    if-eqz v3, :cond_39

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u8(B)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    .line 17
    .local v3, "count":I
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-eqz v6, :cond_38

    invoke-direct {v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v10

    .line 18
    .local v10, "spawnPointer":J
    invoke-static {v4}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v6

    invoke-static {v10, v11, v6}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v6

    const-string v12, "toString(...)"

    invoke-static {v6, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "root count="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " pointer="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v12, "KhComAuthoredSprites"

    invoke-static {v12, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    if-eqz v3, :cond_37

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    invoke-virtual {v6}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v13

    invoke-virtual {v6}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v15

    cmp-long v6, v10, v15

    if-gtz v6, :cond_0

    cmp-long v6, v13, v10

    if-gtz v6, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    move v6, v7

    :goto_0
    if-nez v6, :cond_1

    move-object/from16 v21, v1

    move/from16 v24, v3

    move-wide/from16 v43, v10

    goto/16 :goto_1f

    .line 20
    :cond_1
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v13, v3, 0x18

    invoke-virtual {v6, v10, v11, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-nez v6, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 22
    .local v6, "spawns":[B
    :cond_2
    invoke-static {v7, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 224
    .local v14, "$i$f$mapNotNull":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v13

    .local v16, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 232
    .local v17, "$i$f$mapNotNullTo":I
    move-object/from16 v18, v16

    .local v18, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 233
    .local v19, "$i$f$forEach":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_1
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    const/16 v22, 0x0

    if-eqz v21, :cond_7

    move-object/from16 v21, v20

    check-cast v21, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v21 .. v21}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v21

    .local v21, "element$iv$iv$iv":I
    move/from16 v23, v21

    .local v23, "element$iv$iv":I
    const/16 v24, 0x0

    .line 232
    .local v24, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v25, v23

    .local v25, "index":I
    const/16 v26, 0x0

    .line 23
    .local v26, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$templates$1":I
    mul-int/lit8 v2, v25, 0x18

    .line 24
    .local v2, "offset":I
    invoke-direct {v0, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v28

    .line 25
    .local v28, "flags":I
    add-int/lit8 v5, v2, 0x14

    invoke-direct {v0, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v30

    .line 26
    .local v30, "pointer":J
    and-int/lit8 v5, v28, 0x1

    if-nez v5, :cond_5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v5}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v32

    invoke-virtual {v5}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v34

    cmp-long v5, v30, v34

    if-gtz v5, :cond_3

    cmp-long v5, v32, v30

    if-gtz v5, :cond_3

    const/4 v5, 0x1

    goto :goto_2

    :cond_3
    move v5, v7

    :goto_2
    if-nez v5, :cond_4

    goto :goto_3

    :cond_4
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v22

    .line 232
    .end local v2    # "offset":I
    .end local v25    # "index":I
    .end local v26    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$templates$1":I
    .end local v28    # "flags":I
    .end local v30    # "pointer":J
    :cond_5
    :goto_3
    if-eqz v22, :cond_6

    move-object/from16 v2, v22

    .line 234
    .local v2, "it$iv$iv":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 232
    .local v4, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v15, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 233
    .end local v2    # "it$iv$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v23    # "element$iv$iv":I
    .end local v24    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_6
    const/4 v2, 0x2

    const/16 v4, 0x10

    const/4 v5, 0x1

    .end local v21    # "element$iv$iv$iv":I
    goto :goto_1

    .line 235
    :cond_7
    nop

    .line 236
    .end local v18    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    nop

    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$mapNotNullTo":I
    move-object v2, v15

    check-cast v2, Ljava/util/List;

    .line 224
    nop

    .line 22
    .end local v13    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapNotNull":I
    nop

    .line 28
    .local v2, "templates":Ljava/util/List;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 237
    .local v13, "$i$f$map":I
    new-instance v14, Ljava/util/ArrayList;

    const/16 v15, 0xa

    invoke-static {v5, v15}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v14, v8}, Ljava/util/ArrayList;-><init>(I)V

    move-object v8, v14

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v5

    .local v14, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 238
    .local v17, "$i$f$mapTo":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_4
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_8

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 239
    .local v19, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lkotlin/Pair;

    .local v20, "it":Lkotlin/Pair;
    const/16 v21, 0x0

    .line 28
    .local v21, "$i$a$-map-KingdomHeartsComAuthoredSpriteReader$read$templateReads$1":I
    invoke-virtual/range {v20 .. v20}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v15

    const/16 v24, 0x28

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v15, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    .line 239
    .end local v20    # "it":Lkotlin/Pair;
    .end local v21    # "$i$a$-map-KingdomHeartsComAuthoredSpriteReader$read$templateReads$1":I
    invoke-interface {v8, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x0

    const/16 v15, 0xa

    goto :goto_4

    .line 240
    .end local v19    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$mapTo":I
    move-object v7, v8

    check-cast v7, Ljava/util/List;

    .line 237
    nop

    .line 28
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$map":I
    const-wide/16 v13, 0x12c

    invoke-virtual {v4, v7, v13, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v4

    .line 29
    .local v4, "templateReads":Ljava/util/Map;
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "spawns="

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " templates="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 31
    .local v5, "resourceRequests":Ljava/util/ArrayList;
    move-object v7, v2

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 241
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_5
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_13

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object/from16 v17, v14

    check-cast v17, Lkotlin/Pair;

    const/16 v20, 0x0

    .line 31
    .local v20, "$i$a$-forEach-KingdomHeartsComAuthoredSpriteReader$read$1":I
    invoke-virtual/range {v17 .. v17}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->longValue()J

    move-result-wide v30

    .line 32
    .restart local v30    # "pointer":J
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    if-nez v13, :cond_9

    move-object/from16 v21, v1

    move/from16 v24, v3

    move-object/from16 v26, v7

    move/from16 v28, v8

    goto/16 :goto_c

    .line 33
    .local v13, "data":[B
    :cond_9
    move-object/from16 v21, v1

    const/4 v1, 0x0

    .end local v1    # "roots":Ljava/util/Map;
    .local v21, "roots":Ljava/util/Map;
    invoke-direct {v0, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v33

    .line 34
    .local v33, "palette":J
    const/4 v1, 0x4

    invoke-direct {v0, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v35

    .line 35
    .local v35, "tiles":J
    const/16 v1, 0x8

    invoke-direct {v0, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v1

    .line 36
    .local v1, "tileSize":I
    move/from16 v24, v3

    const/16 v3, 0xc

    .end local v3    # "count":I
    .local v24, "count":I
    invoke-direct {v0, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v37

    .line 37
    .local v37, "gfxTable":J
    const/16 v3, 0x10

    invoke-direct {v0, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v39

    .line 38
    .local v39, "anims":J
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v41

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v43

    cmp-long v3, v33, v43

    if-gtz v3, :cond_a

    cmp-long v3, v41, v33

    if-gtz v3, :cond_a

    const/4 v3, 0x1

    goto :goto_6

    :cond_a
    const/4 v3, 0x0

    :goto_6
    if-eqz v3, :cond_b

    move-object v3, v5

    check-cast v3, Ljava/util/Collection;

    move-object/from16 v26, v7

    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v26, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-static/range {v33 .. v34}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v17, 0x20

    move/from16 v28, v8

    .end local v8    # "$i$f$forEach":I
    .local v28, "$i$f$forEach":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .end local v26    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v28    # "$i$f$forEach":I
    .restart local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v8    # "$i$f$forEach":I
    :cond_b
    move-object/from16 v26, v7

    move/from16 v28, v8

    .line 39
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    .restart local v26    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v28    # "$i$f$forEach":I
    :goto_7
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v7

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v41

    cmp-long v3, v35, v41

    if-gtz v3, :cond_c

    cmp-long v3, v7, v35

    if-gtz v3, :cond_c

    const/4 v3, 0x1

    goto :goto_8

    :cond_c
    const/4 v3, 0x0

    :goto_8
    if-eqz v3, :cond_e

    const/4 v3, 0x1

    if-gt v3, v1, :cond_d

    const/16 v3, 0x3ff1

    if-ge v1, v3, :cond_d

    const/4 v3, 0x1

    goto :goto_9

    :cond_d
    const/4 v3, 0x0

    :goto_9
    if-eqz v3, :cond_e

    move-object v3, v5

    check-cast v3, Ljava/util/Collection;

    invoke-static/range {v35 .. v36}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 40
    :cond_e
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v7

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v41

    cmp-long v3, v37, v41

    if-gtz v3, :cond_f

    cmp-long v3, v7, v37

    if-gtz v3, :cond_f

    const/4 v3, 0x1

    goto :goto_a

    :cond_f
    const/4 v3, 0x0

    :goto_a
    if-eqz v3, :cond_10

    move-object v3, v5

    check-cast v3, Ljava/util/Collection;

    invoke-static/range {v37 .. v38}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 41
    :cond_10
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v7

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v41

    cmp-long v3, v39, v41

    if-gtz v3, :cond_11

    cmp-long v3, v7, v39

    if-gtz v3, :cond_11

    const/4 v3, 0x1

    goto :goto_b

    :cond_11
    const/4 v3, 0x0

    :goto_b
    if-eqz v3, :cond_12

    move-object v3, v5

    check-cast v3, Ljava/util/Collection;

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 42
    .end local v1    # "tileSize":I
    .end local v13    # "data":[B
    .end local v33    # "palette":J
    .end local v35    # "tiles":J
    .end local v37    # "gfxTable":J
    .end local v39    # "anims":J
    :cond_12
    nop

    .line 241
    .end local v20    # "$i$a$-forEach-KingdomHeartsComAuthoredSpriteReader$read$1":I
    .end local v30    # "pointer":J
    :goto_c
    move-object/from16 v1, v21

    move/from16 v3, v24

    move-object/from16 v7, v26

    move/from16 v8, v28

    const-wide/16 v13, 0x12c

    .end local v14    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_5

    .line 242
    .end local v21    # "roots":Ljava/util/Map;
    .end local v24    # "count":I
    .end local v26    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v28    # "$i$f$forEach":I
    .local v1, "roots":Ljava/util/Map;
    .restart local v3    # "count":I
    .restart local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v8    # "$i$f$forEach":I
    :cond_13
    move-object/from16 v21, v1

    move/from16 v24, v3

    move-object/from16 v26, v7

    move/from16 v28, v8

    .line 43
    .end local v1    # "roots":Ljava/util/Map;
    .end local v3    # "count":I
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    .restart local v21    # "roots":Ljava/util/Map;
    .restart local v24    # "count":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object v3, v5

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    const-wide/16 v7, 0x1f4

    invoke-virtual {v1, v3, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 45
    .local v1, "resources":Ljava/util/Map;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 243
    .local v7, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v3

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 251
    .local v14, "$i$f$mapNotNullTo":I
    move-object v15, v13

    .local v15, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 252
    .local v20, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_d
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-eqz v28, :cond_1a

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    .local v28, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v30, v28

    .local v30, "element$iv$iv":Ljava/lang/Object;
    const/16 v31, 0x0

    .line 251
    .local v31, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v33, v30

    check-cast v33, Lkotlin/Pair;

    const/16 v34, 0x0

    .line 45
    .local v34, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1":I
    invoke-virtual/range {v33 .. v33}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v33

    check-cast v33, Ljava/lang/Number;

    invoke-virtual/range {v33 .. v33}, Ljava/lang/Number;->longValue()J

    move-result-wide v35

    .line 46
    .local v35, "pointer":J
    move-object/from16 v33, v3

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v33, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-static/range {v35 .. v36}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-nez v3, :cond_14

    move-object/from16 v37, v5

    move-object/from16 v3, v22

    const/16 v23, 0xa

    goto :goto_11

    .line 47
    .local v3, "template":[B
    :cond_14
    move-object/from16 v37, v5

    const/16 v5, 0x10

    .end local v5    # "resourceRequests":Ljava/util/ArrayList;
    .local v37, "resourceRequests":Ljava/util/ArrayList;
    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v38

    invoke-static/range {v38 .. v39}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_18

    move-object/from16 v38, v3

    const/4 v3, 0x0

    .end local v3    # "template":[B
    .local v38, "template":[B
    invoke-direct {v0, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v39

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v39

    .line 253
    .local v39, "it":J
    const/4 v5, 0x0

    .line 47
    .local v5, "$i$a$-takeIf-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1$1":I
    sget-object v41, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v41 .. v41}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v42

    invoke-virtual/range {v41 .. v41}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v44

    cmp-long v41, v39, v44

    if-gtz v41, :cond_15

    cmp-long v41, v42, v39

    if-gtz v41, :cond_15

    const/4 v5, 0x1

    goto :goto_e

    :cond_15
    const/4 v5, 0x0

    .end local v5    # "$i$a$-takeIf-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1$1":I
    .end local v39    # "it":J
    :goto_e
    if-eqz v5, :cond_16

    goto :goto_f

    :cond_16
    move-object/from16 v3, v22

    :goto_f
    if-eqz v3, :cond_17

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v39

    .line 253
    .restart local v39    # "it":J
    const/4 v3, 0x0

    .line 47
    .local v3, "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1$2":I
    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move/from16 v41, v3

    const/16 v23, 0xa

    .end local v3    # "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1$2":I
    .local v41, "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1$2":I
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .end local v39    # "it":J
    .end local v41    # "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1$2":I
    goto :goto_11

    :cond_17
    const/16 v23, 0xa

    goto :goto_10

    .end local v38    # "template":[B
    .local v3, "template":[B
    :cond_18
    move-object/from16 v38, v3

    const/16 v23, 0xa

    .end local v3    # "template":[B
    .restart local v38    # "template":[B
    :goto_10
    move-object/from16 v3, v22

    .line 251
    .end local v34    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$animRequests$1":I
    .end local v35    # "pointer":J
    .end local v38    # "template":[B
    :goto_11
    if-eqz v3, :cond_19

    .line 254
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 251
    .local v5, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 252
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v5    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v30    # "element$iv$iv":Ljava/lang/Object;
    .end local v31    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_19
    move-object/from16 v3, v33

    move-object/from16 v5, v37

    .end local v28    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_d

    .line 255
    .end local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v37    # "resourceRequests":Ljava/util/ArrayList;
    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v5, "resourceRequests":Ljava/util/ArrayList;
    :cond_1a
    move-object/from16 v33, v3

    move-object/from16 v37, v5

    .line 256
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "resourceRequests":Ljava/util/ArrayList;
    .end local v15    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$forEach":I
    .restart local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v37    # "resourceRequests":Ljava/util/ArrayList;
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapNotNullTo":I
    move-object v3, v8

    check-cast v3, Ljava/util/List;

    .line 243
    nop

    .end local v7    # "$i$f$mapNotNull":I
    .end local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v3, Ljava/lang/Iterable;

    .line 48
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 45
    nop

    .line 49
    .local v3, "animRequests":Ljava/util/List;
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v7, 0x12c

    invoke-virtual {v5, v3, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v5

    .line 50
    .local v5, "animReads":Ljava/util/Map;
    move-object v7, v2

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 257
    .local v8, "$i$f$mapNotNull":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .local v13, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v7

    .local v14, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 265
    .local v15, "$i$f$mapNotNullTo":I
    move-object/from16 v20, v14

    .local v20, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 266
    .local v23, "$i$f$forEach":I
    invoke-interface/range {v20 .. v20}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_12
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    const-wide/16 v30, 0x4

    move-object/from16 v33, v3

    .end local v3    # "animRequests":Ljava/util/List;
    .local v33, "animRequests":Ljava/util/List;
    if-eqz v28, :cond_22

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    .restart local v28    # "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v34, v28

    .local v34, "element$iv$iv":Ljava/lang/Object;
    const/16 v35, 0x0

    .line 265
    .local v35, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v36, v34

    check-cast v36, Lkotlin/Pair;

    const/16 v38, 0x0

    .line 50
    .local v38, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$gfxPointerRequests$1":I
    invoke-virtual/range {v36 .. v36}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Ljava/lang/Number;

    invoke-virtual/range {v36 .. v36}, Ljava/lang/Number;->longValue()J

    move-result-wide v39

    .line 51
    .local v39, "pointer":J
    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-nez v3, :cond_1b

    move-object/from16 v41, v7

    move/from16 v42, v8

    move-wide/from16 v43, v10

    move-object/from16 v3, v22

    goto/16 :goto_15

    .line 52
    .local v3, "template":[B
    :cond_1b
    move-object/from16 v41, v7

    const/16 v7, 0x10

    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v41, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-direct {v0, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v42

    invoke-static/range {v42 .. v43}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-eqz v7, :cond_20

    move/from16 v42, v8

    const/4 v8, 0x0

    .end local v8    # "$i$f$mapNotNull":I
    .local v42, "$i$f$mapNotNull":I
    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v43

    move-wide/from16 v7, v43

    .line 53
    .local v7, "animPointer":J
    move-wide/from16 v43, v10

    .end local v10    # "spawnPointer":J
    .local v43, "spawnPointer":J
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    if-eqz v10, :cond_1f

    const/4 v11, 0x6

    invoke-direct {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v10

    .line 54
    .local v10, "gfxIndex":I
    const/16 v11, 0xc

    invoke-direct {v0, v3, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    .line 55
    .local v45, "table":J
    move-wide/from16 v47, v7

    .end local v7    # "animPointer":J
    .local v47, "animPointer":J
    int-to-long v7, v10

    mul-long v7, v7, v30

    add-long v7, v45, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v30

    .line 267
    .local v30, "it":J
    const/4 v8, 0x0

    .line 55
    .local v8, "$i$a$-takeIf-KingdomHeartsComAuthoredSpriteReader$read$gfxPointerRequests$1$1":I
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v11}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v49

    invoke-virtual {v11}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v51

    cmp-long v11, v30, v51

    if-gtz v11, :cond_1c

    cmp-long v11, v49, v30

    if-gtz v11, :cond_1c

    const/4 v8, 0x1

    goto :goto_13

    :cond_1c
    const/4 v8, 0x0

    .end local v8    # "$i$a$-takeIf-KingdomHeartsComAuthoredSpriteReader$read$gfxPointerRequests$1$1":I
    .end local v30    # "it":J
    :goto_13
    if-eqz v8, :cond_1d

    goto :goto_14

    :cond_1d
    move-object/from16 v7, v22

    :goto_14
    if-eqz v7, :cond_1e

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 267
    .local v7, "it":J
    const/4 v11, 0x0

    .line 55
    .local v11, "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$gfxPointerRequests$1$2":I
    move-object/from16 v36, v3

    .end local v3    # "template":[B
    .local v36, "template":[B
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .end local v7    # "it":J
    .end local v11    # "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$gfxPointerRequests$1$2":I
    goto :goto_15

    .end local v36    # "template":[B
    .restart local v3    # "template":[B
    :cond_1e
    move-object/from16 v36, v3

    .end local v3    # "template":[B
    .restart local v36    # "template":[B
    move-object/from16 v3, v22

    goto :goto_15

    .line 53
    .end local v10    # "gfxIndex":I
    .end local v36    # "template":[B
    .end local v45    # "table":J
    .end local v47    # "animPointer":J
    .restart local v3    # "template":[B
    .local v7, "animPointer":J
    :cond_1f
    move-object/from16 v36, v3

    move-wide/from16 v47, v7

    .end local v3    # "template":[B
    .end local v7    # "animPointer":J
    .restart local v36    # "template":[B
    .restart local v47    # "animPointer":J
    move-object/from16 v3, v22

    goto :goto_15

    .line 52
    .end local v36    # "template":[B
    .end local v42    # "$i$f$mapNotNull":I
    .end local v43    # "spawnPointer":J
    .end local v47    # "animPointer":J
    .restart local v3    # "template":[B
    .local v8, "$i$f$mapNotNull":I
    .local v10, "spawnPointer":J
    :cond_20
    move-object/from16 v36, v3

    move/from16 v42, v8

    move-wide/from16 v43, v10

    .end local v3    # "template":[B
    .end local v8    # "$i$f$mapNotNull":I
    .end local v10    # "spawnPointer":J
    .restart local v36    # "template":[B
    .restart local v42    # "$i$f$mapNotNull":I
    .restart local v43    # "spawnPointer":J
    move-object/from16 v3, v22

    .line 265
    .end local v36    # "template":[B
    .end local v38    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$gfxPointerRequests$1":I
    .end local v39    # "pointer":J
    :goto_15
    if-eqz v3, :cond_21

    .line 268
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 265
    .local v7, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v13, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 266
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v34    # "element$iv$iv":Ljava/lang/Object;
    .end local v35    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_21
    move-object/from16 v3, v33

    move-object/from16 v7, v41

    move/from16 v8, v42

    move-wide/from16 v10, v43

    .end local v28    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_12

    .line 269
    .end local v41    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v42    # "$i$f$mapNotNull":I
    .end local v43    # "spawnPointer":J
    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v8    # "$i$f$mapNotNull":I
    .restart local v10    # "spawnPointer":J
    :cond_22
    move-object/from16 v41, v7

    move/from16 v42, v8

    move-wide/from16 v43, v10

    .line 270
    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNull":I
    .end local v10    # "spawnPointer":J
    .end local v20    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v41    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v42    # "$i$f$mapNotNull":I
    .restart local v43    # "spawnPointer":J
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapNotNullTo":I
    move-object v3, v13

    check-cast v3, Ljava/util/List;

    .line 257
    nop

    .end local v41    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v42    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 56
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 50
    nop

    .line 57
    .local v3, "gfxPointerRequests":Ljava/util/List;
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v8, 0x12c

    invoke-virtual {v7, v3, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v7

    .line 58
    .local v7, "gfxPointers":Ljava/util/Map;
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 271
    .local v9, "$i$f$mapNotNull":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 279
    .local v13, "$i$f$mapNotNullTo":I
    move-object v14, v11

    .local v14, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 280
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_16
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_27

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    .local v23, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v26, v23

    .local v26, "element$iv$iv":Ljava/lang/Object;
    const/16 v28, 0x0

    .line 279
    .local v28, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v34, v3

    .end local v3    # "gfxPointerRequests":Ljava/util/List;
    .local v34, "gfxPointerRequests":Ljava/util/List;
    move-object/from16 v3, v26

    check-cast v3, [B

    .local v3, "bytes":[B
    const/16 v35, 0x0

    .line 59
    .local v35, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1":I
    move-object/from16 v38, v8

    const/4 v8, 0x0

    .end local v8    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v38, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-direct {v0, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v39

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    move-object/from16 v39, v8

    check-cast v39, Ljava/lang/Number;

    invoke-virtual/range {v39 .. v39}, Ljava/lang/Number;->longValue()J

    move-result-wide v39

    .line 281
    .local v39, "it":J
    const/16 v41, 0x0

    .line 59
    .local v41, "$i$a$-takeIf-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1$1":I
    sget-object v42, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v42 .. v42}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v45

    invoke-virtual/range {v42 .. v42}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v47

    cmp-long v42, v39, v47

    if-gtz v42, :cond_23

    cmp-long v42, v45, v39

    if-gtz v42, :cond_23

    const/16 v39, 0x1

    goto :goto_17

    :cond_23
    const/16 v39, 0x0

    .end local v39    # "it":J
    .end local v41    # "$i$a$-takeIf-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1$1":I
    :goto_17
    if-eqz v39, :cond_24

    goto :goto_18

    :cond_24
    move-object/from16 v8, v22

    :goto_18
    if-eqz v8, :cond_25

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v39

    .line 281
    .restart local v39    # "it":J
    const/4 v8, 0x0

    .line 59
    .local v8, "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1$2":I
    move-object/from16 v41, v3

    .end local v3    # "bytes":[B
    .local v41, "bytes":[B
    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move/from16 v42, v8

    const/16 v27, 0x2

    .end local v8    # "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1$2":I
    .local v42, "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1$2":I
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .end local v39    # "it":J
    .end local v42    # "$i$a$-let-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1$2":I
    goto :goto_19

    .end local v41    # "bytes":[B
    .restart local v3    # "bytes":[B
    :cond_25
    move-object/from16 v41, v3

    .end local v3    # "bytes":[B
    .restart local v41    # "bytes":[B
    move-object/from16 v3, v22

    .line 279
    .end local v35    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$gfxHeaderRequests$1":I
    .end local v41    # "bytes":[B
    :goto_19
    if-eqz v3, :cond_26

    .line 282
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 279
    .local v8, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v10, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 280
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v26    # "element$iv$iv":Ljava/lang/Object;
    .end local v28    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_26
    move-object/from16 v3, v34

    move-object/from16 v8, v38

    .end local v23    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_16

    .line 283
    .end local v34    # "gfxPointerRequests":Ljava/util/List;
    .end local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v3, "gfxPointerRequests":Ljava/util/List;
    .local v8, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_27
    move-object/from16 v34, v3

    move-object/from16 v38, v8

    .line 284
    .end local v3    # "gfxPointerRequests":Ljava/util/List;
    .end local v8    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v14    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    .restart local v34    # "gfxPointerRequests":Ljava/util/List;
    .restart local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapNotNullTo":I
    move-object v3, v10

    check-cast v3, Ljava/util/List;

    .line 271
    nop

    .end local v9    # "$i$f$mapNotNull":I
    .end local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v3, Ljava/lang/Iterable;

    .line 60
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 58
    nop

    .line 61
    .local v3, "gfxHeaderRequests":Ljava/util/List;
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v9, 0x12c

    invoke-virtual {v8, v3, v9, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v8

    .line 62
    .local v8, "gfxHeaders":Ljava/util/Map;
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 285
    .local v10, "$i$f$mapNotNull":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v9

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 293
    .local v14, "$i$f$mapNotNullTo":I
    move-object v15, v13

    .local v15, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 294
    .local v18, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_1a
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_2c

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v23, v20

    .local v23, "element$iv$iv":Ljava/lang/Object;
    const/16 v26, 0x0

    .line 293
    .local v26, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v28, v3

    .end local v3    # "gfxHeaderRequests":Ljava/util/List;
    .local v28, "gfxHeaderRequests":Ljava/util/List;
    move-object/from16 v3, v23

    check-cast v3, [B

    .local v3, "bytes":[B
    const/16 v35, 0x0

    .line 63
    .local v35, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$gfxRequests$1":I
    move-object/from16 v38, v9

    const/4 v9, 0x0

    .end local v9    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-direct {v0, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v39

    .line 64
    .local v39, "pointer":J
    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-eqz v9, :cond_2a

    move-object/from16 v41, v3

    const/4 v3, 0x0

    .end local v3    # "bytes":[B
    .restart local v41    # "bytes":[B
    invoke-direct {v0, v9, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v9

    move v3, v9

    .line 65
    .local v3, "parts":I
    const/4 v9, 0x1

    if-gt v9, v3, :cond_28

    const/16 v9, 0x21

    if-ge v3, v9, :cond_28

    const/4 v9, 0x1

    goto :goto_1b

    :cond_28
    const/4 v9, 0x0

    :goto_1b
    if-nez v9, :cond_29

    move-object/from16 v3, v22

    const/16 v27, 0x2

    goto :goto_1c

    :cond_29
    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    mul-int/lit8 v42, v3, 0x6

    const/16 v27, 0x2

    add-int/lit8 v42, v42, 0x2

    move/from16 v45, v3

    .end local v3    # "parts":I
    .local v45, "parts":I
    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    goto :goto_1c

    .line 64
    .end local v41    # "bytes":[B
    .end local v45    # "parts":I
    .local v3, "bytes":[B
    :cond_2a
    move-object/from16 v41, v3

    const/16 v27, 0x2

    .end local v3    # "bytes":[B
    .restart local v41    # "bytes":[B
    move-object/from16 v3, v22

    .line 293
    .end local v35    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$gfxRequests$1":I
    .end local v39    # "pointer":J
    .end local v41    # "bytes":[B
    :goto_1c
    if-eqz v3, :cond_2b

    .line 295
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 293
    .local v9, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v11, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 294
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v23    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2b
    move-object/from16 v3, v28

    move-object/from16 v9, v38

    .end local v20    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_1a

    .line 296
    .end local v28    # "gfxHeaderRequests":Ljava/util/List;
    .end local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v3, "gfxHeaderRequests":Ljava/util/List;
    .local v9, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_2c
    move-object/from16 v28, v3

    move-object/from16 v38, v9

    .line 297
    .end local v3    # "gfxHeaderRequests":Ljava/util/List;
    .end local v9    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v15    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$forEach":I
    .restart local v28    # "gfxHeaderRequests":Ljava/util/List;
    .restart local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapNotNullTo":I
    move-object v3, v11

    check-cast v3, Ljava/util/List;

    .line 285
    nop

    .end local v10    # "$i$f$mapNotNull":I
    .end local v38    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v3, Ljava/lang/Iterable;

    .line 66
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 62
    nop

    .line 67
    .local v3, "gfxRequests":Ljava/util/List;
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v10, 0x190

    invoke-virtual {v9, v3, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v9

    .line 69
    .local v9, "gfxReads":Ljava/util/Map;
    move-object v10, v2

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 298
    .local v11, "$i$f$mapNotNull":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .local v13, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v10

    .local v14, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 306
    .local v15, "$i$f$mapNotNullTo":I
    move-object/from16 v18, v14

    .local v18, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 307
    .local v19, "$i$f$forEach":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_1d
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_36

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    .local v23, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v26, v23

    .local v26, "element$iv$iv":Ljava/lang/Object;
    const/16 v27, 0x0

    .line 306
    .local v27, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v29, v26

    check-cast v29, Lkotlin/Pair;

    const/16 v35, 0x0

    .line 69
    .local v35, "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$result$1":I
    invoke-virtual/range {v29 .. v29}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v38

    check-cast v38, Ljava/lang/Number;

    invoke-virtual/range {v38 .. v38}, Ljava/lang/Number;->longValue()J

    move-result-wide v38

    .local v38, "templatePointer":J
    invoke-virtual/range {v29 .. v29}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Ljava/lang/Number;

    move-object/from16 v40, v2

    .end local v2    # "templates":Ljava/util/List;
    .local v40, "templates":Ljava/util/List;
    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 70
    .local v2, "index":I
    mul-int/lit8 v29, v2, 0x18

    .line 71
    .local v29, "spawnOffset":I
    move-object/from16 v41, v3

    .end local v3    # "gfxRequests":Ljava/util/List;
    .local v41, "gfxRequests":Ljava/util/List;
    invoke-static/range {v38 .. v39}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-nez v3, :cond_2d

    move-object/from16 v42, v4

    move-object/from16 v54, v8

    move-object/from16 v55, v10

    move/from16 v56, v11

    move-object/from16 v57, v14

    move/from16 v17, v15

    move-object/from16 v15, v22

    goto/16 :goto_1e

    .line 72
    .local v3, "template":[B
    :cond_2d
    move-object/from16 v42, v4

    const/4 v4, 0x0

    .end local v4    # "templateReads":Ljava/util/Map;
    .local v42, "templateReads":Ljava/util/Map;
    invoke-direct {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    invoke-static/range {v45 .. v46}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-nez v4, :cond_2e

    move-object/from16 v54, v8

    move-object/from16 v55, v10

    move/from16 v56, v11

    move-object/from16 v57, v14

    move/from16 v17, v15

    move-object/from16 v15, v22

    goto/16 :goto_1e

    .line 73
    .local v4, "palette":[B
    :cond_2e
    move-object/from16 v54, v8

    const/4 v8, 0x4

    .end local v8    # "gfxHeaders":Ljava/util/Map;
    .local v54, "gfxHeaders":Ljava/util/Map;
    invoke-direct {v0, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    invoke-static/range {v45 .. v46}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    if-nez v8, :cond_2f

    move-object/from16 v55, v10

    move/from16 v56, v11

    move-object/from16 v57, v14

    move/from16 v17, v15

    move-object/from16 v15, v22

    goto/16 :goto_1e

    .line 74
    .local v8, "tiles":[B
    :cond_2f
    move-object/from16 v55, v10

    const/16 v10, 0x10

    .end local v10    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v55, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-direct {v0, v3, v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    invoke-static/range {v45 .. v46}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    if-eqz v10, :cond_34

    move/from16 v56, v11

    const/4 v11, 0x0

    .end local v11    # "$i$f$mapNotNull":I
    .local v56, "$i$f$mapNotNull":I
    invoke-direct {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    move-wide/from16 v10, v45

    .line 75
    .local v10, "animPointer":J
    move-object/from16 v57, v14

    .end local v14    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v57, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v5, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-eqz v14, :cond_33

    move-wide/from16 v58, v10

    const/4 v10, 0x6

    .end local v10    # "animPointer":J
    .local v58, "animPointer":J
    invoke-direct {v0, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u16([BI)I

    move-result v11

    .line 76
    .local v11, "gfxIndex":I
    const/16 v14, 0xc

    invoke-direct {v0, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    move/from16 v17, v15

    .end local v15    # "$i$f$mapNotNullTo":I
    .local v17, "$i$f$mapNotNullTo":I
    int-to-long v14, v11

    mul-long v14, v14, v30

    add-long v45, v45, v14

    invoke-static/range {v45 .. v46}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v7, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-eqz v14, :cond_32

    const/4 v15, 0x0

    invoke-direct {v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->u32([BI)J

    move-result-wide v45

    move-wide/from16 v60, v45

    .line 77
    .local v60, "gfxPointer":J
    invoke-static/range {v60 .. v61}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v9, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-nez v14, :cond_30

    move-object/from16 v15, v22

    goto/16 :goto_1e

    .line 78
    .local v14, "gfx":[B
    :cond_30
    invoke-direct {v0, v14, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->decode([B[B[B)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    move-result-object v25

    if-nez v25, :cond_31

    move-object/from16 v15, v22

    goto/16 :goto_1e

    .line 79
    .local v25, "decoded":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    :cond_31
    add-int/lit8 v10, v29, 0x4

    invoke-direct {v0, v6, v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->s32([BI)I

    move-result v10

    int-to-float v10, v10

    const/high16 v45, 0x43800000    # 256.0f

    div-float v10, v10, v45

    const/16 v15, 0x16

    invoke-direct {v0, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->s16([BI)I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v10, v15

    invoke-virtual/range {v25 .. v25}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getLeft()I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v10, v15

    .line 80
    .local v10, "x":F
    add-int/lit8 v15, v29, 0x8

    invoke-direct {v0, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->s32([BI)I

    move-result v15

    move-object/from16 v62, v4

    .end local v4    # "palette":[B
    .local v62, "palette":[B
    add-int/lit8 v4, v29, 0xc

    invoke-direct {v0, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->s32([BI)I

    move-result v4

    add-int/2addr v15, v4

    int-to-float v4, v15

    div-float v4, v4, v45

    .line 81
    const/16 v15, 0x18

    invoke-direct {v0, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->s16([BI)I

    move-result v15

    int-to-float v15, v15

    .line 80
    add-float/2addr v4, v15

    .line 81
    const/16 v15, 0x1a

    invoke-direct {v0, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->s16([BI)I

    move-result v15

    int-to-float v15, v15

    .line 80
    add-float/2addr v4, v15

    .line 81
    invoke-virtual/range {v25 .. v25}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getTop()I

    move-result v15

    int-to-float v15, v15

    .line 80
    add-float/2addr v4, v15

    .line 82
    .local v4, "y":F
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .line 83
    add-int/lit16 v0, v2, 0x3e8

    .line 84
    nop

    .line 85
    nop

    .line 86
    invoke-virtual/range {v25 .. v25}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v45

    invoke-virtual/range {v45 .. v45}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v49

    .line 87
    invoke-virtual/range {v25 .. v25}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v45

    invoke-virtual/range {v45 .. v45}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v50

    .line 88
    nop

    .line 89
    nop

    .line 90
    invoke-virtual/range {v25 .. v25}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v53

    .line 82
    const/16 v52, 0x0

    move-object/from16 v45, v15

    move/from16 v46, v0

    move/from16 v47, v10

    move/from16 v48, v4

    move/from16 v51, v2

    invoke-direct/range {v45 .. v53}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;-><init>(IFFIIIZLandroid/graphics/Bitmap;)V

    .line 91
    .end local v3    # "template":[B
    .end local v4    # "y":F
    .end local v8    # "tiles":[B
    .end local v10    # "x":F
    .end local v11    # "gfxIndex":I
    .end local v14    # "gfx":[B
    .end local v25    # "decoded":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    .end local v29    # "spawnOffset":I
    .end local v58    # "animPointer":J
    .end local v60    # "gfxPointer":J
    .end local v62    # "palette":[B
    goto :goto_1e

    .line 76
    .restart local v3    # "template":[B
    .local v4, "palette":[B
    .restart local v8    # "tiles":[B
    .restart local v11    # "gfxIndex":I
    .restart local v29    # "spawnOffset":I
    .restart local v58    # "animPointer":J
    :cond_32
    move-object/from16 v62, v4

    .end local v4    # "palette":[B
    .restart local v62    # "palette":[B
    move-object/from16 v15, v22

    goto :goto_1e

    .line 75
    .end local v11    # "gfxIndex":I
    .end local v17    # "$i$f$mapNotNullTo":I
    .end local v58    # "animPointer":J
    .end local v62    # "palette":[B
    .restart local v4    # "palette":[B
    .local v10, "animPointer":J
    .restart local v15    # "$i$f$mapNotNullTo":I
    :cond_33
    move-object/from16 v62, v4

    move-wide/from16 v58, v10

    move/from16 v17, v15

    .end local v4    # "palette":[B
    .end local v10    # "animPointer":J
    .end local v15    # "$i$f$mapNotNullTo":I
    .restart local v17    # "$i$f$mapNotNullTo":I
    .restart local v58    # "animPointer":J
    .restart local v62    # "palette":[B
    move-object/from16 v15, v22

    goto :goto_1e

    .line 74
    .end local v17    # "$i$f$mapNotNullTo":I
    .end local v56    # "$i$f$mapNotNull":I
    .end local v57    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v58    # "animPointer":J
    .end local v62    # "palette":[B
    .restart local v4    # "palette":[B
    .local v11, "$i$f$mapNotNull":I
    .local v14, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v15    # "$i$f$mapNotNullTo":I
    :cond_34
    move-object/from16 v62, v4

    move/from16 v56, v11

    move-object/from16 v57, v14

    move/from16 v17, v15

    .end local v4    # "palette":[B
    .end local v11    # "$i$f$mapNotNull":I
    .end local v14    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapNotNullTo":I
    .restart local v17    # "$i$f$mapNotNullTo":I
    .restart local v56    # "$i$f$mapNotNull":I
    .restart local v57    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v62    # "palette":[B
    move-object/from16 v15, v22

    .line 306
    .end local v2    # "index":I
    .end local v3    # "template":[B
    .end local v8    # "tiles":[B
    .end local v29    # "spawnOffset":I
    .end local v35    # "$i$a$-mapNotNull-KingdomHeartsComAuthoredSpriteReader$read$result$1":I
    .end local v38    # "templatePointer":J
    .end local v62    # "palette":[B
    :goto_1e
    if-eqz v15, :cond_35

    move-object v0, v15

    .line 308
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 306
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v13, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 307
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v26    # "element$iv$iv":Ljava/lang/Object;
    .end local v27    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_35
    move-object/from16 v0, p0

    move/from16 v15, v17

    move-object/from16 v2, v40

    move-object/from16 v3, v41

    move-object/from16 v4, v42

    move-object/from16 v8, v54

    move-object/from16 v10, v55

    move/from16 v11, v56

    move-object/from16 v14, v57

    .end local v23    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_1d

    .line 309
    .end local v17    # "$i$f$mapNotNullTo":I
    .end local v40    # "templates":Ljava/util/List;
    .end local v41    # "gfxRequests":Ljava/util/List;
    .end local v42    # "templateReads":Ljava/util/Map;
    .end local v54    # "gfxHeaders":Ljava/util/Map;
    .end local v55    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v56    # "$i$f$mapNotNull":I
    .end local v57    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v2, "templates":Ljava/util/List;
    .local v3, "gfxRequests":Ljava/util/List;
    .local v4, "templateReads":Ljava/util/Map;
    .local v8, "gfxHeaders":Ljava/util/Map;
    .local v10, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v11    # "$i$f$mapNotNull":I
    .restart local v14    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v15    # "$i$f$mapNotNullTo":I
    :cond_36
    move-object/from16 v40, v2

    move-object/from16 v41, v3

    move-object/from16 v42, v4

    move-object/from16 v54, v8

    move-object/from16 v55, v10

    move/from16 v56, v11

    move-object/from16 v57, v14

    .line 310
    .end local v2    # "templates":Ljava/util/List;
    .end local v3    # "gfxRequests":Ljava/util/List;
    .end local v4    # "templateReads":Ljava/util/Map;
    .end local v8    # "gfxHeaders":Ljava/util/Map;
    .end local v10    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapNotNull":I
    .end local v14    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v18    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    .restart local v40    # "templates":Ljava/util/List;
    .restart local v41    # "gfxRequests":Ljava/util/List;
    .restart local v42    # "templateReads":Ljava/util/Map;
    .restart local v54    # "gfxHeaders":Ljava/util/Map;
    .restart local v55    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v56    # "$i$f$mapNotNull":I
    .restart local v57    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$i$f$mapNotNullTo":I
    .end local v57    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    move-object v0, v13

    check-cast v0, Ljava/util/List;

    .line 298
    nop

    .line 69
    .end local v55    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v56    # "$i$f$mapNotNull":I
    nop

    .line 93
    .local v0, "result":Ljava/util/List;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->readDoors()Ljava/util/List;

    move-result-object v2

    .line 94
    .local v2, "doors":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v4

    invoke-interface {v9}, Ljava/util/Map;->size()I

    move-result v8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "resources="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " anims="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " gfx="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " decoded="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " doors="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 19
    .end local v0    # "result":Ljava/util/List;
    .end local v2    # "doors":Ljava/util/List;
    .end local v5    # "animReads":Ljava/util/Map;
    .end local v6    # "spawns":[B
    .end local v7    # "gfxPointers":Ljava/util/Map;
    .end local v9    # "gfxReads":Ljava/util/Map;
    .end local v21    # "roots":Ljava/util/Map;
    .end local v24    # "count":I
    .end local v28    # "gfxHeaderRequests":Ljava/util/List;
    .end local v33    # "animRequests":Ljava/util/List;
    .end local v34    # "gfxPointerRequests":Ljava/util/List;
    .end local v37    # "resourceRequests":Ljava/util/ArrayList;
    .end local v40    # "templates":Ljava/util/List;
    .end local v41    # "gfxRequests":Ljava/util/List;
    .end local v42    # "templateReads":Ljava/util/Map;
    .end local v43    # "spawnPointer":J
    .end local v54    # "gfxHeaders":Ljava/util/Map;
    .local v1, "roots":Ljava/util/Map;
    .local v3, "count":I
    .local v10, "spawnPointer":J
    :cond_37
    move-object/from16 v21, v1

    move/from16 v24, v3

    move-wide/from16 v43, v10

    .end local v1    # "roots":Ljava/util/Map;
    .end local v3    # "count":I
    .end local v10    # "spawnPointer":J
    .restart local v21    # "roots":Ljava/util/Map;
    .restart local v24    # "count":I
    .restart local v43    # "spawnPointer":J
    :goto_1f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 17
    .end local v21    # "roots":Ljava/util/Map;
    .end local v24    # "count":I
    .end local v43    # "spawnPointer":J
    .restart local v1    # "roots":Ljava/util/Map;
    .restart local v3    # "count":I
    :cond_38
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 16
    .end local v3    # "count":I
    :cond_39
    move-object/from16 v21, v1

    .end local v1    # "roots":Ljava/util/Map;
    .restart local v21    # "roots":Ljava/util/Map;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
