.class public final Lcom/chimeragaming/pixelnavigator/ui/EclatOam;
.super Ljava/lang/Object;
.source "EclatOam.java"


# static fields
.field private static activeMap:I

.field private static final actorSlots:Landroid/util/SparseIntArray;

.field private static currentFrame:[B

.field private static final frameSlotOwners:Landroid/util/SparseIntArray;

.field private static final lastPositions:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->actorSlots:Landroid/util/SparseIntArray;

    .line 11
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->frameSlotOwners:Landroid/util/SparseIntArray;

    .line 12
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->lastPositions:Landroid/util/SparseArray;

    .line 13
    const/4 v0, -0x1

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->activeMap:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hidden(I)Z
    .locals 1

    .line 138
    and-int/lit16 v0, p0, 0x100

    if-nez v0, :cond_0

    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static liveWorldPosition([I[BIIIIIIFF)Landroid/graphics/PointF;
    .locals 22

    .line 21
    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    move/from16 v12, p5

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    array-length v2, v0

    const/4 v13, 0x4

    if-ge v2, v13, :cond_0

    goto/16 :goto_9

    .line 22
    :cond_0
    array-length v2, v0

    const/4 v14, -0x1

    if-le v2, v13, :cond_1

    aput v14, v0, v13

    .line 23
    :cond_1
    const/4 v2, 0x0

    aget v3, v0, v2

    .line 24
    const/4 v4, 0x1

    aget v5, v0, v4

    .line 25
    const/4 v6, 0x2

    aget v15, v0, v6

    .line 26
    const/4 v6, 0x3

    aget v6, v0, v6

    .line 27
    sget v7, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->activeMap:I

    if-eq v7, v6, :cond_2

    .line 28
    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->actorSlots:Landroid/util/SparseIntArray;

    invoke-virtual {v7}, Landroid/util/SparseIntArray;->clear()V

    .line 29
    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->frameSlotOwners:Landroid/util/SparseIntArray;

    invoke-virtual {v7}, Landroid/util/SparseIntArray;->clear()V

    .line 30
    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->lastPositions:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->clear()V

    .line 31
    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->currentFrame:[B

    .line 32
    sput v6, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->activeMap:I

    .line 36
    :cond_2
    const/4 v6, -0x2

    if-ne v11, v6, :cond_3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->lastPositions:Landroid/util/SparseArray;

    invoke-virtual {v0, v15}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    return-object v0

    .line 37
    :cond_3
    if-ltz v15, :cond_1d

    if-eqz v10, :cond_1d

    array-length v6, v10

    const/16 v7, 0x400

    if-lt v6, v7, :cond_1d

    if-ltz v12, :cond_1d

    const/16 v9, 0x80

    if-lt v12, v9, :cond_4

    goto/16 :goto_8

    .line 39
    :cond_4
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->currentFrame:[B

    if-eq v1, v10, :cond_5

    .line 40
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->frameSlotOwners:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 41
    sput-object v10, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->currentFrame:[B

    .line 43
    :cond_5
    if-ltz v11, :cond_6

    if-ge v11, v9, :cond_6

    move v1, v4

    goto :goto_0

    :cond_6
    move v1, v2

    .line 44
    :goto_0
    if-eqz v1, :cond_7

    move v8, v11

    goto :goto_1

    :cond_7
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->actorSlots:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v15, v14}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    move v8, v1

    .line 45
    :goto_1
    if-ltz v8, :cond_8

    if-ge v8, v9, :cond_8

    move/from16 v16, v4

    goto :goto_2

    :cond_8
    move/from16 v16, v2

    .line 47
    :goto_2
    int-to-float v1, v3

    sub-float v1, v1, p8

    const/high16 v17, 0x41800000    # 16.0f

    mul-float v18, v1, v17

    .line 48
    int-to-float v1, v5

    sub-float v1, v1, p9

    mul-float v19, v1, v17

    .line 49
    nop

    .line 50
    nop

    .line 53
    if-eqz v16, :cond_9

    move v2, v8

    :cond_9
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    move/from16 v20, v1

    move v6, v2

    move v7, v14

    .line 54
    :goto_3
    if-eqz v16, :cond_a

    add-int/lit8 v1, v8, 0x1

    goto :goto_4

    :cond_a
    move v1, v9

    :goto_4
    if-ge v6, v1, :cond_18

    .line 55
    if-ne v6, v12, :cond_b

    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    goto/16 :goto_5

    .line 56
    :cond_b
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->frameSlotOwners:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v6, v14}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    .line 57
    if-ltz v1, :cond_c

    if-eq v1, v15, :cond_c

    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    goto/16 :goto_5

    .line 58
    :cond_c
    mul-int/lit8 v1, v6, 0x8

    .line 59
    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v2

    .line 60
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->hidden(I)Z

    move-result v3

    if-eqz v3, :cond_d

    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    goto/16 :goto_5

    .line 61
    :cond_d
    add-int/lit8 v1, v1, 0x2

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v1

    .line 62
    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->spriteWidth(II)I

    move-result v3

    .line 63
    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->spriteHeight(II)I

    move-result v4

    .line 64
    const/16 v1, 0x10

    if-lt v3, v1, :cond_16

    if-lt v4, v1, :cond_16

    const/16 v2, 0x40

    if-gt v3, v2, :cond_16

    if-le v4, v2, :cond_e

    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    goto/16 :goto_5

    .line 65
    :cond_e
    sub-int v2, v3, p3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v1, :cond_15

    sub-int v2, v4, p4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v1, :cond_f

    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    goto/16 :goto_5

    .line 66
    :cond_f
    move-object/from16 v1, p1

    move v2, v6

    move/from16 v5, p5

    move v14, v6

    move/from16 v6, p6

    move v13, v7

    move/from16 v7, p7

    move v12, v8

    move/from16 v8, p8

    move/from16 v21, v9

    move/from16 v9, p9

    invoke-static/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->relativeWorldPosition([BIIIIIIFF)Landroid/graphics/PointF;

    move-result-object v1

    .line 68
    if-nez v1, :cond_10

    goto :goto_5

    .line 69
    :cond_10
    iget v2, v1, Landroid/graphics/PointF;->x:F

    sub-float v2, v2, p8

    mul-float v2, v2, v17

    sub-float v2, v2, v18

    .line 70
    iget v1, v1, Landroid/graphics/PointF;->y:F

    sub-float v1, v1, p9

    mul-float v1, v1, v17

    sub-float v1, v1, v19

    .line 73
    if-nez v16, :cond_12

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_11

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v4

    if-lez v3, :cond_12

    :cond_11
    goto :goto_5

    .line 74
    :cond_12
    mul-float/2addr v2, v2

    mul-float/2addr v1, v1

    add-float/2addr v2, v1

    .line 75
    if-ne v14, v12, :cond_13

    const/high16 v1, 0x43960000    # 300.0f

    sub-float/2addr v2, v1

    .line 76
    :cond_13
    if-ne v14, v11, :cond_14

    const/high16 v1, 0x447a0000    # 1000.0f

    sub-float/2addr v2, v1

    .line 77
    :cond_14
    cmpg-float v1, v2, v20

    if-gez v1, :cond_17

    .line 78
    nop

    .line 79
    move/from16 v20, v2

    move v7, v14

    goto :goto_6

    .line 65
    :cond_15
    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    goto :goto_5

    .line 64
    :cond_16
    move v14, v6

    move v13, v7

    move v12, v8

    move/from16 v21, v9

    .line 54
    :cond_17
    :goto_5
    move v7, v13

    :goto_6
    add-int/lit8 v6, v14, 0x1

    move v8, v12

    move/from16 v9, v21

    const/4 v13, 0x4

    const/4 v14, -0x1

    move/from16 v12, p5

    goto/16 :goto_3

    .line 82
    :cond_18
    move v13, v7

    if-gez v13, :cond_19

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->lastPositions:Landroid/util/SparseArray;

    invoke-virtual {v0, v15}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    return-object v0

    .line 83
    :cond_19
    array-length v1, v0

    const/4 v2, 0x4

    if-le v1, v2, :cond_1a

    aput v13, v0, v2

    .line 84
    :cond_1a
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->actorSlots:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v15, v13}, Landroid/util/SparseIntArray;->put(II)V

    .line 85
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->frameSlotOwners:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v13, v15}, Landroid/util/SparseIntArray;->put(II)V

    .line 86
    mul-int/lit8 v7, v13, 0x8

    .line 87
    nop

    .line 88
    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v0

    add-int/lit8 v1, v7, 0x2

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->spriteWidth(II)I

    move-result v2

    .line 89
    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v0

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->spriteHeight(II)I

    move-result v3

    .line 87
    move-object/from16 v0, p1

    move v1, v13

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->relativeWorldPosition([BIIIIIIFF)Landroid/graphics/PointF;

    move-result-object v0

    .line 91
    if-eqz v0, :cond_1b

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->lastPositions:Landroid/util/SparseArray;

    invoke-virtual {v1, v15, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 92
    :cond_1b
    if-eqz v0, :cond_1c

    goto :goto_7

    :cond_1c
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->lastPositions:Landroid/util/SparseArray;

    invoke-virtual {v0, v15}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    :goto_7
    return-object v0

    .line 38
    :cond_1d
    :goto_8
    return-object v1

    .line 21
    :cond_1e
    :goto_9
    return-object v1
.end method

.method public static relativeWorldPosition([BIIIIIIFF)Landroid/graphics/PointF;
    .locals 5

    .line 100
    const/4 v0, 0x0

    if-eqz p0, :cond_b

    array-length v1, p0

    const/16 v2, 0x400

    if-lt v1, v2, :cond_b

    if-ltz p1, :cond_b

    const/16 v1, 0x80

    if-ge p1, v1, :cond_b

    if-ltz p4, :cond_b

    if-lt p4, v1, :cond_0

    goto/16 :goto_2

    .line 105
    :cond_0
    mul-int/lit8 p1, p1, 0x8

    .line 106
    mul-int/lit8 p4, p4, 0x8

    .line 107
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v1

    .line 108
    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result v2

    .line 109
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->hidden(I)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->hidden(I)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 111
    :cond_1
    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result p1

    and-int/lit16 p1, p1, 0x1ff

    .line 112
    add-int/lit8 p4, p4, 0x2

    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->unsignedShort([BI)I

    move-result p0

    .line 113
    and-int/lit16 p4, p0, 0x1ff

    .line 114
    and-int/lit16 v1, v1, 0xff

    .line 115
    and-int/lit16 v3, v2, 0xff

    .line 116
    const/16 v4, 0x100

    if-le p1, v4, :cond_2

    add-int/lit16 p1, p1, -0x200

    .line 117
    :cond_2
    if-le p4, v4, :cond_3

    add-int/lit16 p4, p4, -0x200

    .line 118
    :cond_3
    const/16 v4, 0xa0

    if-le v1, v4, :cond_4

    add-int/lit16 v1, v1, -0x100

    .line 119
    :cond_4
    if-le v3, v4, :cond_5

    add-int/lit16 v3, v3, -0x100

    .line 120
    :cond_5
    invoke-static {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->spriteWidth(II)I

    move-result v4

    .line 121
    invoke-static {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->spriteHeight(II)I

    move-result p0

    .line 122
    if-lez v4, :cond_6

    move p5, v4

    .line 123
    :cond_6
    if-lez p0, :cond_7

    move p6, p0

    .line 125
    :cond_7
    int-to-float p0, p1

    int-to-float p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    int-to-float p1, p4

    sub-float/2addr p0, p1

    int-to-float p1, p5

    mul-float/2addr p1, p2

    sub-float/2addr p0, p1

    .line 127
    add-int/2addr v1, p3

    sub-int/2addr v1, v3

    sub-int/2addr v1, p6

    int-to-float p1, v1

    .line 128
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 p3, 0x43700000    # 240.0f

    cmpl-float p2, p2, p3

    if-gtz p2, :cond_9

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 p3, 0x43200000    # 160.0f

    cmpl-float p2, p2, p3

    if-lez p2, :cond_8

    goto :goto_0

    .line 129
    :cond_8
    new-instance p2, Landroid/graphics/PointF;

    const/high16 p3, 0x41800000    # 16.0f

    div-float/2addr p0, p3

    add-float/2addr p7, p0

    div-float/2addr p1, p3

    add-float/2addr p8, p1

    invoke-direct {p2, p7, p8}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2

    .line 128
    :cond_9
    :goto_0
    return-object v0

    .line 109
    :cond_a
    :goto_1
    return-object v0

    .line 103
    :cond_b
    :goto_2
    return-object v0
.end method

.method private static spriteHeight(II)I
    .locals 6

    .line 151
    ushr-int/lit8 p0, p0, 0xe

    const/4 v0, 0x3

    and-int/2addr p0, v0

    .line 152
    ushr-int/lit8 p1, p1, 0xe

    and-int/2addr p1, v0

    .line 153
    const/16 v1, 0x8

    if-nez p0, :cond_0

    shl-int p0, v1, p1

    return p0

    .line 154
    :cond_0
    const/4 v2, 0x1

    const/16 v3, 0x20

    const/16 v4, 0x10

    const/4 v5, 0x2

    if-ne p0, v2, :cond_3

    if-ge p1, v5, :cond_1

    goto :goto_0

    :cond_1
    if-ne p1, v5, :cond_2

    move v1, v4

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    return v1

    .line 155
    :cond_3
    if-ne p0, v5, :cond_6

    if-nez p1, :cond_4

    move v3, v4

    goto :goto_1

    :cond_4
    if-ne p1, v0, :cond_5

    const/16 v3, 0x40

    :cond_5
    :goto_1
    return v3

    .line 156
    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static spriteWidth(II)I
    .locals 5

    .line 142
    ushr-int/lit8 p0, p0, 0xe

    const/4 v0, 0x3

    and-int/2addr p0, v0

    .line 143
    ushr-int/lit8 p1, p1, 0xe

    and-int/2addr p1, v0

    .line 144
    const/16 v1, 0x8

    if-nez p0, :cond_0

    shl-int p0, v1, p1

    return p0

    .line 145
    :cond_0
    const/4 v2, 0x1

    const/16 v3, 0x20

    const/16 v4, 0x10

    if-ne p0, v2, :cond_3

    if-nez p1, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    const/16 v3, 0x40

    :cond_2
    :goto_0
    return v3

    .line 146
    :cond_3
    const/4 v0, 0x2

    if-ne p0, v0, :cond_6

    if-ge p1, v0, :cond_4

    goto :goto_1

    :cond_4
    if-ne p1, v0, :cond_5

    move v1, v4

    goto :goto_1

    :cond_5
    move v1, v3

    :goto_1
    return v1

    .line 147
    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static unsignedShort([BI)I
    .locals 1

    .line 134
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method
