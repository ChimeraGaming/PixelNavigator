.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;
.super Ljava/lang/Object;
.source "DragonQuestVBaseLights.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Base"
.end annotation


# instance fields
.field public final active:Z

.field final ambient:[F

.field final sources:[[F


# direct methods
.method constructor <init>([F[[F)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->ambient:[F

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->sources:[[F

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->active:Z

    return-void
.end method

.method static synthetic lambda$uniforms$0(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;)I
    .locals 0

    .line 20
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->strength:F

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->strength:F

    invoke-static {p1, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method


# virtual methods
.method public uniforms([F)[F
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x20

    new-array v2, v2, [F

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->active:Z

    if-nez v3, :cond_0

    return-object v2

    :cond_0
    if-eqz v1, :cond_10

    array-length v3, v1

    const/16 v4, 0x10

    if-ne v3, v4, :cond_10

    const/16 v3, 0xf

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v2, v3

    .line 12
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 13
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->sources:[[F

    array-length v8, v7

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/4 v11, 0x3

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-ge v10, v8, :cond_9

    aget-object v15, v7, v10

    const/16 v16, 0xc

    aget v17, v15, v16

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    new-array v5, v11, [F

    .line 14
    const v18, 0x3c23d70a    # 0.01f

    const/4 v4, 0x0

    if-nez v12, :cond_2

    move v12, v9

    :goto_1
    if-ge v12, v11, :cond_1

    add-int/lit8 v13, v12, 0x4

    aget v13, v15, v13

    neg-float v13, v13

    aput v13, v5, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    move/from16 v20, v10

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    move v10, v3

    goto/16 :goto_3

    .line 15
    :cond_2
    aget v11, v1, v16

    aget v16, v15, v9

    sub-float v11, v11, v16

    const/16 v16, 0xd

    aget v19, v1, v16

    aget v20, v15, v14

    sub-float v3, v19, v20

    const/16 v19, 0xe

    aget v20, v1, v19

    aget v21, v15, v13

    sub-float v13, v20, v21

    mul-float v20, v11, v11

    mul-float v21, v3, v3

    add-float v20, v20, v21

    mul-float v21, v13, v13

    add-float v14, v20, v21

    aget v20, v15, v16

    aget v16, v15, v16

    mul-float v20, v20, v16

    cmpl-float v16, v14, v20

    move/from16 v20, v10

    if-ltz v16, :cond_3

    const/16 v10, 0xf

    const/high16 v12, 0x3f800000    # 1.0f

    goto/16 :goto_4

    :cond_3
    float-to-double v9, v14

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v9, v9

    cmpl-float v10, v9, v4

    if-lez v10, :cond_4

    neg-float v10, v11

    div-float/2addr v10, v9

    const/4 v11, 0x0

    aput v10, v5, v11

    neg-float v3, v3

    div-float/2addr v3, v9

    const/4 v10, 0x1

    aput v3, v5, v10

    neg-float v3, v13

    div-float/2addr v3, v9

    const/4 v10, 0x2

    aput v3, v5, v10

    :cond_4
    aget v3, v15, v19

    const/16 v10, 0xf

    aget v11, v15, v10

    mul-float/2addr v11, v9

    add-float/2addr v3, v11

    const/16 v11, 0x10

    aget v13, v15, v11

    mul-float/2addr v13, v9

    mul-float/2addr v13, v9

    add-float/2addr v3, v13

    cmpl-float v9, v3, v4

    if-nez v9, :cond_5

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_5
    const/high16 v9, 0x3f800000    # 1.0f

    div-float v3, v9, v3

    move v9, v3

    .line 16
    :goto_2
    const/4 v3, 0x2

    if-ne v12, v3, :cond_7

    cmpl-float v3, v9, v18

    if-lez v3, :cond_7

    const/4 v3, 0x4

    aget v3, v15, v3

    const/4 v11, 0x0

    aget v12, v5, v11

    mul-float/2addr v3, v12

    const/4 v11, 0x5

    aget v11, v15, v11

    const/4 v12, 0x1

    aget v12, v5, v12

    mul-float/2addr v11, v12

    add-float/2addr v3, v11

    const/4 v11, 0x6

    aget v11, v15, v11

    const/4 v12, 0x2

    aget v12, v5, v12

    mul-float/2addr v11, v12

    add-float/2addr v3, v11

    neg-float v3, v3

    const/16 v11, 0x12

    aget v11, v15, v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    cmpg-float v12, v3, v11

    if-gtz v12, :cond_6

    move v9, v4

    const/high16 v12, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_6
    const/16 v12, 0x11

    aget v12, v15, v12

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    cmpg-float v13, v3, v12

    if-gez v13, :cond_7

    sub-float v3, v12, v3

    sub-float/2addr v12, v11

    div-float/2addr v3, v12

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v3, v12, v3

    mul-float/2addr v9, v3

    goto :goto_3

    :cond_7
    const/high16 v12, 0x3f800000    # 1.0f

    .line 18
    :goto_3
    invoke-static {v12, v9}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    cmpl-float v4, v3, v18

    if-lez v4, :cond_8

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;

    invoke-direct {v4, v15, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;-><init>([F[FF)V

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 13
    :cond_8
    :goto_4
    add-int/lit8 v3, v20, 0x1

    move v5, v12

    const/16 v4, 0x10

    const/4 v9, 0x0

    move/from16 v22, v10

    move v10, v3

    move/from16 v3, v22

    goto/16 :goto_0

    .line 20
    :cond_9
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v6, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 21
    const/4 v3, 0x0

    :goto_5
    if-ge v3, v11, :cond_c

    mul-int/lit8 v4, v3, 0x4

    aget v5, v1, v4

    aget v7, v1, v4

    mul-float/2addr v5, v7

    add-int/lit8 v7, v4, 0x1

    aget v8, v1, v7

    aget v9, v1, v7

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    add-int/lit8 v8, v4, 0x2

    aget v9, v1, v8

    aget v10, v1, v8

    mul-float/2addr v9, v10

    add-float/2addr v5, v9

    float-to-double v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v5, v9

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_b

    const v9, 0x358637bd    # 1.0E-6f

    cmpg-float v9, v5, v9

    if-ltz v9, :cond_b

    const/4 v9, 0x0

    :goto_6
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ge v9, v10, :cond_a

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->direction:[F

    add-int v12, v4, v9

    aget v13, v1, v4

    div-float/2addr v13, v5

    const/4 v14, 0x0

    aget v15, v10, v14

    mul-float/2addr v13, v15

    aget v15, v1, v7

    div-float/2addr v15, v5

    const/16 v16, 0x1

    aget v17, v10, v16

    mul-float v15, v15, v17

    add-float/2addr v13, v15

    aget v15, v1, v8

    div-float/2addr v15, v5

    const/16 v17, 0x2

    aget v10, v10, v17

    mul-float/2addr v15, v10

    add-float/2addr v13, v15

    aput v13, v2, v12

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_a
    const/4 v14, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x2

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light axis"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 22
    :cond_c
    const/4 v14, 0x0

    move v1, v14

    :goto_7
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/high16 v4, 0x43000000    # 128.0f

    if-ge v1, v3, :cond_e

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->strength:F

    mul-float/2addr v5, v4

    move v4, v14

    :goto_8
    const/4 v7, 0x4

    if-ge v4, v7, :cond_d

    mul-int/lit8 v7, v1, 0x4

    const/16 v8, 0x10

    add-int/2addr v7, v8

    add-int/2addr v7, v4

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->source:[F

    add-int/lit8 v10, v4, 0x8

    aget v9, v9, v10

    mul-float/2addr v9, v5

    aput v9, v2, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_d
    const/16 v8, 0x10

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_e
    move v9, v14

    :goto_9
    const/4 v1, 0x4

    if-ge v9, v1, :cond_f

    add-int/lit8 v3, v9, 0x1c

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->ambient:[F

    aget v5, v5, v9

    mul-float/2addr v5, v4

    aput v5, v2, v3

    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    :cond_f
    return-object v2

    .line 11
    :cond_10
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light transform"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
