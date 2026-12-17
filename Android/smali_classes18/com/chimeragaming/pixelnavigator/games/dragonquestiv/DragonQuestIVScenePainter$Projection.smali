.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;
.super Ljava/lang/Object;
.source "DragonQuestIVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Projection"
.end annotation


# instance fields
.field final fitOriginX:F

.field final fitOriginY:F

.field final matrix:[F

.field final nativeViewMatrix:[F

.field final originX:F

.field final originY:F

.field final rightX:F

.field final rightZ:F

.field final scale:F


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;IIFFFZ)V
    .locals 24

    .line 121
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 120
    const/16 v3, 0x10

    new-array v4, v3, [F

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    new-array v4, v3, [F

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->nativeViewMatrix:[F

    .line 122
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->rotation:[F

    .line 123
    const/high16 v5, 0x7f800000    # Float.POSITIVE_INFINITY

    const/high16 v6, -0x800000    # Float.NEGATIVE_INFINITY

    const/4 v7, 0x0

    move v8, v5

    move v9, v6

    move v10, v9

    move v11, v10

    move v12, v7

    move v6, v8

    :goto_0
    const/16 v14, 0x8

    const/16 v16, 0x4

    const/16 v17, 0x2

    const/4 v3, 0x3

    const/16 v18, 0x1

    if-ge v12, v14, :cond_3

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bounds:[F

    and-int/lit8 v19, v12, 0x1

    if-nez v19, :cond_0

    move/from16 v19, v7

    goto :goto_1

    :cond_0
    move/from16 v19, v3

    :goto_1
    aget v14, v14, v19

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bounds:[F

    and-int/lit8 v20, v12, 0x2

    if-nez v20, :cond_1

    move/from16 v20, v18

    goto :goto_2

    :cond_1
    move/from16 v20, v16

    :goto_2
    aget v13, v13, v20

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bounds:[F

    and-int/lit8 v21, v12, 0x4

    if-nez v21, :cond_2

    move/from16 v21, v17

    goto :goto_3

    :cond_2
    const/16 v21, 0x5

    :goto_3
    aget v15, v15, v21

    aget v21, v4, v7

    mul-float v21, v21, v14

    aget v18, v4, v18

    mul-float v18, v18, v13

    add-float v21, v21, v18

    aget v17, v4, v17

    mul-float v17, v17, v15

    add-float v7, v21, v17

    aget v3, v4, v3

    mul-float/2addr v3, v14

    aget v16, v4, v16

    mul-float v16, v16, v13

    add-float v3, v3, v16

    const/16 v16, 0x5

    aget v16, v4, v16

    mul-float v16, v16, v15

    add-float v3, v3, v16

    const/16 v16, 0x6

    aget v16, v4, v16

    mul-float v16, v16, v14

    const/4 v14, 0x7

    aget v14, v4, v14

    mul-float/2addr v14, v13

    add-float v16, v16, v14

    const/16 v13, 0x8

    aget v13, v4, v13

    mul-float/2addr v13, v15

    add-float v13, v16, v13

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-static {v8, v13}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v11

    add-int/lit8 v12, v12, 0x1

    const/16 v3, 0x10

    const/4 v7, 0x0

    goto/16 :goto_0

    .line 124
    :cond_3
    iget-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    const v12, 0x3d23d70a    # 0.04f

    const/high16 v13, 0x42200000    # 40.0f

    if-eqz v7, :cond_4

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v12

    invoke-static {v13, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_4

    :cond_4
    const/4 v7, 0x0

    .line 125
    :goto_4
    move/from16 v15, p3

    int-to-float v14, v15

    const/high16 v21, 0x40000000    # 2.0f

    mul-float v7, v7, v21

    sub-float v13, v14, v7

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    sub-float v22, v9, v5

    const/high16 v23, 0x43200000    # 160.0f

    add-float v3, v22, v23

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v13, v3

    move/from16 v3, p4

    int-to-float v15, v3

    sub-float v7, v15, v7

    invoke-static {v12, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    sub-float v22, v10, v6

    add-float v3, v22, v23

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v7, v3

    invoke-static {v13, v7}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v3, v3, p5

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    div-float v3, v14, v21

    add-float/2addr v5, v9

    div-float v5, v5, v21

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float/2addr v5, v7

    sub-float v5, v3, v5

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginX:F

    div-float v5, v15, v21

    add-float/2addr v6, v10

    div-float v6, v6, v21

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float/2addr v6, v7

    sub-float v6, v5, v6

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginY:F

    .line 126
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    if-eqz p8, :cond_5

    cmpl-float v7, p5, v12

    if-lez v7, :cond_5

    const/4 v7, 0x0

    aget v9, v4, v7

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    int-to-float v7, v7

    mul-float/2addr v9, v7

    aget v7, v4, v18

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v10, v10

    mul-float/2addr v7, v10

    add-float/2addr v9, v7

    aget v7, v4, v17

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    int-to-float v10, v10

    mul-float/2addr v7, v10

    add-float/2addr v9, v7

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float/2addr v9, v7

    sub-float/2addr v3, v9

    goto :goto_5

    :cond_5
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginX:F

    add-float v3, v3, p6

    :goto_5
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originX:F

    if-eqz p8, :cond_6

    cmpl-float v3, p5, v12

    if-lez v3, :cond_6

    const/4 v3, 0x3

    aget v7, v4, v3

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    int-to-float v3, v3

    mul-float/2addr v7, v3

    aget v3, v4, v16

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v9, v9

    mul-float/2addr v3, v9

    add-float/2addr v7, v3

    const/4 v3, 0x5

    aget v3, v4, v3

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    int-to-float v6, v6

    mul-float/2addr v3, v6

    add-float/2addr v7, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float/2addr v7, v3

    sub-float/2addr v5, v7

    goto :goto_6

    :cond_6
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginY:F

    add-float v5, v3, p7

    :goto_6
    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originY:F

    .line 127
    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    const/high16 v3, 0x44fa0000    # 2000.0f

    if-eqz v1, :cond_7

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v5, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v5

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v5, 0x7

    aget v5, v4, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    mul-float/2addr v1, v5

    const v5, 0x358637bd    # 1.0E-6f

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    aget v6, v4, v16

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3c23d70a    # 0.01f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    mul-float/2addr v5, v6

    div-float/2addr v1, v5

    add-float/2addr v3, v1

    .line 128
    :cond_7
    sub-float v1, v11, v8

    mul-float v3, v3, v21

    add-float/2addr v1, v3

    invoke-static {v12, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float/2addr v8, v11

    div-float v8, v8, v21

    .line 129
    const/4 v3, 0x0

    :goto_7
    const/high16 v5, -0x40000000    # -2.0f

    const/4 v6, 0x3

    if-ge v3, v6, :cond_8

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    mul-int/lit8 v7, v3, 0x4

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float v9, v9, v21

    aget v10, v4, v3

    mul-float/2addr v9, v10

    div-float/2addr v9, v14

    aput v9, v6, v7

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    add-int/lit8 v9, v7, 0x1

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float/2addr v10, v5

    add-int/lit8 v5, v3, 0x3

    aget v5, v4, v5

    mul-float/2addr v10, v5

    div-float/2addr v10, v15

    aput v10, v6, v9

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    add-int/lit8 v7, v7, 0x2

    add-int/lit8 v6, v3, 0x6

    aget v6, v4, v6

    mul-float v6, v6, v21

    div-float/2addr v6, v1

    aput v6, v5, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 130
    :cond_8
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originX:F

    mul-float v6, v6, v21

    div-float/2addr v6, v14

    sub-float/2addr v6, v12

    const/16 v7, 0xc

    aput v6, v3, v7

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originY:F

    mul-float v6, v6, v21

    div-float/2addr v6, v15

    sub-float v6, v12, v6

    const/16 v7, 0xd

    aput v6, v3, v7

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    mul-float/2addr v8, v5

    div-float/2addr v8, v1

    const/16 v1, 0xe

    aput v8, v3, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    const/16 v3, 0xf

    aput v12, v1, v3

    .line 131
    const/16 v1, 0x10

    new-array v5, v1, [F

    new-array v1, v1, [F

    const/4 v6, 0x0

    :goto_8
    const/4 v7, 0x3

    if-ge v6, v7, :cond_a

    const/4 v8, 0x0

    :goto_9
    if-ge v8, v7, :cond_9

    mul-int/lit8 v7, v8, 0x4

    add-int/2addr v7, v6

    mul-int/lit8 v9, v6, 0x3

    add-int/2addr v9, v8

    aget v9, v4, v9

    aput v9, v5, v7

    add-int/lit8 v8, v8, 0x1

    const/4 v7, 0x3

    goto :goto_9

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_a
    const/4 v6, 0x0

    :goto_a
    const/4 v7, 0x3

    if-ge v6, v7, :cond_b

    add-int/lit8 v8, v6, 0xc

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->translation:[F

    aget v9, v9, v6

    aput v9, v5, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_b
    aput v12, v5, v3

    const/4 v2, 0x0

    invoke-static {v1, v2, v5, v2}, Landroid/opengl/Matrix;->invertM([FI[FI)Z

    move-result v3

    if-eqz v3, :cond_e

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->nativeViewMatrix:[F

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 p1, v2

    move/from16 p2, v7

    move-object/from16 p3, v3

    move/from16 p4, v5

    move-object/from16 p5, v1

    move/from16 p6, v6

    invoke-static/range {p1 .. p6}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 132
    const/4 v1, 0x0

    aget v2, v4, v1

    float-to-double v2, v2

    aget v5, v4, v17

    float-to-double v5, v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    const/4 v3, 0x0

    cmpl-float v5, v2, v3

    if-lez v5, :cond_c

    aget v1, v4, v1

    div-float v12, v1, v2

    :cond_c
    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->rightX:F

    if-lez v5, :cond_d

    aget v1, v4, v17

    div-float v14, v1, v2

    goto :goto_b

    :cond_d
    move v14, v3

    :goto_b
    iput v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->rightZ:F

    .line 133
    return-void

    .line 131
    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native effect camera inverse"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
