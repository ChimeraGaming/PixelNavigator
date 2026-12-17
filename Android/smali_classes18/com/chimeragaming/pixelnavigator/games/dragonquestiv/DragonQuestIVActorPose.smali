.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVActorPose;
.super Ljava/lang/Object;
.source "DragonQuestIVActorPose.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static frameIndex(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;I)I
    .locals 4

    .line 6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->nativeFrames:[[S

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeUV:[I

    if-nez v0, :cond_0

    goto :goto_1

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->nativeFrames:[[S

    .line 8
    if-ltz p1, :cond_1

    array-length v1, v0

    if-ge p1, v1, :cond_1

    aget-object v1, v0, p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeUV:[I

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVActorPose;->matches([S[I)Z

    move-result v1

    if-eqz v1, :cond_1

    return p1

    .line 9
    :cond_1
    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    aget-object v2, v0, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeUV:[I

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVActorPose;->matches([S[I)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 10
    :cond_3
    return p1

    .line 6
    :cond_4
    :goto_1
    return p1
.end method

.method static matches([S[I)Z
    .locals 10

    .line 13
    const/4 v0, 0x0

    aget-short v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    aget-short v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    aget-short v4, p0, v0

    const/4 v5, 0x2

    aget-short v6, p0, v5

    add-int/2addr v4, v6

    and-int/lit16 v4, v4, 0xff

    aget-short v6, p0, v2

    const/4 v7, 0x3

    aget-short v8, p0, v7

    add-int/2addr v6, v8

    and-int/lit16 v6, v6, 0xff

    .line 14
    array-length v8, p1

    const/16 v9, 0x9

    if-ne v8, v9, :cond_0

    aget v8, p1, v0

    if-ne v8, v1, :cond_0

    aget v8, p1, v2

    if-ne v8, v3, :cond_0

    aget v5, p1, v5

    if-ne v5, v4, :cond_0

    aget v5, p1, v7

    if-ne v5, v3, :cond_0

    const/4 v3, 0x4

    aget v5, p1, v3

    if-ne v5, v1, :cond_0

    const/4 v1, 0x5

    aget v1, p1, v1

    if-ne v1, v6, :cond_0

    const/4 v1, 0x6

    aget v1, p1, v1

    if-ne v1, v4, :cond_0

    const/4 v1, 0x7

    aget v1, p1, v1

    if-ne v1, v6, :cond_0

    const/16 v1, 0x8

    aget p1, p1, v1

    and-int/lit16 p1, p1, 0x19f

    aget-short p0, p0, v3

    and-int/lit16 p0, p0, 0x19f

    if-ne p1, p0, :cond_0

    move v0, v2

    :cond_0
    return v0
.end method

.method static vertices(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;[I)[F
    .locals 18

    .line 17
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    if-eqz v3, :cond_7

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    array-length v3, v3

    const/16 v4, 0x9

    if-ne v3, v4, :cond_7

    array-length v3, v2

    const/16 v4, 0x8

    if-ne v3, v4, :cond_7

    .line 18
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->offsetX:I

    add-int/2addr v3, v4

    int-to-short v3, v3

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->offsetY:I

    add-int/2addr v4, v5

    int-to-short v4, v4

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->offsetZ:I

    add-int/2addr v5, v6

    int-to-short v5, v5

    filled-new-array {v3, v4, v5}, [I

    move-result-object v3

    const/4 v4, 0x3

    new-array v5, v4, [I

    .line 19
    const/4 v7, 0x0

    :goto_0
    const/16 v8, 0xc

    if-ge v7, v4, :cond_1

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v4, :cond_0

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->rotation:[F

    mul-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v11

    aget v12, v12, v13

    const/high16 v13, 0x45800000    # 4096.0f

    mul-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    int-to-long v12, v12

    aget v14, v3, v11

    int-to-long v14, v14

    mul-long/2addr v12, v14

    add-long/2addr v9, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_0
    shr-long v8, v9, v8

    long-to-int v8, v8

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->translation:[F

    aget v9, v9, v7

    float-to-int v9, v9

    add-int/2addr v8, v9

    aput v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 20
    :cond_1
    new-array v1, v8, [F

    .line 21
    const/4 v3, 0x0

    :goto_2
    const/4 v7, 0x4

    if-ge v3, v7, :cond_6

    aget v7, v2, v7

    and-int/lit8 v9, v3, 0x1

    if-nez v9, :cond_2

    const/4 v9, 0x0

    goto :goto_3

    :cond_2
    const/4 v9, 0x6

    aget v9, v2, v9

    :goto_3
    add-int/2addr v7, v9

    int-to-short v7, v7

    const/4 v9, 0x5

    aget v9, v2, v9

    and-int/lit8 v10, v3, 0x2

    if-nez v10, :cond_3

    const/4 v10, 0x0

    goto :goto_4

    :cond_3
    const/4 v10, 0x7

    aget v10, v2, v10

    :goto_4
    add-int/2addr v9, v10

    int-to-short v9, v9

    .line 22
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeQuad:[S

    if-eqz v10, :cond_4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeQuad:[S

    mul-int/lit8 v9, v3, 0x3

    aget-short v7, v7, v9

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeQuad:[S

    add-int/lit8 v11, v9, 0x1

    aget-short v10, v10, v11

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeQuad:[S

    add-int/lit8 v9, v9, 0x2

    aget-short v9, v11, v9

    move/from16 v17, v10

    move v10, v9

    move/from16 v9, v17

    goto :goto_5

    :cond_4
    const/4 v10, 0x0

    .line 23
    :goto_5
    const/4 v11, 0x0

    :goto_6
    if-ge v11, v4, :cond_5

    mul-int/lit8 v12, v3, 0x3

    add-int/2addr v12, v11

    aget v13, v5, v11

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    mul-int/lit8 v15, v11, 0x3

    aget-short v14, v14, v15

    move-object/from16 v16, v5

    int-to-long v4, v14

    move/from16 p1, v9

    int-to-long v8, v7

    mul-long/2addr v4, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    add-int/lit8 v9, v15, 0x1

    aget-short v8, v8, v9

    int-to-long v8, v8

    move/from16 v6, p1

    move/from16 p1, v15

    int-to-long v14, v6

    mul-long/2addr v8, v14

    add-long/2addr v4, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    add-int/lit8 v15, p1, 0x2

    aget-short v8, v8, v15

    int-to-long v8, v8

    int-to-long v14, v10

    mul-long/2addr v8, v14

    add-long/2addr v4, v8

    const/16 v8, 0xc

    shr-long/2addr v4, v8

    long-to-int v4, v4

    add-int/2addr v13, v4

    int-to-float v4, v13

    aput v4, v1, v12

    add-int/lit8 v11, v11, 0x1

    move v9, v6

    move-object/from16 v5, v16

    const/4 v4, 0x3

    goto :goto_6

    .line 21
    :cond_5
    move-object/from16 v16, v5

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x3

    goto :goto_2

    .line 24
    :cond_6
    return-object v1

    .line 17
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native actor pose"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
