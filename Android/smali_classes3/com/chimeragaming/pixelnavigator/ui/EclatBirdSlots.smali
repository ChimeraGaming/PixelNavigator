.class public final Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;
.super Ljava/lang/Object;
.source "EclatBirdSlots.java"


# static fields
.field private static activeMap:I

.field private static final actorGraphics:Landroid/util/SparseIntArray;

.field private static final actorTiles:Landroid/util/SparseIntArray;

.field private static playerTile:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorTiles:Landroid/util/SparseIntArray;

    .line 9
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorGraphics:Landroid/util/SparseIntArray;

    .line 10
    const/4 v0, -0x1

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->playerTile:I

    .line 11
    sput v0, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->activeMap:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized currentSlot([BIIIZ)I
    .locals 4

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;

    monitor-enter v0

    .line 92
    const/4 v1, -0x3

    if-eqz p0, :cond_c

    :try_start_0
    array-length v2, p0

    const/16 v3, 0x400

    if-ge v2, v3, :cond_0

    goto :goto_3

    .line 93
    :cond_0
    sget v2, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->activeMap:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, -0x2

    if-eq p1, v2, :cond_1

    monitor-exit v0

    return v3

    .line 95
    :cond_1
    const/4 p1, -0x1

    if-eqz p4, :cond_2

    .line 96
    :try_start_1
    sget p2, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->playerTile:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 100
    :cond_2
    if-gez p2, :cond_3

    monitor-exit v0

    return v1

    .line 101
    :cond_3
    :try_start_2
    sget-object p4, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorGraphics:Landroid/util/SparseIntArray;

    invoke-virtual {p4, p2, p1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq p4, p3, :cond_4

    monitor-exit v0

    return v3

    .line 102
    :cond_4
    :try_start_3
    sget-object p3, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorTiles:Landroid/util/SparseIntArray;

    invoke-virtual {p3, p2, p1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 104
    :goto_0
    if-ne p2, p1, :cond_5

    monitor-exit v0

    return v3

    .line 105
    :cond_5
    if-ne p2, v3, :cond_6

    monitor-exit v0

    return v3

    .line 106
    :cond_6
    nop

    .line 107
    const/4 p3, 0x0

    :goto_1
    const/16 p4, 0x80

    if-ge p3, p4, :cond_a

    .line 108
    mul-int/lit8 p4, p3, 0x8

    .line 109
    :try_start_4
    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->hidden(I)Z

    move-result v1

    if-nez v1, :cond_9

    add-int/lit8 p4, p4, 0x4

    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result p4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eq p4, p2, :cond_7

    goto :goto_2

    .line 110
    :cond_7
    if-ltz p1, :cond_8

    monitor-exit v0

    return v3

    .line 111
    :cond_8
    move p1, p3

    .line 107
    :cond_9
    :goto_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 113
    :cond_a
    if-ltz p1, :cond_b

    move v3, p1

    :cond_b
    monitor-exit v0

    return v3

    .line 91
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 92
    :cond_c
    :goto_3
    monitor-exit v0

    return v1
.end method

.method private static half([BI)I
    .locals 1

    .line 117
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static hidden(I)Z
    .locals 1

    .line 121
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

.method public static declared-synchronized match([B[B[BI)Landroid/util/SparseIntArray;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-class v3, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;

    monitor-enter v3

    .line 15
    :try_start_0
    new-instance v4, Landroid/util/SparseIntArray;

    invoke-direct {v4}, Landroid/util/SparseIntArray;-><init>()V

    .line 16
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorTiles:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->clear()V

    .line 17
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorGraphics:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->clear()V

    .line 18
    const/4 v5, -0x1

    sput v5, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->playerTile:I

    .line 19
    sput p3, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->activeMap:I

    .line 20
    if-eqz v0, :cond_1a

    if-eqz v1, :cond_1a

    if-eqz v2, :cond_1a

    array-length v6, v0

    const/16 v7, 0x240

    if-lt v6, v7, :cond_1a

    array-length v6, v1

    const/16 v7, 0x440

    if-lt v6, v7, :cond_1a

    array-length v6, v2

    const/16 v7, 0x400

    if-ge v6, v7, :cond_0

    goto/16 :goto_7

    .line 25
    :cond_0
    const/4 v6, 0x0

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->hidden(I)Z

    move-result v7

    if-nez v7, :cond_1

    const/4 v7, 0x4

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v7

    sput v7, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->playerTile:I

    .line 26
    :cond_1
    const/16 v7, 0x80

    new-array v8, v7, [Z

    .line 27
    move v9, v6

    :goto_0
    const/16 v10, 0x10

    if-ge v9, v10, :cond_19

    .line 28
    mul-int/lit8 v11, v9, 0x24

    .line 29
    aget-byte v12, v0, v11

    const/4 v13, 0x1

    and-int/2addr v12, v13

    if-nez v12, :cond_2

    move/from16 v18, v9

    goto/16 :goto_6

    .line 30
    :cond_2
    add-int/lit8 v12, v11, 0xa

    aget-byte v12, v0, v12

    const/16 v14, 0xff

    and-int/2addr v12, v14

    shl-int/lit8 v12, v12, 0x8

    add-int/lit8 v15, v11, 0x9

    aget-byte v15, v0, v15

    and-int/2addr v15, v14

    or-int/2addr v12, v15

    .line 31
    sget v15, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->activeMap:I

    if-eq v12, v15, :cond_3

    move/from16 v18, v9

    goto/16 :goto_6

    .line 32
    :cond_3
    add-int/lit8 v12, v11, 0x8

    aget-byte v12, v0, v12

    and-int/2addr v12, v14

    .line 33
    add-int/lit8 v15, v11, 0x5

    aget-byte v15, v0, v15

    and-int/2addr v15, v14

    .line 34
    add-int/lit8 v11, v11, 0x4

    aget-byte v11, v0, v11

    and-int/2addr v11, v14

    .line 35
    if-lt v11, v10, :cond_4

    move/from16 v18, v9

    goto/16 :goto_6

    .line 36
    :cond_4
    mul-int/lit8 v11, v11, 0x44

    .line 37
    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v6

    .line 38
    add-int/lit8 v5, v11, 0x2

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v5

    .line 39
    add-int/lit8 v11, v11, 0x4

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v11

    .line 40
    if-eq v12, v14, :cond_17

    if-nez v12, :cond_5

    if-ne v15, v7, :cond_5

    move/from16 v18, v9

    goto/16 :goto_5

    .line 44
    :cond_5
    if-nez v12, :cond_6

    move/from16 v18, v9

    goto/16 :goto_6

    .line 45
    :cond_6
    sget-object v14, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorGraphics:Landroid/util/SparseIntArray;

    invoke-virtual {v14, v12, v15}, Landroid/util/SparseIntArray;->put(II)V

    .line 47
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->hidden(I)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 48
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorTiles:Landroid/util/SparseIntArray;

    const/4 v6, -0x2

    invoke-virtual {v5, v12, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 49
    move/from16 v18, v9

    goto/16 :goto_6

    .line 51
    :cond_7
    sget-object v14, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->actorTiles:Landroid/util/SparseIntArray;

    invoke-virtual {v14, v12, v11}, Landroid/util/SparseIntArray;->put(II)V

    .line 53
    nop

    .line 54
    nop

    .line 55
    nop

    .line 56
    const v14, 0x7fffffff

    const/4 v10, 0x0

    const/4 v13, -0x1

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v7, :cond_15

    .line 57
    aget-boolean v16, v8, v15

    if-eqz v16, :cond_8

    move/from16 v18, v9

    const/16 v9, 0x10

    goto/16 :goto_4

    .line 58
    :cond_8
    mul-int/lit8 v7, v15, 0x8

    .line 59
    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v0

    .line 60
    add-int/lit8 v1, v7, 0x2

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v1

    .line 61
    add-int/lit8 v7, v7, 0x4

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->half([BI)I

    move-result v7

    .line 62
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->hidden(I)Z

    move-result v17

    if-nez v17, :cond_12

    const v17, 0xc000

    and-int v2, v6, v17

    move/from16 v18, v9

    and-int v9, v0, v17

    if-ne v2, v9, :cond_13

    and-int v2, v5, v17

    and-int v9, v1, v17

    if-ne v2, v9, :cond_13

    xor-int v2, v11, v7

    const v9, 0xf000

    and-int/2addr v2, v9

    if-eqz v2, :cond_9

    .line 64
    const/16 v9, 0x10

    goto :goto_4

    .line 65
    :cond_9
    and-int/lit16 v2, v11, 0x3ff

    and-int/lit16 v7, v7, 0x3ff

    if-ne v2, v7, :cond_a

    const/4 v2, 0x1

    goto :goto_2

    :cond_a
    const/4 v2, 0x0

    .line 66
    :goto_2
    and-int/lit16 v7, v5, 0x1ff

    and-int/lit16 v1, v1, 0x1ff

    const/16 v9, 0x200

    invoke-static {v7, v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->wrappedDifference(III)I

    move-result v1

    .line 67
    and-int/lit16 v7, v6, 0xff

    and-int/lit16 v0, v0, 0xff

    const/16 v9, 0x100

    invoke-static {v7, v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->wrappedDifference(III)I

    move-result v0

    .line 70
    if-nez v2, :cond_d

    if-nez v10, :cond_c

    .line 71
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/16 v9, 0x18

    if-gt v7, v9, :cond_b

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/16 v9, 0x10

    if-le v7, v9, :cond_e

    goto :goto_4

    :cond_b
    const/16 v9, 0x10

    goto :goto_4

    .line 70
    :cond_c
    const/16 v9, 0x10

    goto :goto_4

    :cond_d
    const/16 v9, 0x10

    .line 72
    :cond_e
    mul-int/2addr v1, v1

    mul-int/2addr v0, v0

    add-int/2addr v1, v0

    if-eqz v2, :cond_f

    const/4 v0, 0x0

    goto :goto_3

    :cond_f
    const/16 v0, 0x3e8

    :goto_3
    add-int/2addr v1, v0

    .line 73
    if-eqz v2, :cond_10

    if-eqz v10, :cond_11

    :cond_10
    if-ne v2, v10, :cond_14

    if-ge v1, v14, :cond_14

    .line 75
    :cond_11
    nop

    .line 76
    nop

    .line 77
    move v14, v1

    move v10, v2

    move v13, v15

    goto :goto_4

    .line 62
    :cond_12
    move/from16 v18, v9

    :cond_13
    const/16 v9, 0x10

    .line 56
    :cond_14
    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v9, v18

    const/16 v7, 0x80

    goto/16 :goto_1

    .line 80
    :cond_15
    move/from16 v18, v9

    if-ltz v13, :cond_18

    if-nez v10, :cond_16

    const/16 v0, 0x4b0

    if-ge v14, v0, :cond_18

    .line 81
    :cond_16
    invoke-virtual {v4, v12, v13}, Landroid/util/SparseIntArray;->put(II)V

    .line 82
    const/4 v0, 0x1

    aput-boolean v0, v8, v13

    goto :goto_6

    .line 40
    :cond_17
    move/from16 v18, v9

    .line 41
    :goto_5
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->hidden(I)Z

    move-result v0

    if-nez v0, :cond_18

    sput v11, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->playerTile:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    :cond_18
    :goto_6
    add-int/lit8 v9, v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/16 v7, 0x80

    goto/16 :goto_0

    .line 85
    :cond_19
    monitor-exit v3

    return-object v4

    .line 22
    :cond_1a
    :goto_7
    const/4 v0, -0x1

    :try_start_1
    sput v0, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->activeMap:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    monitor-exit v3

    return-object v4

    .line 14
    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static wrappedDifference(III)I
    .locals 0

    .line 125
    sub-int/2addr p1, p0

    .line 126
    div-int/lit8 p0, p2, 0x2

    if-le p1, p0, :cond_0

    sub-int/2addr p1, p2

    .line 127
    :cond_0
    neg-int p0, p2

    div-int/lit8 p0, p0, 0x2

    if-ge p1, p0, :cond_1

    add-int/2addr p1, p2

    .line 128
    :cond_1
    return p1
.end method
