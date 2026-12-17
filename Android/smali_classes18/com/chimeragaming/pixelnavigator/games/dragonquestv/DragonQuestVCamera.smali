.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;
.super Ljava/lang/Object;
.source "DragonQuestVCamera.java"


# instance fields
.field private final corners:[F

.field private final depthCorners:[F

.field private final smallRoom:Z


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;)V
    .locals 7

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framingMeshes()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->bounds(Ljava/util/List;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framingMeshes()Ljava/util/List;

    move-result-object v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    if-ne v0, v1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->bounds(Ljava/util/List;)[F

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->depthCorners:[F

    const/4 p1, 0x0

    const/high16 v0, 0x7f800000    # Float.POSITIVE_INFINITY

    const/high16 v1, -0x800000    # Float.NEGATIVE_INFINITY

    move v4, p1

    move v2, v1

    move v3, v2

    move v1, v0

    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    array-length v5, v5

    if-ge v4, v5, :cond_1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    aget v5, v5, v4

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    aget v5, v5, v4

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    add-int/lit8 v6, v4, 0x2

    aget v5, v5, v6

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    aget v5, v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-int/lit8 v4, v4, 0x3

    goto :goto_1

    :cond_1
    sub-float/2addr v2, v0

    sub-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x43400000    # 192.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    const/4 p1, 0x1

    :cond_2
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->smallRoom:Z

    .line 13
    return-void
.end method

.method private static bounds(Ljava/util/List;)[F
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;",
            ">;)[F"
        }
    .end annotation

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 16
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    .line 17
    const/4 v3, 0x3

    new-array v4, v3, [F

    const/high16 v5, 0x7f800000    # Float.POSITIVE_INFINITY

    aput v5, v4, v2

    const/4 v6, 0x1

    aput v5, v4, v6

    const/4 v7, 0x2

    aput v5, v4, v7

    .line 18
    new-array v5, v3, [F

    const/high16 v8, -0x800000    # Float.NEGATIVE_INFINITY

    aput v8, v5, v2

    aput v8, v5, v6

    aput v8, v5, v7

    .line 19
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices()Ljava/nio/FloatBuffer;

    move-result-object v10

    move v11, v2

    :goto_2
    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    if-ge v11, v12, :cond_1

    move v12, v2

    :goto_3
    if-ge v12, v3, :cond_0

    .line 20
    mul-int/lit8 v13, v11, 0xc

    add-int/2addr v13, v12

    invoke-virtual {v10, v13}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v13

    aget v14, v4, v12

    invoke-static {v14, v13}, Ljava/lang/Math;->min(FF)F

    move-result v14

    aput v14, v4, v12

    aget v14, v5, v12

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    aput v13, v5, v12

    .line 19
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_0
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 21
    :cond_1
    goto :goto_1

    .line 22
    :cond_2
    aget v8, v4, v2

    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_0

    .line 23
    :cond_3
    const/16 v8, 0x10

    new-array v8, v8, [F

    const-wide/16 v9, 0x0

    invoke-virtual {v1, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->pose(J)[F

    move-result-object v1

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model([F[F)V

    .line 24
    move v1, v2

    :goto_4
    const/16 v9, 0x8

    if-ge v1, v9, :cond_8

    and-int/lit8 v9, v1, 0x1

    if-nez v9, :cond_4

    aget v9, v4, v2

    goto :goto_5

    :cond_4
    aget v9, v5, v2

    :goto_5
    and-int/lit8 v10, v1, 0x2

    if-nez v10, :cond_5

    aget v10, v4, v6

    goto :goto_6

    :cond_5
    aget v10, v5, v6

    :goto_6
    and-int/lit8 v11, v1, 0x4

    if-nez v11, :cond_6

    aget v11, v4, v7

    goto :goto_7

    :cond_6
    aget v11, v5, v7

    .line 25
    :goto_7
    move v12, v2

    :goto_8
    if-ge v12, v3, :cond_7

    aget v13, v8, v12

    mul-float/2addr v13, v9

    add-int/lit8 v14, v12, 0x4

    aget v14, v8, v14

    mul-float/2addr v14, v10

    add-float/2addr v13, v14

    add-int/lit8 v14, v12, 0x8

    aget v14, v8, v14

    mul-float/2addr v14, v11

    add-float/2addr v13, v14

    add-int/lit8 v14, v12, 0xc

    aget v14, v8, v14

    add-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 24
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 27
    :cond_8
    goto/16 :goto_0

    .line 28
    :cond_9
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_b

    .line 29
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array v1, p0, [F

    :goto_9
    if-ge v2, p0, :cond_a

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_a
    return-object v1

    .line 28
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native scene has no bounds"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public fit([FIIF[F)V
    .locals 25

    .line 43
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->validCamera([F)Z

    move-result v5

    if-eqz v5, :cond_5

    const/4 v5, 0x1

    if-lt v1, v5, :cond_5

    if-lt v2, v5, :cond_5

    array-length v6, v4

    const/16 v7, 0x10

    if-ne v6, v7, :cond_5

    invoke-static/range {p4 .. p4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_5

    const/4 v6, 0x0

    cmpg-float v7, v3, v6

    if-lez v7, :cond_5

    .line 44
    const/4 v7, 0x3

    new-array v8, v7, [D

    const/4 v9, 0x0

    const-wide/high16 v10, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    aput-wide v10, v8, v9

    aput-wide v10, v8, v5

    const/4 v12, 0x2

    aput-wide v10, v8, v12

    new-array v13, v7, [D

    const-wide/high16 v14, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    aput-wide v14, v13, v9

    aput-wide v14, v13, v5

    aput-wide v14, v13, v12

    .line 45
    move v6, v9

    :goto_0
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    array-length v5, v5

    if-ge v6, v5, :cond_1

    move v5, v9

    :goto_1
    if-ge v5, v7, :cond_0

    .line 46
    aget v16, p1, v5

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    aget v7, v7, v6

    mul-float v16, v16, v7

    add-int/lit8 v7, v5, 0x4

    aget v7, p1, v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    add-int/lit8 v17, v6, 0x1

    aget v9, v9, v17

    mul-float/2addr v7, v9

    add-float v16, v16, v7

    add-int/lit8 v7, v5, 0x8

    aget v7, p1, v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->corners:[F

    add-int/lit8 v17, v6, 0x2

    aget v9, v9, v17

    mul-float/2addr v7, v9

    add-float v7, v16, v7

    float-to-double v14, v7

    aget-wide v10, v8, v5

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    aput-wide v9, v8, v5

    aget-wide v9, v13, v5

    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    aput-wide v9, v13, v5

    .line 45
    add-int/lit8 v5, v5, 0x1

    const/4 v7, 0x3

    const/4 v9, 0x0

    const-wide/high16 v10, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-wide/high16 v14, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x3

    const/4 v5, 0x1

    const/4 v7, 0x3

    const/4 v9, 0x0

    const-wide/high16 v10, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-wide/high16 v14, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    goto :goto_0

    .line 48
    :cond_1
    const-wide/high16 v5, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    aput-wide v5, v8, v12

    const-wide/high16 v5, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    aput-wide v5, v13, v12

    .line 49
    const/4 v5, 0x0

    :goto_2
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->depthCorners:[F

    array-length v6, v6

    if-ge v5, v6, :cond_2

    aget v6, p1, v12

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->depthCorners:[F

    aget v7, v7, v5

    mul-float/2addr v6, v7

    const/4 v7, 0x6

    aget v7, p1, v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->depthCorners:[F

    add-int/lit8 v10, v5, 0x1

    aget v9, v9, v10

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    const/16 v7, 0xa

    aget v7, p1, v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->depthCorners:[F

    add-int/lit8 v10, v5, 0x2

    aget v9, v9, v10

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    float-to-double v6, v6

    aget-wide v9, v8, v12

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    aput-wide v9, v8, v12

    aget-wide v9, v13, v12

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    aput-wide v6, v13, v12

    add-int/lit8 v5, v5, 0x3

    goto :goto_2

    .line 50
    :cond_2
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-double v5, v5

    const-wide v9, 0x3fa1eb851eb851ecL    # 0.035

    mul-double/2addr v5, v9

    float-to-double v9, v3

    int-to-double v14, v1

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    mul-double v5, v5, v17

    sub-double v19, v14, v5

    const/4 v1, 0x0

    aget-wide v21, v13, v1

    aget-wide v23, v8, v1

    move-object v3, v13

    sub-double v12, v21, v23

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-static {v1, v2, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    div-double v11, v19, v11

    move-wide/from16 v19, v14

    move-wide v13, v1

    move/from16 v1, p3

    int-to-double v1, v1

    sub-double v5, v1, v5

    const/4 v7, 0x1

    aget-wide v21, v3, v7

    aget-wide v23, v8, v7

    move-object v15, v8

    sub-double v7, v21, v23

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    div-double/2addr v5, v7

    invoke-static {v11, v12, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    mul-double/2addr v9, v5

    .line 51
    mul-double v9, v9, v17

    div-double v5, v9, v19

    div-double/2addr v9, v1

    const/4 v1, 0x2

    aget-wide v7, v3, v1

    aget-wide v11, v15, v1

    sub-double/2addr v7, v11

    const-wide/high16 v11, 0x4060000000000000L    # 128.0

    add-double/2addr v7, v11

    div-double v17, v17, v7

    const/4 v2, 0x3

    new-array v7, v2, [D

    const/4 v8, 0x0

    aput-wide v5, v7, v8

    const/4 v5, 0x1

    aput-wide v9, v7, v5

    aput-wide v17, v7, v1

    .line 52
    const/4 v1, 0x0

    invoke-static {v4, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 53
    move v1, v8

    :goto_3
    if-ge v1, v2, :cond_4

    move v5, v8

    :goto_4
    if-ge v5, v2, :cond_3

    mul-int/lit8 v6, v5, 0x4

    add-int/2addr v6, v1

    aget-wide v9, v7, v1

    aget v11, p1, v6

    float-to-double v11, v11

    mul-double/2addr v9, v11

    double-to-float v9, v9

    aput v9, v4, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v5, v1, 0xc

    aget-wide v9, v7, v1

    neg-double v9, v9

    aget-wide v11, v15, v1

    aget-wide v13, v3, v1

    add-double/2addr v11, v13

    mul-double/2addr v9, v11

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v9, v11

    double-to-float v6, v9

    aput v6, v4, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 54
    :cond_4
    const/16 v1, 0xf

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v4, v1

    .line 55
    return-void

    .line 43
    :cond_5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Native camera projection"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public fitFollowing([FIIFFFF[F)V
    .locals 7

    .line 34
    invoke-static {p5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 35
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->smallRoom:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, p4

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p8

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->fit([FIIF[F)V

    .line 36
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->smallRoom:Z

    if-nez p1, :cond_1

    const p1, 0x3f800347    # 1.0001f

    cmpl-float p1, p4, p1

    if-lez p1, :cond_1

    .line 37
    const/4 p1, 0x0

    aget p1, p8, p1

    mul-float/2addr p1, p5

    const/4 p2, 0x4

    aget p2, p8, p2

    mul-float/2addr p2, p6

    add-float/2addr p1, p2

    const/16 p2, 0x8

    aget p2, p8, p2

    mul-float/2addr p2, p7

    add-float/2addr p1, p2

    neg-float p1, p1

    const/16 p2, 0xc

    aput p1, p8, p2

    .line 38
    const/4 p1, 0x1

    aget p1, p8, p1

    mul-float/2addr p1, p5

    const/4 p2, 0x5

    aget p2, p8, p2

    mul-float/2addr p2, p6

    add-float/2addr p1, p2

    const/16 p2, 0x9

    aget p2, p8, p2

    mul-float/2addr p2, p7

    add-float/2addr p1, p2

    neg-float p1, p1

    const/16 p2, 0xd

    aput p1, p8, p2

    .line 40
    :cond_1
    return-void

    .line 34
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native player point"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isSmallRoom()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->smallRoom:Z

    return v0
.end method
