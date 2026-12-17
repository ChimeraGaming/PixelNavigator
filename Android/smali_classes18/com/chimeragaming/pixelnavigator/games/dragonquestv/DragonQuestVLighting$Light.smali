.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;
.super Ljava/lang/Object;
.source "DragonQuestVLighting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Light"
.end annotation


# instance fields
.field public final active:Z

.field public final base:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

.field public final kind:I

.field private final source:[F


# direct methods
.method constructor <init>([FIZ)V
    .locals 1

    .line 10
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;-><init>([FIZLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;)V

    return-void
.end method

.method constructor <init>([FIZLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->kind:I

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->active:Z

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->base:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    return-void
.end method


# virtual methods
.method public uniforms([F)[F
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x18

    new-array v2, v2, [F

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->active:Z

    if-nez v3, :cond_0

    return-object v2

    :cond_0
    if-eqz v1, :cond_7

    array-length v3, v1

    const/16 v4, 0x10

    if-ne v3, v4, :cond_7

    .line 15
    const/4 v3, 0x0

    aget v4, v1, v3

    const/4 v5, 0x4

    aget v6, v1, v5

    const/16 v7, 0x8

    aget v8, v1, v7

    const/4 v9, 0x1

    aget v10, v1, v9

    const/4 v11, 0x5

    aget v12, v1, v11

    const/16 v13, 0x9

    aget v13, v1, v13

    const/4 v14, 0x2

    aget v15, v1, v14

    const/16 v16, 0x6

    aget v17, v1, v16

    const/16 v18, 0xa

    aget v18, v1, v18

    .line 16
    mul-float v19, v12, v18

    mul-float v20, v13, v17

    sub-float v19, v19, v20

    mul-float v20, v8, v17

    mul-float v21, v6, v18

    sub-float v20, v20, v21

    mul-float v21, v6, v13

    mul-float v22, v8, v12

    sub-float v21, v21, v22

    mul-float v22, v13, v15

    mul-float v23, v10, v18

    sub-float v22, v22, v23

    mul-float v18, v18, v4

    mul-float v23, v8, v15

    sub-float v18, v18, v23

    mul-float v23, v8, v10

    mul-float/2addr v13, v4

    sub-float v23, v23, v13

    mul-float v13, v10, v17

    mul-float v24, v12, v15

    sub-float v13, v13, v24

    mul-float/2addr v15, v6

    mul-float v17, v17, v4

    sub-float v15, v15, v17

    mul-float/2addr v12, v4

    mul-float/2addr v10, v6

    sub-float/2addr v12, v10

    .line 17
    mul-float v4, v4, v19

    mul-float v6, v6, v22

    add-float/2addr v4, v6

    mul-float/2addr v8, v13

    add-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v8, 0x3727c5ac    # 1.0E-5f

    cmpg-float v6, v6, v8

    if-ltz v6, :cond_6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    div-float v4, v6, v4

    mul-float v19, v19, v4

    mul-float v20, v20, v4

    mul-float v21, v21, v4

    mul-float v22, v22, v4

    mul-float v18, v18, v4

    mul-float v23, v23, v4

    mul-float/2addr v13, v4

    mul-float/2addr v15, v4

    mul-float/2addr v12, v4

    .line 18
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v4, v4, v3

    const/16 v8, 0xc

    aget v10, v1, v8

    sub-float/2addr v4, v10

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v10, v10, v9

    const/16 v17, 0xd

    aget v17, v1, v17

    sub-float v10, v10, v17

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v7, v7, v14

    const/16 v24, 0xe

    aget v24, v1, v24

    sub-float v7, v7, v24

    mul-float v24, v19, v4

    mul-float v25, v20, v10

    add-float v24, v24, v25

    mul-float v25, v21, v7

    add-float v24, v24, v25

    aput v24, v2, v3

    mul-float v24, v22, v4

    mul-float v25, v18, v10

    add-float v24, v24, v25

    mul-float v25, v23, v7

    add-float v24, v24, v25

    aput v24, v2, v9

    mul-float/2addr v4, v13

    mul-float/2addr v10, v15

    add-float/2addr v4, v10

    mul-float/2addr v7, v12

    add-float/2addr v4, v7

    aput v4, v2, v14

    const/4 v4, 0x3

    aput v6, v2, v4

    .line 19
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v7, v7, v5

    mul-float v19, v19, v7

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v7, v7, v11

    mul-float v20, v20, v7

    add-float v19, v19, v20

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v7, v7, v16

    mul-float v21, v21, v7

    add-float v7, v19, v21

    neg-float v7, v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v9, v9, v5

    mul-float v22, v22, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v9, v9, v11

    mul-float v18, v18, v9

    add-float v22, v22, v18

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v9, v9, v16

    mul-float v23, v23, v9

    add-float v9, v22, v23

    neg-float v9, v9

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v10, v10, v5

    mul-float/2addr v13, v10

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v10, v10, v11

    mul-float/2addr v15, v10

    add-float/2addr v13, v15

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v10, v10, v16

    mul-float/2addr v12, v10

    add-float/2addr v13, v12

    neg-float v10, v13

    mul-float v12, v7, v7

    mul-float v13, v9, v9

    add-float/2addr v12, v13

    mul-float v13, v10, v10

    add-float/2addr v12, v13

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v12, v12

    invoke-static {v12}, Ljava/lang/Float;->isFinite(F)Z

    move-result v13

    if-eqz v13, :cond_2

    const v13, 0x358637bd    # 1.0E-6f

    cmpg-float v13, v12, v13

    if-gez v13, :cond_1

    goto :goto_0

    :cond_1
    div-float/2addr v7, v12

    aput v7, v2, v5

    div-float/2addr v9, v12

    aput v9, v2, v11

    div-float/2addr v10, v12

    aput v10, v2, v16

    goto :goto_1

    :cond_2
    :goto_0
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->kind:I

    if-eq v5, v14, :cond_5

    .line 20
    :goto_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    const/4 v7, 0x7

    aget v5, v5, v7

    aput v5, v2, v7

    const/16 v5, 0x8

    :goto_2
    if-ge v5, v8, :cond_3

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    aget v7, v7, v5

    const/high16 v9, 0x43000000    # 128.0f

    mul-float/2addr v7, v9

    aput v7, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    const/16 v7, 0x8

    invoke-static {v5, v8, v2, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    const/16 v7, 0x11

    aget v5, v5, v7

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    aput v5, v2, v7

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    const/16 v7, 0x12

    aget v5, v5, v7

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    aput v5, v2, v7

    .line 21
    nop

    :goto_3
    if-ge v3, v4, :cond_4

    mul-int/lit8 v5, v3, 0x4

    add-int/lit8 v7, v3, 0x14

    aget v8, v1, v5

    aget v9, v1, v5

    mul-float/2addr v8, v9

    add-int/lit8 v9, v5, 0x1

    aget v10, v1, v9

    aget v9, v1, v9

    mul-float/2addr v10, v9

    add-float/2addr v8, v10

    add-int/2addr v5, v14

    aget v9, v1, v5

    aget v5, v1, v5

    mul-float/2addr v9, v5

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v5, v8

    aput v5, v2, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    const/16 v1, 0x17

    aput v6, v2, v1

    return-object v2

    .line 19
    :cond_5
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native light direction"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 17
    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native light inverse"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 14
    :cond_7
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native light transform"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method withBase(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;
    .locals 4

    .line 12
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->active:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->source:[F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->kind:I

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->active:Z

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;-><init>([FIZLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;)V

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    return-object v0
.end method
