.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;
.super Ljava/lang/Object;
.source "Bof1GbaMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;
    }
.end annotation


# instance fields
.field public final attributes:[I

.field public final definitions:[I

.field public final layout:[I

.field private worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

.field private worldTiles:[I


# direct methods
.method public constructor <init>([B)V
    .locals 9

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    const/4 v2, 0x2

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v3

    .line 44
    array-length v4, p1

    mul-int/lit8 v5, v1, 0x2

    const/4 v6, 0x4

    add-int/2addr v5, v6

    mul-int/lit8 v7, v3, 0x2

    add-int/2addr v5, v7

    add-int/lit16 v5, v5, 0x2000

    add-int/lit16 v5, v5, 0x400

    if-ne v4, v5, :cond_3

    .line 45
    new-array v4, v1, [I

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->layout:[I

    new-array v4, v3, [I

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->attributes:[I

    const/16 v4, 0x1000

    new-array v5, v4, [I

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->definitions:[I

    .line 46
    nop

    .line 47
    move v5, v0

    :goto_0
    if-ge v5, v1, :cond_0

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->layout:[I

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v8

    aput v8, v7, v5

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v6, 0x2

    goto :goto_0

    .line 48
    :cond_0
    move v1, v0

    :goto_1
    if-ge v1, v3, :cond_1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->attributes:[I

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v7

    aput v7, v5, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v6, v6, 0x2

    goto :goto_1

    .line 49
    :cond_1
    nop

    :goto_2
    if-ge v0, v4, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->definitions:[I

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v3

    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v6, v2

    goto :goto_2

    .line 50
    :cond_2
    return-void

    .line 44
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid map bank"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static colors([B)[I
    .locals 7

    .line 166
    const/16 v0, 0x200

    new-array v1, v0, [I

    .line 167
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 168
    mul-int/lit8 v3, v2, 0x2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v3

    and-int/lit8 v4, v3, 0x1f

    shr-int/lit8 v5, v3, 0x5

    and-int/lit8 v5, v5, 0x1f

    shr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    .line 169
    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    shl-int/lit8 v4, v4, 0x10

    const/high16 v6, -0x1000000

    or-int/2addr v4, v6

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    mul-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x1f

    or-int/2addr v3, v4

    aput v3, v1, v2

    .line 167
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 171
    :cond_0
    return-object v1
.end method

.method private static displayOrigin(II)I
    .locals 0

    .line 115
    sub-int/2addr p1, p0

    add-int/lit16 p1, p1, 0x80

    and-int/lit16 p1, p1, 0xff

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x80

    return p0
.end method

.method private static nativeWord(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;III)I
    .locals 6

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    mul-int/lit8 v1, p1, 0x2

    add-int/lit8 v1, v1, 0x8

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v0

    and-int/lit16 v1, v0, 0x4000

    const/16 v2, 0x200

    const/16 v3, 0x100

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const v4, 0x8000

    and-int/2addr v4, v0

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    .line 38
    :goto_1
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    mul-int/lit8 p1, p1, 0x4

    add-int/lit8 v5, p1, 0x10

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v4

    add-int/2addr p2, v4

    rem-int/2addr p2, v1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    add-int/lit8 p1, p1, 0x12

    invoke-static {v4, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result p1

    add-int/2addr p3, p1

    rem-int/2addr p3, v2

    .line 39
    shr-int/lit8 p1, v0, 0x8

    and-int/lit8 p1, p1, 0x1f

    mul-int/lit16 p1, p1, 0x800

    div-int/lit16 v0, p2, 0x100

    div-int/lit16 v2, p3, 0x100

    div-int/2addr v1, v3

    mul-int/2addr v2, v1

    add-int/2addr v0, v2

    mul-int/lit16 v0, v0, 0x800

    add-int/2addr p1, v0

    div-int/lit8 p3, p3, 0x8

    rem-int/lit8 p3, p3, 0x20

    mul-int/lit8 p3, p3, 0x20

    div-int/lit8 p2, p2, 0x8

    rem-int/lit8 p2, p2, 0x20

    add-int/2addr p3, p2

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    .line 40
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tilemaps:[B

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result p0

    return p0
.end method

.method private static pixel([B[IIIII)I
    .locals 1

    .line 174
    and-int/lit16 v0, p2, 0x4000

    if-eqz v0, :cond_0

    rsub-int/lit8 p3, p3, 0x7

    :cond_0
    const v0, 0x8000

    and-int/2addr v0, p2

    if-eqz v0, :cond_1

    rsub-int/lit8 p4, p4, 0x7

    .line 175
    :cond_1
    and-int/lit16 v0, p2, 0x3ff

    mul-int/lit8 v0, v0, 0x20

    mul-int/lit8 p4, p4, 0x4

    add-int/2addr v0, p4

    div-int/lit8 p4, p3, 0x2

    add-int/2addr v0, p4

    .line 176
    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    and-int/lit8 p3, p3, 0x1

    mul-int/lit8 p3, p3, 0x4

    shr-int/2addr p0, p3

    and-int/lit8 p0, p0, 0xf

    .line 177
    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    shr-int/lit8 p2, p2, 0xa

    and-int/lit8 p2, p2, 0x7

    add-int/2addr p2, p5

    and-int/lit8 p2, p2, 0xf

    mul-int/lit8 p2, p2, 0x10

    add-int/2addr p2, p0

    aget p0, p1, p2

    :goto_0
    return p0
.end method

.method public static sprite(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;
    .locals 23

    .line 180
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->frame:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->transform:I

    const/16 v5, 0x80

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    const/high16 v4, 0x10000

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    add-int/2addr v3, v4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->transform:I

    const/16 v7, 0xc0

    and-int/2addr v4, v7

    if-ne v4, v7, :cond_1

    const/high16 v4, 0x20000

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    add-int/2addr v3, v4

    .line 181
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->count:I

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v4, v3

    array-length v7, v2

    const/4 v8, 0x0

    if-le v4, v7, :cond_2

    return-object v8

    .line 182
    :cond_2
    nop

    .line 183
    const/16 v4, -0x80

    move v10, v5

    move v11, v10

    const/4 v7, 0x0

    move v5, v4

    :goto_2
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->count:I

    const v12, 0xffff

    if-ge v7, v9, :cond_5

    .line 184
    mul-int/lit8 v9, v7, 0x4

    add-int/2addr v9, v3

    add-int/lit8 v15, v9, 0x2

    invoke-static {v2, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v15

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->tile:I

    add-int/2addr v15, v6

    and-int v6, v15, v12

    .line 185
    and-int/lit16 v6, v6, 0x1000

    if-eqz v6, :cond_3

    const/16 v13, 0x10

    goto :goto_3

    :cond_3
    const/16 v13, 0x8

    :goto_3
    add-int/lit8 v6, v9, 0x1

    aget-byte v6, v2, v6

    aget-byte v9, v2, v9

    .line 186
    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->flip:Z

    if-eqz v12, :cond_4

    neg-int v6, v6

    sub-int/2addr v6, v13

    .line 187
    :cond_4
    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    move-result v11

    add-int/2addr v6, v13

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v9, v13

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 183
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 189
    :cond_5
    sub-int/2addr v4, v10

    sub-int/2addr v5, v11

    .line 190
    if-lez v4, :cond_f

    if-lez v5, :cond_f

    const/16 v6, 0x100

    if-gt v4, v6, :cond_f

    if-le v5, v6, :cond_6

    goto/16 :goto_b

    .line 191
    :cond_6
    mul-int v7, v4, v5

    new-array v7, v7, [I

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->colors([B)[I

    move-result-object v8

    .line 193
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->count:I

    add-int/lit8 v9, v9, -0x1

    :goto_4
    if-ltz v9, :cond_e

    .line 194
    mul-int/lit8 v15, v9, 0x4

    add-int/2addr v15, v3

    add-int/lit8 v14, v15, 0x2

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v14

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->tile:I

    add-int/2addr v14, v6

    and-int v6, v14, v12

    .line 195
    and-int/lit16 v14, v6, 0x1000

    if-eqz v14, :cond_7

    const/16 v14, 0x10

    goto :goto_5

    :cond_7
    const/16 v14, 0x8

    :goto_5
    and-int/lit8 v16, v6, 0xf

    and-int/lit16 v12, v6, 0x1f0

    shl-int/lit8 v12, v12, 0x1

    or-int v12, v16, v12

    .line 196
    add-int/lit8 v16, v15, 0x1

    aget-byte v13, v2, v16

    aget-byte v15, v2, v15

    sub-int/2addr v15, v11

    .line 197
    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->flip:Z

    if-eqz v2, :cond_8

    neg-int v2, v13

    sub-int v13, v2, v14

    xor-int/lit16 v6, v6, 0x4000

    :cond_8
    sub-int/2addr v13, v10

    .line 198
    const/4 v2, 0x0

    :goto_6
    if-ge v2, v14, :cond_d

    move/from16 v16, v3

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v14, :cond_c

    .line 199
    move/from16 v18, v5

    and-int/lit16 v5, v6, 0x4000

    if-eqz v5, :cond_9

    add-int/lit8 v5, v14, -0x1

    sub-int/2addr v5, v3

    goto :goto_8

    :cond_9
    move v5, v3

    :goto_8
    const v19, 0x8000

    and-int v19, v6, v19

    if-eqz v19, :cond_a

    add-int/lit8 v19, v14, -0x1

    sub-int v19, v19, v2

    goto :goto_9

    :cond_a
    move/from16 v19, v2

    .line 200
    :goto_9
    div-int/lit8 v20, v5, 0x8

    add-int v20, v12, v20

    div-int/lit8 v21, v19, 0x8

    mul-int/lit8 v21, v21, 0x20

    move/from16 v22, v6

    add-int v6, v20, v21

    and-int/lit16 v6, v6, 0x3ff

    mul-int/lit8 v6, v6, 0x20

    and-int/lit8 v19, v19, 0x7

    mul-int/lit8 v19, v19, 0x4

    add-int v6, v6, v19

    and-int/lit8 v19, v5, 0x7

    div-int/lit8 v19, v19, 0x2

    add-int v6, v6, v19

    .line 201
    move/from16 v19, v12

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->sprites:[B

    aget-byte v6, v12, v6

    and-int/lit16 v6, v6, 0xff

    and-int/lit8 v5, v5, 0x1

    mul-int/lit8 v5, v5, 0x4

    shr-int v5, v6, v5

    and-int/lit8 v5, v5, 0xf

    .line 202
    if-eqz v5, :cond_b

    add-int v6, v15, v2

    mul-int/2addr v6, v4

    add-int/2addr v6, v13

    add-int/2addr v6, v3

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->palette:I

    const/16 v17, 0x10

    mul-int/lit8 v12, v12, 0x10

    const/16 v0, 0x100

    add-int/2addr v12, v0

    add-int/2addr v12, v5

    aget v5, v8, v12

    aput v5, v7, v6

    goto :goto_a

    :cond_b
    const/16 v0, 0x100

    const/16 v17, 0x10

    .line 198
    :goto_a
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    move/from16 v5, v18

    move/from16 v12, v19

    move/from16 v6, v22

    goto :goto_7

    :cond_c
    move/from16 v18, v5

    move/from16 v22, v6

    move/from16 v19, v12

    const/16 v0, 0x100

    const/16 v17, 0x10

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move/from16 v3, v16

    goto/16 :goto_6

    .line 193
    :cond_d
    move/from16 v16, v3

    move/from16 v18, v5

    const/16 v0, 0x100

    const/16 v17, 0x10

    add-int/lit8 v9, v9, -0x1

    move-object/from16 v2, p2

    move v6, v0

    const v12, 0xffff

    move-object/from16 v0, p0

    goto/16 :goto_4

    .line 205
    :cond_e
    move/from16 v18, v5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    move-object v9, v0

    move v12, v4

    move/from16 v13, v18

    move-object v14, v7

    invoke-direct/range {v9 .. v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;-><init>(IIII[I)V

    return-object v0

    .line 190
    :cond_f
    :goto_b
    return-object v8
.end method


# virtual methods
.method public animatedTiles(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)[I
    .locals 23

    .line 85
    move-object/from16 v0, p1

    const/16 v1, 0x20

    new-array v2, v1, [I

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    add-int/lit16 v5, v4, 0x3e0

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 86
    :cond_0
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v5, 0xe2

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v4

    add-int/lit8 v4, v4, 0x8

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v7, 0xe6

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v6

    add-int/2addr v6, v1

    .line 87
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v9, 0x132

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v5

    sub-int/2addr v8, v5

    and-int/lit16 v5, v8, 0x1fff

    .line 88
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v9, 0x136

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v7

    sub-int/2addr v8, v7

    const v7, 0xffff

    and-int/2addr v7, v8

    .line 89
    const/4 v8, 0x0

    :goto_1
    const/4 v9, 0x2

    if-ge v8, v9, :cond_c

    .line 90
    const/4 v10, 0x1

    if-ne v8, v10, :cond_1

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v12, 0x176

    aget-byte v11, v11, v12

    and-int/lit16 v11, v11, 0xff

    if-nez v11, :cond_1

    move/from16 v16, v4

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v21, v7

    move v5, v1

    goto/16 :goto_a

    .line 94
    :cond_1
    add-int/lit8 v11, v8, 0x2

    .line 95
    if-ne v8, v10, :cond_2

    move v12, v5

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    :goto_2
    add-int/2addr v12, v4

    if-ne v8, v10, :cond_3

    move v10, v7

    goto :goto_3

    :cond_3
    const/4 v10, 0x0

    :goto_3
    add-int/2addr v10, v6

    .line 96
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    mul-int/lit8 v14, v11, 0x4

    add-int/lit8 v15, v14, 0x10

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v13

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->displayOrigin(II)I

    move-result v12

    .line 97
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    add-int/lit8 v14, v14, 0x12

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v13

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->displayOrigin(II)I

    move-result v10

    .line 98
    and-int/lit8 v13, v12, 0x7

    rsub-int/lit8 v13, v13, 0x4

    add-int/lit8 v13, v13, 0x8

    and-int/lit8 v13, v13, 0x7

    and-int/lit8 v14, v10, 0x7

    rsub-int/lit8 v14, v14, 0x4

    add-int/lit8 v14, v14, 0x8

    and-int/lit8 v14, v14, 0x7

    .line 99
    nop

    :goto_4
    const/16 v15, 0xa0

    if-ge v14, v15, :cond_b

    move v15, v13

    :goto_5
    const/16 v3, 0xf0

    if-ge v15, v3, :cond_a

    .line 100
    add-int v3, v12, v15

    add-int v9, v10, v14

    move-object/from16 v1, p0

    invoke-virtual {v1, v0, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->tile(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;II)I

    move-result v3

    .line 101
    and-int/lit16 v9, v3, 0x3ff

    const/16 v1, 0x3e0

    if-ge v9, v1, :cond_4

    move/from16 v16, v4

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v21, v7

    move/from16 v17, v10

    move/from16 v22, v11

    const/16 v5, 0x20

    const/4 v6, 0x2

    goto/16 :goto_9

    .line 102
    :cond_4
    and-int/lit16 v1, v3, 0x2000

    if-eqz v1, :cond_5

    move v1, v8

    goto :goto_6

    :cond_5
    move v1, v11

    :goto_6
    move/from16 v16, v4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    mul-int/lit8 v17, v1, 0x2

    move/from16 v18, v5

    add-int/lit8 v5, v17, 0x8

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v4

    .line 103
    and-int/lit16 v5, v4, 0x4000

    const/16 v17, 0x200

    move/from16 v19, v6

    if-eqz v5, :cond_6

    move/from16 v5, v17

    goto :goto_7

    :cond_6
    const/16 v5, 0x100

    :goto_7
    const v20, 0x8000

    and-int v20, v4, v20

    if-eqz v20, :cond_7

    goto :goto_8

    :cond_7
    const/16 v17, 0x100

    .line 104
    :goto_8
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    mul-int/lit8 v1, v1, 0x4

    move/from16 v21, v7

    add-int/lit8 v7, v1, 0x10

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v6

    add-int/2addr v6, v15

    rem-int/2addr v6, v5

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    add-int/lit8 v1, v1, 0x12

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    add-int/2addr v1, v14

    rem-int v1, v1, v17

    .line 105
    shr-int/lit8 v4, v4, 0x8

    and-int/lit8 v4, v4, 0x1f

    mul-int/lit16 v4, v4, 0x800

    div-int/lit16 v7, v6, 0x100

    move/from16 v17, v10

    div-int/lit16 v10, v1, 0x100

    move/from16 v22, v11

    const/16 v11, 0x100

    div-int/2addr v5, v11

    mul-int/2addr v10, v5

    add-int/2addr v7, v10

    mul-int/lit16 v7, v7, 0x800

    add-int/2addr v4, v7

    div-int/lit8 v1, v1, 0x8

    const/16 v5, 0x20

    rem-int/2addr v1, v5

    mul-int/2addr v1, v5

    div-int/lit8 v6, v6, 0x8

    rem-int/2addr v6, v5

    add-int/2addr v1, v6

    const/4 v6, 0x2

    mul-int/2addr v1, v6

    add-int/2addr v4, v1

    .line 106
    add-int/lit8 v1, v4, 0x2

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tilemaps:[B

    array-length v7, v7

    if-le v1, v7, :cond_8

    goto :goto_9

    .line 107
    :cond_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tilemaps:[B

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    .line 108
    shr-int/lit8 v4, v3, 0xa

    and-int/lit8 v4, v4, 0x7

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v10, 0x1e8c

    aget-byte v7, v7, v10

    and-int/lit8 v7, v7, 0xf

    add-int/2addr v4, v7

    and-int/lit8 v4, v4, 0xf

    .line 109
    const v7, 0xc000

    and-int/2addr v3, v7

    shr-int/lit8 v3, v3, 0x4

    shl-int/lit8 v4, v4, 0xc

    or-int/2addr v3, v4

    .line 110
    const v4, 0xfc00

    and-int/2addr v4, v1

    if-ne v4, v3, :cond_9

    and-int/lit16 v1, v1, 0x3ff

    const/16 v3, 0x3e0

    if-lt v1, v3, :cond_9

    add-int/lit16 v9, v9, -0x3e0

    aput v1, v2, v9

    .line 99
    :cond_9
    :goto_9
    add-int/lit8 v15, v15, 0x8

    move v1, v5

    move v9, v6

    move/from16 v4, v16

    move/from16 v10, v17

    move/from16 v5, v18

    move/from16 v6, v19

    move/from16 v7, v21

    move/from16 v11, v22

    goto/16 :goto_5

    :cond_a
    move/from16 v16, v4

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v21, v7

    move v6, v9

    move/from16 v17, v10

    move/from16 v22, v11

    move v5, v1

    add-int/lit8 v14, v14, 0x8

    move/from16 v5, v18

    move/from16 v6, v19

    goto/16 :goto_4

    :cond_b
    move/from16 v16, v4

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v21, v7

    move v5, v1

    .line 89
    :goto_a
    add-int/lit8 v8, v8, 0x1

    move v1, v5

    move/from16 v4, v16

    move/from16 v5, v18

    move/from16 v6, v19

    move/from16 v7, v21

    goto/16 :goto_1

    .line 113
    :cond_c
    return-object v2
.end method

.method public bounds(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;
    .locals 17

    .line 65
    move-object/from16 v0, p1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->type:I

    const/4 v2, 0x0

    const/16 v3, 0x2000

    if-nez v1, :cond_0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    if-nez v1, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    invoke-direct {v0, v2, v2, v3, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;-><init>(IIII)V

    return-object v0

    .line 66
    :cond_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    shr-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x20

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    and-int/lit16 v4, v4, 0x1fff

    shr-int/lit8 v4, v4, 0x8

    add-int/2addr v1, v4

    rem-int/lit8 v4, v1, 0x20

    div-int/lit8 v5, v1, 0x20

    .line 67
    new-array v6, v3, [Z

    new-instance v7, Ljava/util/ArrayDeque;

    invoke-direct {v7}, Ljava/util/ArrayDeque;-><init>()V

    .line 68
    const/4 v8, 0x1

    aput-boolean v8, v6, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    move v1, v4

    move v9, v5

    .line 69
    :goto_0
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a

    .line 70
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    rem-int/lit8 v11, v10, 0x20

    div-int/lit8 v12, v10, 0x20

    .line 71
    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v1, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 72
    if-lez v11, :cond_1

    add-int/lit8 v14, v10, -0x1

    goto :goto_1

    :cond_1
    const/4 v14, -0x1

    :goto_1
    const/16 v15, 0xf

    if-ge v11, v15, :cond_2

    add-int/lit8 v11, v10, 0x1

    goto :goto_2

    :cond_2
    const/4 v11, -0x1

    :goto_2
    if-lez v12, :cond_3

    add-int/lit8 v16, v10, -0x20

    move/from16 v2, v16

    goto :goto_3

    :cond_3
    const/4 v2, -0x1

    :goto_3
    const/16 v13, 0xff

    if-ge v12, v13, :cond_4

    add-int/lit8 v10, v10, 0x20

    goto :goto_4

    :cond_4
    const/4 v10, -0x1

    :goto_4
    filled-new-array {v14, v11, v2, v10}, [I

    move-result-object v2

    const/4 v10, 0x0

    :goto_5
    const/4 v11, 0x4

    if-ge v10, v11, :cond_9

    aget v11, v2, v10

    .line 73
    if-ltz v11, :cond_8

    if-ge v11, v3, :cond_8

    aget-boolean v12, v6, v11

    if-nez v12, :cond_8

    rem-int/lit8 v12, v11, 0x20

    if-le v12, v15, :cond_5

    move-object/from16 v14, p0

    goto :goto_6

    .line 74
    :cond_5
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    aget-byte v12, v12, v11

    and-int/2addr v12, v13

    .line 75
    if-eqz v12, :cond_7

    mul-int/lit8 v12, v12, 0x40

    move-object/from16 v14, p0

    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->layout:[I

    array-length v3, v3

    if-lt v12, v3, :cond_6

    goto :goto_6

    .line 76
    :cond_6
    aput-boolean v8, v6, v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 75
    :cond_7
    move-object/from16 v14, p0

    goto :goto_6

    .line 73
    :cond_8
    move-object/from16 v14, p0

    .line 72
    :goto_6
    add-int/lit8 v10, v10, 0x1

    const/16 v3, 0x2000

    goto :goto_5

    .line 78
    :cond_9
    move-object/from16 v14, p0

    const/4 v2, 0x0

    const/16 v3, 0x2000

    goto/16 :goto_0

    .line 79
    :cond_a
    move-object/from16 v14, p0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    mul-int/lit16 v2, v4, 0x100

    mul-int/lit16 v3, v5, 0x100

    sub-int/2addr v1, v4

    add-int/2addr v1, v8

    mul-int/lit16 v1, v1, 0x100

    sub-int/2addr v9, v5

    add-int/2addr v9, v8

    mul-int/lit16 v9, v9, 0x100

    invoke-direct {v0, v2, v3, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;-><init>(IIII)V

    return-object v0
.end method

.method public captureWorld(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z
    .locals 17

    .line 13
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    const/4 v3, 0x0

    if-nez v2, :cond_d

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v2, :cond_0

    goto/16 :goto_7

    .line 14
    :cond_0
    nop

    .line 15
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    const/4 v4, -0x1

    if-nez v2, :cond_1

    const/high16 v2, 0x100000

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([II)V

    .line 16
    :cond_1
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    if-eqz v2, :cond_3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->flags:[B

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->flags:[B

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    .line 17
    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->low:[B

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->low:[B

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->patches:[B

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->patches:[B

    .line 18
    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->changes:[B

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->changes:[B

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([II)V

    const/4 v2, 0x1

    goto :goto_0

    .line 19
    :cond_3
    move v2, v3

    :goto_0
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldState:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    .line 20
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraX:I

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    const/16 v8, 0x18

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->displayOrigin(II)I

    move-result v6

    .line 21
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraY:I

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    const/16 v9, 0x1a

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v8

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->displayOrigin(II)I

    move-result v7

    .line 22
    and-int/lit8 v8, v6, 0x7

    rsub-int/lit8 v8, v8, 0x4

    add-int/lit8 v8, v8, 0x8

    and-int/lit8 v8, v8, 0x7

    and-int/lit8 v9, v7, 0x7

    rsub-int/lit8 v9, v9, 0x4

    add-int/lit8 v9, v9, 0x8

    and-int/lit8 v9, v9, 0x7

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v11, 0x1e8c

    aget-byte v10, v10, v11

    and-int/lit8 v10, v10, 0xf

    .line 23
    nop

    :goto_1
    const/16 v11, 0xa4

    if-ge v9, v11, :cond_c

    move v11, v8

    :goto_2
    const/16 v12, 0xf4

    if-ge v11, v12, :cond_b

    .line 24
    add-int v12, v6, v11

    and-int/lit16 v12, v12, 0x1fff

    add-int v13, v7, v9

    and-int/lit16 v13, v13, 0x1fff

    .line 25
    const/4 v14, 0x2

    invoke-static {v1, v14, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->nativeWord(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;III)I

    move-result v14

    invoke-static {v1, v3, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->nativeWord(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;III)I

    move-result v15

    .line 26
    and-int/lit16 v5, v15, 0x3ff

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    move v5, v3

    :goto_3
    if-eqz v5, :cond_5

    move v14, v15

    .line 27
    :cond_5
    and-int/lit16 v15, v14, 0x3ff

    const/16 v3, 0x3e0

    if-lt v15, v3, :cond_6

    goto :goto_6

    .line 28
    :cond_6
    invoke-virtual {v0, v1, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->tile(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;II)I

    move-result v3

    and-int/lit16 v4, v3, 0x3ff

    const v16, 0xc000

    and-int v16, v3, v16

    shr-int/lit8 v16, v16, 0x4

    or-int v4, v4, v16

    shr-int/lit8 v16, v3, 0xa

    and-int/lit8 v16, v16, 0x7

    add-int v16, v16, v10

    and-int/lit8 v16, v16, 0xf

    shl-int/lit8 v16, v16, 0xc

    or-int v4, v4, v16

    .line 29
    shr-int/lit8 v13, v13, 0x3

    mul-int/lit16 v13, v13, 0x400

    shr-int/lit8 v12, v12, 0x3

    add-int/2addr v13, v12

    .line 30
    if-ne v14, v4, :cond_8

    and-int/lit16 v3, v3, 0x2000

    if-eqz v3, :cond_7

    const/4 v3, 0x1

    goto :goto_4

    :cond_7
    const/4 v3, 0x0

    :goto_4
    if-ne v5, v3, :cond_8

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    aget v3, v3, v13

    const/4 v4, -0x1

    if-eq v3, v4, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    aput v4, v2, v13

    const/4 v2, 0x1

    goto :goto_6

    :cond_8
    const/4 v4, -0x1

    .line 31
    and-int/lit16 v3, v14, 0xc00

    shl-int/lit8 v3, v3, 0x4

    or-int/2addr v3, v15

    shr-int/lit8 v12, v14, 0xc

    sub-int/2addr v12, v10

    and-int/lit8 v12, v12, 0x7

    shl-int/lit8 v12, v12, 0xa

    or-int/2addr v3, v12

    if-eqz v5, :cond_9

    const/16 v5, 0x2000

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    :goto_5
    or-int/2addr v3, v5

    .line 32
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    aget v5, v5, v13

    if-eq v5, v3, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    aput v3, v2, v13

    const/4 v2, 0x1

    .line 23
    :cond_a
    :goto_6
    add-int/lit8 v11, v11, 0x8

    const/4 v3, 0x0

    goto/16 :goto_2

    :cond_b
    add-int/lit8 v9, v9, 0x8

    const/4 v3, 0x0

    goto/16 :goto_1

    .line 34
    :cond_c
    return v2

    .line 13
    :cond_d
    :goto_7
    const/4 v1, 0x0

    return v1
.end method

.method public render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;
    .locals 1

    .line 82
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->animatedTiles(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)[I

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;[I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    move-result-object p1

    return-object p1
.end method

.method public render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;[I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;
    .locals 7

    .line 117
    const/4 v0, 0x0

    new-array v5, v0, [Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    new-array v6, v0, [I

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;[I[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;[I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    move-result-object p1

    return-object p1
.end method

.method public render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;[I[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;[I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;
    .locals 30

    .line 120
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->captureWorld(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z

    .line 121
    const/4 v5, 0x1

    move v6, v5

    :goto_0
    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    div-int/2addr v7, v6

    const/16 v8, 0x800

    if-le v7, v8, :cond_0

    mul-int/lit8 v6, v6, 0x2

    goto :goto_0

    .line 122
    :cond_0
    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    div-int/2addr v7, v6

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    div-int/2addr v8, v6

    .line 123
    mul-int v9, v7, v8

    new-array v10, v9, [I

    new-array v9, v9, [I

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->colors([B)[I

    move-result-object v11

    .line 124
    const/16 v18, 0x0

    aget v12, v11, v18

    invoke-static {v10, v12}, Ljava/util/Arrays;->fill([II)V

    .line 125
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v13, 0x176

    aget-byte v12, v12, v13

    and-int/lit16 v12, v12, 0xff

    if-eqz v12, :cond_1

    goto :goto_1

    :cond_1
    move/from16 v5, v18

    .line 126
    :goto_1
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v15, 0x132

    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v12

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v14, 0xe2

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v13

    sub-int/2addr v12, v13

    and-int/lit16 v14, v12, 0x1fff

    .line 127
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v13, 0x136

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v12

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v15, 0xe6

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v13

    sub-int/2addr v12, v13

    const v13, 0xffff

    and-int v19, v12, v13

    .line 128
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v13, 0x1e8c

    aget-byte v12, v12, v13

    and-int/lit8 v20, v12, 0xf

    .line 129
    move/from16 v15, v18

    :goto_2
    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    if-ge v15, v12, :cond_16

    move/from16 v13, v18

    :goto_3
    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    if-ge v13, v12, :cond_15

    .line 130
    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    add-int/2addr v12, v13

    move/from16 v21, v8

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    add-int/2addr v8, v15

    invoke-virtual {v0, v1, v12, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->tile(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;II)I

    move-result v8

    .line 131
    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    move/from16 v22, v8

    if-nez v12, :cond_2

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    if-eqz v12, :cond_2

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->worldTiles:[I

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    add-int/2addr v8, v15

    and-int/lit16 v8, v8, 0x1fff

    const/16 v23, 0x3

    shr-int/lit8 v8, v8, 0x3

    mul-int/lit16 v8, v8, 0x400

    move-object/from16 v24, v10

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    add-int/2addr v10, v13

    and-int/lit16 v10, v10, 0x1fff

    shr-int/lit8 v10, v10, 0x3

    add-int/2addr v8, v10

    aget v8, v12, v8

    if-ltz v8, :cond_3

    goto :goto_4

    :cond_2
    move-object/from16 v24, v10

    .line 132
    :cond_3
    move/from16 v8, v22

    :goto_4
    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    add-int/2addr v10, v13

    add-int/2addr v10, v14

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    add-int/2addr v12, v15

    add-int v12, v12, v19

    .line 133
    move/from16 v22, v14

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->type:I

    if-eqz v14, :cond_5

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->type:I

    move-object/from16 v25, v9

    const/4 v9, 0x3

    if-ne v14, v9, :cond_4

    goto :goto_5

    :cond_4
    const/16 v14, 0x136

    goto :goto_6

    :cond_5
    move-object/from16 v25, v9

    :goto_5
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v14, 0x168

    invoke-static {v9, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v9

    const/16 v14, 0x1000

    if-ne v9, v14, :cond_6

    .line 135
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v14, 0x132

    invoke-static {v9, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v9

    and-int/lit16 v9, v9, -0x100

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v10, v9

    .line 136
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v14, 0x136

    invoke-static {v9, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v9

    and-int/lit16 v9, v9, -0x100

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v12, v9

    goto :goto_6

    .line 133
    :cond_6
    const/16 v14, 0x136

    .line 138
    :goto_6
    if-eqz v5, :cond_7

    invoke-virtual {v0, v1, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->tile(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;II)I

    move-result v9

    goto :goto_7

    :cond_7
    move/from16 v9, v18

    .line 139
    :goto_7
    and-int/lit16 v10, v8, 0x3ff

    const/16 v12, 0x3e0

    if-lt v10, v12, :cond_8

    and-int/lit16 v8, v8, -0x400

    add-int/lit16 v10, v10, -0x3e0

    aget v10, p3, v10

    or-int/2addr v8, v10

    .line 140
    :cond_8
    and-int/lit16 v10, v9, 0x3ff

    if-lt v10, v12, :cond_9

    and-int/lit16 v9, v9, -0x400

    add-int/lit16 v10, v10, -0x3e0

    aget v10, p3, v10

    or-int/2addr v9, v10

    .line 141
    :cond_9
    nop

    .line 142
    array-length v10, v4

    const/4 v12, 0x4

    if-ne v10, v12, :cond_b

    array-length v10, v3

    move/from16 v14, v18

    :goto_8
    if-ge v14, v10, :cond_b

    aget-object v12, v3, v14

    .line 143
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    add-int/2addr v0, v13

    iget v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->x:I

    sub-int/2addr v0, v3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    add-int/2addr v3, v15

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->y:I

    sub-int/2addr v3, v2

    .line 144
    iget-boolean v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->openedTiles:Z

    if-eqz v2, :cond_a

    if-ltz v0, :cond_a

    const/16 v2, 0x10

    if-ge v0, v2, :cond_a

    if-ltz v3, :cond_a

    if-ge v3, v2, :cond_a

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->flagByte:I

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->flagBit:I

    invoke-virtual {v1, v2, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureCollected(II)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 145
    div-int/lit8 v3, v3, 0x8

    mul-int/lit8 v3, v3, 0x2

    div-int/lit8 v0, v0, 0x8

    add-int/2addr v3, v0

    aget v0, v4, v3

    goto :goto_9

    .line 142
    :cond_a
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const/4 v12, 0x4

    goto :goto_8

    .line 148
    :cond_b
    const/4 v0, -0x1

    :goto_9
    if-ltz v0, :cond_c

    .line 150
    shr-int/lit8 v2, v0, 0xc

    and-int/lit8 v2, v2, 0x7

    .line 151
    and-int/lit16 v3, v0, 0x3ff

    and-int/lit16 v8, v0, 0xc00

    const/4 v10, 0x4

    shl-int/2addr v8, v10

    or-int/2addr v3, v8

    shl-int/lit8 v2, v2, 0xa

    or-int v8, v3, v2

    .line 153
    :cond_c
    move/from16 v2, v18

    :goto_a
    const/16 v3, 0x8

    if-ge v2, v3, :cond_14

    move/from16 v10, v18

    :goto_b
    if-ge v10, v3, :cond_13

    .line 154
    add-int v12, v15, v2

    div-int/2addr v12, v6

    mul-int/2addr v12, v7

    add-int v14, v13, v10

    div-int/2addr v14, v6

    add-int v23, v12, v14

    .line 155
    if-eqz v5, :cond_e

    .line 156
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tiles:[B

    move/from16 v26, v13

    const/16 v27, 0x136

    move-object v13, v11

    const/16 v16, 0x132

    move v14, v9

    move/from16 v28, v15

    move/from16 v29, v16

    move v15, v10

    move/from16 v16, v2

    move/from16 v17, v20

    invoke-static/range {v12 .. v17}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->pixel([B[IIIII)I

    move-result v12

    .line 157
    if-eqz v12, :cond_f

    and-int/lit16 v13, v9, 0x2000

    if-eqz v13, :cond_d

    aput v12, v25, v23

    goto :goto_c

    :cond_d
    aput v12, v24, v23

    goto :goto_c

    .line 155
    :cond_e
    move/from16 v26, v13

    move/from16 v28, v15

    const/16 v27, 0x136

    const/16 v29, 0x132

    .line 159
    :cond_f
    :goto_c
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tiles:[B

    if-ltz v0, :cond_10

    shr-int/lit8 v13, v0, 0xc

    and-int/2addr v13, v3

    move/from16 v17, v13

    goto :goto_d

    :cond_10
    move/from16 v17, v20

    :goto_d
    move-object v13, v11

    move v14, v8

    move v15, v10

    move/from16 v16, v2

    invoke-static/range {v12 .. v17}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->pixel([B[IIIII)I

    move-result v12

    .line 160
    if-eqz v12, :cond_12

    if-gez v0, :cond_11

    and-int/lit16 v13, v8, 0x2000

    if-eqz v13, :cond_11

    aput v12, v25, v23

    goto :goto_e

    :cond_11
    aput v12, v24, v23

    .line 153
    :cond_12
    :goto_e
    add-int/2addr v10, v6

    move/from16 v13, v26

    move/from16 v15, v28

    goto :goto_b

    :cond_13
    move/from16 v26, v13

    move/from16 v28, v15

    const/16 v27, 0x136

    const/16 v29, 0x132

    add-int/2addr v2, v6

    goto :goto_a

    .line 129
    :cond_14
    move/from16 v26, v13

    move/from16 v28, v15

    const/16 v27, 0x136

    const/16 v29, 0x132

    add-int/lit8 v13, v26, 0x8

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v8, v21

    move/from16 v14, v22

    move-object/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_3

    :cond_15
    move/from16 v21, v8

    move-object/from16 v25, v9

    move-object/from16 v24, v10

    move/from16 v22, v14

    move/from16 v28, v15

    const/16 v27, 0x136

    const/16 v29, 0x132

    add-int/lit8 v15, v28, 0x8

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    goto/16 :goto_2

    .line 163
    :cond_16
    move/from16 v21, v8

    move-object/from16 v25, v9

    move-object/from16 v24, v10

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    move-object v1, v0

    move-object/from16 v2, p2

    move v3, v7

    move/from16 v4, v21

    move-object/from16 v5, v24

    move-object/from16 v6, v25

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;II[I[I)V

    return-object v0
.end method

.method public tile(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;II)I
    .locals 6

    .line 52
    and-int/lit16 p2, p2, 0x1fff

    const v0, 0xffff

    and-int/2addr p3, v0

    .line 53
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    shr-int/lit8 v1, p3, 0x8

    mul-int/lit8 v1, v1, 0x20

    shr-int/lit8 v2, p2, 0x8

    add-int/2addr v1, v2

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 54
    mul-int/lit8 v0, v0, 0x40

    and-int/lit16 v1, p2, 0xe0

    shr-int/lit8 v1, v1, 0x5

    add-int/2addr v0, v1

    and-int/lit16 v1, p3, 0xe0

    shr-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 55
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->layout:[I

    array-length v1, v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    return v2

    .line 56
    :cond_0
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->type:I

    const/4 v3, 0x4

    if-eq v1, v3, :cond_2

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v4, 0x1dec

    aget-byte v1, v1, v4

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->low:[B

    aget-byte v1, v1, v0

    goto :goto_1

    :cond_2
    :goto_0
    move v1, v2

    .line 57
    :goto_1
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->layout:[I

    aget v4, v4, v0

    and-int/lit16 v4, v4, 0x3ff

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->patches:[B

    aget-byte v5, v5, v0

    or-int/2addr v1, v5

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->changes:[B

    aget-byte p1, p1, v0

    or-int/2addr p1, v1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v4

    .line 58
    and-int/lit8 v0, p2, 0x10

    shr-int/2addr v0, v3

    and-int/lit8 v1, p3, 0x10

    shr-int/lit8 v1, v1, 0x3

    or-int/2addr v0, v1

    add-int/2addr p1, v0

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->attributes:[I

    array-length v0, v0

    if-lt p1, v0, :cond_3

    return v2

    .line 60
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->attributes:[I

    aget p1, v0, p1

    mul-int/2addr p1, v3

    and-int/lit8 p2, p2, 0x8

    shr-int/lit8 p2, p2, 0x3

    add-int/2addr p1, p2

    and-int/lit8 p2, p3, 0x8

    shr-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    .line 61
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->definitions:[I

    array-length p2, p2

    if-ge p1, p2, :cond_4

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->definitions:[I

    aget v2, p2, p1

    :cond_4
    return v2
.end method
