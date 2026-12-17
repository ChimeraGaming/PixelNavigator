.class public final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;
.super Ljava/lang/Object;
.source "ZeroEntities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;,
        Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;
    }
.end annotation


# instance fields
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

.field public volatile status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    .line 14
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->pair:Ljava/lang/reflect/Constructor;

    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->read:Ljava/lang/reflect/Method;

    .line 16
    return-void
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

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xb4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public static half([BI)I
    .locals 1

    .line 77
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static ram(JI)Z
    .locals 2

    .line 75
    const-wide/32 v0, 0x2000000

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

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->pair:Ljava/lang/reflect/Constructor;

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

.method public static valid([BI)Z
    .locals 0

    .line 76
    if-eqz p0, :cond_0

    array-length p0, p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static word([BI)J
    .locals 3

    .line 78
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;
    .locals 60

    .line 21
    move-object/from16 v1, p0

    const-string v2, "Waiting for gameplay"

    const/4 v3, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 22
    const-wide/32 v4, 0x80000a0

    const/16 v6, 0x1e

    invoke-direct {v1, v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x3000000

    const/16 v9, 0x1600

    invoke-direct {v1, v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    .line 23
    const/16 v10, 0x200

    const-wide/32 v11, 0x5000200

    invoke-direct {v1, v0, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x6010000

    const/16 v15, 0x4000

    invoke-direct {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x6014000

    invoke-direct {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    .line 24
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v13

    .line 25
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v13, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v13, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v13, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 26
    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v8

    if-eqz v8, :cond_1a

    new-instance v8, Ljava/lang/String;

    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v12, 0xc

    const/4 v14, 0x4

    invoke-direct {v8, v4, v12, v14, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v11, "BMXE"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1a

    const/16 v8, 0x1c

    aget-byte v8, v4, v8

    if-eqz v8, :cond_0

    move-object v13, v1

    move-object/from16 v44, v2

    goto/16 :goto_d

    .line 29
    :cond_0
    const-wide/32 v11, 0x6010000

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v13, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    const-wide/32 v11, 0x6014000

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v13, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 30
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    .line 31
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v8

    if-eqz v8, :cond_19

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v8

    if-eqz v8, :cond_19

    invoke-static {v4, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v8

    if-eqz v8, :cond_19

    invoke-static {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v8

    if-nez v8, :cond_1

    move-object v13, v1

    goto/16 :goto_c

    .line 32
    :cond_1
    const/16 v8, 0xc70

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v8

    const/16 v10, 0xc72

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v10

    .line 33
    const/4 v11, 0x5

    if-eq v8, v11, :cond_18

    if-ne v8, v14, :cond_2

    const/16 v12, 0xbf0

    aget-byte v12, v5, v12

    if-eqz v12, :cond_2

    move-object v13, v1

    move-object/from16 v44, v2

    goto/16 :goto_b

    .line 34
    :cond_2
    if-eq v8, v14, :cond_3

    const/4 v12, 0x7

    if-eq v8, v12, :cond_3

    const/16 v12, 0x9

    if-eq v8, v12, :cond_3

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    return-object v3

    .line 35
    :cond_3
    const/4 v8, 0x6

    const/4 v12, 0x2

    if-eq v10, v12, :cond_4

    if-eq v10, v8, :cond_4

    const-string v0, "Changing rooms"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    return-object v3

    .line 36
    :cond_4
    const/16 v10, 0x54

    aget-byte v10, v5, v10

    and-int/lit16 v10, v10, 0xff

    const/16 v13, 0x55

    aget-byte v13, v5, v13

    and-int/lit16 v13, v13, 0xff

    const/16 v14, 0xa8

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v14

    const/16 v3, 0x10

    mul-int/2addr v14, v3

    const/16 v9, 0xaa

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v9

    mul-int/2addr v9, v3

    .line 37
    const/16 v15, 0xb8

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v15

    const/16 v11, 0xba

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v11

    const/16 v12, 0x13e6

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v12

    const/16 v3, 0x13e8

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v3

    const/16 v21, 0x13d4

    aget-byte v8, v5, v21
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    and-int/lit16 v8, v8, 0xff

    .line 38
    move-object/from16 v44, v2

    const/16 v2, 0xb4

    move-object/from16 v21, v6

    move-object/from16 v38, v7

    :try_start_1
    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v2, 0xa4

    :try_start_2
    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v1

    .line 39
    move-object/from16 v23, v4

    const/4 v4, 0x6

    if-gt v10, v4, :cond_17

    const/16 v4, 0x64

    if-gt v13, v4, :cond_17

    const/16 v4, 0x10

    if-lt v14, v4, :cond_17

    if-lt v9, v4, :cond_17

    const/16 v4, 0x1000

    if-gt v14, v4, :cond_17

    const/16 v4, 0x1000

    if-gt v9, v4, :cond_17

    mul-int v4, v15, v11

    move/from16 v22, v13

    const/16 v13, 0x2000

    if-gt v4, v13, :cond_17

    const/4 v13, 0x1

    if-lt v15, v13, :cond_17

    if-lt v11, v13, :cond_17

    const/16 v13, 0x64

    if-gt v8, v13, :cond_17

    mul-int/lit8 v13, v14, 0x4

    add-int/lit16 v13, v13, 0x80

    if-gt v12, v13, :cond_17

    mul-int/lit8 v13, v9, 0x4

    add-int/lit16 v13, v13, 0x80

    if-gt v3, v13, :cond_17

    const/4 v13, 0x2

    mul-int/2addr v4, v13

    .line 40
    invoke-static {v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->ram(JI)Z

    move-result v13

    if-eqz v13, :cond_16

    div-int/lit8 v13, v14, 0x10

    mul-int/2addr v13, v9

    const/16 v20, 0x10

    div-int/lit8 v13, v13, 0x10

    const/16 v19, 0x2

    mul-int/lit8 v13, v13, 0x2

    invoke-static {v1, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->ram(JI)Z

    move-result v13

    if-nez v13, :cond_5

    move-object/from16 v13, p0

    goto/16 :goto_a

    .line 41
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v13, p0

    :try_start_3
    invoke-direct {v13, v0, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    div-int/lit8 v25, v14, 0x10

    mul-int v25, v25, v9

    const/16 v20, 0x10

    div-int/lit8 v25, v25, 0x10

    move/from16 v41, v11

    move/from16 v40, v15

    const/4 v11, 0x2

    mul-int/lit8 v15, v25, 0x2

    invoke-direct {v13, v0, v1, v2, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    move/from16 v25, v8

    move v15, v9

    const-wide/32 v8, 0x3000054

    invoke-direct {v13, v0, v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->request(Ljava/util/List;JI)V

    .line 42
    invoke-direct {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    const-wide/32 v8, 0x3000054

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 43
    const/4 v1, 0x2

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v1, 0x0

    aget-byte v2, v8, v1

    const/16 v7, 0x54

    aget-byte v7, v5, v7

    if-ne v2, v7, :cond_15

    const/4 v2, 0x1

    aget-byte v7, v8, v2

    const/16 v2, 0x55

    aget-byte v2, v5, v2

    if-ne v7, v2, :cond_15

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v2

    if-eqz v2, :cond_15

    div-int/lit8 v2, v14, 0x10

    mul-int/2addr v2, v15

    const/16 v4, 0x10

    div-int/2addr v2, v4

    const/4 v4, 0x2

    mul-int/2addr v2, v4

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v2

    if-nez v2, :cond_6

    goto/16 :goto_9

    .line 44
    :cond_6
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 45
    move v4, v1

    :goto_0
    const/16 v7, 0x18

    const/high16 v8, 0x40800000    # 4.0f

    if-ge v4, v7, :cond_9

    .line 46
    mul-int/lit8 v7, v4, 0x38

    add-int/lit16 v7, v7, 0x1ac

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v49

    add-int/lit8 v9, v7, 0x32

    aget-byte v9, v5, v9

    and-int/lit16 v9, v9, 0xff

    .line 47
    and-int/lit8 v11, v49, 0x1

    if-eqz v11, :cond_8

    and-int/lit8 v11, v9, 0x20

    if-eqz v11, :cond_7

    move-object/from16 v42, v0

    move-object/from16 v39, v6

    goto :goto_1

    .line 48
    :cond_7
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Actor;

    add-int/lit8 v1, v7, 0x4

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v1

    int-to-float v1, v1

    div-float v47, v1, v8

    add-int/lit8 v1, v7, 0x2

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v1

    int-to-float v1, v1

    div-float v48, v1, v8

    add-int/lit8 v1, v7, 0x1d

    aget-byte v1, v5, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v8, v7, 0x14

    .line 49
    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v52

    add-int/lit8 v8, v7, 0x16

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v53

    add-int/lit8 v8, v7, 0x18

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v54

    add-int/lit8 v8, v7, 0x1f

    aget-byte v8, v5, v8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v26, v7, 0x20

    move-object/from16 v42, v0

    aget-byte v0, v5, v26

    and-int/lit16 v0, v0, 0xff

    move-object/from16 v39, v6

    add-int/lit8 v6, v7, 0x12

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v58

    add-int/lit8 v7, v7, 0x2a

    aget-byte v6, v5, v7

    and-int/lit16 v6, v6, 0xff

    move-object/from16 v45, v11

    move/from16 v46, v4

    move/from16 v50, v9

    move/from16 v51, v1

    move/from16 v56, v8

    move/from16 v57, v0

    move/from16 v59, v6

    invoke-direct/range {v45 .. v59}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Actor;-><init>(IFFIIIIIJIIII)V

    .line 48
    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 47
    :cond_8
    move-object/from16 v42, v0

    move-object/from16 v39, v6

    .line 45
    :goto_1
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v6, v39

    move-object/from16 v0, v42

    const/4 v1, 0x0

    goto/16 :goto_0

    .line 51
    :cond_9
    move-object/from16 v42, v0

    move-object/from16 v39, v6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 52
    const/4 v1, 0x0

    :goto_2
    const/16 v4, 0x10

    if-ge v1, v4, :cond_f

    .line 53
    mul-int/lit8 v6, v1, 0x1c

    add-int/lit16 v6, v6, 0xa2c

    aget-byte v7, v5, v6

    and-int/lit16 v7, v7, 0xff

    .line 54
    and-int/lit8 v9, v7, 0x5

    const/4 v11, 0x1

    if-ne v9, v11, :cond_c

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;

    add-int/lit8 v11, v6, 0xa

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v11

    int-to-float v11, v11

    div-float v27, v11, v8

    add-int/lit8 v11, v6, 0x8

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v11

    int-to-float v11, v11

    div-float v28, v11, v8

    add-int/lit8 v11, v6, 0x4

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v29

    add-int/lit8 v6, v6, 0xc

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v31

    and-int/lit8 v6, v7, 0x40

    if-eqz v6, :cond_a

    const/16 v32, 0x1

    goto :goto_3

    :cond_a
    const/16 v32, 0x0

    :goto_3
    and-int/lit8 v6, v7, 0x20

    if-eqz v6, :cond_b

    const/16 v33, 0x1

    goto :goto_4

    :cond_b
    const/16 v33, 0x0

    :goto_4
    const-string v36, "Projectile"

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v26, v9

    invoke-direct/range {v26 .. v36}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;-><init>(FFJIZZIILjava/lang/String;)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    :cond_c
    mul-int/lit8 v6, v1, 0xc

    add-int/lit16 v6, v6, 0x840

    aget-byte v7, v5, v6

    and-int/lit16 v7, v7, 0xff

    .line 57
    and-int/lit8 v9, v7, 0x49

    const/4 v11, 0x1

    if-ne v9, v11, :cond_e

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;

    add-int/lit8 v4, v6, 0xa

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v4

    int-to-float v4, v4

    div-float v27, v4, v8

    add-int/lit8 v4, v6, 0x8

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v4

    int-to-float v4, v4

    div-float v28, v4, v8

    add-int/lit8 v4, v6, 0x6

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v31

    and-int/lit16 v4, v7, 0x80

    if-eqz v4, :cond_d

    move/from16 v32, v11

    goto :goto_5

    :cond_d
    const/16 v32, 0x0

    :goto_5
    add-int/lit8 v4, v6, 0x2

    aget-byte v4, v5, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v6, v6, 0x3

    aget-byte v6, v5, v6

    and-int/lit16 v6, v6, 0xff

    const-string v36, "Particle"

    const-wide/16 v29, 0x0

    const/16 v33, 0x0

    move-object/from16 v26, v9

    move/from16 v34, v4

    move/from16 v35, v6

    invoke-direct/range {v26 .. v36}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;-><init>(FFJIZZIILjava/lang/String;)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 60
    :cond_f
    const/4 v11, 0x1

    const/4 v1, 0x0

    :goto_6
    const/4 v4, 0x5

    if-ge v1, v4, :cond_11

    .line 61
    mul-int/lit8 v6, v1, 0xc

    add-int/lit16 v6, v6, 0x154c

    .line 62
    aget-byte v7, v5, v6

    if-eqz v7, :cond_10

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;

    add-int/lit8 v9, v6, 0x4

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v9

    int-to-float v9, v9

    div-float v27, v9, v8

    add-int/lit8 v9, v6, 0x6

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v8

    const/high16 v18, 0x40000000    # 2.0f

    add-float v28, v9, v18

    add-int/lit8 v6, v6, 0x8

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v29

    const-string v36, "Environment"

    const/16 v31, -0x1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v26, v7

    invoke-direct/range {v26 .. v36}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;-><init>(FFJIZZIILjava/lang/String;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 64
    :cond_11
    const/4 v1, 0x0

    :goto_7
    const/16 v4, 0x8

    if-ge v1, v4, :cond_13

    .line 65
    mul-int/lit8 v4, v1, 0x14

    add-int/lit16 v4, v4, 0x770

    .line 66
    add-int/lit8 v6, v4, 0xb

    aget-byte v6, v5, v6

    if-eqz v6, :cond_12

    add-int/lit8 v6, v4, 0xd

    aget-byte v6, v5, v6

    if-eqz v6, :cond_12

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;

    add-int/lit8 v7, v4, 0x8

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v7

    int-to-float v7, v7

    div-float v27, v7, v8

    add-int/lit8 v7, v4, 0x6

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v7

    int-to-float v7, v7

    div-float v28, v7, v8

    .line 67
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v29

    add-int/lit8 v4, v4, 0x4

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v31

    const-string v36, "Debris"

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v26, v6

    invoke-direct/range {v26 .. v36}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;-><init>(FFJIZZIILjava/lang/String;)V

    .line 66
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 69
    :cond_13
    const v1, 0x8000

    new-array v1, v1, [B

    move-object/from16 v4, v23

    const/16 v6, 0x4000

    const/4 v7, 0x0

    invoke-static {v4, v7, v1, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v4, v21

    invoke-static {v4, v7, v1, v6, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 70
    const-string v4, "Live"

    iput-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    .line 71
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    int-to-float v6, v12

    div-float v21, v6, v8

    int-to-float v3, v3

    div-float/2addr v3, v8

    const/16 v6, 0x13ee

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v24

    const/16 v6, 0x1588

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v8

    const/16 v6, 0x15ac

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v27

    const/16 v6, 0x15aa

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v29

    .line 72
    const/16 v6, 0x15c0

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->word([BI)J

    move-result-wide v30

    const/16 v6, 0x15be

    aget-byte v6, v5, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v12, 0x1588

    const/16 v7, 0x1600

    invoke-static {v5, v12, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v35

    const/16 v7, 0x2d

    aget-byte v7, v5, v7

    if-eqz v7, :cond_14

    move/from16 v43, v11

    goto :goto_8

    :cond_14
    const/16 v43, 0x0

    :goto_8
    move-object/from16 v16, v4

    move/from16 v17, v10

    move/from16 v18, v22

    move/from16 v19, v14

    move/from16 v20, v15

    move/from16 v22, v3

    move/from16 v23, v25

    move-wide/from16 v25, v8

    move/from16 v32, v6

    move-object/from16 v33, v2

    move-object/from16 v34, v0

    move-object/from16 v36, v5

    move-object/from16 v37, v1

    invoke-direct/range {v16 .. v43}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;-><init>(IIIIFFIIJJIJILjava/util/List;Ljava/util/List;[B[B[B[B[BII[BZ)V

    .line 71
    return-object v4

    .line 43
    :cond_15
    :goto_9
    const/4 v1, 0x0

    return-object v1

    .line 40
    :cond_16
    move-object/from16 v13, p0

    goto :goto_a

    .line 39
    :cond_17
    move-object/from16 v13, p0

    .line 40
    :goto_a
    const/4 v1, 0x0

    return-object v1

    .line 73
    :catch_0
    move-exception v0

    move-object/from16 v13, p0

    goto :goto_f

    :catch_1
    move-exception v0

    move-object v13, v1

    goto :goto_f

    .line 33
    :cond_18
    move-object v13, v1

    move-object/from16 v44, v2

    :goto_b
    const-string v0, "Paused"

    iput-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 31
    :cond_19
    move-object v13, v1

    :goto_c
    const/4 v1, 0x0

    return-object v1

    .line 26
    :cond_1a
    move-object v13, v1

    move-object/from16 v44, v2

    .line 27
    :goto_d
    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->valid([BI)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "Different game"

    goto :goto_e

    :cond_1b
    move-object/from16 v0, v44

    :goto_e
    iput-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    const/4 v1, 0x0

    return-object v1

    .line 73
    :catch_2
    move-exception v0

    goto :goto_f

    :catch_3
    move-exception v0

    move-object v13, v1

    move-object/from16 v44, v2

    :goto_f
    move-object/from16 v1, v44

    iput-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1
.end method
