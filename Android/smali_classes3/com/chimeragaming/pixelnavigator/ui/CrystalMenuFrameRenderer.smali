.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;
.super Ljava/lang/Object;
.source "CrystalMenuFrameRenderer.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static channel(D)I
    .locals 2

    .line 15
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    const-wide v0, 0x3fdd1745d1745d17L    # 0.45454545454545453

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    const-wide v0, 0x406fe00000000000L    # 255.0

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    const/16 p1, 0xff

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static color(ILjava/util/Map;)I
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 11
    and-int/lit16 p0, p0, 0x7fff

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 12
    :cond_0
    and-int/lit8 p1, p0, 0x1f

    int-to-double v0, p1

    const-wide/high16 v2, 0x403f000000000000L    # 31.0

    div-double/2addr v0, v2

    const-wide v4, 0x3ffb333333333333L    # 1.7

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    shr-int/lit8 p1, p0, 0x5

    and-int/lit8 p1, p1, 0x1f

    int-to-double v6, p1

    div-double/2addr v6, v2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    int-to-double p0, p0

    div-double/2addr p0, v2

    invoke-static {p0, p1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    .line 13
    const-wide v2, 0x3fea3d70a3d70a3dL    # 0.82

    mul-double/2addr v2, v0

    const-wide v4, 0x3fceb851eb851eb8L    # 0.24

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    const-wide v4, 0x3faeb851eb851eb8L    # 0.06

    mul-double/2addr v4, p0

    sub-double/2addr v2, v4

    const-wide v4, 0x3fee147ae147ae14L    # 0.94

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->channel(D)I

    move-result v2

    const-wide/high16 v8, 0x3fc0000000000000L    # 0.125

    mul-double/2addr v8, v0

    const-wide v10, 0x3fe547ae147ae148L    # 0.665

    mul-double/2addr v10, v6

    add-double/2addr v8, v10

    const-wide v10, 0x3fcae147ae147ae1L    # 0.21

    mul-double/2addr v10, p0

    add-double/2addr v8, v10

    mul-double/2addr v8, v4

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->channel(D)I

    move-result v3

    const-wide v8, 0x3fc8f5c28f5c28f6L    # 0.195

    mul-double/2addr v0, v8

    const-wide v8, 0x3fb3333333333333L    # 0.075

    mul-double/2addr v6, v8

    add-double/2addr v0, v6

    const-wide v6, 0x3fe75c28f5c28f5cL    # 0.73

    mul-double/2addr p0, v6

    add-double/2addr v0, p0

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->channel(D)I

    move-result p0

    invoke-static {v2, v3, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static render(Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;Ljava/util/Map;)Landroid/graphics/Bitmap;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 18
    move-object/from16 v0, p0

    const/16 v1, 0x40

    new-array v2, v1, [I

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x8

    const/4 v6, 0x1

    if-ge v4, v1, :cond_0

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->palettes:[B

    mul-int/lit8 v8, v4, 0x2

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->palettes:[B

    add-int/2addr v8, v6

    aget-byte v6, v9, v8

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v5, v6, 0x8

    or-int/2addr v5, v7

    move-object/from16 v7, p1

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 19
    :cond_0
    const/16 v1, 0x5a00

    new-array v4, v1, [I

    new-array v7, v1, [I

    new-array v8, v1, [Z

    .line 20
    const/4 v9, 0x0

    :goto_1
    const/16 v10, 0x168

    const/16 v11, 0xa0

    const/16 v12, 0x10

    if-ge v9, v10, :cond_8

    .line 21
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->tiles:[B

    aget-byte v10, v10, v9

    and-int/lit16 v10, v10, 0xff

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->attributes:[B

    aget-byte v13, v13, v9

    and-int/lit16 v13, v13, 0xff

    .line 22
    iget v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    and-int/2addr v14, v12

    if-eqz v14, :cond_1

    mul-int/lit8 v10, v10, 0x10

    goto :goto_2

    :cond_1
    int-to-byte v10, v10

    mul-int/2addr v10, v12

    add-int/lit16 v10, v10, 0x1000

    :goto_2
    and-int/lit8 v12, v13, 0x8

    if-eqz v12, :cond_2

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram1:[B

    goto :goto_3

    :cond_2
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram:[B

    .line 23
    :goto_3
    const/4 v14, 0x0

    :goto_4
    if-ge v14, v5, :cond_7

    const/4 v15, 0x0

    :goto_5
    if-ge v15, v5, :cond_6

    .line 24
    div-int/lit8 v16, v9, 0x14

    mul-int/lit8 v16, v16, 0x8

    add-int v3, v16, v14

    mul-int/2addr v3, v11

    rem-int/lit8 v16, v9, 0x14

    mul-int/lit8 v16, v16, 0x8

    add-int v3, v3, v16

    add-int/2addr v3, v15

    and-int/lit8 v16, v13, 0x20

    if-eqz v16, :cond_3

    rsub-int/lit8 v16, v15, 0x7

    move/from16 v6, v16

    goto :goto_6

    :cond_3
    move v6, v15

    :goto_6
    and-int/lit8 v17, v13, 0x40

    if-eqz v17, :cond_4

    rsub-int/lit8 v17, v14, 0x7

    move/from16 v11, v17

    goto :goto_7

    :cond_4
    move v11, v14

    :goto_7
    invoke-static {v12, v10, v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->shade([BIII)I

    move-result v6

    .line 25
    and-int/lit8 v11, v13, 0x7

    mul-int/lit8 v11, v11, 0x4

    add-int/2addr v11, v6

    aget v11, v2, v11

    aput v11, v4, v3

    aput v6, v7, v3

    and-int/lit16 v6, v13, 0x80

    if-eqz v6, :cond_5

    const/4 v6, 0x1

    goto :goto_8

    :cond_5
    const/4 v6, 0x0

    :goto_8
    aput-boolean v6, v8, v3

    .line 23
    add-int/lit8 v15, v15, 0x1

    const/4 v6, 0x1

    const/16 v11, 0xa0

    goto :goto_5

    :cond_6
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x1

    const/16 v11, 0xa0

    goto :goto_4

    .line 20
    :cond_7
    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x1

    goto :goto_1

    .line 28
    :cond_8
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    and-int/lit8 v3, v3, 0x2

    const/16 v6, 0x90

    if-eqz v3, :cond_19

    .line 29
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_9

    move v3, v12

    goto :goto_9

    :cond_9
    move v3, v5

    :goto_9
    new-array v1, v1, [Z

    new-array v9, v6, [I

    .line 30
    const/4 v10, 0x0

    :goto_a
    const/16 v11, 0x28

    if-ge v10, v11, :cond_19

    .line 31
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    mul-int/lit8 v13, v10, 0x4

    aget-byte v11, v11, v13

    and-int/lit16 v11, v11, 0xff

    sub-int/2addr v11, v12

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    add-int/lit8 v15, v13, 0x1

    aget-byte v14, v14, v15

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v14, v5

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    add-int/lit8 v17, v13, 0x2

    aget-byte v15, v15, v17

    and-int/lit16 v15, v15, 0xff

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    add-int/lit8 v13, v13, 0x3

    aget-byte v5, v5, v13

    and-int/lit16 v5, v5, 0xff

    .line 32
    if-ne v3, v12, :cond_a

    and-int/lit16 v15, v15, 0xfe

    .line 33
    :cond_a
    and-int/lit8 v13, v5, 0x8

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram1:[B

    goto :goto_b

    :cond_b
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram:[B

    .line 34
    :goto_b
    const/4 v12, 0x0

    :goto_c
    if-ge v12, v3, :cond_18

    .line 35
    add-int v6, v11, v12

    if-ltz v6, :cond_17

    move/from16 v19, v11

    const/16 v11, 0x90

    if-ge v6, v11, :cond_16

    const/4 v11, -0x8

    if-le v14, v11, :cond_16

    const/16 v11, 0xa0

    if-ge v14, v11, :cond_16

    aget v11, v9, v6

    add-int/lit8 v20, v11, 0x1

    aput v20, v9, v6

    move-object/from16 v20, v9

    const/16 v9, 0xa

    if-lt v11, v9, :cond_c

    move-object/from16 v16, v1

    move/from16 v21, v3

    move/from16 v24, v10

    move/from16 v23, v14

    move/from16 v22, v15

    const/4 v15, 0x1

    const/16 v18, 0x10

    goto/16 :goto_12

    .line 36
    :cond_c
    and-int/lit8 v9, v5, 0x40

    if-eqz v9, :cond_d

    add-int/lit8 v9, v3, -0x1

    sub-int/2addr v9, v12

    goto :goto_d

    :cond_d
    move v9, v12

    :goto_d
    div-int/lit8 v11, v9, 0x8

    add-int/2addr v11, v15

    const/16 v18, 0x10

    mul-int/lit8 v11, v11, 0x10

    .line 37
    move/from16 v21, v3

    const/4 v3, 0x0

    :goto_e
    move/from16 v22, v15

    const/16 v15, 0x8

    if-ge v3, v15, :cond_15

    .line 38
    add-int v15, v14, v3

    if-ltz v15, :cond_14

    move/from16 v23, v14

    const/16 v14, 0xa0

    if-lt v15, v14, :cond_e

    move-object/from16 v16, v1

    move/from16 v24, v10

    const/4 v15, 0x1

    goto :goto_10

    :cond_e
    and-int/lit8 v14, v5, 0x20

    if-eqz v14, :cond_f

    rsub-int/lit8 v14, v3, 0x7

    goto :goto_f

    :cond_f
    move v14, v3

    :goto_f
    move/from16 v24, v10

    rem-int/lit8 v10, v9, 0x8

    invoke-static {v13, v11, v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->shade([BIII)I

    move-result v10

    mul-int/lit16 v14, v6, 0xa0

    add-int/2addr v14, v15

    .line 39
    if-eqz v10, :cond_13

    aget-boolean v15, v1, v14

    if-eqz v15, :cond_10

    move-object/from16 v16, v1

    const/4 v15, 0x1

    goto :goto_10

    :cond_10
    const/4 v15, 0x1

    aput-boolean v15, v1, v14

    .line 40
    move-object/from16 v16, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    and-int/2addr v1, v15

    if-eqz v1, :cond_12

    aget v1, v7, v14

    if-eqz v1, :cond_12

    aget-boolean v1, v8, v14

    if-nez v1, :cond_11

    and-int/lit16 v1, v5, 0x80

    if-eqz v1, :cond_12

    :cond_11
    goto :goto_10

    .line 41
    :cond_12
    and-int/lit8 v1, v5, 0x7

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x20

    add-int/2addr v1, v10

    aget v1, v2, v1

    aput v1, v4, v14

    goto :goto_10

    .line 39
    :cond_13
    move-object/from16 v16, v1

    const/4 v15, 0x1

    goto :goto_10

    .line 38
    :cond_14
    move-object/from16 v16, v1

    move/from16 v24, v10

    move/from16 v23, v14

    const/4 v15, 0x1

    .line 37
    :goto_10
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v16

    move/from16 v15, v22

    move/from16 v14, v23

    move/from16 v10, v24

    goto :goto_e

    :cond_15
    move-object/from16 v16, v1

    move/from16 v24, v10

    move/from16 v23, v14

    const/4 v15, 0x1

    goto :goto_12

    .line 35
    :cond_16
    move-object/from16 v16, v1

    move/from16 v21, v3

    move-object/from16 v20, v9

    move/from16 v24, v10

    goto :goto_11

    :cond_17
    move-object/from16 v16, v1

    move/from16 v21, v3

    move-object/from16 v20, v9

    move/from16 v24, v10

    move/from16 v19, v11

    :goto_11
    move/from16 v23, v14

    move/from16 v22, v15

    const/4 v15, 0x1

    const/16 v18, 0x10

    .line 34
    :goto_12
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, v16

    move/from16 v11, v19

    move-object/from16 v9, v20

    move/from16 v3, v21

    move/from16 v15, v22

    move/from16 v14, v23

    move/from16 v10, v24

    const/16 v6, 0x90

    goto/16 :goto_c

    .line 30
    :cond_18
    move-object/from16 v16, v1

    move/from16 v21, v3

    move-object/from16 v20, v9

    move/from16 v24, v10

    const/4 v15, 0x1

    const/16 v18, 0x10

    add-int/lit8 v10, v24, 0x1

    move/from16 v12, v18

    const/16 v5, 0x8

    const/16 v6, 0x90

    goto/16 :goto_a

    .line 46
    :cond_19
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x90

    const/16 v2, 0xa0

    invoke-static {v4, v2, v1, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private static shade([BIII)I
    .locals 0

    .line 16
    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    aget-byte p3, p0, p1

    rsub-int/lit8 p2, p2, 0x7

    shr-int/2addr p3, p2

    and-int/lit8 p3, p3, 0x1

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    shr-int/2addr p0, p2

    and-int/lit8 p0, p0, 0x1

    shl-int/lit8 p0, p0, 0x1

    or-int/2addr p0, p3

    return p0
.end method
