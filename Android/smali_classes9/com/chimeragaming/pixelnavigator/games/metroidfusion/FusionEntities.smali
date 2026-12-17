.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;
.super Ljava/lang/Object;
.source "FusionEntities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;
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

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;

    .line 14
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->client:Ljava/lang/Object;

    .line 15
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->pair:Ljava/lang/reflect/Constructor;

    .line 16
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->read:Ljava/lang/reflect/Method;

    .line 17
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

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xa0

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

    .line 90
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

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

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->pair:Ljava/lang/reflect/Constructor;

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

    .line 89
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

    .line 91
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;
    .locals 59

    .line 22
    move-object/from16 v1, p0

    const-string v2, "Waiting for gameplay"

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 23
    const-wide/32 v4, 0x80000a0

    const/16 v6, 0x1e

    invoke-direct {v1, v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    const/16 v7, 0x1440

    const-wide/32 v8, 0x3000000

    invoke-direct {v1, v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    .line 24
    const-wide/32 v10, 0x5000200

    const/16 v12, 0x200

    invoke-direct {v1, v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x6010000

    const/16 v15, 0x4000

    invoke-direct {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    const-wide/32 v6, 0x6014000

    invoke-direct {v1, v0, v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    .line 25
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    .line 26
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    .line 27
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 28
    const/16 v6, 0x1e

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v7

    if-eqz v7, :cond_1e

    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v10, 0xc

    const/4 v11, 0x4

    invoke-direct {v6, v4, v10, v11, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v7, "AMTE"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1e

    const/16 v6, 0x1c

    aget-byte v6, v4, v6

    if-eqz v6, :cond_0

    goto/16 :goto_10

    .line 30
    :cond_0
    const/16 v4, 0x1440

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v4, :cond_1d

    :try_start_1
    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v4

    if-nez v4, :cond_1

    move-object/from16 v42, v2

    goto/16 :goto_f

    .line 31
    :cond_1
    const/16 v4, 0x2c

    aget-byte v4, v5, v4

    const/16 v6, 0xff

    and-int/2addr v4, v6

    const/16 v7, 0x2d

    aget-byte v7, v5, v7

    and-int/2addr v7, v6

    const/16 v10, 0x90

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v10

    const/16 v11, 0x10

    mul-int/2addr v10, v11

    const/16 v13, 0x92

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v13

    mul-int/2addr v13, v11

    .line 32
    const/16 v14, 0xbde

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v14
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v12, 0x1

    if-ne v14, v12, :cond_2

    const/16 v14, 0xb84

    :try_start_2
    aget-byte v14, v5, v14

    if-eqz v14, :cond_2

    const-string v0, "Paused"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v2, 0x0

    return-object v2

    .line 33
    :cond_2
    :try_start_3
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;

    .line 34
    const/4 v14, 0x6

    if-gt v4, v14, :cond_1c

    const/16 v14, 0x64

    if-gt v7, v14, :cond_1c

    const/16 v14, 0xbde

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v14

    if-ne v14, v12, :cond_1c

    if-lt v10, v11, :cond_1c

    if-lt v13, v11, :cond_1c

    const/16 v14, 0x800

    if-gt v10, v14, :cond_1c

    const/16 v14, 0x800

    if-le v13, v14, :cond_3

    goto/16 :goto_e

    .line 35
    :cond_3
    const/16 v14, 0x125a

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v14

    const/16 v11, 0x125c

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v11

    const/16 v17, 0x1245

    aget-byte v15, v5, v17
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    and-int/2addr v15, v6

    .line 36
    mul-int/lit8 v6, v10, 0x4

    add-int/lit16 v12, v6, 0x80

    if-gt v14, v12, :cond_1b

    mul-int/lit8 v12, v13, 0x4

    move-object/from16 v42, v2

    add-int/lit16 v2, v12, 0x80

    if-gt v11, v2, :cond_1b

    const/16 v2, 0x40

    if-le v15, v2, :cond_4

    goto/16 :goto_d

    .line 37
    :cond_4
    const/16 v2, 0xa0

    :try_start_4
    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v2

    move-object/from16 v38, v8

    const/16 v8, 0xa2

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v8

    move/from16 v24, v15

    const/16 v15, 0x9c

    move/from16 v20, v10

    move/from16 v21, v11

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v10

    .line 38
    const/4 v15, 0x1

    if-lt v2, v15, :cond_1a

    if-lt v8, v15, :cond_1a

    mul-int v15, v2, v8

    move/from16 v22, v13

    const/16 v13, 0x2000

    if-gt v15, v13, :cond_1a

    const-wide/32 v25, 0x2000000

    cmp-long v13, v10, v25

    if-ltz v13, :cond_1a

    const/4 v13, 0x2

    mul-int/2addr v15, v13

    move/from16 v23, v14

    int-to-long v13, v15

    add-long/2addr v13, v10

    const-wide/32 v26, 0x2040000

    cmp-long v13, v13, v26

    if-lez v13, :cond_5

    goto/16 :goto_c

    .line 39
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-direct {v1, v0, v10, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x300002c

    move/from16 v26, v12

    const/4 v12, 0x2

    invoke-direct {v1, v0, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    .line 40
    if-nez v4, :cond_6

    const/4 v13, 0x0

    goto :goto_0

    :cond_6
    add-int/lit8 v13, v4, 0x1

    mul-int/lit16 v13, v13, 0x100

    :goto_0
    int-to-long v13, v13

    const-wide/32 v27, 0x2037200

    add-long v13, v13, v27

    if-nez v4, :cond_7

    const/16 v12, 0x200

    goto :goto_1

    :cond_7
    const/16 v27, 0x100

    move/from16 v12, v27

    .line 41
    :goto_1
    invoke-direct {v1, v0, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->request(Ljava/util/List;JI)V

    .line 42
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    const-wide/32 v29, 0x300002c

    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .line 43
    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v15

    if-eqz v15, :cond_19

    const/4 v15, 0x2

    invoke-static {v11, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v27

    if-eqz v27, :cond_19

    move-object/from16 v39, v10

    const/4 v15, 0x0

    aget-byte v10, v11, v15

    const/16 v15, 0x2c

    aget-byte v15, v5, v15

    if-ne v10, v15, :cond_19

    const/4 v10, 0x1

    aget-byte v11, v11, v10

    const/16 v10, 0x2d

    aget-byte v10, v5, v10

    if-eq v11, v10, :cond_8

    goto/16 :goto_b

    .line 44
    :cond_8
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v10

    if-nez v10, :cond_9

    const/4 v2, 0x0

    return-object v2

    .line 45
    :cond_9
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 46
    const/4 v15, 0x0

    :goto_2
    array-length v11, v0

    if-ge v15, v11, :cond_c

    aget-byte v11, v0, v15

    const/16 v12, 0xff

    and-int/2addr v11, v12

    if-ne v11, v12, :cond_a

    goto :goto_3

    .line 47
    :cond_a
    add-int/lit8 v13, v15, 0x1

    aget-byte v13, v0, v13

    and-int/2addr v13, v12

    add-int/lit8 v14, v15, 0x2

    aget-byte v14, v0, v14

    and-int/2addr v14, v12

    add-int/lit8 v17, v15, 0x3

    aget-byte v12, v0, v17

    move-object/from16 v29, v0

    const/16 v0, 0xff

    and-int/2addr v12, v0

    .line 48
    if-ne v11, v7, :cond_b

    const/4 v0, 0x2

    if-gt v13, v0, :cond_b

    if-ge v14, v2, :cond_b

    if-ge v12, v8, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;

    invoke-direct {v0, v14, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;-><init>(III)V

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    :cond_b
    add-int/lit8 v15, v15, 0x4

    move-object/from16 v0, v29

    goto :goto_2

    .line 49
    :cond_c
    :goto_3
    const v0, 0x8000

    new-array v0, v0, [B

    const/16 v11, 0x4000

    const/4 v15, 0x0

    invoke-static {v9, v15, v0, v15, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v3, v15, v0, v11, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 50
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 51
    move v9, v15

    :goto_4
    const/16 v11, 0x18

    if-ge v9, v11, :cond_11

    .line 52
    mul-int/lit8 v11, v9, 0x38

    add-int/lit16 v11, v11, 0x140

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v47

    add-int/lit8 v13, v11, 0x34

    aget-byte v13, v5, v13

    const/16 v14, 0xff

    and-int/2addr v13, v14

    .line 53
    and-int/lit8 v14, v47, 0x1

    if-eqz v14, :cond_10

    and-int/lit8 v14, v13, 0x20

    if-eqz v14, :cond_d

    move/from16 v40, v2

    move/from16 v16, v8

    move/from16 v29, v26

    move/from16 v26, v6

    goto/16 :goto_5

    .line 54
    :cond_d
    add-int/lit8 v14, v11, 0x4

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v14

    add-int/lit8 v15, v11, 0x2

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v15

    .line 55
    move/from16 v16, v8

    const/16 v12, 0x200

    add-int/lit16 v8, v6, 0x200

    if-gt v14, v8, :cond_f

    move/from16 v8, v26

    move/from16 v26, v6

    add-int/lit16 v6, v8, 0x200

    if-le v15, v6, :cond_e

    move/from16 v40, v2

    move/from16 v29, v8

    goto/16 :goto_5

    .line 56
    :cond_e
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;

    int-to-float v14, v14

    const/high16 v18, 0x40800000    # 4.0f

    div-float v45, v14, v18

    int-to-float v14, v15

    div-float v46, v14, v18

    add-int/lit8 v14, v11, 0x1d

    aget-byte v14, v5, v14

    const/16 v15, 0xff

    and-int/2addr v14, v15

    add-int/lit8 v15, v11, 0x14

    .line 57
    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v50

    add-int/lit8 v15, v11, 0x16

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v51

    add-int/lit8 v15, v11, 0x18

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v52

    add-int/lit8 v15, v11, 0x1f

    aget-byte v15, v5, v15

    const/16 v12, 0xff

    and-int/2addr v15, v12

    add-int/lit8 v17, v11, 0x20

    aget-byte v12, v5, v17

    move/from16 v29, v8

    const/16 v8, 0xff

    and-int/2addr v12, v8

    add-int/lit8 v17, v11, 0x2a

    aget-byte v8, v5, v17

    move/from16 v40, v2

    const/16 v2, 0xff

    and-int/2addr v8, v2

    add-int/lit8 v2, v11, 0x12

    .line 58
    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v57

    add-int/lit8 v11, v11, 0x2b

    aget-byte v2, v5, v11

    const/16 v11, 0xff

    and-int/2addr v2, v11

    move-object/from16 v43, v6

    move/from16 v44, v9

    move/from16 v48, v13

    move/from16 v49, v14

    move/from16 v54, v15

    move/from16 v55, v12

    move/from16 v56, v8

    move/from16 v58, v2

    invoke-direct/range {v43 .. v58}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;-><init>(IFFIIIIIJIIIII)V

    .line 56
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 55
    :cond_f
    move/from16 v40, v2

    move/from16 v29, v26

    move/from16 v26, v6

    goto :goto_5

    .line 53
    :cond_10
    move/from16 v40, v2

    move/from16 v16, v8

    move/from16 v29, v26

    move/from16 v26, v6

    .line 51
    :goto_5
    add-int/lit8 v9, v9, 0x1

    move/from16 v8, v16

    move/from16 v6, v26

    move/from16 v26, v29

    move/from16 v2, v40

    const/4 v15, 0x0

    goto/16 :goto_4

    .line 60
    :cond_11
    move/from16 v40, v2

    move/from16 v16, v8

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 61
    const/4 v15, 0x0

    :goto_6
    const/16 v6, 0x10

    if-ge v15, v6, :cond_16

    .line 62
    mul-int/lit8 v8, v15, 0x20

    add-int/lit16 v8, v8, 0x960

    aget-byte v9, v5, v8

    const/16 v11, 0xff

    and-int/2addr v9, v11

    .line 63
    and-int/lit8 v11, v9, 0x5

    const/4 v12, 0x1

    if-ne v11, v12, :cond_14

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;

    add-int/lit8 v12, v8, 0xa

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x40800000    # 4.0f

    div-float v44, v12, v13

    add-int/lit8 v12, v8, 0x8

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v12

    int-to-float v12, v12

    div-float v45, v12, v13

    add-int/lit8 v12, v8, 0x4

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v46

    add-int/lit8 v12, v8, 0xc

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v48

    add-int/lit8 v8, v8, 0x11

    aget-byte v8, v5, v8

    const/16 v12, 0xff

    and-int/2addr v8, v12

    and-int/lit8 v12, v9, 0x40

    if-eqz v12, :cond_12

    const/16 v50, 0x1

    goto :goto_7

    :cond_12
    const/16 v50, 0x0

    :goto_7
    and-int/lit8 v9, v9, 0x20

    if-eqz v9, :cond_13

    const/16 v51, 0x1

    goto :goto_8

    :cond_13
    const/16 v51, 0x0

    :goto_8
    const-string v54, "Projectile"

    const/16 v52, 0x0

    const/16 v53, 0x0

    move-object/from16 v43, v11

    move/from16 v49, v8

    invoke-direct/range {v43 .. v54}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;-><init>(FFJIIZZIILjava/lang/String;)V

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    :cond_14
    mul-int/lit8 v8, v15, 0xc

    add-int/lit16 v8, v8, 0x7f8

    aget-byte v9, v5, v8

    const/16 v11, 0xff

    and-int/2addr v9, v11

    .line 66
    and-int/lit8 v9, v9, 0x49

    const/4 v11, 0x1

    if-ne v9, v11, :cond_15

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;

    add-int/lit8 v12, v8, 0xa

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x40800000    # 4.0f

    div-float v44, v12, v13

    add-int/lit8 v12, v8, 0x8

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v12

    int-to-float v12, v12

    div-float v45, v12, v13

    add-int/lit8 v12, v8, 0x6

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v48

    add-int/lit8 v12, v8, 0x2

    aget-byte v12, v5, v12

    const/16 v13, 0xff

    and-int/2addr v12, v13

    add-int/lit8 v8, v8, 0x3

    aget-byte v8, v5, v8

    and-int/2addr v8, v13

    const-string v54, "Particle"

    const-wide/16 v46, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    move-object/from16 v43, v9

    move/from16 v52, v12

    move/from16 v53, v8

    invoke-direct/range {v43 .. v54}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;-><init>(FFJIIZZIILjava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_15
    const/16 v13, 0xff

    .line 61
    :goto_9
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_6

    .line 69
    :cond_16
    const/4 v12, 0x0

    :goto_a
    const/4 v6, 0x2

    if-ge v12, v6, :cond_18

    .line 70
    mul-int/lit8 v8, v12, 0x10

    add-int/lit16 v8, v8, 0x12f0

    .line 71
    aget-byte v9, v5, v8

    if-eqz v9, :cond_17

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;

    add-int/lit8 v11, v8, 0x8

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v11

    int-to-float v11, v11

    const/high16 v13, 0x40800000    # 4.0f

    div-float v26, v11, v13

    add-int/lit8 v11, v8, 0xa

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v13

    const/high16 v13, 0x40000000    # 2.0f

    add-float v27, v11, v13

    add-int/lit8 v8, v8, 0xc

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v28

    const-string v36, "Environment"

    const/16 v30, -0x1

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v25, v9

    invoke-direct/range {v25 .. v36}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;-><init>(FFJIIZZIILjava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    :cond_17
    add-int/lit8 v12, v12, 0x1

    goto :goto_a

    .line 73
    :cond_18
    const-string v6, "Live"

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;

    .line 74
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    move/from16 v8, v23

    int-to-float v8, v8

    const/high16 v9, 0x40800000    # 4.0f

    div-float/2addr v8, v9

    move/from16 v11, v21

    int-to-float v11, v11

    div-float v23, v11, v9

    const/16 v9, 0x1262

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v25

    .line 75
    const/16 v9, 0x129c

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v26

    const/16 v9, 0x12c4

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v28

    const/16 v9, 0x12c2

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v30

    .line 76
    const/16 v9, 0x12be

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v9

    int-to-short v9, v9

    const/16 v11, 0x12c0

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v11

    int-to-short v11, v11

    const/16 v12, 0x129c

    const/16 v13, 0x12d8

    invoke-static {v5, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v36

    move-object/from16 v17, v6

    move/from16 v18, v4

    move/from16 v19, v7

    move/from16 v21, v22

    move/from16 v22, v8

    move/from16 v31, v9

    move/from16 v32, v11

    move-object/from16 v33, v3

    move-object/from16 v34, v2

    move-object/from16 v35, v10

    move-object/from16 v37, v0

    move/from16 v41, v16

    invoke-direct/range {v17 .. v41}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;-><init>(IIIIFFIIJJIIILjava/util/List;Ljava/util/List;Ljava/util/List;[B[B[B[BII)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 74
    return-object v6

    .line 43
    :cond_19
    :goto_b
    const/4 v2, 0x0

    return-object v2

    .line 38
    :cond_1a
    :goto_c
    const/4 v2, 0x0

    return-object v2

    .line 77
    :catch_0
    move-exception v0

    move-object/from16 v2, v42

    goto :goto_12

    .line 36
    :cond_1b
    :goto_d
    const/4 v2, 0x0

    return-object v2

    .line 34
    :cond_1c
    :goto_e
    const/4 v2, 0x0

    return-object v2

    .line 77
    :catch_1
    move-exception v0

    move-object/from16 v42, v2

    goto :goto_12

    .line 30
    :cond_1d
    move-object/from16 v42, v2

    :goto_f
    move-object/from16 v2, v42

    :try_start_5
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 29
    :cond_1e
    :goto_10
    const/16 v0, 0x1e

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->valid([BI)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v0, "Different game"

    goto :goto_11

    :cond_1f
    move-object v0, v2

    :goto_11
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    const/4 v2, 0x0

    return-object v2

    .line 77
    :catch_2
    move-exception v0

    :goto_12
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
