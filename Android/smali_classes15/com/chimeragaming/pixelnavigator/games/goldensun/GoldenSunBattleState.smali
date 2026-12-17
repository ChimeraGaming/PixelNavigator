.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;
.super Ljava/lang/Object;
.source "GoldenSunBattleState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;
    }
.end annotation


# instance fields
.field private arena:[B

.field private arenaAt:J

.field private arenaIdentity:J

.field private final client:Ljava/lang/Object;

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final read:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->client:Ljava/lang/Object;

    .line 21
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->pair:Ljava/lang/reflect/Constructor;

    .line 22
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->read:Ljava/lang/reflect/Method;

    .line 23
    return-void
.end method

.method private static active([B)Z
    .locals 1

    .line 35
    if-eqz p0, :cond_0

    const/16 v0, 0x20

    aget-byte p0, p0, v0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static allocation(JI)Z
    .locals 4

    .line 34
    const-wide/16 v0, 0x3

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide/32 v0, 0x2005000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x2040000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private batch(Ljava/util/List;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method private static bytes(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 27
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 28
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, p1, v2

    .line 29
    if-eqz v1, :cond_0

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_0

    array-length v0, v1

    sub-int/2addr v0, p3

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    long-to-int p0, v2

    add-int/2addr p3, p0

    invoke-static {v1, p0, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    .line 30
    :cond_0
    goto :goto_0

    .line 31
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static pointer([BI)J
    .locals 2

    .line 33
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private request(Ljava/util/List;JI)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;JI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static unit([BII)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;
    .locals 23

    .line 82
    move-object/from16 v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x0

    const/16 v4, 0xf

    if-ge v2, v4, :cond_2

    aget-byte v5, v0, v2

    if-eqz v5, :cond_2

    aget-byte v4, v0, v2

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x20

    if-lt v4, v5, :cond_1

    aget-byte v4, v0, v2

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x7e

    if-le v4, v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v3

    .line 83
    :cond_2
    if-eqz v2, :cond_f

    aget-byte v5, v0, v4

    and-int/lit16 v5, v5, 0xff

    if-eqz v5, :cond_f

    aget-byte v5, v0, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x63

    if-le v5, v6, :cond_3

    goto/16 :goto_4

    .line 84
    :cond_3
    const/16 v5, 0x34

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v12

    const/16 v5, 0x38

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v11

    const/16 v5, 0x36

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v14

    const/16 v5, 0x3a

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v13

    .line 85
    if-eqz v12, :cond_e

    if-gt v11, v12, :cond_e

    if-le v13, v14, :cond_4

    goto/16 :goto_3

    .line 86
    :cond_4
    const/4 v3, 0x4

    new-array v5, v3, [I

    new-array v15, v3, [I

    .line 87
    move v6, v1

    :goto_2
    if-ge v6, v3, :cond_5

    mul-int/lit8 v7, v6, 0x2

    add-int/lit8 v8, v7, 0x48

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v8

    aput v8, v15, v6

    add-int/lit8 v7, v7, 0x50

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v7

    aput v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 88
    :cond_5
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 89
    if-nez v11, :cond_6

    const-string v6, "Down"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    const/16 v6, 0x131

    aget-byte v6, v0, v6

    if-eqz v6, :cond_7

    const-string v6, "Poison"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    const/16 v6, 0x138

    aget-byte v6, v0, v6

    if-eqz v6, :cond_8

    const-string v6, "Delusion"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    const/16 v6, 0x13b

    aget-byte v6, v0, v6

    if-eqz v6, :cond_9

    const-string v6, "Stun"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    const/16 v6, 0x13c

    aget-byte v6, v0, v6

    if-eqz v6, :cond_a

    const-string v6, "Sleep"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const/16 v6, 0x13d

    aget-byte v6, v0, v6

    if-eqz v6, :cond_b

    const-string v6, "Psynergy seal"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    const/16 v6, 0x140

    aget-byte v6, v0, v6

    if-eqz v6, :cond_c

    const-string v6, "Haunt"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    const/16 v6, 0x141

    aget-byte v6, v0, v6

    if-eqz v6, :cond_d

    const-string v6, "Death curse"

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    :cond_d
    new-instance v22, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;

    new-instance v9, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v9, v0, v1, v2, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    aget-byte v1, v0, v4

    and-int/lit16 v10, v1, 0xff

    const/16 v1, 0x3c

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v1

    const/16 v2, 0x3e

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v16

    const/16 v2, 0x40

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v17

    const/16 v2, 0x42

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    move-object/from16 v6, v22

    move/from16 v7, p1

    move/from16 v8, p2

    move-object v2, v15

    move v15, v1

    move/from16 v18, v0

    move-object/from16 v19, v2

    move-object/from16 v20, v5

    move-object/from16 v21, v3

    invoke-direct/range {v6 .. v21}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;-><init>(IILjava/lang/String;IIIIIIIII[I[ILjava/util/List;)V

    return-object v22

    .line 85
    :cond_e
    :goto_3
    return-object v3

    .line 83
    :cond_f
    :goto_4
    return-object v3
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;
    .locals 26

    .line 38
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    const-wide/32 v3, 0x2000060

    const/4 v5, 0x1

    invoke-direct {v1, v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    .line 40
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v6, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 41
    if-eqz v3, :cond_17

    const/4 v4, 0x0

    aget-byte v3, v3, v4

    const/16 v6, 0x8

    and-int/2addr v3, v6

    if-nez v3, :cond_0

    goto/16 :goto_b

    .line 42
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 43
    const/16 v3, 0x1e

    const-wide/32 v7, 0x80000a0

    invoke-direct {v1, v0, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const/16 v9, 0x40

    const-wide/32 v10, 0x2000040

    invoke-direct {v1, v0, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const-wide/32 v12, 0x3001e74

    const/4 v14, 0x4

    invoke-direct {v1, v0, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const-wide/32 v5, 0x3001f28

    invoke-direct {v1, v0, v5, v6, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    .line 44
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v15

    .line 45
    invoke-static {v15, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    invoke-static {v15, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 46
    if-eqz v3, :cond_16

    new-instance v8, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v10, 0x10

    invoke-direct {v8, v3, v4, v10, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v9, "Golden_Sun_AAGSE"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_16

    const/16 v8, 0x12

    aget-byte v8, v3, v8

    const/16 v9, 0xff

    and-int/2addr v8, v9

    const/16 v10, 0x96

    if-ne v8, v10, :cond_16

    const/16 v8, 0x1c

    aget-byte v3, v3, v8

    if-nez v3, :cond_16

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->active([B)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_a

    .line 47
    :cond_1
    invoke-static {v15, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    invoke-static {v15, v5, v6, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 48
    if-eqz v3, :cond_15

    if-nez v7, :cond_2

    goto/16 :goto_9

    .line 49
    :cond_2
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->pointer([BI)J

    move-result-wide v10

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->pointer([BI)J

    move-result-wide v5

    .line 50
    const/16 v8, 0x300

    invoke-static {v10, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->allocation(JI)Z

    move-result v19

    if-eqz v19, :cond_14

    const/16 v12, 0x7c8

    invoke-static {v5, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->allocation(JI)Z

    move-result v13

    if-nez v13, :cond_3

    goto/16 :goto_8

    .line 51
    :cond_3
    move-object/from16 v21, v15

    iget-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arenaIdentity:J

    cmp-long v14, v14, v10

    if-eqz v14, :cond_4

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    iput-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arenaIdentity:J

    .line 52
    :cond_4
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    if-eqz v14, :cond_6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    move-object/from16 v22, v3

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arenaAt:J

    sub-long/2addr v14, v2

    const-wide/32 v2, 0xee6b280

    cmp-long v2, v14, v2

    if-lez v2, :cond_5

    goto :goto_0

    :cond_5
    move/from16 v16, v4

    goto :goto_1

    :cond_6
    move-object/from16 v22, v3

    :goto_0
    const/16 v16, 0x1

    .line 53
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-direct {v1, v0, v10, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    invoke-direct {v1, v0, v5, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const/16 v2, 0xa60

    const-wide/32 v14, 0x2000500

    invoke-direct {v1, v0, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const-wide/32 v2, 0x5000200

    const/16 v13, 0x200

    invoke-direct {v1, v0, v2, v3, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    .line 54
    const-wide/32 v2, 0x5000000

    invoke-direct {v1, v0, v2, v3, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    .line 55
    const/16 v9, 0x4000

    if-eqz v16, :cond_7

    const-wide/32 v2, 0x6008000

    invoke-direct {v1, v0, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const-wide/32 v2, 0x600c000

    invoke-direct {v1, v0, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    .line 56
    :cond_7
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    move-object/from16 v3, v21

    invoke-interface {v3, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 57
    invoke-static {v3, v10, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    invoke-static {v3, v5, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v5

    const/16 v6, 0xa60

    invoke-static {v3, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v14, 0x5000200

    invoke-static {v3, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v23

    const-wide/32 v14, 0x5000000

    invoke-static {v3, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 58
    if-eqz v2, :cond_13

    if-eqz v5, :cond_13

    if-eqz v6, :cond_13

    if-eqz v23, :cond_13

    if-nez v8, :cond_8

    goto/16 :goto_7

    .line 59
    :cond_8
    if-eqz v16, :cond_9

    const-wide/32 v12, 0x6008000

    invoke-static {v3, v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    const-wide/32 v13, 0x600c000

    invoke-static {v3, v13, v14, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    if-eqz v12, :cond_9

    if-eqz v3, :cond_9

    const v13, 0x8000

    new-array v13, v13, [B

    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    invoke-static {v12, v4, v13, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    invoke-static {v3, v4, v12, v9, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    iput-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arenaAt:J

    .line 60
    :cond_9
    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v3

    .line 61
    if-ltz v3, :cond_12

    const/16 v9, 0x17c

    if-lt v3, v9, :cond_a

    goto/16 :goto_6

    .line 62
    :cond_a
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 63
    move v13, v4

    :goto_2
    const/4 v14, 0x6

    if-ge v13, v14, :cond_d

    .line 64
    mul-int/lit16 v14, v13, 0x14c

    add-int/lit8 v15, v13, 0x1

    mul-int/lit16 v4, v15, 0x14c

    invoke-static {v5, v14, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 65
    const/16 v14, 0x128

    aget-byte v14, v4, v14

    move-object/from16 v21, v5

    const/16 v5, 0xff

    and-int/2addr v14, v5

    .line 66
    const/16 v5, 0x8

    if-lt v14, v5, :cond_c

    const/16 v5, 0xac

    if-ge v14, v5, :cond_c

    const/16 v5, 0x34

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v5

    if-nez v5, :cond_b

    goto :goto_3

    .line 67
    :cond_b
    invoke-static {v4, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->unit([BII)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;

    move-result-object v4

    if-eqz v4, :cond_c

    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    :cond_c
    :goto_3
    move v13, v15

    move-object/from16 v5, v21

    const/4 v4, 0x0

    goto :goto_2

    .line 69
    :cond_d
    const/4 v4, 0x0

    :goto_4
    const/16 v5, 0x8

    if-ge v4, v5, :cond_f

    add-int/lit16 v13, v4, 0x2dc

    aget-byte v13, v2, v13

    const/16 v14, 0xff

    and-int/2addr v13, v14

    if-eq v13, v14, :cond_e

    .line 70
    mul-int/lit16 v13, v4, 0x14c

    add-int/lit8 v15, v4, 0x1

    mul-int/lit16 v15, v15, 0x14c

    invoke-static {v6, v13, v15}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    .line 71
    invoke-static {v13, v4, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->unit([BII)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;

    move-result-object v13

    if-eqz v13, :cond_e

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 75
    :cond_f
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/16 v4, 0x40

    const-wide/32 v5, 0x2000040

    invoke-direct {v1, v0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x3001e74

    const/4 v6, 0x4

    invoke-direct {v1, v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x3001f28

    invoke-direct {v1, v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    invoke-direct {v1, v0, v10, v11, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->request(Ljava/util/List;JI)V

    .line 76
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 77
    const/16 v4, 0x40

    const-wide/32 v5, 0x2000040

    invoke-static {v0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->active([B)Z

    move-result v4

    if-eqz v4, :cond_11

    const-wide/32 v4, 0x3001e74

    const/4 v6, 0x4

    invoke-static {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    move-object/from16 v5, v22

    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_11

    const-wide/32 v4, 0x3001f28

    invoke-static {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    invoke-static {v7, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 v4, 0x0

    invoke-static {v2, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-static {v0, v10, v11, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_5

    .line 78
    :cond_10
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    move-object/from16 v17, v0

    move-wide/from16 v18, v10

    move/from16 v20, v3

    move-object/from16 v21, v9

    move-object/from16 v22, v12

    move-object/from16 v24, v2

    move-object/from16 v25, v8

    invoke-direct/range {v17 .. v25}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;-><init>(JILjava/util/List;Ljava/util/List;[B[B[B)V

    return-object v0

    .line 77
    :cond_11
    :goto_5
    const/4 v2, 0x0

    return-object v2

    .line 61
    :cond_12
    :goto_6
    const/4 v2, 0x0

    return-object v2

    .line 58
    :cond_13
    :goto_7
    const/4 v2, 0x0

    return-object v2

    .line 50
    :cond_14
    :goto_8
    const/4 v2, 0x0

    return-object v2

    .line 48
    :cond_15
    :goto_9
    return-object v2

    .line 46
    :cond_16
    :goto_a
    const/4 v2, 0x0

    return-object v2

    .line 41
    :cond_17
    :goto_b
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arena:[B

    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->arenaIdentity:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 79
    :catch_0
    move-exception v0

    const/4 v2, 0x0

    return-object v2
.end method
