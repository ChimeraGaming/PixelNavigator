.class public final Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;
.super Ljava/lang/Object;
.source "EclatFrameBatch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;
    }
.end annotation


# static fields
.field private static final MAX_READ:I = 0x4000

.field private static final OBJ_PALETTE:J = 0x5000200L

.field private static final OBJ_VRAM:J = 0x6010000L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static decode(Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;[BI[B)Landroid/graphics/Bitmap;
    .locals 9

    .line 64
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr2:I

    ushr-int/lit8 v0, v0, 0xc

    and-int/lit8 v0, v0, 0xf

    mul-int/lit8 v0, v0, 0x20

    .line 65
    const/16 v1, 0x10

    new-array v6, v1, [I

    .line 66
    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    .line 67
    mul-int/lit8 v4, v3, 0x2

    add-int/2addr v4, v0

    invoke-static {p3, v4}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->half([BI)I

    move-result v4

    .line 68
    and-int/lit8 v5, v4, 0x1f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    .line 69
    ushr-int/lit8 v7, v4, 0x5

    and-int/lit8 v7, v7, 0x1f

    mul-int/lit16 v7, v7, 0xff

    div-int/lit8 v7, v7, 0x1f

    .line 70
    ushr-int/lit8 v4, v4, 0xa

    and-int/lit8 v4, v4, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    .line 71
    const/high16 v8, -0x1000000

    shl-int/2addr v5, v1

    or-int/2addr v5, v8

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v5, v7

    or-int/2addr v4, v5

    aput v4, v6, v3

    .line 66
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 73
    :cond_0
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->start:I

    sub-int v3, p3, p2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->width:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->height:I

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr0:I

    and-int/lit16 p2, p2, 0x100

    const/4 p3, 0x0

    if-nez p2, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr1:I

    and-int/lit16 p2, p2, 0x1000

    if-eqz p2, :cond_1

    move v7, v2

    goto :goto_1

    :cond_1
    move v7, p3

    :goto_1
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr0:I

    and-int/lit16 p2, p2, 0x100

    if-nez p2, :cond_2

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr1:I

    and-int/lit16 p2, p2, 0x2000

    if-eqz p2, :cond_2

    move v8, v2

    goto :goto_2

    :cond_2
    move v8, p3

    :goto_2
    move-object v2, p1

    invoke-static/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->decodePixels([BIII[IZZ)[I

    move-result-object p1

    .line 76
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->width:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->height:I

    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p0, p3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static decodePixels([BIII[IZZ)[I
    .locals 13

    .line 82
    mul-int v0, p2, p3

    new-array v0, v0, [I

    .line 83
    div-int/lit8 v1, p2, 0x8

    .line 84
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    div-int/lit8 v4, p3, 0x8

    if-ge v3, v4, :cond_6

    .line 85
    move v4, v2

    :goto_1
    if-ge v4, v1, :cond_5

    .line 86
    mul-int v5, v3, v1

    add-int/2addr v5, v4

    mul-int/lit8 v5, v5, 0x20

    add-int/2addr v5, p1

    .line 87
    move v6, v2

    :goto_2
    const/16 v7, 0x8

    if-ge v6, v7, :cond_4

    .line 88
    move v7, v2

    :goto_3
    const/4 v8, 0x4

    if-ge v7, v8, :cond_3

    .line 89
    mul-int/lit8 v8, v6, 0x4

    add-int/2addr v8, v5

    add-int/2addr v8, v7

    aget-byte v8, p0, v8

    and-int/lit16 v8, v8, 0xff

    .line 90
    mul-int/lit8 v9, v4, 0x8

    mul-int/lit8 v10, v7, 0x2

    add-int/2addr v9, v10

    .line 91
    mul-int/lit8 v10, v3, 0x8

    add-int/2addr v10, v6

    .line 92
    if-eqz p5, :cond_0

    add-int/lit8 v11, p2, -0x1

    sub-int/2addr v11, v9

    goto :goto_4

    :cond_0
    move v11, v9

    .line 93
    :goto_4
    if-eqz p6, :cond_1

    add-int/lit8 v12, p3, -0x1

    sub-int v10, v12, v10

    .line 94
    :cond_1
    mul-int/2addr v10, p2

    add-int/2addr v11, v10

    and-int/lit8 v12, v8, 0xf

    aget v12, p4, v12

    aput v12, v0, v11

    .line 95
    add-int/lit8 v9, v9, 0x1

    .line 96
    if-eqz p5, :cond_2

    add-int/lit8 v11, p2, -0x1

    sub-int v9, v11, v9

    .line 97
    :cond_2
    add-int/2addr v10, v9

    ushr-int/lit8 v8, v8, 0x4

    and-int/lit8 v8, v8, 0xf

    aget v8, p4, v8

    aput v8, v0, v10

    .line 88
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 87
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 85
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 84
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 102
    :cond_6
    return-object v0
.end method

.method private static dimensions(II)[I
    .locals 5

    .line 106
    ushr-int/lit8 p0, p0, 0xe

    and-int/lit8 p0, p0, 0x3

    .line 107
    ushr-int/lit8 p1, p1, 0xe

    and-int/lit8 p1, p1, 0x3

    .line 108
    const/16 v0, 0x8

    if-nez p0, :cond_0

    .line 109
    shl-int p0, v0, p1

    .line 110
    filled-new-array {p0, p0}, [I

    move-result-object p0

    return-object p0

    .line 112
    :cond_0
    const/4 v1, 0x1

    const/16 v2, 0x40

    const/16 v3, 0x10

    const/16 v4, 0x20

    if-ne p0, v1, :cond_1

    .line 113
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object p0

    .line 114
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object v0

    .line 115
    aget p0, p0, p1

    aget p1, v0, p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 117
    :cond_1
    const/4 v1, 0x2

    if-ne p0, v1, :cond_2

    .line 118
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object p0

    .line 119
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object v0

    .line 120
    aget p0, p0, p1

    aget p1, v0, p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 122
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 126
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static refresh(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[BLjava/util/List;)I
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)I"
        }
    .end annotation

    .line 20
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    if-eqz v1, :cond_10

    array-length v3, v1

    const/16 v4, 0x400

    if-lt v3, v4, :cond_10

    if-nez p2, :cond_0

    move v0, v2

    goto/16 :goto_6

    .line 21
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 22
    nop

    .line 23
    nop

    .line 24
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const v5, 0x7fffffff

    move v6, v2

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 25
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v7

    if-gez v7, :cond_1

    goto/16 :goto_1

    .line 26
    :cond_1
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v7

    .line 27
    if-ltz v7, :cond_6

    const/16 v8, 0x80

    if-lt v7, v8, :cond_2

    goto/16 :goto_1

    .line 28
    :cond_2
    mul-int/lit8 v7, v7, 0x8

    .line 29
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->half([BI)I

    move-result v10

    .line 30
    add-int/lit8 v8, v7, 0x2

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->half([BI)I

    move-result v11

    .line 31
    add-int/lit8 v8, v7, 0x4

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->half([BI)I

    move-result v12

    .line 32
    and-int/lit16 v8, v10, 0x100

    if-nez v8, :cond_3

    and-int/lit16 v8, v10, 0x200

    if-eqz v8, :cond_3

    goto :goto_1

    .line 33
    :cond_3
    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->dimensions(II)[I

    move-result-object v8

    .line 34
    if-nez v8, :cond_4

    goto :goto_1

    .line 35
    :cond_4
    and-int/lit16 v13, v12, 0x3ff

    mul-int/lit8 v15, v13, 0x20

    .line 36
    aget v13, v8, v2

    const/4 v14, 0x1

    aget v16, v8, v14

    mul-int v13, v13, v16

    div-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v15

    .line 37
    const v14, 0x8000

    if-le v13, v14, :cond_5

    goto :goto_1

    .line 38
    :cond_5
    const v14, 0xfe00

    and-int/2addr v14, v11

    shl-int/lit8 v14, v14, 0x10

    xor-int/2addr v14, v12

    add-int/lit8 v7, v7, 0x1

    aget-byte v7, v1, v7

    and-int/lit16 v7, v7, 0xc0

    shl-int/lit8 v7, v7, 0x8

    xor-int v16, v14, v7

    .line 39
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;

    aget v14, v8, v2

    const/16 v17, 0x1

    aget v17, v8, v17

    move-object v8, v7

    move v2, v13

    move v13, v14

    move/from16 v14, v17

    move/from16 p2, v15

    invoke-direct/range {v8 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;IIIIIII)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    move/from16 v13, p2

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 41
    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 42
    const/4 v2, 0x0

    goto/16 :goto_0

    .line 24
    :cond_6
    :goto_1
    const/4 v2, 0x0

    goto/16 :goto_0

    .line 43
    :cond_7
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x0

    return v0

    .line 44
    :cond_8
    sub-int/2addr v6, v5

    new-array v1, v6, [B

    .line 45
    const/4 v2, 0x0

    :goto_2
    if-ge v2, v6, :cond_b

    .line 46
    sub-int v4, v6, v2

    const/16 v7, 0x4000

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 47
    const-wide/32 v7, 0x6010000

    int-to-long v9, v5

    add-long/2addr v9, v7

    int-to-long v7, v2

    add-long/2addr v9, v7

    invoke-virtual {v0, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    .line 48
    if-eqz v7, :cond_a

    array-length v8, v7

    if-ge v8, v4, :cond_9

    const/4 v8, 0x0

    goto :goto_3

    .line 49
    :cond_9
    const/4 v8, 0x0

    invoke-static {v7, v8, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 45
    add-int/lit16 v2, v2, 0x4000

    goto :goto_2

    .line 48
    :cond_a
    const/4 v8, 0x0

    :goto_3
    return v8

    .line 51
    :cond_b
    const-wide/32 v6, 0x5000200

    const/16 v2, 0x200

    invoke-virtual {v0, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 52
    if-eqz v0, :cond_f

    array-length v4, v0

    if-ge v4, v2, :cond_c

    goto :goto_5

    .line 53
    :cond_c
    nop

    .line 54
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/16 v18, 0x0

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;

    .line 55
    invoke-static {v3, v1, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->decode(Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;[BI[B)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 56
    if-nez v4, :cond_d

    goto :goto_4

    .line 57
    :cond_d
    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->sprite:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->signature:I

    invoke-virtual {v6, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveFrame(Landroid/graphics/Bitmap;I)V

    .line 58
    add-int/lit8 v18, v18, 0x1

    .line 59
    goto :goto_4

    .line 60
    :cond_e
    return v18

    .line 52
    :cond_f
    :goto_5
    const/4 v0, 0x0

    return v0

    .line 20
    :cond_10
    move v0, v2

    :goto_6
    return v0
.end method
