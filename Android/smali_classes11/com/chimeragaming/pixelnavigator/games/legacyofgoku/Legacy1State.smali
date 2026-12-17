.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;
.super Ljava/lang/Object;
.source "Legacy1State.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;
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


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->client:Ljava/lang/Object;

    .line 20
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->pair:Ljava/lang/reflect/Constructor;

    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->read:Ljava/lang/reflect/Method;

    .line 22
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

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->client:Ljava/lang/Object;

    const-wide/16 v2, 0x64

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

    .line 78
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static integer([BI)I
    .locals 1

    .line 79
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static ram(JI)Z
    .locals 4

    .line 77
    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr v0, p0

    const-wide/32 v2, 0x2040000

    cmp-long p2, v0, v2

    if-gtz p2, :cond_0

    const-wide/16 v0, 0x3

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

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

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->pair:Ljava/lang/reflect/Constructor;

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

.method private static valid([BI)Z
    .locals 0

    .line 25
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

.method private static word([BI)J
    .locals 2

    .line 80
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;
    .locals 47

    .line 28
    move-object/from16 v1, p0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 29
    const/16 v3, 0x1e

    const-wide/32 v4, 0x80000a0

    invoke-direct {v1, v0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->request(Ljava/util/List;JI)V

    const/16 v6, 0x7c0

    const-wide/32 v7, 0x3000000

    invoke-direct {v1, v0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->request(Ljava/util/List;JI)V

    const/16 v9, 0x1800

    const-wide/32 v10, 0x2003840

    invoke-direct {v1, v0, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->request(Ljava/util/List;JI)V

    .line 30
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v12

    .line 31
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v12, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v12, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v12, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 32
    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_1d

    new-instance v3, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v12, 0x0

    const/16 v13, 0x10

    invoke-direct {v3, v4, v12, v13, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v8, "DBZ LGCYGOKUALGE"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    const/16 v3, 0x12

    aget-byte v3, v4, v3

    const/16 v8, -0x6a

    if-ne v3, v8, :cond_1d

    const/16 v3, 0x1c

    aget-byte v3, v4, v3

    if-nez v3, :cond_1d

    .line 33
    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->valid([BI)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_d

    .line 34
    :cond_0
    const/16 v3, 0x5fc

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->integer([BI)I

    move-result v14

    const/16 v3, 0x5f8

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v15

    const/16 v3, 0x5fa

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v3

    const/16 v4, 0x610

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->integer([BI)I

    move-result v4

    .line 35
    const/16 v6, 0x7b8

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v8

    .line 36
    if-ltz v14, :cond_1c

    const/16 v6, 0x2a

    if-ge v14, v6, :cond_1c

    const/16 v6, 0x600

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v16

    int-to-long v12, v14

    const-wide/16 v18, 0x34

    mul-long v18, v18, v12

    const-wide/32 v20, 0x81c7c48

    add-long v18, v18, v20

    cmp-long v16, v16, v18

    if-nez v16, :cond_1c

    const/16 v6, 0x604

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v17

    const-wide/16 v19, 0x2c

    mul-long v12, v12, v19

    const-wide/32 v19, 0x81c9214

    add-long v12, v12, v19

    cmp-long v6, v17, v12

    if-nez v6, :cond_1c

    const/16 v6, 0xa0

    if-lt v15, v6, :cond_1c

    if-lt v3, v6, :cond_1c

    const/16 v12, 0x2000

    if-gt v15, v12, :cond_1c

    if-gt v3, v12, :cond_1c

    const/4 v12, 0x1

    if-lt v4, v12, :cond_1c

    const/16 v13, 0x60

    if-gt v4, v13, :cond_1c

    const-wide/32 v17, 0x2003880

    cmp-long v13, v8, v17

    if-eqz v13, :cond_1

    goto/16 :goto_c

    .line 38
    :cond_1
    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/16 v12, 0x1d0

    move/from16 v18, v3

    const-wide/32 v2, 0x30005f0

    invoke-direct {v1, v0, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->request(Ljava/util/List;JI)V

    .line 39
    const/4 v12, 0x0

    :goto_0
    const-wide/32 v21, 0x8005605

    if-ge v12, v4, :cond_6

    .line 40
    mul-int/lit8 v2, v12, 0x4

    add-int/lit16 v2, v2, 0x614

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v2

    .line 41
    cmp-long v25, v2, v10

    if-ltz v25, :cond_5

    const-wide/32 v25, 0x2005000

    cmp-long v25, v2, v25

    if-gtz v25, :cond_5

    move-object/from16 v25, v7

    sub-long v6, v2, v10

    const-wide/16 v27, 0x40

    rem-long v27, v6, v27

    const-wide/16 v29, 0x0

    cmp-long v27, v27, v29

    if-nez v27, :cond_5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 42
    :cond_2
    long-to-int v2, v6

    .line 43
    add-int/lit8 v3, v2, 0x38

    move-object/from16 v7, v25

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v27

    cmp-long v3, v27, v21

    if-nez v3, :cond_4

    .line 44
    add-int/lit8 v2, v2, 0x3c

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v2

    .line 45
    const/16 v6, 0xa0

    invoke-static {v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->ram(JI)Z

    move-result v21

    if-nez v21, :cond_3

    const/4 v2, 0x0

    return-object v2

    .line 46
    :cond_3
    invoke-direct {v1, v0, v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->request(Ljava/util/List;JI)V

    .line 39
    :cond_4
    add-int/lit8 v12, v12, 0x1

    const-wide/32 v2, 0x30005f0

    const/16 v6, 0xa0

    goto :goto_0

    .line 41
    :cond_5
    :goto_1
    const/4 v2, 0x0

    return-object v2

    .line 49
    :cond_6
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const/4 v2, 0x0

    return-object v2

    .line 50
    :cond_7
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    const-wide/32 v2, 0x30005f0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 51
    const/16 v3, 0x1d0

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->valid([BI)Z

    move-result v3

    if-nez v3, :cond_8

    const/4 v2, 0x0

    return-object v2

    .line 52
    :cond_8
    const/16 v3, 0x8

    :goto_2
    const/16 v6, 0x18

    if-ge v3, v6, :cond_a

    aget-byte v6, v2, v3

    add-int/lit16 v12, v3, 0x5f0

    aget-byte v12, v5, v12

    if-eq v6, v12, :cond_9

    const/4 v2, 0x0

    return-object v2

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 53
    :cond_a
    const/16 v3, 0x20

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->integer([BI)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-ne v3, v4, :cond_1b

    const/16 v3, 0x1c8

    :try_start_1
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    cmp-long v3, v12, v8

    if-eqz v3, :cond_b

    const/4 v1, 0x0

    goto/16 :goto_b

    .line 54
    :cond_b
    const/4 v3, 0x0

    :goto_3
    if-ge v3, v4, :cond_d

    mul-int/lit8 v6, v3, 0x4

    add-int/lit8 v12, v6, 0x24

    :try_start_2
    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v12

    add-int/lit16 v6, v6, 0x614

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v23
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    cmp-long v6, v12, v23

    if-eqz v6, :cond_c

    const/4 v2, 0x0

    return-object v2

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 55
    :cond_d
    :try_start_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 56
    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v4, :cond_18

    .line 57
    mul-int/lit8 v12, v6, 0x4

    add-int/lit16 v12, v12, 0x614

    :try_start_4
    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v28

    sub-long v12, v28, v10

    long-to-int v12, v12

    .line 58
    add-int/lit8 v13, v12, 0x20

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v13

    int-to-short v13, v13

    add-int/lit8 v10, v12, 0x22

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v10

    int-to-short v10, v10

    add-int/lit8 v11, v12, 0x15

    aget-byte v11, v7, v11

    and-int/lit16 v11, v11, 0xff

    .line 59
    add-int/lit8 v1, v12, 0x38

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v39

    .line 60
    const/16 v1, -0x80

    if-lt v13, v1, :cond_16

    const/16 v1, -0x80

    if-lt v10, v1, :cond_16

    add-int/lit16 v1, v15, 0x80

    if-gt v13, v1, :cond_16

    move/from16 v1, v18

    move/from16 v18, v4

    add-int/lit16 v4, v1, 0x80

    if-gt v10, v4, :cond_15

    const-wide/32 v30, 0x8002553

    cmp-long v4, v39, v30

    if-nez v4, :cond_e

    move-object/from16 v25, v0

    move-object/from16 v20, v5

    move-wide/from16 v45, v8

    goto/16 :goto_9

    .line 61
    :cond_e
    cmp-long v4, v28, v8

    if-nez v4, :cond_f

    const/4 v4, 0x1

    goto :goto_5

    :cond_f
    const/4 v4, 0x0

    .line 62
    :goto_5
    nop

    .line 63
    cmp-long v20, v39, v21

    if-nez v20, :cond_14

    if-nez v4, :cond_14

    .line 64
    move-object/from16 v20, v5

    add-int/lit8 v5, v12, 0x3c

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v30

    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 65
    move-object/from16 v25, v0

    const/16 v0, 0xa0

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->valid([BI)Z

    move-result v26

    if-eqz v26, :cond_13

    const/16 v0, 0x9a

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v0

    move-wide/from16 v45, v8

    const/4 v8, 0x2

    if-ne v0, v8, :cond_13

    const/4 v0, 0x0

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->half([BI)I

    move-result v8

    const/16 v9, 0x22

    if-le v8, v9, :cond_10

    goto :goto_7

    .line 66
    :cond_10
    const/16 v8, 0x4c

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->integer([BI)I

    move-result v8

    const/16 v9, 0x50

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->integer([BI)I

    move-result v5

    .line 67
    if-ltz v8, :cond_12

    if-gt v8, v5, :cond_12

    if-gtz v5, :cond_11

    goto :goto_6

    :cond_11
    move/from16 v43, v5

    move/from16 v42, v8

    goto :goto_8

    :cond_12
    :goto_6
    const/4 v1, 0x0

    return-object v1

    .line 65
    :cond_13
    :goto_7
    const/4 v1, 0x0

    return-object v1

    .line 63
    :cond_14
    move-object/from16 v25, v0

    move-object/from16 v20, v5

    move-wide/from16 v45, v8

    const/4 v0, 0x0

    .line 69
    const/4 v5, -0x1

    move/from16 v43, v0

    move/from16 v42, v5

    :goto_8
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    add-int/lit8 v8, v12, 0x8

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v33

    add-int/lit8 v8, v12, 0x13

    aget-byte v8, v7, v8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v12, 0x12

    aget-byte v9, v7, v9

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v0, v12, 0x1c

    .line 70
    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->word([BI)J

    move-result-wide v37

    add-int/lit8 v12, v12, 0x14

    aget-byte v0, v7, v12

    and-int/lit16 v0, v0, 0xff

    move/from16 v41, v0

    move-object/from16 v27, v5

    move/from16 v30, v13

    move/from16 v31, v10

    move/from16 v32, v11

    move/from16 v35, v8

    move/from16 v36, v9

    move/from16 v44, v4

    invoke-direct/range {v27 .. v44}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;-><init>(JIIIJIIJJIIIZ)V

    .line 71
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v4, :cond_17

    move-object v3, v5

    goto :goto_9

    .line 60
    :cond_15
    move-object/from16 v25, v0

    move-object/from16 v20, v5

    move-wide/from16 v45, v8

    goto :goto_9

    :cond_16
    move-object/from16 v25, v0

    move-object/from16 v20, v5

    move-wide/from16 v45, v8

    move/from16 v1, v18

    move/from16 v18, v4

    .line 56
    :cond_17
    :goto_9
    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v18

    move-object/from16 v5, v20

    move-object/from16 v0, v25

    move-wide/from16 v8, v45

    const-wide/32 v10, 0x2003840

    move/from16 v18, v1

    move-object/from16 v1, p0

    goto/16 :goto_4

    .line 73
    :cond_18
    move/from16 v1, v18

    if-eqz v3, :cond_1a

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    if-ltz v0, :cond_1a

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    if-ltz v0, :cond_1a

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    if-ge v0, v15, :cond_1a

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    if-lt v0, v1, :cond_19

    goto :goto_a

    .line 74
    :cond_19
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    move-object v13, v0

    move/from16 v16, v1

    move-object/from16 v17, v3

    move-object/from16 v18, v2

    invoke-direct/range {v13 .. v18}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;-><init>(IIILcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;Ljava/util/List;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    return-object v0

    .line 73
    :cond_1a
    :goto_a
    const/4 v1, 0x0

    return-object v1

    .line 75
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    goto :goto_e

    .line 53
    :cond_1b
    const/4 v1, 0x0

    :goto_b
    return-object v1

    .line 37
    :cond_1c
    :goto_c
    const/4 v1, 0x0

    return-object v1

    .line 33
    :cond_1d
    :goto_d
    const/4 v1, 0x0

    return-object v1

    .line 75
    :catch_1
    move-exception v0

    :goto_e
    const/4 v1, 0x0

    return-object v1
.end method
