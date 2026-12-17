.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;
.super Ljava/lang/Object;
.source "Bof2GbaNativeFrame.java"


# static fields
.field private static final DIALOGUE_TILE:[I

.field private static final DIALOGUE_X:[I

.field public static final HEIGHT:I = 0xa0

.field private static final PIXELS:I = 0x9600

.field private static final PORTRAIT_SHAPE:[I

.field private static final PORTRAIT_SIZE:[I

.field private static final PORTRAIT_X:[I

.field private static final PORTRAIT_Y:[I

.field private static final SIZES:[[I

.field public static final WIDTH:I = 0xf0


# instance fields
.field public final background:[I

.field public final bgLayers:[I

.field public final composite:[I

.field public final foreground:[I

.field private final objPriorities:[I

.field public final objSlots:[I

.field public final objects:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 7
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    new-array v3, v0, [I

    fill-array-data v3, :array_2

    filled-new-array {v1, v2, v3}, [[I

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->SIZES:[[I

    .line 12
    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->DIALOGUE_X:[I

    .line 13
    new-array v1, v0, [I

    fill-array-data v1, :array_4

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->DIALOGUE_TILE:[I

    .line 14
    new-array v1, v0, [I

    fill-array-data v1, :array_5

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_X:[I

    .line 15
    new-array v1, v0, [I

    fill-array-data v1, :array_6

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_Y:[I

    .line 16
    new-array v1, v0, [I

    fill-array-data v1, :array_7

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_SHAPE:[I

    .line 17
    new-array v0, v0, [I

    fill-array-data v0, :array_8

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_SIZE:[I

    return-void

    :array_0
    .array-data 4
        0x8
        0x8
        0x10
        0x10
        0x20
        0x20
        0x40
        0x40
    .end array-data

    :array_1
    .array-data 4
        0x10
        0x8
        0x20
        0x8
        0x20
        0x10
        0x40
        0x20
    .end array-data

    :array_2
    .array-data 4
        0x8
        0x10
        0x8
        0x20
        0x10
        0x20
        0x20
        0x40
    .end array-data

    :array_3
    .array-data 4
        0x10
        0x50
        0x90
        0xd0
        0x8
        0x48
        0x88
        0xc8
    .end array-data

    :array_4
    .array-data 4
        0x210
        0x218
        0x310
        0x318
        0x10
        0x11
        0x11
        0x16
    .end array-data

    :array_5
    .array-data 4
        0xda
        0xd2
        0xda
        0xd2
        0xd2
        0xd2
        0xda
        0xe2
    .end array-data

    :array_6
    .array-data 4
        0x40
        0x48
        0x48
        0x50
        0x58
        0x68
        0x78
        0x78
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x0
        0x1
        0x0
        0x2
        0x2
        0x0
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const v0, 0x9600

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    .line 20
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    .line 21
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->foreground:[I

    .line 22
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->composite:[I

    .line 23
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objSlots:[I

    .line 24
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->bgLayers:[I

    .line 25
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objPriorities:[I

    .line 27
    return-void
.end method

.method public static decode([B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;
    .locals 1

    .line 42
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decode([B[B[B[BZ)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object p0

    return-object p0
.end method

.method private static decode([B[B[B[BZ)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;
    .locals 21

    .line 87
    move-object/from16 v6, p0

    move-object/from16 v0, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const/4 v1, 0x0

    if-eqz v6, :cond_18

    array-length v2, v6

    const/16 v3, 0x60

    if-lt v2, v3, :cond_18

    if-eqz v0, :cond_18

    array-length v2, v0

    const/16 v3, 0x400

    if-lt v2, v3, :cond_18

    if-eqz v11, :cond_18

    array-length v2, v11

    const v4, 0x18000

    if-lt v2, v4, :cond_18

    if-eqz v12, :cond_18

    array-length v2, v12

    if-ge v2, v3, :cond_0

    goto/16 :goto_f

    .line 89
    :cond_0
    const/4 v14, 0x0

    invoke-static {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v10

    .line 90
    and-int/lit8 v2, v10, 0x7

    if-nez v2, :cond_17

    and-int/lit16 v2, v10, 0x80

    if-eqz v2, :cond_1

    goto/16 :goto_e

    .line 91
    :cond_1
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    invoke-direct {v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;-><init>()V

    .line 92
    const/16 v1, 0x200

    new-array v9, v1, [I

    .line 93
    move v2, v14

    :goto_0
    const/16 v13, 0x10

    if-ge v2, v1, :cond_2

    .line 94
    mul-int/lit8 v3, v2, 0x2

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v3

    .line 95
    and-int/lit8 v4, v3, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    shl-int/2addr v4, v13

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

    aput v3, v9, v2

    .line 93
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 97
    :cond_2
    const v8, 0x9600

    new-array v7, v8, [I

    .line 98
    move v0, v14

    :goto_1
    if-ge v0, v8, :cond_3

    .line 99
    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    aget v2, v9, v14

    aput v2, v1, v0

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->bgLayers:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    const/4 v1, 0x4

    aput v1, v7, v0

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objSlots:[I

    aput v2, v1, v0

    .line 98
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 101
    :cond_3
    const/16 v16, 0x3

    move/from16 v5, v16

    :goto_2
    const/16 v17, 0x100

    const/4 v0, 0x2

    if-lt v5, v0, :cond_5

    shl-int v0, v17, v5

    and-int/2addr v0, v10

    if-eqz v0, :cond_4

    .line 102
    move-object v0, v15

    move-object v1, v7

    move-object v2, v9

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move/from16 v17, v5

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->drawBackground(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[I[I[B[BI)V

    goto :goto_3

    .line 101
    :cond_4
    move/from16 v17, v5

    :goto_3
    add-int/lit8 v5, v17, -0x1

    goto :goto_2

    .line 103
    :cond_5
    nop

    .line 104
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->composite:[I

    invoke-static {v0, v14, v1, v14, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 105
    if-nez p4, :cond_9

    .line 106
    and-int/lit16 v0, v10, 0x1000

    if-eqz v0, :cond_6

    .line 107
    invoke-static/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->dialogueStart([B)I

    move-result v6

    .line 106
    move-object v0, v15

    move-object v1, v7

    move-object v2, v9

    move v3, v10

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->drawObjects(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[I[II[B[BI)V

    .line 108
    :cond_6
    nop

    :goto_4
    if-ge v14, v8, :cond_8

    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    aget v0, v0, v14

    if-eqz v0, :cond_7

    .line 109
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->composite:[I

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    aget v1, v1, v14

    aput v1, v0, v14

    .line 108
    :cond_7
    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 110
    :cond_8
    return-object v15

    .line 112
    :cond_9
    invoke-virtual {v7}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, [I

    .line 113
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->bgLayers:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, [I

    .line 114
    const/4 v5, 0x1

    move/from16 v20, v5

    :goto_5
    if-ltz v20, :cond_b

    shl-int v0, v17, v20

    and-int/2addr v0, v10

    if-eqz v0, :cond_a

    .line 115
    move-object v0, v15

    move-object v1, v7

    move-object v2, v9

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move v14, v5

    move/from16 v5, v20

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->drawBackground(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[I[I[B[BI)V

    goto :goto_6

    .line 114
    :cond_a
    move v14, v5

    :goto_6
    add-int/lit8 v20, v20, -0x1

    move v5, v14

    const/4 v14, 0x0

    goto :goto_5

    .line 116
    :cond_b
    move v14, v5

    and-int/lit16 v0, v10, 0x1000

    if-eqz v0, :cond_c

    const/4 v0, -0x2

    move-object v1, v7

    move-object v7, v15

    move v2, v8

    move-object/from16 v8, v18

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move v3, v13

    move v13, v0

    invoke-static/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->drawObjects(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[I[II[B[BI)V

    goto :goto_7

    :cond_c
    move-object v1, v7

    move v2, v8

    move v3, v13

    .line 117
    :goto_7
    const/16 v0, 0x50

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v0

    const/16 v4, 0x52

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v4

    .line 118
    shr-int/lit8 v5, v0, 0x6

    and-int/lit8 v5, v5, 0x3

    and-int/lit8 v4, v4, 0x1f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 119
    const/4 v6, 0x0

    :goto_8
    if-ge v6, v2, :cond_16

    .line 120
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->bgLayers:[I

    aget v7, v7, v6

    .line 121
    if-ltz v7, :cond_d

    if-gt v7, v14, :cond_d

    iget-object v8, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objPriorities:[I

    aget v8, v8, v6

    aget v9, v1, v6

    if-le v8, v9, :cond_d

    move v8, v14

    goto :goto_9

    :cond_d
    const/4 v8, 0x0

    .line 123
    :goto_9
    if-eqz v8, :cond_13

    .line 124
    iget-object v8, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    aget v8, v8, v6

    .line 125
    if-ne v5, v14, :cond_12

    shl-int v7, v14, v7

    and-int/2addr v7, v0

    if-eqz v7, :cond_12

    .line 126
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    aget v7, v7, v6

    if-eqz v7, :cond_e

    move v7, v14

    goto :goto_a

    :cond_e
    const/4 v7, 0x0

    .line 127
    :goto_a
    aget v9, v19, v6

    .line 128
    if-eqz v7, :cond_10

    and-int/lit16 v7, v0, 0x1000

    if-eqz v7, :cond_f

    move v7, v14

    goto :goto_b

    :cond_f
    const/4 v7, 0x0

    goto :goto_b

    .line 129
    :cond_10
    if-ltz v9, :cond_11

    add-int/lit8 v9, v9, 0x8

    shl-int v7, v14, v9

    and-int/2addr v7, v0

    if-eqz v7, :cond_11

    move v7, v14

    goto :goto_b

    :cond_11
    const/4 v7, 0x0

    .line 130
    :goto_b
    if-eqz v7, :cond_12

    const v7, 0xffffff

    and-int/2addr v7, v8

    mul-int/lit16 v8, v4, 0xff

    add-int/lit8 v8, v8, 0x8

    div-int/2addr v8, v3

    shl-int/lit8 v8, v8, 0x18

    or-int/2addr v8, v7

    .line 132
    :cond_12
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->foreground:[I

    aput v8, v7, v6

    .line 134
    :cond_13
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    aget v7, v7, v6

    if-eqz v7, :cond_14

    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    aget v7, v7, v6

    goto :goto_c

    :cond_14
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->composite:[I

    aget v7, v7, v6

    .line 135
    :goto_c
    iget-object v8, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->composite:[I

    iget-object v9, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->foreground:[I

    aget v9, v9, v6

    if-eqz v9, :cond_15

    .line 136
    iget-object v9, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->foreground:[I

    aget v9, v9, v6

    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->over(II)I

    move-result v7

    goto :goto_d

    :cond_15
    nop

    :goto_d
    aput v7, v8, v6

    .line 119
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 138
    :cond_16
    return-object v15

    .line 90
    :cond_17
    :goto_e
    return-object v1

    .line 88
    :cond_18
    :goto_f
    return-object v1
.end method

.method public static decodeActors([B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;
    .locals 1

    .line 47
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decode([B[B[B[BZ)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object p0

    return-object p0
.end method

.method public static decodeBattleActors([B[B[B[B)[I
    .locals 5

    .line 72
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    array-length v1, p0

    const/16 v2, 0x60

    if-lt v1, v2, :cond_4

    if-eqz p3, :cond_4

    array-length v1, p3

    const/16 v2, 0x400

    if-ge v1, v2, :cond_0

    goto :goto_2

    .line 73
    :cond_0
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    .line 74
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v2

    .line 75
    and-int/lit16 v2, v2, -0xb01

    or-int/lit16 v2, v2, 0x1400

    .line 76
    int-to-byte v3, v2

    aput-byte v3, p0, v1

    const/16 v3, 0x8

    shr-int/2addr v2, v3

    int-to-byte v2, v2

    const/4 v4, 0x1

    aput-byte v2, p0, v4

    .line 77
    nop

    :goto_0
    const/16 v2, 0x80

    if-ge v1, v2, :cond_2

    .line 78
    mul-int/lit8 v2, v1, 0x8

    add-int/lit8 v4, v2, 0x4

    invoke-static {p3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v4

    shr-int/lit8 v4, v4, 0xc

    and-int/lit8 v4, v4, 0xf

    .line 79
    if-lt v4, v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    aget-byte v4, p3, v2

    or-int/lit8 v4, v4, 0x2

    int-to-byte v4, v4

    aput-byte v4, p3, v2

    .line 77
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 81
    :cond_2
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decodeActors([B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object p0

    .line 82
    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    :goto_1
    return-object v0

    .line 72
    :cond_4
    :goto_2
    return-object v0
.end method

.method public static decodeBattleArena([B[B[B[B)[I
    .locals 4

    .line 61
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    array-length v1, p0

    const/16 v2, 0x60

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 63
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v2

    .line 64
    and-int/lit16 v2, v2, -0x1f01

    or-int/lit16 v2, v2, 0x400

    .line 65
    int-to-byte v3, v2

    aput-byte v3, p0, v1

    shr-int/lit8 v1, v2, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, p0, v2

    .line 66
    invoke-static {p0, p1, p2, p3, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decode([B[B[B[BZ)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object p0

    .line 67
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    :goto_0
    return-object v0

    .line 61
    :cond_2
    :goto_1
    return-object v0
.end method

.method public static decodeFishingScene([B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;
    .locals 2

    .line 53
    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 55
    const/4 v0, 0x1

    aget-byte v1, p0, v0

    and-int/lit8 v1, v1, -0xd

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 56
    invoke-static {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decode([B[B[B[BZ)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object p0

    return-object p0

    .line 53
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static dialoguePanelPiece(III)Z
    .locals 6

    .line 199
    and-int/lit16 v0, p0, 0x300

    const/4 v1, 0x0

    if-nez v0, :cond_5

    shr-int/lit8 v0, p1, 0xe

    const/4 v2, 0x3

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_5

    shr-int/lit8 v0, p2, 0xa

    and-int/2addr v0, v2

    if-nez v0, :cond_5

    shr-int/lit8 v0, p2, 0xc

    and-int/lit8 v0, v0, 0xf

    const/16 v3, 0x8

    if-eq v0, v3, :cond_0

    goto :goto_3

    .line 201
    :cond_0
    move v0, v1

    :goto_0
    if-ge v0, v3, :cond_4

    .line 202
    shr-int/lit8 v4, p0, 0xe

    and-int/2addr v4, v2

    if-eq v0, v2, :cond_2

    const/4 v5, 0x7

    if-ne v0, v5, :cond_1

    goto :goto_1

    :cond_1
    move v5, v1

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v5, 0x2

    :goto_2
    if-ne v4, v5, :cond_3

    and-int/lit16 v4, p1, 0x1ff

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->DIALOGUE_X:[I

    aget v5, v5, v0

    if-ne v4, v5, :cond_3

    and-int/lit16 v4, p2, 0x3ff

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->DIALOGUE_TILE:[I

    aget v5, v5, v0

    if-ne v4, v5, :cond_3

    .line 204
    const/4 p0, 0x1

    return p0

    .line 201
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 205
    :cond_4
    return v1

    .line 200
    :cond_5
    :goto_3
    return v1
.end method

.method private static dialogueStart([B)I
    .locals 11

    .line 180
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x78

    if-gt v1, v2, :cond_7

    .line 181
    nop

    .line 182
    move v2, v0

    :goto_1
    const/16 v3, 0x8

    if-ge v2, v3, :cond_5

    .line 183
    add-int v4, v1, v2

    mul-int/2addr v4, v3

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v5

    add-int/lit8 v6, v4, 0x2

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v6

    const/4 v7, 0x4

    add-int/2addr v4, v7

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v4

    .line 184
    and-int/lit16 v8, v5, 0x100

    if-nez v8, :cond_4

    and-int/lit16 v8, v5, 0x200

    if-nez v8, :cond_4

    shr-int/lit8 v8, v5, 0xe

    const/4 v9, 0x3

    and-int/2addr v8, v9

    .line 185
    if-eq v2, v9, :cond_1

    const/4 v10, 0x7

    if-ne v2, v10, :cond_0

    goto :goto_2

    :cond_0
    move v10, v0

    goto :goto_3

    :cond_1
    :goto_2
    const/4 v10, 0x2

    :goto_3
    if-ne v8, v10, :cond_4

    shr-int/lit8 v8, v6, 0xe

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_4

    and-int/lit16 v6, v6, 0x1ff

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->DIALOGUE_X:[I

    aget v8, v8, v2

    if-ne v6, v8, :cond_4

    and-int/lit16 v5, v5, 0xff

    .line 187
    if-ge v2, v7, :cond_2

    const/16 v6, 0x68

    goto :goto_4

    :cond_2
    const/16 v6, 0x60

    :goto_4
    if-ne v5, v6, :cond_4

    and-int/lit16 v5, v4, 0x3ff

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->DIALOGUE_TILE:[I

    aget v6, v6, v2

    if-ne v5, v6, :cond_4

    shr-int/lit8 v5, v4, 0xa

    and-int/2addr v5, v9

    if-nez v5, :cond_4

    shr-int/lit8 v4, v4, 0xc

    and-int/lit8 v4, v4, 0xf

    if-eq v4, v3, :cond_3

    goto :goto_5

    .line 182
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 189
    :cond_4
    :goto_5
    move v2, v0

    goto :goto_6

    .line 182
    :cond_5
    const/4 v2, 0x1

    .line 192
    :goto_6
    if-eqz v2, :cond_6

    return v1

    .line 180
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 194
    :cond_7
    const/4 p0, -0x1

    return p0
.end method

.method private static drawBackground(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[I[I[B[BI)V
    .locals 19

    .line 152
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    mul-int/lit8 v3, p5, 0x2

    add-int/lit8 v3, v3, 0x8

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v3

    and-int/lit8 v4, v3, 0x3

    .line 153
    shr-int/lit8 v5, v3, 0x2

    and-int/lit8 v5, v5, 0x3

    mul-int/lit16 v5, v5, 0x4000

    shr-int/lit8 v6, v3, 0x8

    and-int/lit8 v6, v6, 0x1f

    mul-int/lit16 v6, v6, 0x800

    .line 154
    and-int/lit16 v7, v3, 0x80

    const/4 v9, 0x1

    if-eqz v7, :cond_0

    move v7, v9

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 155
    :goto_0
    shr-int/lit8 v3, v3, 0xe

    and-int/lit8 v3, v3, 0x3

    and-int/lit8 v10, v3, 0x1

    const/16 v11, 0x200

    const/16 v12, 0x100

    if-eqz v10, :cond_1

    move v10, v11

    goto :goto_1

    :cond_1
    move v10, v12

    :goto_1
    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move v11, v12

    .line 156
    :goto_2
    mul-int/lit8 v3, p5, 0x4

    add-int/lit8 v12, v3, 0x10

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v12

    and-int/lit16 v12, v12, 0x1ff

    add-int/lit8 v3, v3, 0x12

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x1ff

    .line 157
    const/4 v3, 0x0

    :goto_3
    const/16 v13, 0xa0

    if-ge v3, v13, :cond_d

    .line 158
    add-int v13, v3, v1

    add-int/lit8 v14, v11, -0x1

    and-int/2addr v13, v14

    shr-int/lit8 v14, v13, 0x8

    shr-int/lit8 v15, v13, 0x3

    and-int/lit8 v15, v15, 0x1f

    and-int/lit8 v13, v13, 0x7

    .line 159
    const/4 v8, 0x0

    :goto_4
    const/16 v9, 0xf0

    if-ge v8, v9, :cond_c

    .line 160
    add-int v9, v8, v12

    add-int/lit8 v16, v10, -0x1

    and-int v9, v9, v16

    shr-int/lit8 v16, v9, 0x8

    shr-int/lit8 v17, v9, 0x3

    and-int/lit8 v17, v17, 0x1f

    .line 161
    shr-int/lit8 v18, v10, 0x8

    mul-int v18, v18, v14

    move/from16 p3, v1

    add-int v1, v18, v16

    mul-int/lit16 v1, v1, 0x800

    .line 162
    add-int/2addr v1, v6

    mul-int/lit8 v16, v15, 0x20

    add-int v16, v16, v17

    mul-int/lit8 v16, v16, 0x2

    add-int v1, v1, v16

    .line 163
    move/from16 v16, v6

    add-int/lit8 v6, v1, 0x1

    move/from16 v17, v10

    const/high16 v10, 0x10000

    if-lt v6, v10, :cond_3

    goto/16 :goto_9

    .line 164
    :cond_3
    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v1

    and-int/lit16 v6, v1, 0x400

    if-eqz v6, :cond_4

    and-int/lit8 v6, v9, 0x7

    rsub-int/lit8 v6, v6, 0x7

    goto :goto_5

    :cond_4
    and-int/lit8 v6, v9, 0x7

    .line 165
    :goto_5
    and-int/lit16 v9, v1, 0x800

    if-eqz v9, :cond_5

    rsub-int/lit8 v9, v13, 0x7

    goto :goto_6

    :cond_5
    move v9, v13

    .line 166
    :goto_6
    and-int/lit16 v10, v1, 0x3ff

    .line 167
    if-eqz v7, :cond_7

    mul-int/lit8 v10, v10, 0x40

    add-int/2addr v10, v5

    mul-int/lit8 v9, v9, 0x8

    add-int/2addr v10, v9

    add-int/2addr v10, v6

    const/high16 v6, 0x10000

    if-ge v10, v6, :cond_6

    aget-byte v6, v2, v10

    and-int/lit16 v6, v6, 0xff

    goto :goto_7

    :cond_6
    const/4 v6, 0x0

    goto :goto_7

    .line 168
    :cond_7
    mul-int/lit8 v10, v10, 0x20

    add-int/2addr v10, v5

    mul-int/lit8 v9, v9, 0x4

    add-int/2addr v10, v9

    shr-int/lit8 v9, v6, 0x1

    add-int/2addr v10, v9

    const/high16 v9, 0x10000

    if-ge v10, v9, :cond_8

    aget-byte v9, v2, v10

    and-int/lit8 v6, v6, 0x1

    mul-int/lit8 v6, v6, 0x4

    shr-int v6, v9, v6

    and-int/lit8 v6, v6, 0xf

    goto :goto_7

    :cond_8
    const/4 v6, 0x0

    .line 169
    :goto_7
    if-nez v6, :cond_9

    goto :goto_9

    .line 170
    :cond_9
    mul-int/lit16 v9, v3, 0xf0

    add-int/2addr v9, v8

    .line 171
    aget v10, p1, v9

    if-le v4, v10, :cond_a

    goto :goto_9

    .line 172
    :cond_a
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    if-eqz v7, :cond_b

    goto :goto_8

    :cond_b
    shr-int/lit8 v1, v1, 0xc

    and-int/lit8 v1, v1, 0xf

    mul-int/lit8 v1, v1, 0x10

    add-int/2addr v6, v1

    :goto_8
    aget v1, p2, v6

    aput v1, v10, v9

    .line 173
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->bgLayers:[I

    aput p5, v1, v9

    aput v4, p1, v9

    .line 159
    :goto_9
    add-int/lit8 v8, v8, 0x1

    move/from16 v1, p3

    move/from16 v6, v16

    move/from16 v10, v17

    const/4 v9, 0x1

    goto/16 :goto_4

    .line 157
    :cond_c
    move/from16 p3, v1

    move/from16 v16, v6

    move/from16 v17, v10

    add-int/lit8 v3, v3, 0x1

    const/4 v9, 0x1

    goto/16 :goto_3

    .line 176
    :cond_d
    return-void
.end method

.method private static drawObjects(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[I[II[B[BI)V
    .locals 34

    .line 227
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move/from16 v3, p6

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objPriorities:[I

    .line 228
    const/4 v6, 0x0

    :goto_0
    const v7, 0x9600

    const/4 v8, 0x4

    if-ge v6, v7, :cond_0

    aput v8, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 229
    :cond_0
    const/16 v6, 0x40

    and-int/lit8 v7, p3, 0x40

    const/4 v9, 0x1

    if-eqz v7, :cond_1

    move v7, v9

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    .line 230
    :goto_1
    if-gez v3, :cond_2

    const/4 v11, -0x1

    goto :goto_2

    :cond_2
    invoke-static/range {p5 .. p6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->portraitStart([BI)I

    move-result v11

    .line 231
    :goto_2
    const/16 v12, 0x7f

    :goto_3
    if-ltz v12, :cond_2a

    .line 232
    if-ltz v3, :cond_3

    if-lt v12, v3, :cond_3

    add-int/lit8 v13, v3, 0x8

    if-ge v12, v13, :cond_3

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 233
    :cond_3
    if-ltz v11, :cond_4

    if-lt v12, v11, :cond_4

    add-int/lit8 v13, v11, 0x8

    if-ge v12, v13, :cond_4

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 234
    :cond_4
    mul-int/lit8 v13, v12, 0x8

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v14

    add-int/lit8 v15, v13, 0x2

    invoke-static {v2, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v15

    add-int/2addr v13, v8

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v13

    .line 237
    const/4 v5, -0x2

    const/16 v6, 0x8

    if-eq v3, v5, :cond_5

    shr-int/lit8 v16, v13, 0xc

    and-int/lit8 v10, v16, 0xf

    if-ne v10, v6, :cond_5

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 238
    :cond_5
    if-eq v3, v5, :cond_6

    invoke-static {v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->dialoguePanelPiece(III)Z

    move-result v10

    if-eqz v10, :cond_6

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 239
    :cond_6
    and-int/lit16 v10, v14, 0x100

    if-eqz v10, :cond_7

    move v10, v9

    goto :goto_4

    :cond_7
    const/4 v10, 0x0

    .line 240
    :goto_4
    if-nez v10, :cond_8

    and-int/lit16 v5, v14, 0x200

    if-eqz v5, :cond_8

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 241
    :cond_8
    shr-int/lit8 v5, v14, 0xa

    const/4 v6, 0x3

    and-int/2addr v5, v6

    .line 242
    const/4 v8, 0x2

    if-eq v5, v8, :cond_29

    if-ne v5, v6, :cond_9

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 243
    :cond_9
    shr-int/lit8 v5, v14, 0xe

    and-int/2addr v5, v6

    shr-int/lit8 v17, v15, 0xe

    and-int/lit8 v17, v17, 0x3

    .line 244
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->SIZES:[[I

    array-length v6, v6

    if-lt v5, v6, :cond_a

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    goto/16 :goto_18

    .line 245
    :cond_a
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->SIZES:[[I

    aget-object v6, v6, v5

    mul-int/lit8 v17, v17, 0x2

    aget v6, v6, v17

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->SIZES:[[I

    aget-object v5, v8, v5

    add-int/lit8 v17, v17, 0x1

    aget v5, v5, v17

    .line 246
    if-eqz v10, :cond_b

    and-int/lit16 v8, v14, 0x200

    if-eqz v8, :cond_b

    mul-int/lit8 v8, v6, 0x2

    goto :goto_5

    :cond_b
    move v8, v6

    .line 247
    :goto_5
    if-eqz v10, :cond_c

    and-int/lit16 v9, v14, 0x200

    if-eqz v9, :cond_c

    mul-int/lit8 v9, v5, 0x2

    goto :goto_6

    :cond_c
    move v9, v5

    .line 248
    :goto_6
    and-int/lit16 v3, v15, 0x1ff

    move/from16 v19, v11

    and-int/lit16 v11, v14, 0xff

    .line 249
    move/from16 v20, v12

    const/16 v12, 0x100

    if-lt v3, v12, :cond_d

    add-int/lit16 v3, v3, -0x200

    :cond_d
    const/16 v12, 0xa0

    if-lt v11, v12, :cond_e

    add-int/lit16 v11, v11, -0x100

    .line 250
    :cond_e
    shr-int/lit8 v22, v13, 0xa

    const/16 v18, 0x3

    and-int/lit8 v12, v22, 0x3

    shr-int/lit8 v18, v13, 0xc

    and-int/lit8 v18, v18, 0xf

    .line 251
    and-int/lit16 v14, v14, 0x2000

    if-eqz v14, :cond_f

    const/4 v14, 0x1

    goto :goto_7

    :cond_f
    const/4 v14, 0x0

    .line 252
    :goto_7
    and-int/lit16 v13, v13, 0x3ff

    if-eqz v14, :cond_10

    const/16 v16, -0x2

    goto :goto_8

    :cond_10
    const/16 v16, -0x1

    :goto_8
    and-int v13, v13, v16

    .line 253
    nop

    .line 254
    const/16 v16, 0x20

    if-eqz v10, :cond_11

    shr-int/lit8 v22, v15, 0x9

    and-int/lit8 v22, v22, 0x1f

    mul-int/lit8 v22, v22, 0x20

    .line 255
    add-int/lit8 v0, v22, 0x6

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->signedHalf([BI)I

    move-result v0

    move/from16 v23, v0

    add-int/lit8 v0, v22, 0xe

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->signedHalf([BI)I

    move-result v0

    .line 256
    move/from16 v24, v0

    add-int/lit8 v0, v22, 0x16

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->signedHalf([BI)I

    move-result v0

    move/from16 v25, v0

    add-int/lit8 v0, v22, 0x1e

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->signedHalf([BI)I

    move-result v0

    move/from16 v22, v0

    move/from16 v0, v23

    goto :goto_9

    .line 254
    :cond_11
    const/16 v0, 0x100

    const/16 v22, 0x100

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 258
    :goto_9
    const/4 v2, 0x0

    :goto_a
    if-ge v2, v9, :cond_28

    .line 259
    move-object/from16 v23, v4

    add-int v4, v11, v2

    if-ltz v4, :cond_27

    move/from16 v26, v11

    const/16 v11, 0xa0

    if-lt v4, v11, :cond_12

    const/16 v4, 0x100

    move/from16 v32, v0

    move/from16 v28, v3

    move/from16 v30, v8

    move v8, v12

    move-object/from16 v12, p0

    goto/16 :goto_17

    .line 260
    :cond_12
    const/4 v11, 0x0

    :goto_b
    if-ge v11, v8, :cond_26

    .line 261
    move/from16 v27, v12

    add-int v12, v3, v11

    if-ltz v12, :cond_25

    move/from16 v28, v3

    const/16 v3, 0xf0

    if-lt v12, v3, :cond_13

    move-object/from16 v12, p0

    move/from16 v32, v0

    move/from16 v30, v8

    move/from16 v8, v27

    move/from16 v27, v4

    const/16 v4, 0x100

    goto/16 :goto_16

    .line 263
    :cond_13
    if-eqz v10, :cond_14

    .line 264
    div-int/lit8 v3, v8, 0x2

    sub-int v3, v11, v3

    div-int/lit8 v29, v9, 0x2

    sub-int v29, v2, v29

    .line 265
    mul-int v30, v0, v3

    mul-int v31, v24, v29

    move/from16 v32, v0

    add-int v0, v30, v31

    move/from16 v30, v8

    const/16 v8, 0x100

    div-int/2addr v0, v8

    div-int/lit8 v21, v6, 0x2

    add-int v0, v0, v21

    .line 266
    mul-int v3, v3, v25

    mul-int v29, v29, v22

    add-int v3, v3, v29

    div-int/2addr v3, v8

    div-int/lit8 v8, v5, 0x2

    add-int/2addr v3, v8

    .line 267
    goto :goto_d

    .line 268
    :cond_14
    move/from16 v32, v0

    move/from16 v30, v8

    and-int/lit16 v0, v15, 0x1000

    if-eqz v0, :cond_15

    add-int/lit8 v0, v6, -0x1

    sub-int/2addr v0, v11

    goto :goto_c

    :cond_15
    move v0, v11

    .line 269
    :goto_c
    and-int/lit16 v3, v15, 0x2000

    if-eqz v3, :cond_16

    add-int/lit8 v3, v5, -0x1

    sub-int/2addr v3, v2

    goto :goto_d

    :cond_16
    move v3, v2

    .line 271
    :goto_d
    if-ltz v0, :cond_24

    if-ge v0, v6, :cond_24

    if-ltz v3, :cond_24

    if-lt v3, v5, :cond_17

    move-object/from16 v12, p0

    move/from16 v8, v27

    move/from16 v27, v4

    const/16 v4, 0x100

    goto/16 :goto_16

    .line 272
    :cond_17
    if-eqz v7, :cond_1a

    shr-int/lit8 v8, v3, 0x3

    shr-int/lit8 v29, v6, 0x3

    mul-int v8, v8, v29

    if-eqz v14, :cond_18

    const/16 v29, 0x40

    goto :goto_e

    :cond_18
    move/from16 v29, v16

    :goto_e
    mul-int v8, v8, v29

    shr-int/lit8 v29, v0, 0x3

    if-eqz v14, :cond_19

    const/16 v31, 0x40

    goto :goto_f

    :cond_19
    move/from16 v31, v16

    :goto_f
    mul-int v29, v29, v31

    add-int v8, v8, v29

    goto :goto_11

    .line 273
    :cond_1a
    shr-int/lit8 v8, v3, 0x3

    mul-int/lit16 v8, v8, 0x400

    shr-int/lit8 v29, v0, 0x3

    if-eqz v14, :cond_1b

    const/16 v31, 0x40

    goto :goto_10

    :cond_1b
    move/from16 v31, v16

    :goto_10
    mul-int v29, v29, v31

    add-int v8, v8, v29

    .line 274
    :goto_11
    const/high16 v29, 0x10000

    mul-int/lit8 v31, v13, 0x20

    add-int v31, v31, v29

    add-int v31, v31, v8

    and-int/lit8 v3, v3, 0x7

    if-eqz v14, :cond_1c

    const/16 v8, 0x8

    goto :goto_12

    :cond_1c
    const/4 v8, 0x4

    :goto_12
    mul-int/2addr v3, v8

    add-int v31, v31, v3

    and-int/lit8 v3, v0, 0x7

    const/4 v8, 0x1

    if-eqz v14, :cond_1d

    goto :goto_13

    :cond_1d
    shr-int/2addr v3, v8

    :goto_13
    add-int v3, v31, v3

    .line 275
    array-length v8, v1

    if-lt v3, v8, :cond_1e

    move-object/from16 v12, p0

    move/from16 v8, v27

    move/from16 v27, v4

    const/16 v4, 0x100

    goto/16 :goto_16

    .line 276
    :cond_1e
    if-eqz v14, :cond_1f

    aget-byte v0, v1, v3

    and-int/lit16 v0, v0, 0xff

    const/4 v8, 0x4

    goto :goto_14

    :cond_1f
    aget-byte v3, v1, v3

    and-int/lit8 v0, v0, 0x1

    const/4 v8, 0x4

    mul-int/2addr v0, v8

    shr-int v0, v3, v0

    and-int/lit8 v0, v0, 0xf

    .line 277
    :goto_14
    if-nez v0, :cond_20

    move-object/from16 v12, p0

    move/from16 v8, v27

    move/from16 v27, v4

    const/16 v4, 0x100

    goto :goto_16

    .line 278
    :cond_20
    mul-int/lit16 v3, v4, 0xf0

    add-int/2addr v3, v12

    .line 279
    aget v12, p1, v3

    move/from16 v8, v27

    if-gt v8, v12, :cond_23

    aget v12, v23, v3

    if-le v8, v12, :cond_21

    move-object/from16 v12, p0

    move/from16 v27, v4

    const/16 v4, 0x100

    goto :goto_16

    .line 280
    :cond_21
    move-object/from16 v12, p0

    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    if-eqz v14, :cond_22

    goto :goto_15

    :cond_22
    mul-int/lit8 v27, v18, 0x10

    add-int v0, v27, v0

    :goto_15
    move/from16 v27, v4

    const/16 v4, 0x100

    add-int/2addr v0, v4

    aget v0, p2, v0

    aput v0, v1, v3

    .line 281
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objSlots:[I

    aput v20, v0, v3

    aput v8, v23, v3

    goto :goto_16

    .line 279
    :cond_23
    move-object/from16 v12, p0

    move/from16 v27, v4

    const/16 v4, 0x100

    goto :goto_16

    .line 271
    :cond_24
    move-object/from16 v12, p0

    move/from16 v8, v27

    move/from16 v27, v4

    const/16 v4, 0x100

    goto :goto_16

    .line 261
    :cond_25
    move-object/from16 v12, p0

    move/from16 v32, v0

    move/from16 v28, v3

    move/from16 v30, v8

    move/from16 v8, v27

    move/from16 v27, v4

    const/16 v4, 0x100

    .line 260
    :goto_16
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p4

    move v12, v8

    move/from16 v4, v27

    move/from16 v3, v28

    move/from16 v8, v30

    move/from16 v0, v32

    goto/16 :goto_b

    :cond_26
    const/16 v4, 0x100

    move/from16 v32, v0

    move/from16 v28, v3

    move/from16 v30, v8

    move v8, v12

    move-object/from16 v12, p0

    goto :goto_17

    .line 259
    :cond_27
    const/16 v4, 0x100

    move/from16 v32, v0

    move/from16 v28, v3

    move/from16 v30, v8

    move/from16 v26, v11

    move v8, v12

    move-object/from16 v12, p0

    .line 258
    :goto_17
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, p4

    move v12, v8

    move-object/from16 v4, v23

    move/from16 v11, v26

    move/from16 v3, v28

    move/from16 v8, v30

    move/from16 v0, v32

    goto/16 :goto_a

    :cond_28
    move-object/from16 v12, p0

    move-object/from16 v23, v4

    goto :goto_18

    .line 242
    :cond_29
    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v20, v12

    move-object v12, v0

    .line 231
    :goto_18
    add-int/lit8 v0, v20, -0x1

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move/from16 v3, p6

    move/from16 v11, v19

    move-object/from16 v4, v23

    const/16 v6, 0x40

    const/4 v8, 0x4

    const/4 v9, 0x1

    move-object/from16 v33, v12

    move v12, v0

    move-object/from16 v0, v33

    goto/16 :goto_3

    .line 285
    :cond_2a
    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 287
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static over(II)I
    .locals 6

    .line 142
    ushr-int/lit8 v0, p0, 0x18

    .line 143
    const/16 v1, 0xff

    if-ne v0, v1, :cond_0

    return p0

    .line 144
    :cond_0
    rsub-int v2, v0, 0xff

    .line 145
    shr-int/lit8 v3, p0, 0x10

    and-int/2addr v3, v1

    mul-int/2addr v3, v0

    shr-int/lit8 v4, p1, 0x10

    and-int/2addr v4, v1

    mul-int/2addr v4, v2

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x7f

    div-int/2addr v3, v1

    .line 146
    shr-int/lit8 v4, p0, 0x8

    and-int/2addr v4, v1

    mul-int/2addr v4, v0

    shr-int/lit8 v5, p1, 0x8

    and-int/2addr v5, v1

    mul-int/2addr v5, v2

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x7f

    div-int/2addr v4, v1

    .line 147
    and-int/2addr p0, v1

    mul-int/2addr p0, v0

    and-int/2addr p1, v1

    mul-int/2addr p1, v2

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, 0x7f

    div-int/2addr p0, v1

    .line 148
    const/high16 p1, -0x1000000

    shl-int/lit8 v0, v3, 0x10

    or-int/2addr p1, v0

    shl-int/lit8 v0, v4, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static portraitStart([BI)I
    .locals 10

    .line 210
    const/4 v0, -0x1

    const/16 v1, 0x8

    if-ge p1, v1, :cond_0

    return v0

    .line 211
    :cond_0
    sub-int/2addr p1, v1

    .line 212
    const/4 v2, 0x0

    move v3, v0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 213
    add-int v4, p1, v2

    mul-int/2addr v4, v1

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v5

    add-int/lit8 v6, v4, 0x2

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v6

    add-int/lit8 v4, v4, 0x4

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result v4

    .line 214
    shr-int/lit8 v7, v4, 0xc

    and-int/lit8 v7, v7, 0xf

    .line 215
    and-int/lit16 v8, v5, 0x300

    if-nez v8, :cond_2

    shr-int/lit8 v8, v5, 0xe

    and-int/lit8 v8, v8, 0x3

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_SHAPE:[I

    aget v9, v9, v2

    if-ne v8, v9, :cond_2

    and-int/lit16 v5, v5, 0xff

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_Y:[I

    aget v8, v8, v2

    if-ne v5, v8, :cond_2

    shr-int/lit8 v5, v6, 0xe

    and-int/lit8 v5, v5, 0x3

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_SIZE:[I

    aget v8, v8, v2

    if-ne v5, v8, :cond_2

    and-int/lit16 v5, v6, 0x1ff

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->PORTRAIT_X:[I

    aget v6, v6, v2

    if-ne v5, v6, :cond_2

    shr-int/lit8 v4, v4, 0xa

    and-int/lit8 v4, v4, 0x3

    if-nez v4, :cond_2

    if-ltz v3, :cond_1

    if-eq v3, v7, :cond_1

    goto :goto_1

    .line 220
    :cond_1
    nop

    .line 212
    add-int/lit8 v2, v2, 0x1

    move v3, v7

    goto :goto_0

    .line 219
    :cond_2
    :goto_1
    return v0

    .line 222
    :cond_3
    return p1
.end method

.method private static signedHalf([BI)I
    .locals 0

    .line 288
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method


# virtual methods
.method public monochrome()Ljava/lang/Boolean;
    .locals 9

    .line 31
    nop

    .line 32
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    array-length v4, v4

    if-ge v1, v4, :cond_2

    .line 33
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->background:[I

    aget v4, v4, v1

    shr-int/lit8 v5, v4, 0x10

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v6, v4, 0x8

    and-int/lit16 v6, v6, 0xff

    and-int/lit16 v4, v4, 0xff

    .line 34
    add-int v7, v5, v6

    add-int/2addr v7, v4

    const/16 v8, 0x18

    if-ge v7, v8, :cond_0

    goto :goto_1

    .line 35
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 36
    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    sub-int/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v4

    add-int/2addr v5, v4

    const/16 v4, 0x12

    if-le v5, v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    .line 32
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    .line 38
    :cond_2
    const/16 v1, 0x100

    if-ge v2, v1, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    mul-int/lit8 v3, v3, 0x32

    if-ge v3, v2, :cond_4

    const/4 v0, 0x1

    :cond_4
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_2
    return-object v0
.end method
