.class public final Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;
.super Ljava/lang/Object;
.source "SpriteBackground.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static background(I)Z
    .locals 1

    .line 26
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0xffffff

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 16

    .line 9
    if-nez p0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 10
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 11
    mul-int v10, v8, v9

    new-array v11, v10, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 12
    new-array v0, v10, [I

    new-array v1, v10, [Z

    .line 13
    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v3, v9, :cond_4

    move v6, v2

    :goto_1
    if-ge v6, v8, :cond_3

    if-eqz v6, :cond_1

    if-eqz v3, :cond_1

    add-int/lit8 v7, v8, -0x1

    if-eq v6, v7, :cond_1

    add-int/lit8 v7, v9, -0x1

    if-ne v3, v7, :cond_2

    :cond_1
    mul-int v7, v3, v8

    add-int/2addr v7, v6

    aget v10, v11, v7

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->background(I)Z

    move-result v10

    if-eqz v10, :cond_2

    aput-boolean v5, v1, v7

    add-int/lit8 v10, v4, 0x1

    aput v7, v0, v4

    move v4, v10

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 14
    :cond_4
    nop

    .line 15
    move v3, v2

    move v6, v3

    :goto_2
    if-ge v3, v4, :cond_f

    .line 16
    aget v7, v0, v3

    aget v10, v11, v7

    if-eqz v10, :cond_5

    aput v2, v11, v7

    move v6, v5

    .line 17
    :cond_5
    rem-int v10, v7, v8

    div-int v12, v7, v8

    .line 18
    move v13, v2

    :goto_3
    const/4 v14, 0x4

    if-ge v13, v14, :cond_e

    .line 19
    const/4 v14, 0x2

    if-nez v13, :cond_6

    add-int/lit8 v15, v7, -0x1

    goto :goto_4

    :cond_6
    if-ne v13, v5, :cond_7

    add-int/lit8 v15, v7, 0x1

    goto :goto_4

    :cond_7
    if-ne v13, v14, :cond_8

    sub-int v15, v7, v8

    goto :goto_4

    :cond_8
    add-int v15, v7, v8

    .line 20
    :goto_4
    if-nez v13, :cond_9

    if-eqz v10, :cond_d

    :cond_9
    if-ne v13, v5, :cond_a

    add-int/lit8 v2, v8, -0x1

    if-eq v10, v2, :cond_d

    :cond_a
    if-ne v13, v14, :cond_b

    if-eqz v12, :cond_d

    :cond_b
    const/4 v2, 0x3

    if-ne v13, v2, :cond_c

    add-int/lit8 v2, v9, -0x1

    if-ne v12, v2, :cond_c

    goto :goto_5

    .line 21
    :cond_c
    aget-boolean v2, v1, v15

    if-nez v2, :cond_d

    aget v2, v11, v15

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->background(I)Z

    move-result v2

    if-eqz v2, :cond_d

    aput-boolean v5, v1, v15

    add-int/lit8 v2, v4, 0x1

    aput v15, v0, v4

    move v4, v2

    .line 18
    :cond_d
    :goto_5
    add-int/lit8 v13, v13, 0x1

    const/4 v2, 0x0

    goto :goto_3

    .line 15
    :cond_e
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto :goto_2

    .line 24
    :cond_f
    if-eqz v6, :cond_10

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v8, v9, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_6

    :cond_10
    move-object/from16 v0, p0

    :goto_6
    return-object v0
.end method
