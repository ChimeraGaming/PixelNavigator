.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems;
.super Ljava/lang/Object;
.source "GoldenSunItems.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static inside(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;FF)Z
    .locals 2

    .line 48
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    add-int/2addr p1, p0

    int-to-float p0, p1

    cmpg-float p0, p2, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static read(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;[B[B[BJ[B)Ljava/util/List;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;",
            "[B[B[BJ[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;",
            ">;"
        }
    .end annotation

    .line 10
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p6

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_1f

    if-nez p2, :cond_0

    move-object v1, v3

    goto/16 :goto_15

    .line 11
    :cond_0
    const/4 v5, 0x0

    :goto_0
    add-int/lit8 v6, v5, 0xc

    array-length v7, v1

    if-gt v6, v7, :cond_1e

    .line 12
    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_1

    move-object v1, v3

    goto/16 :goto_14

    :cond_1
    and-int/lit8 v9, v7, 0xf

    const/4 v10, 0x3

    if-eq v9, v10, :cond_2

    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    goto/16 :goto_13

    .line 13
    :cond_2
    add-int/lit8 v9, v5, 0x8

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v9

    ushr-int/lit8 v10, v9, 0x14

    and-int/lit16 v10, v10, 0xfff

    .line 14
    const/4 v11, 0x2

    const/4 v12, 0x1

    if-eq v10, v12, :cond_3

    if-eq v10, v11, :cond_3

    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    goto/16 :goto_13

    .line 15
    :cond_3
    add-int/lit8 v13, v5, 0x6

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v13

    add-int/lit8 v5, v5, 0x4

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    const v14, 0xffff

    and-int/2addr v9, v14

    .line 16
    nop

    .line 17
    if-eq v13, v14, :cond_7

    and-int/lit16 v14, v13, 0xfff

    shr-int/lit8 v15, v14, 0x3

    aget-byte v15, p2, v15

    and-int/lit8 v14, v14, 0x7

    shl-int v14, v12, v14

    and-int/2addr v14, v15

    if-eqz v14, :cond_4

    move v14, v12

    goto :goto_1

    :cond_4
    const/4 v14, 0x0

    :goto_1
    and-int/lit16 v15, v13, 0x1000

    if-nez v15, :cond_5

    move v15, v12

    goto :goto_2

    :cond_5
    const/4 v15, 0x0

    :goto_2
    if-ne v14, v15, :cond_6

    move v14, v12

    goto :goto_3

    :cond_6
    const/4 v14, 0x0

    :goto_3
    move/from16 v23, v14

    goto :goto_4

    :cond_7
    const/16 v23, 0x0

    .line 18
    :goto_4
    and-int/lit8 v14, v7, 0x10

    if-eqz v14, :cond_8

    const/16 v14, 0x41

    if-ge v5, v14, :cond_8

    move v14, v12

    goto :goto_5

    :cond_8
    const/4 v14, 0x0

    .line 19
    :goto_5
    const/16 v15, 0x13

    const/16 v8, 0x64

    if-ne v7, v15, :cond_9

    if-ne v5, v8, :cond_9

    move v7, v12

    goto :goto_6

    :cond_9
    const/4 v7, 0x0

    .line 20
    :goto_6
    if-eqz v23, :cond_a

    if-ne v10, v11, :cond_a

    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    goto/16 :goto_13

    .line 21
    :cond_a
    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->map:I

    const/4 v12, 0x6

    if-ne v15, v12, :cond_c

    const/16 v12, 0xf41

    if-ne v13, v12, :cond_c

    if-ne v5, v8, :cond_c

    const/16 v8, 0xbc

    if-ne v9, v8, :cond_c

    .line 23
    if-nez v23, :cond_b

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/high16 v15, 0x43080000    # 136.0f

    const/high16 v16, 0x43080000    # 136.0f

    const/16 v18, 0x0

    const/16 v20, 0x1

    move-object v14, v5

    move/from16 v17, v9

    move/from16 v19, v13

    invoke-direct/range {v14 .. v22}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;-><init>(FFIZIZZZ)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    goto/16 :goto_13

    .line 26
    :cond_c
    if-eqz v14, :cond_11

    .line 27
    mul-int/lit8 v5, v5, 0x4

    add-int/lit8 v5, v5, 0x14

    move-object/from16 v8, p3

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v5

    int-to-long v14, v5

    const-wide v16, 0xffffffffL

    and-long v14, v14, v16

    sub-long v14, v14, p4

    long-to-int v5, v14

    .line 28
    if-ltz v5, :cond_10

    array-length v12, v2

    add-int/lit8 v12, v12, -0x70

    if-le v5, v12, :cond_d

    goto :goto_8

    .line 29
    :cond_d
    add-int/lit8 v12, v5, 0x8

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v12

    int-to-float v12, v12

    const/high16 v14, 0x47800000    # 65536.0f

    div-float v15, v12, v14

    add-int/lit8 v12, v5, 0x10

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v12

    add-int/lit8 v5, v5, 0xc

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v5

    sub-int/2addr v12, v5

    int-to-float v5, v12

    div-float/2addr v5, v14

    .line 30
    invoke-static {v0, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems;->inside(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;FF)Z

    move-result v12

    if-eqz v12, :cond_f

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    if-ne v10, v11, :cond_e

    const/16 v18, 0x1

    goto :goto_7

    :cond_e
    const/16 v18, 0x0

    :goto_7
    const/16 v20, 0x0

    move-object v14, v12

    move/from16 v16, v5

    move/from16 v17, v9

    move/from16 v19, v13

    move/from16 v21, v23

    move/from16 v22, v7

    invoke-direct/range {v14 .. v22}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;-><init>(FFIZIZZZ)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    :cond_f
    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    goto/16 :goto_13

    .line 28
    :cond_10
    :goto_8
    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    goto/16 :goto_13

    .line 32
    :cond_11
    move-object/from16 v8, p3

    const/16 v12, 0x4000

    new-array v15, v12, [Z

    .line 33
    const/4 v14, 0x0

    :goto_9
    if-ge v14, v12, :cond_1d

    .line 34
    aget-boolean v16, v15, v14

    if-nez v16, :cond_1c

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->grid:[B

    mul-int/lit8 v16, v14, 0x4

    add-int/lit8 v16, v16, 0x2

    aget-byte v4, v4, v16

    and-int/lit16 v4, v4, 0xff

    if-eq v4, v5, :cond_12

    move-object v1, v3

    move/from16 v25, v6

    move/from16 v26, v7

    move/from16 v28, v9

    move v4, v10

    move v6, v11

    move v7, v14

    move-object v8, v15

    const/4 v10, 0x1

    const/16 v24, 0x0

    goto/16 :goto_12

    .line 35
    :cond_12
    new-array v4, v12, [I

    const/16 v24, 0x0

    aput v14, v4, v24

    const/16 v16, 0x1

    aput-boolean v16, v15, v14

    const-wide/16 v16, 0x0

    move/from16 v25, v6

    move/from16 v26, v7

    move-wide/from16 v1, v16

    move-wide v6, v1

    move/from16 v11, v24

    const/4 v12, 0x1

    .line 36
    :goto_a
    if-ge v11, v12, :cond_19

    .line 37
    add-int/lit8 v16, v11, 0x1

    aget v11, v4, v11

    rem-int/lit16 v8, v11, 0x80

    move/from16 v17, v14

    div-int/lit16 v14, v11, 0x80

    mul-int/lit8 v18, v8, 0x10

    move-object/from16 v27, v3

    add-int/lit8 v3, v18, 0x8

    move/from16 v28, v9

    move/from16 v29, v10

    int-to-long v9, v3

    add-long/2addr v1, v9

    mul-int/lit8 v3, v14, 0x10

    add-int/lit8 v3, v3, 0x8

    int-to-long v9, v3

    add-long/2addr v6, v9

    .line 38
    if-lez v8, :cond_13

    add-int/lit8 v3, v11, -0x1

    goto :goto_b

    :cond_13
    const/4 v3, -0x1

    :goto_b
    const/16 v9, 0x7f

    if-ge v8, v9, :cond_14

    add-int/lit8 v8, v11, 0x1

    goto :goto_c

    :cond_14
    const/4 v8, -0x1

    :goto_c
    if-lez v14, :cond_15

    add-int/lit8 v10, v11, -0x80

    goto :goto_d

    :cond_15
    const/4 v10, -0x1

    :goto_d
    if-ge v14, v9, :cond_16

    add-int/lit16 v11, v11, 0x80

    goto :goto_e

    :cond_16
    const/4 v11, -0x1

    :goto_e
    filled-new-array {v3, v8, v10, v11}, [I

    move-result-object v3

    .line 39
    move/from16 v8, v24

    :goto_f
    const/4 v9, 0x4

    if-ge v8, v9, :cond_18

    aget v9, v3, v8

    if-ltz v9, :cond_17

    aget-boolean v10, v15, v9

    if-nez v10, :cond_17

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->grid:[B

    mul-int/lit8 v11, v9, 0x4

    const/4 v14, 0x2

    add-int/2addr v11, v14

    aget-byte v10, v10, v11

    and-int/lit16 v10, v10, 0xff

    if-ne v10, v5, :cond_17

    const/4 v10, 0x1

    aput-boolean v10, v15, v9

    add-int/lit8 v11, v12, 0x1

    aput v9, v4, v12

    move v12, v11

    goto :goto_10

    :cond_17
    const/4 v10, 0x1

    :goto_10
    add-int/lit8 v8, v8, 0x1

    goto :goto_f

    .line 40
    :cond_18
    const/4 v10, 0x1

    move-object/from16 v8, p3

    move/from16 v11, v16

    move/from16 v14, v17

    move-object/from16 v3, v27

    move/from16 v9, v28

    move/from16 v10, v29

    goto :goto_a

    .line 41
    :cond_19
    move-object/from16 v27, v3

    move/from16 v28, v9

    move/from16 v29, v10

    move/from16 v17, v14

    const/4 v10, 0x1

    long-to-float v1, v1

    int-to-float v2, v12

    div-float/2addr v1, v2

    long-to-float v3, v6

    div-float v2, v3, v2

    .line 42
    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems;->inside(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;FF)Z

    move-result v3

    if-eqz v3, :cond_1b

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    move/from16 v4, v29

    const/4 v6, 0x2

    if-ne v4, v6, :cond_1a

    move/from16 v18, v10

    goto :goto_11

    :cond_1a
    move/from16 v18, v24

    :goto_11
    const/16 v20, 0x1

    move/from16 v7, v17

    move-object v14, v3

    move-object v8, v15

    move v15, v1

    move/from16 v16, v2

    move/from16 v17, v28

    move/from16 v19, v13

    move/from16 v21, v23

    move/from16 v22, v26

    invoke-direct/range {v14 .. v22}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;-><init>(FFIZIZZZ)V

    move-object/from16 v1, v27

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_1b
    move-object v8, v15

    move/from16 v7, v17

    move-object/from16 v1, v27

    move/from16 v4, v29

    const/4 v6, 0x2

    goto :goto_12

    .line 34
    :cond_1c
    move-object v1, v3

    move/from16 v25, v6

    move/from16 v26, v7

    move/from16 v28, v9

    move v4, v10

    move v6, v11

    move v7, v14

    move-object v8, v15

    const/4 v10, 0x1

    const/16 v24, 0x0

    .line 33
    :goto_12
    add-int/lit8 v14, v7, 0x1

    move-object/from16 v2, p6

    move-object v3, v1

    move v10, v4

    move v11, v6

    move-object v15, v8

    move/from16 v6, v25

    move/from16 v7, v26

    move/from16 v9, v28

    const/16 v12, 0x4000

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    goto/16 :goto_9

    :cond_1d
    move-object v1, v3

    move/from16 v25, v6

    const/16 v24, 0x0

    .line 11
    :goto_13
    move-object/from16 v2, p6

    move-object v3, v1

    move/from16 v5, v25

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_1e
    move-object v1, v3

    .line 46
    :goto_14
    return-object v1

    .line 10
    :cond_1f
    move-object v1, v3

    :goto_15
    return-object v1
.end method
