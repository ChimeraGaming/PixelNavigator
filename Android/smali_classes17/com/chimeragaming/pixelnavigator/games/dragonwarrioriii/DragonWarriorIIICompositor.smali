.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor;
.super Ljava/lang/Object;
.source "DragonWarriorIIICompositor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compose(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Ljava/util/List;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;",
            ">;"
        }
    .end annotation

    .line 13
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v0, :cond_15

    if-eqz v1, :cond_15

    if-eqz v2, :cond_15

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->field:Z

    if-nez v3, :cond_0

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v3, :cond_15

    :cond_0
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    const/16 v4, 0x40

    aget-byte v3, v3, v4

    const/4 v5, 0x2

    and-int/2addr v3, v5

    if-nez v3, :cond_1

    goto/16 :goto_c

    .line 14
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->actors(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Ljava/util/List;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 16
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v6}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 17
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 18
    new-array v5, v5, [I

    const/4 v8, 0x1

    const/16 v9, 0x28

    aput v9, v5, v8

    const/4 v10, 0x0

    const/16 v11, 0x90

    aput v11, v5, v10

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Z

    iget-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    aget-byte v12, v12, v4

    and-int/lit8 v12, v12, 0x4

    const/16 v13, 0x10

    if-eqz v12, :cond_2

    move v12, v13

    goto :goto_0

    :cond_2
    const/16 v12, 0x8

    .line 19
    :goto_0
    move v14, v10

    :goto_1
    if-ge v14, v11, :cond_6

    .line 20
    nop

    .line 21
    move v15, v10

    :goto_2
    if-ge v15, v9, :cond_5

    .line 22
    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->oam:[B

    mul-int/lit8 v16, v15, 0x4

    aget-byte v11, v11, v16

    and-int/lit16 v11, v11, 0xff

    sub-int/2addr v11, v13

    .line 23
    if-lt v14, v11, :cond_4

    add-int/2addr v11, v12

    if-ge v14, v11, :cond_4

    const/16 v11, 0xa

    if-ge v10, v11, :cond_3

    aget-object v11, v5, v14

    aput-boolean v8, v11, v15

    :cond_3
    add-int/lit8 v10, v10, 0x1

    .line 21
    :cond_4
    add-int/lit8 v15, v15, 0x1

    const/16 v11, 0x90

    goto :goto_2

    .line 19
    :cond_5
    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x0

    const/16 v11, 0x90

    goto :goto_1

    .line 26
    :cond_6
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    aget-byte v4, v10, v4

    and-int/2addr v4, v8

    if-eqz v4, :cond_7

    move v4, v8

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    :goto_3
    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-nez v10, :cond_8

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v11, 0xd24

    aget-byte v10, v10, v11

    if-eqz v10, :cond_8

    move v10, v8

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    .line 27
    :goto_4
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    .line 28
    invoke-virtual {v0, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->actor(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;

    move-result-object v12

    if-nez v12, :cond_9

    goto :goto_5

    .line 29
    :cond_9
    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    mul-int v15, v13, v14

    new-array v15, v15, [I

    iget-object v8, v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->image:Landroid/graphics/Bitmap;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v15

    move/from16 v19, v13

    move/from16 v22, v13

    move/from16 v23, v14

    invoke-virtual/range {v16 .. v23}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 30
    const/4 v8, 0x0

    const/16 v16, 0x0

    :goto_6
    if-ge v8, v14, :cond_12

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v13, :cond_11

    .line 31
    mul-int v18, v8, v13

    add-int v18, v18, v9

    aget v19, v15, v18

    ushr-int/lit8 v19, v19, 0x18

    if-nez v19, :cond_a

    move-object/from16 v19, v3

    move-object/from16 v21, v7

    move/from16 v22, v8

    move-object v3, v12

    move/from16 v20, v13

    const/4 v0, 0x0

    goto/16 :goto_a

    .line 32
    :cond_a
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenY:I

    add-int/2addr v0, v8

    .line 33
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    move-object/from16 v19, v3

    const/16 v3, 0x28

    if-ge v2, v3, :cond_b

    if-ltz v0, :cond_b

    const/16 v2, 0x90

    if-ge v0, v2, :cond_b

    aget-object v0, v5, v0

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    aget-boolean v0, v0, v2

    if-nez v0, :cond_b

    const/4 v0, 0x0

    aput v0, v15, v18

    move-object/from16 v21, v7

    move/from16 v22, v8

    move-object v3, v12

    move/from16 v20, v13

    goto :goto_a

    .line 34
    :cond_b
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->x:I

    add-int/2addr v0, v9

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->y:I

    add-int/2addr v2, v8

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->world:Z

    if-eqz v3, :cond_c

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    invoke-static {v0, v3}, Ljava/lang/Math;->floorMod(II)I

    move-result v0

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    invoke-static {v2, v3}, Ljava/lang/Math;->floorMod(II)I

    move-result v2

    .line 35
    :cond_c
    move-object v3, v12

    move/from16 v20, v13

    int-to-long v12, v2

    const/16 v21, 0x20

    shl-long v12, v12, v21

    move-object/from16 v21, v7

    move/from16 v22, v8

    int-to-long v7, v0

    const-wide v24, 0xffffffffL

    and-long v7, v7, v24

    xor-long/2addr v7, v12

    .line 36
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    const/4 v0, 0x0

    aput v0, v15, v18

    goto :goto_a

    .line 37
    :cond_d
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    invoke-virtual {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->maskAt(II)I

    move-result v0

    .line 39
    if-eqz v4, :cond_10

    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_10

    iget-boolean v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->behindBG:Z

    if-nez v2, :cond_f

    if-nez v10, :cond_e

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_e

    goto :goto_8

    :cond_e
    const/4 v0, 0x0

    goto :goto_9

    :cond_f
    :goto_8
    const/4 v0, 0x0

    aput v0, v15, v18

    goto :goto_a

    :cond_10
    const/4 v0, 0x0

    :goto_9
    const/16 v16, 0x1

    .line 30
    :goto_a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object v12, v3

    move-object/from16 v3, v19

    move/from16 v13, v20

    move-object/from16 v7, v21

    move/from16 v8, v22

    goto/16 :goto_7

    :cond_11
    move-object/from16 v19, v3

    move-object/from16 v21, v7

    move/from16 v22, v8

    move-object v3, v12

    move/from16 v20, v13

    const/4 v0, 0x0

    add-int/lit8 v8, v22, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    const/16 v9, 0x28

    goto/16 :goto_6

    .line 41
    :cond_12
    move-object/from16 v19, v3

    move-object/from16 v21, v7

    move-object v3, v12

    move/from16 v20, v13

    const/4 v0, 0x0

    if-eqz v16, :cond_13

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v8, v20

    invoke-static {v15, v8, v14, v7}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->x:I

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;->y:I

    invoke-direct {v2, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;-><init>(Landroid/graphics/Bitmap;II)V

    move-object/from16 v3, v21

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_13
    move-object/from16 v3, v21

    .line 42
    :goto_b
    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object v7, v3

    move-object/from16 v3, v19

    const/4 v8, 0x1

    const/16 v9, 0x28

    goto/16 :goto_5

    .line 43
    :cond_14
    move-object v3, v7

    return-object v3

    .line 13
    :cond_15
    :goto_c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$compose$0(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    return p0
.end method
