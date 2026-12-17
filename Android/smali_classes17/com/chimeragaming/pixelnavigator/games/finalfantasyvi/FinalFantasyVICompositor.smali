.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;
.super Ljava/lang/Object;
.source "FinalFantasyVICompositor.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;",
            ">;"
        }
    .end annotation

    .line 14
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    invoke-static {p0, v0, p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;[BLjava/util/List;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;[BLjava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;",
            "[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;",
            ">;"
        }
    .end annotation

    .line 17
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;[BLjava/util/List;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;[BLjava/util/List;Z)Ljava/util/List;
    .locals 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;",
            "[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;",
            ">;Z)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;",
            ">;"
        }
    .end annotation

    .line 20
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 21
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Z

    .line 22
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_1a

    .line 23
    aget-boolean v7, v4, v6

    if-eqz v7, :cond_0

    move-object v2, v3

    move-object/from16 v18, v4

    move/from16 v21, v6

    move v6, v5

    goto/16 :goto_13

    :cond_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x1

    aput-boolean v8, v4, v6

    .line 24
    move v9, v5

    :goto_1
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_3

    .line 25
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->bounds:Landroid/graphics/Rect;

    .line 26
    move v11, v5

    :goto_2
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_2

    aget-boolean v12, v4, v11

    if-nez v12, :cond_1

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->bounds:Landroid/graphics/Rect;

    invoke-static {v10, v12}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v12

    if-eqz v12, :cond_1

    aput-boolean v8, v4, v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 24
    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 28
    :cond_3
    invoke-static {v7}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    new-instance v8, Landroid/graphics/Rect;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->bounds:Landroid/graphics/Rect;

    invoke-direct {v8, v9}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 29
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v8, v10}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    goto :goto_3

    .line 30
    :cond_4
    if-nez p3, :cond_5

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    invoke-virtual {v8, v5, v5, v9, v10}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result v9

    if-nez v9, :cond_5

    move-object v2, v3

    move-object/from16 v18, v4

    move/from16 v21, v6

    move v6, v5

    goto/16 :goto_13

    .line 31
    :cond_5
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v15

    mul-int v14, v9, v15

    .line 32
    new-array v13, v14, [I

    new-array v12, v14, [I

    new-array v11, v14, [Z

    const/4 v10, 0x4

    invoke-static {v12, v10}, Ljava/util/Arrays;->fill([II)V

    .line 34
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;

    .line 35
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->frame:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;->parts:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v2, v17

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;

    .line 36
    move-object/from16 v18, v4

    iget v4, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->x:I

    move-object/from16 v17, v7

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->x:I

    add-int/2addr v4, v7

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->y:I

    move-object/from16 v19, v5

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->y:I

    add-int/2addr v7, v5

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    move-object/from16 v20, v10

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 37
    move/from16 v21, v6

    new-instance v6, Landroid/graphics/Rect;

    add-int/2addr v5, v4

    add-int/2addr v10, v7

    invoke-direct {v6, v4, v7, v5, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v6, v8}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v5

    if-nez v5, :cond_6

    move-object/from16 v2, p2

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v10, v20

    move/from16 v6, v21

    goto :goto_5

    .line 38
    :cond_6
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v10

    mul-int/2addr v5, v10

    new-array v5, v5, [I

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v25

    move-object/from16 v30, v3

    iget v3, v6, Landroid/graphics/Rect;->left:I

    sub-int v26, v3, v4

    iget v3, v6, Landroid/graphics/Rect;->top:I

    sub-int v27, v3, v7

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v28

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v29

    const/16 v24, 0x0

    move-object/from16 v22, v10

    move-object/from16 v23, v5

    invoke-virtual/range {v22 .. v29}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 39
    const/4 v3, 0x0

    :goto_6
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-ge v3, v4, :cond_9

    const/4 v4, 0x0

    :goto_7
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    if-ge v4, v7, :cond_8

    .line 40
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    mul-int/2addr v7, v3

    add-int/2addr v7, v4

    aget v7, v5, v7

    ushr-int/lit8 v10, v7, 0x18

    if-nez v10, :cond_7

    move-object/from16 v22, v5

    goto :goto_8

    .line 41
    :cond_7
    iget v10, v6, Landroid/graphics/Rect;->top:I

    move-object/from16 v22, v5

    iget v5, v8, Landroid/graphics/Rect;->top:I

    sub-int/2addr v10, v5

    add-int/2addr v10, v3

    mul-int/2addr v10, v9

    iget v5, v6, Landroid/graphics/Rect;->left:I

    add-int/2addr v10, v5

    iget v5, v8, Landroid/graphics/Rect;->left:I

    sub-int/2addr v10, v5

    add-int/2addr v10, v4

    .line 42
    aput v7, v13, v10

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->priority:I

    aput v5, v12, v10

    iget-boolean v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;->semiTransparent:Z

    aput-boolean v5, v11, v10

    .line 39
    :goto_8
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, v22

    goto :goto_7

    :cond_8
    move-object/from16 v22, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 44
    :cond_9
    move-object/from16 v2, p2

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v10, v20

    move/from16 v6, v21

    move-object/from16 v3, v30

    goto/16 :goto_5

    .line 45
    :cond_a
    move-object/from16 v30, v3

    move-object/from16 v18, v4

    move/from16 v21, v6

    move-object/from16 v17, v7

    move-object/from16 v2, p2

    const/4 v5, 0x0

    const/4 v10, 0x4

    goto/16 :goto_4

    .line 46
    :cond_b
    move-object/from16 v30, v3

    move-object/from16 v18, v4

    move/from16 v21, v6

    new-array v2, v14, [I

    .line 47
    new-array v3, v14, [I

    new-array v4, v14, [I

    new-array v5, v14, [I

    .line 48
    new-array v6, v14, [I

    new-array v7, v14, [I

    .line 49
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->backdropColor:I

    invoke-static {v3, v10}, Ljava/util/Arrays;->fill([II)V

    const/4 v10, 0x4

    invoke-static {v4, v10}, Ljava/util/Arrays;->fill([II)V

    move-object/from16 v16, v11

    const/4 v11, 0x5

    invoke-static {v5, v11}, Ljava/util/Arrays;->fill([II)V

    invoke-static {v6, v10}, Ljava/util/Arrays;->fill([II)V

    invoke-static {v7, v11}, Ljava/util/Arrays;->fill([II)V

    .line 50
    if-eqz p3, :cond_e

    .line 52
    const/4 v10, 0x0

    :goto_9
    if-ge v10, v15, :cond_d

    const/4 v11, 0x0

    :goto_a
    if-ge v11, v9, :cond_c

    mul-int v17, v10, v9

    add-int v17, v17, v11

    move-object/from16 v19, v12

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    move-object/from16 v20, v13

    iget v13, v8, Landroid/graphics/Rect;->left:I

    add-int/2addr v13, v11

    move/from16 v22, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    invoke-static {v13, v15}, Ljava/lang/Math;->floorMod(II)I

    move-result v13

    iget v15, v8, Landroid/graphics/Rect;->top:I

    add-int/2addr v15, v10

    move-object/from16 v23, v2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    invoke-static {v15, v2}, Ljava/lang/Math;->floorMod(II)I

    move-result v2

    invoke-virtual {v12, v13, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    aput v2, v3, v17

    const/4 v2, 0x2

    aput v2, v5, v17

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v12, v19

    move-object/from16 v13, v20

    move/from16 v15, v22

    move-object/from16 v2, v23

    goto :goto_a

    :cond_c
    move-object/from16 v23, v2

    move-object/from16 v19, v12

    move-object/from16 v20, v13

    move/from16 v22, v15

    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    :cond_d
    move-object/from16 v23, v2

    move-object/from16 v19, v12

    move-object/from16 v20, v13

    move/from16 v22, v15

    goto :goto_b

    .line 50
    :cond_e
    move-object/from16 v23, v2

    move-object/from16 v19, v12

    move-object/from16 v20, v13

    move/from16 v22, v15

    .line 54
    :goto_b
    if-eqz p3, :cond_f

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_c

    :cond_f
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->layers:Ljava/util/List;

    :goto_c
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;

    .line 55
    new-array v13, v14, [I

    iget-object v10, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;->image:Landroid/graphics/Bitmap;

    iget v12, v8, Landroid/graphics/Rect;->left:I

    iget v11, v8, Landroid/graphics/Rect;->top:I

    const/16 v17, 0x0

    move-object/from16 v24, v16

    move/from16 v16, v11

    move-object v11, v13

    move/from16 v25, v12

    move/from16 v12, v17

    move-object/from16 v26, v13

    move v13, v9

    move/from16 v31, v14

    move/from16 v14, v25

    move-object/from16 v32, v15

    move/from16 v25, v22

    move/from16 v15, v16

    move/from16 v16, v9

    move/from16 v17, v25

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 56
    move-object/from16 v10, v32

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;->priority:I

    .line 57
    const/4 v12, 0x0

    :goto_e
    move/from16 v15, v31

    if-ge v12, v15, :cond_14

    aget v13, v26, v12

    ushr-int/lit8 v13, v13, 0x18

    if-eqz v13, :cond_13

    .line 58
    aget v13, v4, v12

    if-lt v11, v13, :cond_12

    aget v13, v4, v12

    if-ne v11, v13, :cond_10

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;->index:I

    aget v14, v5, v12

    if-ge v13, v14, :cond_10

    goto :goto_f

    .line 60
    :cond_10
    aget v13, v6, v12

    if-lt v11, v13, :cond_11

    aget v13, v6, v12

    if-ne v11, v13, :cond_13

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;->index:I

    aget v14, v7, v12

    if-ge v13, v14, :cond_13

    :cond_11
    aput v11, v6, v12

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;->index:I

    aput v13, v7, v12

    goto :goto_10

    .line 59
    :cond_12
    :goto_f
    aget v13, v4, v12

    aput v13, v6, v12

    aget v13, v5, v12

    aput v13, v7, v12

    aget v13, v26, v12

    aput v13, v3, v12

    aput v11, v4, v12

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;->index:I

    aput v13, v5, v12

    .line 57
    :cond_13
    :goto_10
    add-int/lit8 v12, v12, 0x1

    move/from16 v31, v15

    goto :goto_e

    .line 62
    :cond_14
    move v14, v15

    move-object/from16 v16, v24

    move/from16 v22, v25

    goto/16 :goto_d

    .line 63
    :cond_15
    move v15, v14

    move-object/from16 v24, v16

    move/from16 v25, v22

    const/16 v2, 0x50

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v2

    const/16 v7, 0x52

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v7

    const/16 v10, 0x54

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v10

    .line 64
    const/4 v11, 0x0

    :goto_11
    if-ge v11, v15, :cond_19

    aget v12, v20, v11

    ushr-int/lit8 v12, v12, 0x18

    if-eqz v12, :cond_18

    .line 65
    if-eqz p3, :cond_16

    aget v31, v20, v11

    aget v32, v3, v11

    const/16 v34, 0x2

    aget-boolean v38, v24, v11

    const/16 v33, 0x4

    move/from16 v35, v2

    move/from16 v36, v7

    move/from16 v37, v10

    invoke-static/range {v31 .. v38}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->effect(IIIIIIIZ)I

    move-result v12

    aput v12, v23, v11

    goto :goto_12

    .line 66
    :cond_16
    aget v12, v19, v11

    aget v13, v4, v11

    if-gt v12, v13, :cond_17

    aget v31, v20, v11

    aget v32, v3, v11

    aget v34, v5, v11

    aget-boolean v38, v24, v11

    const/16 v33, 0x4

    move/from16 v35, v2

    move/from16 v36, v7

    move/from16 v37, v10

    invoke-static/range {v31 .. v38}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->effect(IIIIIIIZ)I

    move-result v12

    aput v12, v23, v11

    goto :goto_12

    .line 67
    :cond_17
    aget v12, v19, v11

    aget v13, v6, v11

    if-gt v12, v13, :cond_18

    aget v31, v3, v11

    aget v32, v20, v11

    aget v33, v5, v11

    const/16 v34, 0x4

    const/16 v38, 0x0

    move/from16 v35, v2

    move/from16 v36, v7

    move/from16 v37, v10

    invoke-static/range {v31 .. v38}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->effect(IIIIIIIZ)I

    move-result v12

    aput v12, v23, v11

    .line 64
    :cond_18
    :goto_12
    add-int/lit8 v11, v11, 0x1

    goto :goto_11

    .line 69
    :cond_19
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v4, v23

    move/from16 v3, v25

    invoke-static {v4, v9, v3, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;

    iget v4, v8, Landroid/graphics/Rect;->left:I

    iget v5, v8, Landroid/graphics/Rect;->top:I

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;-><init>(IILandroid/graphics/Bitmap;I)V

    move-object/from16 v2, v30

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    :goto_13
    add-int/lit8 v3, v21, 0x1

    move v5, v6

    move-object/from16 v4, v18

    move v6, v3

    move-object v3, v2

    move-object/from16 v2, p2

    goto/16 :goto_0

    .line 71
    :cond_1a
    move-object v2, v3

    return-object v2
.end method

.method static effect(IIIIIIIZ)I
    .locals 5

    .line 74
    ushr-int/lit8 v0, p4, 0x6

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 75
    const/16 v2, 0x10

    const/4 v3, 0x1

    const/16 v4, 0x1f

    if-nez p7, :cond_0

    if-ne v0, v3, :cond_2

    :cond_0
    add-int/lit8 p3, p3, 0x8

    shl-int p3, v3, p3

    and-int/2addr p3, p4

    if-eqz p3, :cond_2

    if-nez p7, :cond_1

    shl-int p3, v3, p2

    and-int/2addr p3, p4

    if-eqz p3, :cond_2

    .line 76
    :cond_1
    and-int/lit8 p2, p5, 0x1f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    ushr-int/lit8 p3, p5, 0x8

    and-int/2addr p3, v4

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 77
    ushr-int/lit8 p4, p0, 0x13

    and-int/2addr p4, v4

    mul-int/2addr p4, p2

    ushr-int/lit8 p5, p1, 0x13

    and-int/2addr p5, v4

    mul-int/2addr p5, p3

    add-int/2addr p4, p5

    ushr-int/lit8 p4, p4, 0x4

    invoke-static {v4, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    ushr-int/lit8 p5, p0, 0xb

    and-int/2addr p5, v4

    mul-int/2addr p5, p2

    ushr-int/lit8 p6, p1, 0xb

    and-int/2addr p6, v4

    mul-int/2addr p6, p3

    add-int/2addr p5, p6

    ushr-int/lit8 p5, p5, 0x4

    invoke-static {v4, p5}, Ljava/lang/Math;->min(II)I

    move-result p5

    ushr-int/2addr p0, v1

    and-int/2addr p0, v4

    mul-int/2addr p0, p2

    ushr-int/2addr p1, v1

    and-int/2addr p1, v4

    mul-int/2addr p1, p3

    add-int/2addr p0, p1

    ushr-int/lit8 p0, p0, 0x4

    invoke-static {v4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p4, p5, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->rgb(III)I

    move-result p0

    return p0

    .line 79
    :cond_2
    shl-int p1, v3, p2

    and-int/2addr p1, p4

    if-eqz p1, :cond_5

    const/4 p1, 0x2

    if-eq v0, p1, :cond_3

    if-ne v0, v1, :cond_5

    .line 80
    :cond_3
    and-int/lit8 p2, p6, 0x1f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    ushr-int/lit8 p3, p0, 0x13

    and-int/2addr p3, v4

    ushr-int/lit8 p4, p0, 0xb

    and-int/2addr p4, v4

    ushr-int/2addr p0, v1

    and-int/2addr p0, v4

    .line 81
    if-ne v0, p1, :cond_4

    rsub-int/lit8 p1, p3, 0x1f

    mul-int/2addr p1, p2

    ushr-int/lit8 p1, p1, 0x4

    add-int/2addr p3, p1

    rsub-int/lit8 p1, p4, 0x1f

    mul-int/2addr p1, p2

    ushr-int/lit8 p1, p1, 0x4

    add-int/2addr p4, p1

    rsub-int/lit8 p1, p0, 0x1f

    mul-int/2addr p1, p2

    ushr-int/lit8 p1, p1, 0x4

    add-int/2addr p0, p1

    goto :goto_0

    .line 82
    :cond_4
    mul-int p1, p3, p2

    ushr-int/lit8 p1, p1, 0x4

    sub-int/2addr p3, p1

    mul-int p1, p4, p2

    ushr-int/lit8 p1, p1, 0x4

    sub-int/2addr p4, p1

    mul-int/2addr p2, p0

    ushr-int/lit8 p1, p2, 0x4

    sub-int/2addr p0, p1

    :goto_0
    invoke-static {p3, p4, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->rgb(III)I

    move-result p0

    return p0

    .line 84
    :cond_5
    return p0
.end method

.method static synthetic lambda$compose$0(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;)I
    .locals 2

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->bucket:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->bucket:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->index:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;->index:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private static rgb(III)I
    .locals 1

    .line 86
    shl-int/lit8 v0, p0, 0x3

    ushr-int/lit8 p0, p0, 0x2

    or-int/2addr p0, v0

    shl-int/lit8 p0, p0, 0x10

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    shl-int/lit8 v0, p1, 0x3

    ushr-int/lit8 p1, p1, 0x2

    or-int/2addr p1, v0

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x3

    or-int/2addr p0, p1

    ushr-int/lit8 p1, p2, 0x2

    or-int/2addr p0, p1

    return p0
.end method
