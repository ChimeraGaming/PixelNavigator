.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;
.super Ljava/lang/Object;
.source "DawnOfSoulsTitleState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;
    }
.end annotation


# static fields
.field static final CONTROL:J = 0x2002370L

.field static final PATCH:[B

.field static final STATE:J = 0x2001f1cL


# instance fields
.field final client:Ljava/lang/Object;

.field lastChoice:I

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field status:Ljava/lang/String;

.field verifiedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->PATCH:[B

    return-void

    :array_0
    .array-data 1
        0x6ct
        -0x7et
        -0x77t
        -0x7et
        -0x72t
        -0x7et
        -0x7ct
        -0x7ft
        0x40t
        -0x7et
        0x61t
        -0x7et
        -0x7ft
        -0x7et
        -0x74t
        -0x7et
    .end array-data
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "Title Select"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    .line 19
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->read:Ljava/lang/reflect/Method;

    .line 21
    return-void
.end method

.method static screen([B)I
    .locals 10

    .line 24
    const/4 v0, -0x2

    if-eqz p0, :cond_9

    array-length v1, p0

    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    goto :goto_2

    .line 25
    :cond_0
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v1

    .line 26
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    const/4 v6, 0x0

    const/4 v7, 0x4

    if-nez v5, :cond_1

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v8

    cmp-long v5, v8, v3

    if-nez v5, :cond_1

    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v8

    cmp-long v3, v8, v3

    if-nez v3, :cond_1

    return v6

    .line 27
    :cond_1
    aget-byte v3, p0, v7

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    aget-byte p0, p0, v7

    if-eq p0, v4, :cond_2

    return v0

    .line 28
    :cond_2
    const-wide/32 v7, 0x8edebb8

    cmp-long p0, v1, v7

    if-nez p0, :cond_3

    const/4 p0, -0x1

    return p0

    .line 29
    :cond_3
    const-wide/32 v7, 0x8ede9e0

    cmp-long p0, v1, v7

    if-eqz p0, :cond_8

    const-wide/32 v7, 0x8edeb00

    cmp-long p0, v1, v7

    if-eqz p0, :cond_8

    const-wide/32 v7, 0x8edc678

    cmp-long p0, v1, v7

    if-eqz p0, :cond_8

    const-wide/32 v7, 0x8edc7b8

    cmp-long p0, v1, v7

    if-nez p0, :cond_4

    goto :goto_1

    .line 30
    :cond_4
    const-wide/32 v5, 0x8edec48

    cmp-long p0, v1, v5

    if-nez p0, :cond_5

    const/4 p0, 0x2

    return p0

    .line 31
    :cond_5
    const-wide/32 v5, 0x8edde68

    cmp-long p0, v1, v5

    if-eqz p0, :cond_7

    const-wide/32 v5, 0x8eddf98

    cmp-long p0, v1, v5

    if-nez p0, :cond_6

    goto :goto_0

    .line 32
    :cond_6
    return v0

    .line 31
    :cond_7
    :goto_0
    return v4

    .line 29
    :cond_8
    :goto_1
    return v6

    .line 24
    :cond_9
    :goto_2
    return v0
.end method

.method static shell([B)Z
    .locals 1

    .line 34
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->screen([B)I

    move-result p0

    const/4 v0, -0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method batch(Ljava/util/List;)Ljava/util/Map;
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

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->client:Ljava/lang/Object;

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

.method readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;
    .locals 22

    .line 40
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->verifiedAt:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    const/4 v7, 0x0

    if-eqz v0, :cond_1

    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->verifiedAt:J

    sub-long v10, v4, v10

    const-wide/32 v12, 0x3b9aca00

    cmp-long v0, v10, v12

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v7

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 41
    :goto_1
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v12, 0x2001f1c

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    const/16 v15, 0xc

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v14, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v16, 0x2002370

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/16 v14, 0x20

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v11, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    const-wide/32 v18, 0x819a324

    const/16 v3, 0x1e

    const-wide/32 v20, 0x80000a0

    if-eqz v0, :cond_2

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v11, v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->PATCH:[B

    array-length v9, v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    :cond_2
    invoke-virtual {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 44
    if-eqz v8, :cond_12

    array-length v10, v8

    if-ne v10, v15, :cond_12

    if-eqz v9, :cond_12

    array-length v10, v9

    if-eq v10, v14, :cond_3

    goto/16 :goto_9

    .line 45
    :cond_3
    const/16 v10, 0x1c

    const/4 v11, 0x4

    if-eqz v0, :cond_8

    .line 46
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 47
    if-eqz v0, :cond_7

    if-nez v6, :cond_4

    goto :goto_3

    .line 48
    :cond_4
    array-length v14, v0

    if-ne v14, v3, :cond_6

    const-string v3, "FF1&2DAWNOFS"

    new-instance v14, Ljava/lang/String;

    sget-object v12, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v14, v0, v7, v15, v12}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "BFFE"

    new-instance v12, Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v12, v0, v15, v11, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 49
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x12

    aget-byte v3, v0, v3

    const/16 v12, -0x6a

    if-ne v3, v12, :cond_6

    aget-byte v0, v0, v10

    if-nez v0, :cond_6

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->PATCH:[B

    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    .line 52
    :cond_5
    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->verifiedAt:J

    goto :goto_4

    .line 50
    :cond_6
    :goto_2
    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->verifiedAt:J

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 47
    :cond_7
    :goto_3
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 54
    :cond_8
    :goto_4
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->screen([B)I

    move-result v0

    .line 55
    const/4 v3, -0x2

    if-ne v0, v3, :cond_9

    const-string v0, "Not title selection"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 56
    :cond_9
    const/4 v3, -0x1

    const/16 v4, 0x8

    if-ne v0, v3, :cond_a

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v5

    const-wide/32 v12, 0x8edbf70

    cmp-long v3, v5, v12

    if-nez v3, :cond_a

    .line 57
    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v5

    const-wide/32 v12, 0x82974f0

    cmp-long v3, v5, v12

    if-nez v3, :cond_a

    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v3

    const/16 v5, 0x10

    if-ne v3, v5, :cond_a

    const/4 v6, 0x1

    goto :goto_5

    :cond_a
    move v6, v7

    .line 58
    :goto_5
    if-ltz v0, :cond_b

    move v3, v0

    goto :goto_6

    :cond_b
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->lastChoice:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    :goto_6
    const/16 v5, 0x18

    const-string v7, "Title Select"

    if-eqz v6, :cond_d

    :try_start_1
    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v3

    if-ltz v3, :cond_c

    const/4 v12, 0x2

    if-le v3, v12, :cond_d

    :cond_c
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 60
    :cond_d
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v18, 0x2001f1c

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v14, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v13, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    invoke-virtual {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v5

    const-wide/32 v12, 0x2001f1c

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v5, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 62
    if-eqz v12, :cond_11

    array-length v13, v12

    if-ne v13, v15, :cond_11

    if-eqz v5, :cond_11

    array-length v13, v5

    if-eq v13, v10, :cond_e

    goto :goto_8

    .line 63
    :cond_e
    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->screen([B)I

    move-result v10

    if-ne v10, v0, :cond_10

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v13

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v16

    cmp-long v0, v13, v16

    if-nez v0, :cond_10

    if-eqz v6, :cond_f

    .line 64
    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v12

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v10

    cmp-long v0, v12, v10

    if-nez v0, :cond_10

    .line 65
    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v10

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v12

    cmp-long v0, v10, v12

    if-nez v0, :cond_10

    .line 66
    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v4

    if-ne v0, v4, :cond_10

    .line 67
    const/16 v0, 0x18

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    if-eq v3, v0, :cond_f

    goto :goto_7

    .line 68
    :cond_f
    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->lastChoice:I

    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;-><init>(I)V

    return-object v0

    .line 67
    :cond_10
    :goto_7
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 62
    :cond_11
    :goto_8
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 44
    :cond_12
    :goto_9
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 69
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
