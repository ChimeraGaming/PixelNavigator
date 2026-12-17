.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaBattle;
.super Ljava/lang/Object;
.source "Bof1GbaBattle.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static arena(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;
    .locals 19

    .line 7
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    and-int/lit16 v2, v1, 0x4000

    const/16 v3, 0x200

    const/16 v4, 0x100

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    const v5, 0x8000

    and-int/2addr v5, v1

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    .line 8
    :goto_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    const/16 v6, 0x18

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    const/16 v7, 0x1a

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v6

    .line 9
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->colors([B)[I

    move-result-object v7

    const v8, 0x9600

    new-array v13, v8, [I

    .line 10
    const/4 v10, 0x0

    :goto_2
    const/16 v11, 0xa0

    const/16 v12, 0xf0

    if-ge v10, v11, :cond_8

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v12, :cond_7

    .line 11
    add-int v14, v11, v5

    rem-int/2addr v14, v2

    add-int v15, v10, v6

    rem-int/2addr v15, v3

    .line 12
    div-int/lit16 v9, v14, 0x100

    div-int/lit16 v8, v15, 0x100

    div-int/lit16 v12, v2, 0x100

    mul-int/2addr v8, v12

    add-int/2addr v9, v8

    .line 13
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    shr-int/lit8 v12, v1, 0x8

    and-int/lit8 v12, v12, 0x1f

    mul-int/lit16 v12, v12, 0x800

    mul-int/lit16 v9, v9, 0x800

    add-int/2addr v12, v9

    div-int/lit8 v9, v15, 0x8

    rem-int/lit8 v9, v9, 0x20

    mul-int/lit8 v9, v9, 0x20

    div-int/lit8 v16, v14, 0x8

    rem-int/lit8 v16, v16, 0x20

    add-int v9, v9, v16

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v12, v9

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v8

    .line 14
    and-int/lit8 v9, v14, 0x7

    and-int/lit8 v12, v15, 0x7

    and-int/lit16 v14, v8, 0x400

    if-eqz v14, :cond_2

    rsub-int/lit8 v9, v9, 0x7

    :cond_2
    and-int/lit16 v14, v8, 0x800

    if-eqz v14, :cond_3

    rsub-int/lit8 v12, v12, 0x7

    .line 15
    :cond_3
    and-int/lit16 v14, v8, 0x3ff

    shr-int/lit8 v15, v1, 0x2

    and-int/lit8 v15, v15, 0x3

    mul-int/lit16 v15, v15, 0x4000

    .line 16
    and-int/lit16 v4, v1, 0x80

    const v17, 0xffff

    if-eqz v4, :cond_4

    move/from16 v18, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    mul-int/lit8 v14, v14, 0x40

    add-int/2addr v15, v14

    mul-int/lit8 v12, v12, 0x8

    add-int/2addr v15, v12

    add-int/2addr v15, v9

    and-int v9, v15, v17

    aget-byte v1, v1, v9

    and-int/lit16 v1, v1, 0xff

    goto :goto_4

    .line 17
    :cond_4
    move/from16 v18, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    mul-int/lit8 v14, v14, 0x20

    add-int/2addr v15, v14

    mul-int/lit8 v12, v12, 0x4

    add-int/2addr v15, v12

    div-int/lit8 v12, v9, 0x2

    add-int/2addr v15, v12

    and-int v12, v15, v17

    aget-byte v1, v1, v12

    and-int/lit16 v1, v1, 0xff

    and-int/lit8 v9, v9, 0x1

    mul-int/lit8 v9, v9, 0x4

    shr-int/2addr v1, v9

    and-int/lit8 v1, v1, 0xf

    .line 18
    :goto_4
    mul-int/lit16 v9, v10, 0xf0

    add-int/2addr v9, v11

    if-nez v1, :cond_5

    const/4 v1, 0x0

    goto :goto_5

    :cond_5
    if-eqz v4, :cond_6

    goto :goto_5

    :cond_6
    shr-int/lit8 v4, v8, 0xc

    and-int/lit8 v4, v4, 0xf

    mul-int/lit8 v4, v4, 0x10

    add-int/2addr v1, v4

    :goto_5
    aget v1, v7, v1

    aput v1, v13, v9

    .line 10
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, v18

    const/16 v4, 0x100

    const v8, 0x9600

    const/16 v12, 0xf0

    goto/16 :goto_3

    :cond_7
    move/from16 v18, v1

    add-int/lit8 v10, v10, 0x1

    const/16 v4, 0x100

    const v8, 0x9600

    goto/16 :goto_2

    .line 20
    :cond_8
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraX:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraY:I

    const/16 v3, 0xf0

    invoke-direct {v10, v2, v0, v3, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;-><init>(IIII)V

    const/16 v12, 0xa0

    const v0, 0x9600

    new-array v14, v0, [I

    const/16 v11, 0xf0

    move-object v9, v1

    invoke-direct/range {v9 .. v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;II[I[I)V

    return-object v1
.end method
