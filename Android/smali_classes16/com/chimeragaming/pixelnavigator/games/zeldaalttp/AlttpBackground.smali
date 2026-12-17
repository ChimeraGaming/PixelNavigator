.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;
.super Ljava/lang/Object;
.source "AlttpBackground.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static colors([B)[I
    .locals 6

    .line 9
    const/16 v0, 0x100

    new-array v1, v0, [I

    .line 10
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v3

    and-int/lit8 v4, v3, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    shl-int/lit8 v4, v4, 0x10

    const/high16 v5, -0x1000000

    or-int/2addr v4, v5

    shr-int/lit8 v5, v3, 0x5

    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    shr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    mul-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x1f

    or-int/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 12
    :cond_0
    return-object v1
.end method

.method public static dungeon([B[B[B)[I
    .locals 22

    .line 25
    move-object/from16 v0, p2

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->colors([B)[I

    move-result-object v9

    const/high16 v1, 0x40000

    new-array v10, v1, [I

    const/4 v11, 0x0

    aget v1, v9, v11

    invoke-static {v10, v1}, Ljava/util/Arrays;->fill([II)V

    .line 26
    const/4 v12, 0x2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v13, 0x3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Integer;

    move-result-object v14

    .line 27
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground$$ExternalSyntheticLambda0;-><init>([B)V

    invoke-static {v14, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 28
    move v15, v11

    :goto_0
    if-ge v15, v12, :cond_5

    aget-object v1, v14, v15

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 29
    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x8

    const/4 v4, 0x1

    shl-int v3, v4, v3

    and-int/2addr v2, v3

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 30
    :cond_0
    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x8

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v1

    shr-int/lit8 v2, v1, 0x8

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v8, v2, 0x800

    shr-int/lit8 v2, v1, 0x2

    and-int/2addr v2, v13

    mul-int/lit16 v7, v2, 0x4000

    .line 31
    and-int/lit16 v2, v1, 0x4000

    const/16 v3, 0x200

    const/16 v4, 0x100

    if-eqz v2, :cond_1

    move v6, v3

    goto :goto_1

    :cond_1
    move v6, v4

    :goto_1
    const v2, 0x8000

    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    move/from16 v16, v3

    goto :goto_2

    :cond_2
    move/from16 v16, v4

    .line 32
    :goto_2
    move v5, v11

    :goto_3
    div-int/lit8 v1, v16, 0x8

    if-ge v5, v1, :cond_4

    move v4, v11

    :goto_4
    div-int/lit8 v1, v6, 0x8

    if-ge v4, v1, :cond_3

    .line 33
    div-int/lit8 v1, v5, 0x20

    div-int/lit16 v2, v6, 0x100

    mul-int/2addr v1, v2

    div-int/lit8 v2, v4, 0x20

    add-int/2addr v1, v2

    .line 34
    mul-int/lit16 v1, v1, 0x800

    add-int/2addr v1, v8

    rem-int/lit8 v2, v5, 0x20

    mul-int/lit8 v2, v2, 0x20

    rem-int/lit8 v3, v4, 0x20

    add-int/2addr v2, v3

    mul-int/2addr v2, v12

    add-int/2addr v1, v2

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 35
    mul-int/lit8 v3, v4, 0x8

    mul-int/lit8 v17, v5, 0x8

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v18

    const/16 v19, 0x200

    move-object v1, v10

    move/from16 v2, v19

    move/from16 v19, v4

    move/from16 v4, v17

    move/from16 v17, v5

    move/from16 v5, v18

    move/from16 v18, v6

    move-object/from16 v6, p0

    move/from16 v20, v7

    move/from16 v21, v8

    move-object v8, v9

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->tile([IIIII[BI[I)V

    .line 32
    add-int/lit8 v4, v19, 0x1

    move/from16 v5, v17

    move/from16 v6, v18

    move/from16 v8, v21

    goto :goto_4

    :cond_3
    move/from16 v17, v5

    move/from16 v18, v6

    move/from16 v20, v7

    move/from16 v21, v8

    add-int/lit8 v5, v17, 0x1

    goto :goto_3

    .line 28
    :cond_4
    :goto_5
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_0

    .line 37
    :cond_5
    return-object v10
.end method

.method static synthetic lambda$dungeon$0([BLjava/lang/Integer;Ljava/lang/Integer;)I
    .locals 2

    .line 27
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x8

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x8

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result p0

    and-int/lit8 p0, p0, 0x3

    if-ne v0, p0, :cond_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sub-int/2addr p0, p1

    goto :goto_0

    :cond_0
    sub-int/2addr p0, v0

    :goto_0
    return p0
.end method

.method private static tile([IIIII[BI[I)V
    .locals 7

    .line 15
    and-int/lit16 v0, p4, 0x3ff

    mul-int/lit8 v0, v0, 0x20

    add-int/2addr p6, v0

    .line 16
    add-int/lit8 v0, p6, 0x20

    array-length v1, p5

    if-le v0, v1, :cond_0

    return-void

    .line 17
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_5

    move v3, v0

    :goto_1
    if-ge v3, v2, :cond_4

    .line 18
    and-int/lit16 v4, p4, 0x400

    if-eqz v4, :cond_1

    rsub-int/lit8 v4, v3, 0x7

    goto :goto_2

    :cond_1
    move v4, v3

    :goto_2
    and-int/lit16 v5, p4, 0x800

    if-eqz v5, :cond_2

    rsub-int/lit8 v5, v1, 0x7

    goto :goto_3

    :cond_2
    move v5, v1

    .line 19
    :goto_3
    mul-int/lit8 v5, v5, 0x4

    add-int/2addr v5, p6

    div-int/lit8 v6, v4, 0x2

    add-int/2addr v5, v6

    aget-byte v5, p5, v5

    and-int/lit8 v4, v4, 0x1

    mul-int/lit8 v4, v4, 0x4

    shr-int v4, v5, v4

    and-int/lit8 v4, v4, 0xf

    .line 20
    if-eqz v4, :cond_3

    add-int v5, p2, v3

    if-ge v5, p1, :cond_3

    add-int v5, p3, v1

    array-length v6, p0

    div-int/2addr v6, p1

    if-ge v5, v6, :cond_3

    .line 21
    mul-int/2addr v5, p1

    add-int/2addr v5, p2

    add-int/2addr v5, v3

    shr-int/lit8 v6, p4, 0xc

    and-int/lit8 v6, v6, 0xf

    mul-int/lit8 v6, v6, 0x10

    add-int/2addr v6, v4

    aget v4, p7, v6

    aput v4, p0, v5

    .line 17
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 23
    :cond_5
    return-void
.end method

.method private static word([BI)I
    .locals 1

    .line 7
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static world([B[B[B[BI)[I
    .locals 18

    .line 40
    move/from16 v8, p4

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->colors([B)[I

    move-result-object v9

    mul-int v0, v8, v8

    new-array v10, v0, [I

    const/4 v11, 0x0

    aget v0, v9, v11

    invoke-static {v10, v0}, Ljava/util/Arrays;->fill([II)V

    .line 41
    const/16 v0, 0xa

    move-object/from16 v1, p2

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v0

    shr-int/lit8 v0, v0, 0x2

    and-int/lit8 v0, v0, 0x3

    mul-int/lit16 v12, v0, 0x4000

    .line 42
    move v13, v11

    :goto_0
    const/16 v14, 0x200

    if-ne v8, v14, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    const/4 v0, 0x4

    :goto_1
    if-ge v13, v0, :cond_3

    move v15, v11

    :goto_2
    const/16 v7, 0x40

    if-ge v15, v7, :cond_2

    move v6, v11

    :goto_3
    if-ge v6, v7, :cond_1

    .line 43
    div-int/lit8 v0, v15, 0x20

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v1, v6, 0x20

    add-int/2addr v0, v1

    .line 44
    mul-int/lit16 v1, v13, 0x2000

    mul-int/lit16 v0, v0, 0x800

    add-int/2addr v1, v0

    rem-int/lit8 v0, v15, 0x20

    mul-int/lit8 v0, v0, 0x20

    rem-int/lit8 v2, v6, 0x20

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    .line 45
    and-int/lit8 v0, v13, 0x1

    mul-int/2addr v0, v14

    mul-int/lit8 v2, v6, 0x8

    add-int/2addr v2, v0

    shr-int/lit8 v0, v13, 0x1

    mul-int/2addr v0, v14

    mul-int/lit8 v3, v15, 0x8

    add-int/2addr v3, v0

    move-object/from16 v5, p3

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->word([BI)I

    move-result v4

    move-object v0, v10

    move/from16 v1, p4

    move-object/from16 v5, p0

    move/from16 v16, v6

    move v6, v12

    move/from16 v17, v7

    move-object v7, v9

    invoke-static/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->tile([IIIII[BI[I)V

    .line 42
    add-int/lit8 v6, v16, 0x1

    move/from16 v7, v17

    goto :goto_3

    :cond_1
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 46
    :cond_3
    return-object v10
.end method
