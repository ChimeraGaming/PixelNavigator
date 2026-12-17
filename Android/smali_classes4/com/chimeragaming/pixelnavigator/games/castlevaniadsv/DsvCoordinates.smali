.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;
.super Ljava/lang/Object;
.source "DsvCoordinates.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static affineTransform([BFF)[F
    .locals 17

    .line 68
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x2

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x4

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x6

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v8

    int-to-float v8, v8

    .line 69
    mul-float v9, v2, v8

    mul-float v10, v4, v6

    sub-float/2addr v9, v10

    .line 70
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 71
    :cond_0
    const/16 v10, 0x8

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->i32([BI)I

    move-result v12

    int-to-float v12, v12

    const/16 v13, 0xc

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->i32([BI)I

    move-result v0

    int-to-float v0, v0

    .line 72
    const/high16 v13, 0x43800000    # 256.0f

    mul-float v14, v8, v13

    div-float/2addr v14, v9

    const/high16 v15, -0x3c800000    # -256.0f

    mul-float v16, v4, v15

    div-float v16, v16, v9

    neg-float v8, v8

    mul-float/2addr v8, v12

    mul-float/2addr v4, v0

    add-float/2addr v8, v4

    div-float/2addr v8, v9

    add-float v8, v8, p1

    mul-float/2addr v15, v6

    div-float/2addr v15, v9

    mul-float/2addr v13, v2

    div-float/2addr v13, v9

    mul-float/2addr v6, v12

    mul-float/2addr v2, v0

    sub-float/2addr v6, v2

    div-float/2addr v6, v9

    add-float v6, v6, p2

    const/16 v0, 0x9

    new-array v0, v0, [F

    aput v14, v0, v1

    const/4 v1, 0x1

    aput v16, v0, v1

    aput v8, v0, v3

    const/4 v1, 0x3

    aput v15, v0, v1

    aput v13, v0, v5

    const/4 v1, 0x5

    aput v6, v0, v1

    const/4 v1, 0x0

    aput v1, v0, v7

    const/4 v2, 0x7

    aput v1, v0, v2

    aput v11, v0, v10

    return-object v0
.end method

.method public static frame(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;
    .locals 39

    .line 15
    if-eqz p1, :cond_0

    const-wide/32 v0, 0x200000c

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x2000010

    .line 16
    :goto_0
    if-eqz p1, :cond_1

    const-wide/32 v2, 0x2000068

    goto :goto_1

    :cond_1
    const-wide/32 v2, 0x2000088

    .line 17
    :goto_1
    if-eqz p1, :cond_2

    const-wide/32 v4, 0x2000460

    goto :goto_2

    :cond_2
    const-wide/32 v4, 0x2000524

    .line 18
    :goto_2
    if-eqz p1, :cond_3

    const-wide/32 v6, 0x200a446

    goto :goto_3

    :cond_3
    const-wide/32 v6, 0x200a09a

    .line 19
    :goto_3
    if-eqz p1, :cond_4

    const-wide/32 v8, 0x2000314

    goto :goto_4

    :cond_4
    const-wide/32 v8, 0x200033c

    .line 20
    :goto_4
    :try_start_0
    const-string v11, "kotlin.Pair"

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    const-class v12, Ljava/lang/Object;

    const-class v13, Ljava/lang/Object;

    filled-new-array {v12, v13}, [Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v11

    .line 21
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 22
    const-wide/32 v13, 0x80000a0

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 v10, 0x1e

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v15, v13}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    if-eqz p1, :cond_5

    const/16 v16, 0x2

    goto :goto_5

    :cond_5
    const/16 v16, 0x56

    :goto_5
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 24
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const/4 v14, 0x4

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v13, v15}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const/16 v15, 0x19

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v13, v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/4 v13, 0x6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v10, v15}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/16 v17, 0x44

    if-eqz p1, :cond_6

    const/16 v18, 0x40

    goto :goto_6

    :cond_6
    move/from16 v18, v17

    :goto_6
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v10, v15}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    const-wide/32 v19, 0x2013266

    const-wide/32 v21, 0x20184f8

    const-wide/32 v23, 0x20000a1

    const-wide/32 v25, 0x3002b38

    const/16 v10, 0x10

    const/4 v15, 0x1

    if-nez p1, :cond_7

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 29
    :cond_7
    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const/4 v14, 0x4

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v13, v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    :goto_7
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    const-string v11, "readBatch"

    const-class v13, Ljava/util/List;

    sget-object v14, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v13, v14}, [Ljava/lang/Class;

    move-result-object v13

    .line 32
    invoke-virtual {v10, v11, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    const-wide/16 v13, 0x64

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v12, v11}, [Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v12, p0

    invoke-virtual {v10, v12, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    .line 33
    const-wide/32 v11, 0x80000a0

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 34
    if-eqz v11, :cond_20

    array-length v1, v11

    const/16 v12, 0x1e

    if-ne v1, v12, :cond_20

    if-eqz v0, :cond_20

    array-length v1, v0

    if-eqz p1, :cond_8

    const/4 v14, 0x2

    goto :goto_8

    :cond_8
    const/16 v14, 0x56

    :goto_8
    if-ne v1, v14, :cond_20

    const/4 v1, 0x0

    aget-byte v12, v0, v1

    .line 35
    if-eqz p1, :cond_9

    const/4 v13, 0x3

    goto :goto_9

    :cond_9
    const/4 v13, 0x4

    :goto_9
    if-ne v12, v13, :cond_20

    aget-byte v12, v0, v15

    if-nez v12, :cond_20

    if-nez p1, :cond_a

    const/16 v12, 0x54

    aget-byte v0, v0, v12

    if-ne v0, v15, :cond_20

    :cond_a
    new-instance v0, Ljava/lang/String;

    sget-object v12, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v13, 0x10

    invoke-direct {v0, v11, v1, v13, v12}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 38
    if-eqz p1, :cond_b

    const-string v12, "CASTLEVANIA1ACHE"

    goto :goto_a

    :cond_b
    const-string v12, "CASTLEVANIA2A2CE"

    :goto_a
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/16 v0, 0x12

    aget-byte v0, v11, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v12, 0x96

    if-ne v0, v12, :cond_20

    const/16 v0, 0x1c

    aget-byte v0, v11, v0

    if-eqz v0, :cond_c

    goto/16 :goto_17

    .line 40
    :cond_c
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 41
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v10, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz p1, :cond_d

    new-array v5, v15, [B

    aput-byte v15, v5, v1

    goto :goto_b

    :cond_d
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v10, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 42
    :goto_b
    if-eqz v0, :cond_1f

    array-length v6, v0

    const/4 v7, 0x4

    if-ne v6, v7, :cond_1f

    if-eqz v2, :cond_1f

    array-length v6, v2

    const/16 v7, 0x19

    if-ne v6, v7, :cond_1f

    if-eqz v3, :cond_1f

    array-length v6, v3

    const/4 v7, 0x6

    if-eq v6, v7, :cond_e

    goto/16 :goto_16

    .line 43
    :cond_e
    if-eqz v4, :cond_1e

    array-length v6, v4

    if-eqz p1, :cond_f

    const/16 v7, 0x40

    goto :goto_c

    :cond_f
    move/from16 v7, v17

    :goto_c
    if-ne v6, v7, :cond_1e

    if-eqz v5, :cond_1e

    array-length v6, v5

    if-eq v6, v15, :cond_10

    goto/16 :goto_15

    .line 44
    :cond_10
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->i32([BI)I

    move-result v0

    int-to-long v6, v0

    const-wide v8, 0xffffffffL

    and-long v28, v6, v8

    .line 45
    const-wide/32 v6, 0x8000000

    cmp-long v0, v28, v6

    if-ltz v0, :cond_1d

    const-wide/32 v6, 0x87ffffc

    cmp-long v0, v28, v6

    if-gtz v0, :cond_1d

    const-wide/16 v6, 0x3

    and-long v6, v28, v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-eqz v0, :cond_11

    goto/16 :goto_14

    .line 46
    :cond_11
    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v0

    int-to-float v0, v0

    const/4 v6, 0x4

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v3

    int-to-float v3, v3

    .line 47
    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->i32([BI)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x47800000    # 65536.0f

    div-float/2addr v6, v7

    add-float v30, v6, v0

    .line 48
    const/4 v6, 0x4

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->i32([BI)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v7

    add-float v31, v8, v3

    .line 49
    if-eqz p1, :cond_12

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v10, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    goto :goto_d

    :cond_12
    const/4 v7, 0x0

    .line 50
    :goto_d
    if-eqz p1, :cond_13

    move-wide/from16 v19, v21

    :cond_13
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 51
    if-eqz v8, :cond_1c

    :try_start_1
    array-length v9, v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz p1, :cond_14

    move v14, v6

    goto :goto_e

    :cond_14
    move v14, v15

    :goto_e
    if-eq v9, v14, :cond_15

    const/4 v1, 0x0

    goto :goto_13

    .line 52
    :cond_15
    if-eqz p1, :cond_16

    :try_start_2
    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->i32([BI)I

    move-result v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_f

    :cond_16
    :try_start_3
    aget-byte v6, v8, v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    and-int/lit16 v6, v6, 0xff

    .line 53
    :goto_f
    if-ltz v6, :cond_1b

    if-eqz p1, :cond_17

    const/4 v15, 0x2

    :cond_17
    if-le v6, v15, :cond_18

    goto :goto_12

    .line 54
    :cond_18
    :try_start_4
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    aget-byte v35, v5, v1

    const/16 v1, 0x18

    aget-byte v37, v2, v1

    .line 55
    if-eqz v7, :cond_1a

    array-length v1, v7

    const/16 v2, 0x10

    if-eq v1, v2, :cond_19

    goto :goto_10

    :cond_19
    invoke-static {v7, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->affineTransform([BFF)[F

    move-result-object v1

    move-object/from16 v38, v1

    goto :goto_11

    :cond_1a
    :goto_10
    const/16 v38, 0x0

    :goto_11
    move-object/from16 v27, v8

    move/from16 v32, v0

    move/from16 v33, v3

    move-object/from16 v34, v4

    move/from16 v36, v6

    invoke-direct/range {v27 .. v38}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;-><init>(JFFFF[BIII[F)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 54
    return-object v8

    .line 53
    :cond_1b
    :goto_12
    const/4 v1, 0x0

    return-object v1

    .line 56
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    goto :goto_18

    .line 51
    :cond_1c
    const/4 v1, 0x0

    :goto_13
    return-object v1

    .line 45
    :cond_1d
    :goto_14
    const/4 v1, 0x0

    return-object v1

    .line 43
    :cond_1e
    :goto_15
    const/4 v1, 0x0

    return-object v1

    .line 42
    :cond_1f
    :goto_16
    const/4 v1, 0x0

    return-object v1

    .line 39
    :cond_20
    :goto_17
    const/4 v1, 0x0

    return-object v1

    .line 56
    :catch_1
    move-exception v0

    .line 57
    :goto_18
    const/4 v1, 0x0

    return-object v1
.end method

.method private static i32([BI)I
    .locals 2

    .line 65
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->s16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static s16([BI)I
    .locals 1

    .line 62
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method
