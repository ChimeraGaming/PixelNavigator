.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;
.super Ljava/lang/Object;
.source "KingdomHeartsComWoodField.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;
    }
.end annotation


# static fields
.field private static final BANDS:[I

.field private static final BAND_BYTES:I = 0x240

.field private static final DATA:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;",
            ">;"
        }
    .end annotation
.end field

.field private static final DESCRIPTOR:J = 0x96fc6e0L

.field private static final FRAMES:[J

.field private static final HEIGHT:I = 0x900

.field private static final PHASES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROOTS:[J

.field private static final WIDTH:I = 0x1000


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    const/4 v0, 0x3

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->ROOTS:[J

    .line 13
    const/16 v0, 0x2080

    const/16 v1, 0x3880

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->BANDS:[I

    .line 14
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->FRAMES:[J

    .line 15
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->DATA:Ljava/util/Map;

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->PHASES:Ljava/util/Map;

    return-void

    nop

    :array_0
    .array-data 8
        0x9ef4208
        0x9ef4688
        0x9ef4448
    .end array-data

    :array_1
    .array-data 8
        0x97b4578
        0x97b5418
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()[J
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->FRAMES:[J

    return-object v0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 9
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300()[J
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->ROOTS:[J

    return-object v0
.end method

.method static synthetic access$400([BI)J
    .locals 0

    .line 9
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$500([BI)I
    .locals 0

    .line 9
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$600()[I
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->BANDS:[I

    return-object v0
.end method

.method private static data(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;
    .locals 3

    .line 23
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->DATA:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->DATA:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$1;)V

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->DATA:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static fixed([BI)F
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide p0

    long-to-int p0, p0

    int-to-float p0, p0

    const/high16 p1, 0x43800000    # 256.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private static half([BI)I
    .locals 1

    .line 18
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z
    .locals 4

    .line 21
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWorldId()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomDefinitionAddress()J

    move-result-wide v0

    const-wide/32 v2, 0x96fc6e0

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/Map;)Ljava/util/Map;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x400

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    :goto_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ge v3, v5, :cond_0

    new-instance v5, Lkotlin/Pair;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    int-to-long v8, v3

    add-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sub-int/2addr v7, v3

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v3, v3, 0x400

    goto :goto_0

    .line 51
    :cond_1
    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 52
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    new-array v6, v5, [B

    move v7, v3

    :goto_2
    if-ge v7, v5, :cond_5

    sub-int v8, v5, v7

    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    int-to-long v11, v7

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-eqz v9, :cond_4

    array-length v10, v9

    if-ge v10, v8, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {v9, v3, v6, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v7, v7, 0x400

    goto :goto_2

    :cond_4
    :goto_3
    return-object v0

    :cond_5
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    return-object v1
.end method

.method public static readState(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[B)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .locals 29

    .line 25
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->selected([B)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 26
    :cond_0
    const/4 v2, 0x4

    new-array v4, v2, [Lkotlin/Pair;

    new-instance v5, Lkotlin/Pair;

    const-wide/32 v6, 0x2034de8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v5, v8, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x0

    aput-object v5, v4, v8

    new-instance v5, Lkotlin/Pair;

    const-wide/32 v9, 0x203c3f8    # 1.67000157E-316

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/16 v12, 0x58

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v5, v11, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x1

    aput-object v5, v4, v11

    new-instance v5, Lkotlin/Pair;

    const-wide/32 v13, 0x6002080

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 v11, 0x240

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v5, v15, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x2

    aput-object v5, v4, v8

    new-instance v5, Lkotlin/Pair;

    const-wide/32 v18, 0x6003880

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v5, v15, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x3

    aput-object v5, v4, v8

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 27
    const-wide/16 v11, 0xb4

    invoke-virtual {v0, v4, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v4

    if-nez v4, :cond_1

    return-object v3

    .line 28
    :cond_1
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 29
    if-eqz v6, :cond_c

    array-length v10, v6

    if-lt v10, v2, :cond_c

    if-eqz v7, :cond_c

    array-length v10, v7

    const/16 v5, 0x58

    if-lt v10, v5, :cond_c

    if-eqz v9, :cond_c

    array-length v5, v9

    const/16 v8, 0x240

    if-ne v5, v8, :cond_c

    if-eqz v4, :cond_c

    array-length v5, v4

    if-eq v5, v8, :cond_2

    goto/16 :goto_4

    .line 30
    :cond_2
    const/4 v5, 0x0

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide v10

    const/16 v5, 0x18

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide v5

    const-wide/16 v12, 0xb0

    add-long/2addr v12, v10

    cmp-long v5, v5, v12

    if-nez v5, :cond_b

    const/16 v5, 0x1c

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide v5

    const-wide/16 v14, 0x38

    add-long/2addr v14, v10

    cmp-long v5, v5, v14

    if-eqz v5, :cond_3

    goto/16 :goto_3

    .line 31
    :cond_3
    const/16 v5, 0xd0

    invoke-static {v0, v10, v11, v5, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JII)[B

    move-result-object v5

    if-eqz v5, :cond_a

    const/16 v6, 0xa8

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide v14

    const-wide/32 v18, 0x96fd2c4

    cmp-long v6, v14, v18

    if-nez v6, :cond_a

    const/16 v6, 0xbc

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide v14

    cmp-long v6, v14, v12

    if-nez v6, :cond_a

    const/16 v6, 0xcc

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->word([BI)J

    move-result-wide v12

    const-wide/16 v14, 0xbc

    add-long/2addr v10, v14

    cmp-long v6, v12, v10

    if-nez v6, :cond_a

    const/16 v6, 0xc8

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result v5

    const/4 v6, 0x1

    and-int/2addr v5, v6

    if-nez v5, :cond_4

    goto/16 :goto_2

    .line 32
    :cond_4
    const/16 v5, 0x28

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->fixed([BI)F

    move-result v22

    const/16 v5, 0x2c

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->fixed([BI)F

    move-result v23

    const/16 v5, 0x30

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->fixed([BI)F

    move-result v24

    const/16 v5, 0x14

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result v5

    int-to-short v5, v5

    const/4 v6, 0x0

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result v8

    int-to-short v6, v8

    .line 33
    const/4 v8, 0x0

    cmpg-float v10, v22, v8

    if-ltz v10, :cond_9

    const/high16 v10, 0x45800000    # 4096.0f

    cmpl-float v10, v22, v10

    if-gez v10, :cond_9

    cmpg-float v8, v23, v8

    if-ltz v8, :cond_9

    const/high16 v8, 0x45100000    # 2304.0f

    cmpl-float v8, v23, v8

    if-gez v8, :cond_9

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v10, 0x45000000    # 2048.0f

    cmpl-float v8, v8, v10

    if-gtz v8, :cond_9

    const/16 v8, -0x100

    if-lt v5, v8, :cond_9

    if-lt v6, v8, :cond_9

    const/16 v8, 0x1000

    if-gt v5, v8, :cond_9

    const/16 v8, 0x900

    if-le v6, v8, :cond_5

    goto :goto_1

    .line 34
    :cond_5
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->data(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;

    move-result-object v8

    .line 35
    monitor-enter v8

    :try_start_0
    invoke-virtual {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->loadFrames(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Z

    move-result v0

    if-nez v0, :cond_6

    monitor-exit v8

    return-object v3

    :cond_6
    const/4 v0, 0x0

    invoke-virtual {v8, v9, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->match([BI)I

    move-result v0

    const/4 v9, 0x1

    invoke-virtual {v8, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->match([BI)I

    move-result v4

    if-ltz v0, :cond_8

    if-gez v4, :cond_7

    goto :goto_0

    :cond_7
    mul-int/2addr v0, v2

    add-int/2addr v0, v4

    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->phase:I

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 36
    new-instance v21, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    const/4 v2, 0x5

    aget-byte v2, v1, v2

    and-int/lit16 v11, v2, 0xff

    const/4 v2, 0x6

    aget-byte v2, v1, v2

    and-int/lit16 v12, v2, 0xff

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result v13

    const/16 v18, 0x80

    const/16 v19, 0x90

    const/16 v10, 0xd

    const-wide/16 v14, 0x0

    const-wide/32 v16, 0x96fc6e0

    move-object/from16 v9, v21

    invoke-direct/range {v9 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;-><init>(IIIIJJII)V

    .line 37
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    int-to-float v2, v5

    int-to-float v3, v6

    const/16 v4, 0x3c

    aget-byte v4, v7, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v28, 0x0

    move-object/from16 v20, v1

    move/from16 v25, v2

    move/from16 v26, v3

    move/from16 v27, v4

    invoke-direct/range {v20 .. v28}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;FFFFFIZ)V

    .line 38
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->PHASES:Ljava/util/Map;

    monitor-enter v2

    :try_start_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->PHASES:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 35
    :cond_8
    :goto_0
    :try_start_2
    monitor-exit v8

    return-object v3

    :catchall_1
    move-exception v0

    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 33
    :cond_9
    :goto_1
    return-object v3

    .line 31
    :cond_a
    :goto_2
    return-object v3

    .line 30
    :cond_b
    :goto_3
    return-object v3

    .line 29
    :cond_c
    :goto_4
    return-object v3
.end method

.method public static refresh(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .locals 4

    .line 45
    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 46
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->PHASES:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->PHASES:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    return-object p2

    .line 47
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->data(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;

    move-result-object v2

    monitor-enter v2

    :try_start_1
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->renderedPhase:I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v0, v3, :cond_2

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-ne v0, v3, :cond_2

    monitor-exit v2

    return-object p2

    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;I)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    move-object p2, p0

    :goto_0
    monitor-exit v2

    return-object p2

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 46
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 45
    :cond_4
    :goto_1
    return-object p2
.end method

.method public static release(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 2

    .line 40
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->DATA:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->DATA:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .locals 2

    .line 42
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->data(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->phase:I

    invoke-virtual {v0, p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;I)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static selected([B)Z
    .locals 3

    .line 22
    if-eqz p0, :cond_1

    array-length v0, p0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_1

    const/4 v0, 0x4

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    const/4 v0, 0x6

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xfc

    if-lt v1, v2, :cond_0

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0xfe

    if-le p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 19
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
