.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;
.super Ljava/lang/Object;
.source "FinalFantasyVIWorldGraphics.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;"
        }
    .end annotation

    .line 12
    move-object/from16 v0, p0

    if-eqz v0, :cond_11

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-eqz v1, :cond_11

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldCoordinatesKnown:Z

    if-eqz v1, :cond_11

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_11

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->partyVisible:Z

    if-eqz v1, :cond_11

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->transitioning:Z

    if-eqz v1, :cond_0

    goto/16 :goto_b

    .line 13
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldActorData:[B

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeActorContext:[B

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->oam:[B

    .line 14
    array-length v5, v1

    const/16 v6, 0x8

    if-ne v5, v6, :cond_10

    array-length v5, v3

    const/16 v7, 0x7120

    if-lt v5, v7, :cond_10

    array-length v5, v4

    const/16 v7, 0x400

    if-ne v5, v7, :cond_10

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    array-length v5, v5

    const v8, 0x8000

    if-ne v5, v8, :cond_10

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    array-length v5, v5

    const/16 v8, 0x60

    if-ge v5, v8, :cond_1

    goto/16 :goto_a

    .line 15
    :cond_1
    const/4 v5, 0x0

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v9

    const/16 v10, 0x27d8

    aget-byte v10, v3, v10

    and-int/lit16 v10, v10, 0xff

    .line 16
    const/16 v11, 0x26

    if-lt v9, v11, :cond_f

    const/16 v12, 0x2d

    if-gt v9, v12, :cond_f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v2

    const/16 v12, 0x80

    if-ne v2, v12, :cond_f

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v1

    if-ne v1, v12, :cond_f

    const/4 v1, 0x3

    if-gt v10, v1, :cond_f

    const/16 v10, 0x7101

    aget-byte v3, v3, v10

    and-int/lit16 v3, v3, 0xff

    if-ne v3, v1, :cond_f

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->ram:[B

    const/16 v3, 0xe7

    aget-byte v1, v1, v3

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_2

    goto/16 :goto_9

    .line 17
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v1

    .line 18
    and-int/lit16 v3, v1, 0x1000

    if-eqz v3, :cond_e

    and-int/2addr v1, v12

    if-eqz v1, :cond_3

    goto/16 :goto_8

    .line 19
    :cond_3
    sub-int/2addr v9, v11

    .line 20
    and-int/lit8 v1, v9, 0x4

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    move v1, v5

    .line 21
    :goto_0
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldX:F

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v10, v10

    add-int/lit8 v10, v10, -0x78

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldY:F

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    add-int/lit8 v8, v11, -0x60

    .line 22
    new-instance v15, Ljava/util/ArrayList;

    const/4 v14, 0x6

    invoke-direct {v15, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 23
    move v13, v5

    :goto_1
    if-ge v13, v14, :cond_d

    .line 24
    add-int/lit8 v12, v13, 0x14

    mul-int/lit8 v11, v12, 0x8

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v5

    add-int/lit8 v7, v11, 0x2

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v7

    add-int/2addr v11, v2

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->half([BI)I

    move-result v11

    .line 25
    if-ge v13, v2, :cond_5

    and-int/lit8 v16, v9, 0x2

    if-eqz v16, :cond_6

    goto :goto_2

    :cond_5
    and-int/lit8 v16, v9, 0x1

    if-eqz v16, :cond_6

    :goto_2
    const/16 v16, 0x1

    goto :goto_3

    :cond_6
    const/16 v16, 0x0

    .line 26
    :goto_3
    and-int/lit8 v17, v13, 0x1

    xor-int v17, v17, v16

    mul-int/lit8 v17, v17, 0x8

    add-int/lit8 v17, v17, 0x70

    div-int/lit8 v18, v13, 0x2

    mul-int/lit8 v18, v18, 0x8

    add-int/lit8 v18, v18, 0x48

    .line 27
    if-eqz v1, :cond_7

    if-lt v13, v2, :cond_7

    const/16 v19, 0x400

    goto :goto_4

    :cond_7
    const/16 v19, 0x0

    :goto_4
    or-int v6, v18, v19

    if-eqz v16, :cond_8

    const/16 v16, 0x1000

    goto :goto_5

    :cond_8
    const/16 v16, 0x0

    :goto_5
    or-int v14, v17, v16

    add-int/lit16 v3, v13, 0x1e0

    or-int/lit16 v3, v3, 0xc00

    if-eqz v1, :cond_9

    if-lt v13, v2, :cond_9

    const/16 v16, 0x4000

    goto :goto_6

    :cond_9
    const/16 v16, 0x0

    :goto_6
    or-int v3, v3, v16

    .line 28
    if-ne v5, v6, :cond_c

    if-ne v7, v14, :cond_c

    if-eq v11, v3, :cond_a

    goto :goto_7

    .line 29
    :cond_a
    and-int/lit16 v3, v11, 0x3ff

    .line 30
    const/4 v6, 0x1

    add-int/2addr v3, v6

    mul-int/lit8 v3, v3, 0x20

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    array-length v14, v14

    if-le v3, v14, :cond_b

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 31
    :cond_b
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    const/16 v20, 0x8

    const/16 v21, 0x8

    move/from16 v16, v11

    move-object v11, v3

    move/from16 v22, v13

    move v13, v5

    const/4 v5, 0x6

    move v14, v7

    move-object v7, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v20

    move/from16 v19, v21

    move/from16 v20, v10

    move/from16 v21, v8

    invoke-direct/range {v11 .. v21}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;-><init>(IIIIIIIIII)V

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    add-int/lit8 v13, v22, 0x1

    move v14, v5

    move-object v15, v7

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/16 v7, 0x400

    goto/16 :goto_1

    .line 28
    :cond_c
    :goto_7
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 33
    :cond_d
    move-object v7, v15

    invoke-static {v7}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 18
    :cond_e
    :goto_8
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 16
    :cond_f
    :goto_9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 14
    :cond_10
    :goto_a
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 12
    :cond_11
    :goto_b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static half([BI)I
    .locals 1

    .line 35
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method
