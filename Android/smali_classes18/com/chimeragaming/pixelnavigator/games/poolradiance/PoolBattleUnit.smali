.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;
.super Ljava/lang/Object;
.source "PoolBattleUnit.java"


# instance fields
.field public final height:I

.field public final pixels:[I

.field public final width:I


# direct methods
.method constructor <init>(II[I)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->width:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->height:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->pixels:[I

    return-void
.end method

.method static pattern([B[II)I
    .locals 3

    .line 7
    div-int/lit16 v0, p2, 0x400

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 v1, 0x0

    aget p1, p1, v1

    and-int/lit16 p1, p1, 0xfe

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_1

    const/4 v2, 0x1

    aget p1, p1, v2

    and-int/lit16 p1, p1, 0xfe

    add-int/2addr p1, v0

    sub-int/2addr p1, v1

    goto :goto_0

    :cond_1
    sub-int/2addr v0, v1

    aget p1, p1, v0

    :goto_0
    if-ltz p1, :cond_2

    array-length v0, p0

    div-int/lit16 v0, v0, 0x400

    if-ge p1, v0, :cond_2

    mul-int/lit16 p1, p1, 0x400

    and-int/lit16 p2, p2, 0x3ff

    add-int/2addr p1, p2

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Original CHR bank"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static pixel([B[IIIII)I
    .locals 0

    .line 8
    mul-int/lit8 p2, p2, 0x10

    add-int/2addr p5, p2

    rsub-int/lit8 p2, p4, 0x7

    add-int/2addr p5, p3

    invoke-static {p0, p1, p5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->pattern([B[II)I

    move-result p3

    shr-int/2addr p3, p2

    and-int/lit8 p3, p3, 0x1

    add-int/lit8 p5, p5, 0x8

    invoke-static {p0, p1, p5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->pattern([B[II)I

    move-result p0

    shr-int/2addr p0, p2

    and-int/lit8 p0, p0, 0x1

    shl-int/lit8 p0, p0, 0x1

    or-int/2addr p0, p3

    return p0
.end method

.method public static render([B[B[I[B[BII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;
    .locals 33

    .line 9
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p5

    const/16 v3, 0xc

    if-lt v2, v3, :cond_1f

    const/16 v3, 0x1f

    if-gt v2, v3, :cond_1f

    move-object/from16 v3, p1

    array-length v4, v3

    const/high16 v5, 0x20000

    if-ne v4, v5, :cond_1f

    array-length v4, v1

    const/16 v5, 0x40

    if-ne v4, v5, :cond_1f

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    invoke-direct {v12, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;-><init>([B)V

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-virtual {v12, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->load([B[B)V

    const/16 v4, 0x3a

    iput v4, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->lowBank:I

    const/16 v4, 0x34

    iput v4, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->highBank:I

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    mul-int/lit8 v4, v2, 0x4

    add-int/lit16 v5, v4, 0x69a

    const/16 v14, 0x8

    aput v14, v13, v5

    add-int/lit8 v6, v5, 0x1

    aput v14, v13, v6

    if-ltz p6, :cond_0

    add-int/lit8 v6, v5, 0x3

    aput p6, v13, v6

    :cond_0
    mul-int/lit8 v6, v2, 0x16

    add-int/lit16 v6, v6, 0x6ccd

    const/4 v15, 0x2

    add-int/2addr v6, v15

    aget v6, v13, v6

    and-int/lit8 v6, v6, 0xf

    mul-int/lit8 v6, v6, 0x75

    add-int/lit16 v6, v6, 0x6001

    add-int/lit8 v7, v6, 0x10

    aget v7, v13, v7

    const/4 v11, 0x4

    ushr-int/2addr v7, v11

    and-int/lit8 v7, v7, 0x7

    const/4 v10, 0x3

    if-eq v7, v10, :cond_2

    if-ne v7, v11, :cond_1

    goto :goto_0

    :cond_1
    const/4 v7, 0x1

    move v9, v7

    goto :goto_1

    :cond_2
    :goto_0
    move v9, v15

    :goto_1
    add-int/2addr v5, v15

    aget v5, v13, v5

    const/16 v7, 0x41

    const/16 v16, 0x0

    if-le v5, v7, :cond_3

    return-object v16

    .line 10
    :cond_3
    const/16 v7, 0x18

    const/16 v17, 0x0

    aput v17, v13, v7

    const/16 v7, 0x17

    aput v17, v13, v7

    const/16 v7, 0x16

    aput v17, v13, v7

    const/16 v7, 0x15

    aput v17, v13, v7

    aput v4, v13, v11

    const/4 v4, 0x5

    const/16 v7, 0x20

    aput v7, v13, v4

    and-int/lit16 v4, v6, 0xff

    const/16 v7, 0x7c

    aput v4, v13, v7

    const/16 v4, 0x7d

    ushr-int/2addr v6, v14

    aput v6, v13, v4

    const/16 v4, 0x200

    :goto_2
    const/16 v6, 0x300

    if-ge v4, v6, :cond_4

    const/16 v6, 0xf8

    aput v6, v13, v4

    add-int/lit8 v4, v4, 0x4

    goto :goto_2

    :cond_4
    const v4, 0xf000

    new-array v4, v4, [I

    .line 11
    const/high16 v18, -0x1000000

    const/16 v19, 0x1000

    const/16 v20, 0x13

    const/16 v8, 0x33

    const/16 v7, 0x100

    if-ge v5, v8, :cond_d

    const/16 v6, 0x9d

    aget v6, v13, v6

    const v21, 0x7fbd6

    add-int v6, v6, v21

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v21, 0x93

    aget v21, v13, v21

    const/16 v22, 0x94

    aget v22, v13, v22

    shl-int/lit8 v22, v22, 0x8

    or-int v21, v21, v22

    or-int/lit16 v2, v2, 0x80

    const/16 v22, 0x1

    const v23, 0x89fb

    const/16 v24, 0x0

    const/16 v25, 0x0

    move v14, v6

    move-object v6, v12

    move/from16 v7, v23

    move/from16 v8, v24

    move v15, v9

    move/from16 v9, v25

    move/from16 v23, v10

    move v10, v2

    move/from16 v24, v11

    move/from16 v11, v22

    invoke-virtual/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->execute(IIIII)V

    iget v6, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    and-int/lit8 v22, v6, 0x3

    .line 12
    move/from16 v11, v17

    :goto_3
    if-ge v11, v15, :cond_c

    const/16 v6, 0x9e

    const/16 v10, 0x10

    aput v10, v13, v6

    mul-int/lit8 v6, v11, 0x2

    add-int/2addr v6, v10

    const/16 v23, 0x9f

    aput v6, v13, v23

    const/16 v25, 0x0

    const/16 v28, 0x1

    const v7, 0x8933

    const/4 v9, 0x0

    move-object v6, v12

    move v8, v2

    move/from16 v10, v25

    move/from16 v25, v11

    move/from16 v11, v28

    invoke-virtual/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->execute(IIIII)V

    iget v10, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    move/from16 v11, v17

    :goto_4
    const/16 v9, 0x10

    if-ge v11, v9, :cond_b

    move/from16 v8, v17

    :goto_5
    if-ge v8, v9, :cond_a

    mul-int/lit8 v6, v10, 0x4

    add-int v6, v21, v6

    div-int/lit8 v7, v11, 0x8

    const/16 v28, 0x2

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    div-int/lit8 v7, v8, 0x8

    add-int/2addr v6, v7

    const v7, 0xa000

    if-lt v6, v7, :cond_9

    const v9, 0xc000

    if-ge v6, v9, :cond_9

    mul-int/lit16 v9, v14, 0x2000

    add-int/2addr v9, v6

    sub-int/2addr v9, v7

    aget-byte v6, v0, v9

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x7dba

    aget v7, v13, v7

    if-eqz v7, :cond_6

    const/16 v9, 0x8

    if-lt v11, v9, :cond_6

    and-int/lit8 v7, v7, 0x1

    if-nez v7, :cond_5

    if-ge v8, v9, :cond_6

    goto :goto_6

    :cond_5
    if-lt v8, v9, :cond_6

    :goto_6
    move/from16 v6, v23

    :cond_6
    iget-object v7, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->chrBanks:[I

    and-int/lit8 v9, v11, 0x7

    and-int/lit8 v30, v8, 0x7

    aget v31, v13, v20

    const/16 v29, 0x10

    and-int/lit8 v31, v31, 0x10

    if-eqz v31, :cond_7

    move/from16 v31, v19

    goto :goto_7

    :cond_7
    move/from16 v31, v17

    :goto_7
    move/from16 p4, v10

    move-object v10, v4

    move-object/from16 v4, p1

    move v0, v5

    move-object v5, v7

    move v7, v9

    move/from16 v32, v8

    move/from16 v8, v30

    move/from16 v9, v31

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->pixel([B[IIIII)I

    move-result v4

    if-eqz v4, :cond_8

    add-int/lit16 v5, v11, 0x80

    const/16 v9, 0x100

    mul-int/2addr v5, v9

    add-int/lit16 v5, v5, 0x80

    mul-int/lit8 v6, v25, 0x10

    add-int/2addr v5, v6

    add-int v5, v5, v32

    mul-int/lit8 v6, v22, 0x4

    add-int/lit16 v6, v6, 0x3c0

    add-int/2addr v6, v4

    aget v4, v13, v6

    and-int/lit8 v4, v4, 0x3f

    aget v4, v1, v4

    or-int v4, v4, v18

    aput v4, v10, v5

    goto :goto_8

    :cond_8
    const/16 v9, 0x100

    :goto_8
    add-int/lit8 v8, v32, 0x1

    move v5, v0

    move-object v4, v10

    move/from16 v9, v29

    move-object/from16 v0, p0

    move/from16 v10, p4

    goto/16 :goto_5

    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native metatile address"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    move v0, v5

    move/from16 v29, v9

    move/from16 p4, v10

    const/16 v9, 0x100

    const/16 v28, 0x2

    move-object v10, v4

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v10, p4

    goto/16 :goto_4

    :cond_b
    move-object v10, v4

    move v0, v5

    const/16 v9, 0x100

    const/16 v28, 0x2

    add-int/lit8 v11, v25, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_3

    :cond_c
    move-object v10, v4

    move v0, v5

    const/16 v9, 0x100

    goto :goto_9

    .line 11
    :cond_d
    move-object v10, v4

    move v0, v5

    move v9, v7

    move/from16 v24, v11

    .line 14
    :goto_9
    const/16 v2, 0x33

    if-lt v0, v2, :cond_e

    const v0, 0x8c7f

    goto :goto_a

    :cond_e
    const v0, 0x8b30

    :goto_a
    move v7, v0

    const/4 v0, 0x0

    const/4 v11, 0x1

    const/4 v8, 0x0

    const/4 v2, 0x0

    move-object v6, v12

    move v14, v9

    move v9, v2

    move-object v2, v10

    move v10, v0

    invoke-virtual/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->execute(IIIII)V

    .line 15
    const/16 v0, 0x2fc

    :goto_b
    const/16 v4, 0x220

    const/16 v10, 0xf0

    if-lt v0, v4, :cond_18

    aget v11, v13, v0

    add-int/lit8 v4, v0, 0x1

    aget v15, v13, v4

    add-int/lit8 v4, v0, 0x2

    aget v9, v13, v4

    add-int/lit8 v4, v0, 0x3

    aget v21, v13, v4

    const/16 v4, 0xef

    if-lt v11, v4, :cond_f

    const/16 v26, 0x8

    goto/16 :goto_12

    :cond_f
    move/from16 v8, v17

    :goto_c
    const/16 v4, 0x8

    if-ge v8, v4, :cond_17

    move/from16 v7, v17

    :goto_d
    if-ge v7, v4, :cond_16

    add-int v6, v21, v7

    add-int/lit8 v4, v11, 0x1

    add-int v5, v4, v8

    if-ge v6, v14, :cond_14

    if-lt v5, v10, :cond_10

    move/from16 v29, v7

    move/from16 v22, v8

    move/from16 v23, v9

    const/16 v26, 0x8

    goto/16 :goto_11

    :cond_10
    and-int/lit16 v4, v9, 0x80

    if-eqz v4, :cond_11

    rsub-int/lit8 v4, v8, 0x7

    move/from16 v22, v4

    goto :goto_e

    :cond_11
    move/from16 v22, v8

    :goto_e
    and-int/lit8 v4, v9, 0x40

    if-eqz v4, :cond_12

    rsub-int/lit8 v4, v7, 0x7

    move/from16 v23, v4

    goto :goto_f

    :cond_12
    move/from16 v23, v7

    :goto_f
    iget-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->chrBanks:[I

    aget v25, v13, v20

    const/16 v26, 0x8

    and-int/lit8 v25, v25, 0x8

    if-eqz v25, :cond_13

    move/from16 v25, v19

    goto :goto_10

    :cond_13
    move/from16 v25, v17

    :goto_10
    move-object/from16 v27, v4

    move-object/from16 v4, p1

    move v14, v5

    move-object/from16 v5, v27

    move/from16 v27, v6

    move v6, v15

    move/from16 v29, v7

    move/from16 v7, v22

    move/from16 v22, v8

    move/from16 v8, v23

    move/from16 v23, v9

    move/from16 v9, v25

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->pixel([B[IIIII)I

    move-result v4

    if-eqz v4, :cond_15

    mul-int/lit16 v5, v14, 0x100

    add-int v5, v5, v27

    and-int/lit8 v6, v23, 0x3

    mul-int/lit8 v6, v6, 0x4

    add-int/lit16 v6, v6, 0x3d0

    add-int/2addr v6, v4

    aget v4, v13, v6

    and-int/lit8 v4, v4, 0x3f

    aget v4, v1, v4

    or-int v4, v4, v18

    aput v4, v2, v5

    goto :goto_11

    :cond_14
    move/from16 v29, v7

    move/from16 v22, v8

    move/from16 v23, v9

    const/16 v26, 0x8

    :cond_15
    :goto_11
    add-int/lit8 v7, v29, 0x1

    move/from16 v8, v22

    move/from16 v9, v23

    move/from16 v4, v26

    const/16 v14, 0x100

    goto :goto_d

    :cond_16
    move/from16 v26, v4

    move/from16 v22, v8

    move/from16 v23, v9

    add-int/lit8 v8, v22, 0x1

    const/16 v14, 0x100

    goto/16 :goto_c

    :cond_17
    move/from16 v26, v4

    :goto_12
    add-int/lit8 v0, v0, -0x4

    const/16 v14, 0x100

    goto/16 :goto_b

    .line 16
    :cond_18
    move v4, v10

    move/from16 v0, v17

    move v1, v0

    move v3, v1

    const/16 v7, 0x100

    :goto_13
    if-ge v0, v10, :cond_1b

    move/from16 v5, v17

    :goto_14
    const/16 v6, 0x100

    if-ge v5, v6, :cond_1a

    mul-int/lit16 v6, v0, 0x100

    add-int/2addr v6, v5

    aget v6, v2, v6

    if-eqz v6, :cond_19

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/lit8 v6, v5, 0x1

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v6, v0, 0x1

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_19
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_1b
    if-le v1, v7, :cond_1e

    if-gt v3, v4, :cond_1c

    goto :goto_16

    :cond_1c
    sub-int/2addr v1, v7

    sub-int/2addr v3, v4

    mul-int v0, v1, v3

    new-array v0, v0, [I

    move/from16 v5, v17

    :goto_15
    if-ge v5, v3, :cond_1d

    add-int v6, v4, v5

    const/16 v8, 0x100

    mul-int/2addr v6, v8

    add-int/2addr v6, v7

    mul-int v9, v5, v1

    invoke-static {v2, v6, v0, v9, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_1d
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;

    invoke-direct {v2, v1, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;-><init>(II[I)V

    return-object v2

    :cond_1e
    :goto_16
    return-object v16

    .line 9
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native unit source"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
