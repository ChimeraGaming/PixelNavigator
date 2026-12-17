.class public final Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;
.super Ljava/lang/Object;
.source "EclatNativeMotion.java"


# instance fields
.field private group:I

.field private hadPlayerOam:Z

.field private lastScreenX:I

.field private lastScreenY:I

.field private lastScrollX:I

.field private lastScrollY:I

.field private number:I

.field private valid:Z

.field private worldX:F

.field private worldY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->group:I

    .line 7
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->number:I

    return-void
.end method

.method private static spriteHeight(II)I
    .locals 6

    .line 136
    ushr-int/lit8 p0, p0, 0xe

    const/4 v0, 0x3

    and-int/2addr p0, v0

    .line 137
    ushr-int/lit8 p1, p1, 0xe

    and-int/2addr p1, v0

    .line 138
    const/16 v1, 0x8

    if-nez p0, :cond_0

    shl-int p0, v1, p1

    return p0

    .line 139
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

    .line 140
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

    .line 141
    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static unsignedShort([BI)I
    .locals 1

    .line 132
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static wrappedDelta(II)I
    .locals 0

    .line 128
    sub-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x100

    and-int/lit16 p0, p0, 0x1ff

    add-int/lit16 p0, p0, -0x100

    return p0
.end method


# virtual methods
.method public declared-synchronized getPosition(II)Landroid/graphics/PointF;
    .locals 1

    monitor-enter p0

    .line 92
    :try_start_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->group:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->number:I

    if-ne p1, p2, :cond_0

    .line 93
    new-instance p1, Landroid/graphics/PointF;

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    invoke-direct {p1, p2, v0}, Landroid/graphics/PointF;-><init>(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 92
    :goto_0
    monitor-exit p0

    return-object p1

    .line 91
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized reanchorIfDistant(IIIIF)Z
    .locals 1

    monitor-enter p0

    .line 105
    :try_start_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->group:I

    if-ne v0, p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->number:I

    if-ne p1, p2, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    int-to-float p2, p3

    sub-float/2addr p1, p2

    .line 106
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, p5

    if-gtz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    int-to-float p3, p4

    sub-float/2addr p1, p3

    .line 107
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, p5

    if-gtz p1, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 109
    int-to-float p1, p4

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 107
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 104
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized reset()V
    .locals 1

    monitor-enter p0

    .line 98
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z

    .line 99
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->hadPlayerOam:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    monitor-exit p0

    return-void

    .line 97
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized settleTowardTile(IIIIF)Z
    .locals 4

    monitor-enter p0

    .line 116
    :try_start_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->group:I

    if-ne v0, p1, :cond_5

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->number:I

    if-ne p1, p2, :cond_5

    const/4 p1, 0x0

    cmpg-float p1, p5, p1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 119
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    .line 120
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    neg-float v2, p5

    int-to-float p3, p3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    sub-float v3, p3, v3

    invoke-static {p5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 121
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    int-to-float p4, p4

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    sub-float v3, p4, v3

    invoke-static {p5, v3}, Ljava/lang/Math;->min(FF)F

    move-result p5

    invoke-static {v2, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    add-float/2addr v0, p5

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    .line 122
    iget p5, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    sub-float/2addr p5, p3

    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result p5

    const/high16 v0, 0x3c800000    # 0.015625f

    cmpg-float p5, p5, v0

    if-gez p5, :cond_1

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 123
    :cond_1
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    sub-float/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, v0

    if-gez p3, :cond_2

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    .line 124
    :cond_2
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    cmpl-float p1, p1, p3

    if-nez p1, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpl-float p1, p2, p1

    if-eqz p1, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    monitor-exit p0

    return v1

    .line 117
    :cond_5
    :goto_0
    monitor-exit p0

    return v1

    .line 115
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized update(IIII[B[BII)V
    .locals 11

    monitor-enter p0

    .line 19
    const/4 v10, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    :try_start_0
    invoke-virtual/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->update(IIII[B[BIIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    monitor-exit p0

    return-void

    .line 18
    :catchall_0
    move-exception v0

    move-object v1, v0

    monitor-exit p0

    throw v1
.end method

.method public declared-synchronized update(IIII[B[BIIZ)V
    .locals 16

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    monitor-enter p0

    .line 26
    const/4 v8, 0x0

    if-eqz v6, :cond_f

    :try_start_0
    array-length v9, v6

    const/4 v10, 0x4

    if-ge v9, v10, :cond_0

    goto/16 :goto_6

    .line 30
    :cond_0
    const/4 v9, 0x1

    const/16 v10, 0x80

    if-eqz v5, :cond_1

    array-length v11, v5

    const/16 v12, 0x400

    if-lt v11, v12, :cond_1

    if-ltz v7, :cond_1

    if-ge v7, v10, :cond_1

    move v11, v9

    goto :goto_0

    :cond_1
    move v11, v8

    .line 32
    :goto_0
    nop

    .line 33
    nop

    .line 34
    const/4 v12, 0x2

    if-eqz v11, :cond_6

    .line 35
    mul-int/lit8 v7, v7, 0x8

    .line 36
    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->unsignedShort([BI)I

    move-result v13

    .line 37
    and-int/lit16 v14, v13, 0x100

    if-nez v14, :cond_2

    and-int/lit16 v14, v13, 0x200

    if-eqz v14, :cond_2

    .line 38
    move v5, v8

    move v7, v5

    move v11, v7

    goto :goto_2

    .line 40
    :cond_2
    add-int/2addr v7, v12

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->unsignedShort([BI)I

    move-result v14

    .line 41
    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->unsignedShort([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x1ff

    .line 42
    and-int/lit16 v7, v13, 0xff

    .line 43
    const/16 v15, 0x100

    if-le v5, v15, :cond_3

    add-int/lit16 v5, v5, -0x200

    .line 44
    :cond_3
    const/16 v15, 0xa0

    if-le v7, v15, :cond_4

    add-int/lit16 v7, v7, -0x100

    .line 45
    :cond_4
    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->spriteHeight(II)I

    move-result v13

    .line 46
    if-lez v13, :cond_5

    goto :goto_1

    :cond_5
    move/from16 v13, p8

    :goto_1
    add-int/2addr v7, v13

    goto :goto_2

    .line 34
    :cond_6
    move v5, v8

    move v7, v5

    .line 49
    :goto_2
    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->unsignedShort([BI)I

    move-result v8

    and-int/lit16 v8, v8, 0x1ff

    .line 50
    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->unsignedShort([BI)I

    move-result v6

    and-int/lit16 v6, v6, 0x1ff

    .line 52
    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z

    if-eqz v12, :cond_e

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->group:I

    if-ne v12, v0, :cond_e

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->number:I

    if-eq v12, v2, :cond_7

    goto/16 :goto_5

    .line 66
    :cond_7
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScrollX:I

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->wrappedDelta(II)I

    move-result v0

    .line 67
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScrollY:I

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->wrappedDelta(II)I

    move-result v2

    .line 68
    if-eqz v11, :cond_8

    iget-boolean v9, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->hadPlayerOam:Z

    if-eqz v9, :cond_8

    .line 69
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScreenX:I

    sub-int v9, v5, v9

    add-int/2addr v0, v9

    .line 70
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScreenY:I

    sub-int v9, v7, v9

    add-int/2addr v2, v9

    .line 72
    :cond_8
    iput v8, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScrollX:I

    .line 73
    iput v6, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScrollY:I

    .line 74
    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScreenX:I

    .line 75
    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScreenY:I

    .line 76
    iput-boolean v11, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->hadPlayerOam:Z

    .line 77
    if-eqz p9, :cond_9

    goto :goto_3

    :cond_9
    const/16 v10, 0x20

    .line 78
    :goto_3
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v10, :cond_d

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-le v5, v10, :cond_a

    goto :goto_4

    .line 83
    :cond_a
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    int-to-float v0, v0

    const/high16 v6, 0x41800000    # 16.0f

    div-float/2addr v0, v6

    add-float/2addr v5, v0

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 84
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    int-to-float v2, v2

    div-float/2addr v2, v6

    add-float/2addr v0, v2

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    .line 85
    if-nez p9, :cond_c

    .line 86
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    int-to-float v2, v3

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x3fa00000    # 1.25f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_b

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 87
    :cond_b
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    int-to-float v2, v4

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_c

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    :cond_c
    monitor-exit p0

    return-void

    .line 79
    :cond_d
    :goto_4
    int-to-float v0, v3

    :try_start_1
    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 80
    int-to-float v0, v4

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    monitor-exit p0

    return-void

    .line 53
    :cond_e
    :goto_5
    :try_start_2
    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->group:I

    .line 54
    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->number:I

    .line 55
    int-to-float v0, v3

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldX:F

    .line 56
    int-to-float v0, v4

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->worldY:F

    .line 57
    iput v8, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScrollX:I

    .line 58
    iput v6, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScrollY:I

    .line 59
    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScreenX:I

    .line 60
    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->lastScreenY:I

    .line 61
    iput-boolean v11, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->hadPlayerOam:Z

    .line 62
    iput-boolean v9, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    monitor-exit p0

    return-void

    .line 27
    :cond_f
    :goto_6
    :try_start_3
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->valid:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 28
    monitor-exit p0

    return-void

    .line 25
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
