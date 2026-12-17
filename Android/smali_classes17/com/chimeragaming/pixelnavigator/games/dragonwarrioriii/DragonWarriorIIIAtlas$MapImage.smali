.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;
.super Ljava/lang/Object;
.source "DragonWarriorIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MapImage"
.end annotation


# instance fields
.field final cells:[I

.field public final chests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;",
            ">;"
        }
    .end annotation
.end field

.field public final height:I

.field public final image:Landroid/graphics/Bitmap;

.field public final key:Ljava/lang/String;

.field final mask:[B

.field public final name:Ljava/lang/String;

.field final tileMasks:[[B

.field final tilePixels:[[I

.field final tiles:[Landroid/graphics/Bitmap;

.field final viewBottom:I

.field final viewLeft:I

.field final viewRight:I

.field final viewTop:I

.field public final width:I

.field public final world:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IILandroid/graphics/Bitmap;[BZLjava/util/List;[I[Landroid/graphics/Bitmap;[[I[[B[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Landroid/graphics/Bitmap;",
            "[BZ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;",
            ">;[I[",
            "Landroid/graphics/Bitmap;",
            "[[I[[B[I)V"
        }
    .end annotation

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->name:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->mask:[B

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->world:Z

    invoke-static {p8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->chests:Ljava/util/List;

    .line 273
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tilePixels:[[I

    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tileMasks:[[B

    const/4 p1, 0x0

    aget p1, p13, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewLeft:I

    const/4 p1, 0x1

    aget p1, p13, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewTop:I

    const/4 p1, 0x2

    aget p1, p13, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewRight:I

    const/4 p1, 0x3

    aget p1, p13, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewBottom:I

    .line 274
    return-void
.end method


# virtual methods
.method public bounds(II)Landroid/graphics/RectF;
    .locals 3

    .line 299
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewLeft:I

    int-to-float p2, p2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewTop:I

    int-to-float v0, v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewRight:I

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewBottom:I

    int-to-float v2, v2

    invoke-direct {p1, p2, v0, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method boundsMatch([I)Z
    .locals 4

    .line 298
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewLeft:I

    const/4 v1, 0x0

    aget v2, p1, v1

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewTop:I

    const/4 v2, 0x1

    aget v3, p1, v2

    if-ne v0, v3, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewRight:I

    const/4 v3, 0x2

    aget v3, p1, v3

    if-ne v0, v3, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->viewBottom:I

    const/4 v3, 0x3

    aget p1, p1, v3

    if-ne v0, p1, :cond_0

    move v1, v2

    :cond_0
    return v1
.end method

.method public drawWorld(Landroid/graphics/Canvas;FFFII)V
    .locals 17

    .line 281
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p5

    move/from16 v4, p6

    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->world:Z

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    cmpg-float v5, p4, v5

    if-lez v5, :cond_4

    if-lez v3, :cond_4

    if-gtz v4, :cond_0

    goto/16 :goto_3

    .line 282
    :cond_0
    neg-float v5, v1

    const/high16 v6, 0x41800000    # 16.0f

    mul-float v6, v6, p4

    div-float/2addr v5, v6

    float-to-double v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v5, v7

    neg-float v7, v2

    div-float/2addr v7, v6

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v7, v7

    .line 283
    int-to-float v3, v3

    sub-float/2addr v3, v1

    div-float/2addr v3, v6

    float-to-double v8, v3

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v3, v8

    int-to-float v4, v4

    sub-float/2addr v4, v2

    div-float/2addr v4, v6

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v4, v8

    .line 284
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    div-int/lit8 v9, v9, 0x10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    div-int/lit8 v10, v10, 0x10

    .line 285
    nop

    :goto_0
    if-ge v7, v4, :cond_3

    move v11, v5

    :goto_1
    if-ge v11, v3, :cond_2

    .line 286
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    invoke-static {v7, v10}, Ljava/lang/Math;->floorMod(II)I

    move-result v13

    mul-int/2addr v13, v9

    invoke-static {v11, v9}, Ljava/lang/Math;->floorMod(II)I

    move-result v14

    add-int/2addr v13, v14

    aget v12, v12, v13

    if-gez v12, :cond_1

    move-object/from16 v13, p1

    goto :goto_2

    .line 287
    :cond_1
    mul-int/lit8 v13, v11, 0x10

    int-to-float v13, v13

    mul-float v13, v13, p4

    add-float/2addr v13, v1

    mul-int/lit8 v14, v7, 0x10

    int-to-float v14, v14

    mul-float v14, v14, p4

    add-float/2addr v14, v2

    add-int/lit8 v15, v11, 0x1

    mul-int/lit8 v15, v15, 0x10

    int-to-float v15, v15

    mul-float v15, v15, p4

    add-float/2addr v15, v1

    add-int/lit8 v16, v7, 0x1

    mul-int/lit8 v1, v16, 0x10

    int-to-float v1, v1

    mul-float v1, v1, p4

    add-float/2addr v1, v2

    invoke-virtual {v8, v13, v14, v15, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 288
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v12

    const/4 v12, 0x0

    move-object/from16 v13, p1

    invoke-virtual {v13, v1, v12, v8, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 285
    :goto_2
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, p2

    goto :goto_1

    :cond_2
    move-object/from16 v13, p1

    add-int/lit8 v7, v7, 0x1

    move/from16 v1, p2

    goto :goto_0

    .line 290
    :cond_3
    return-void

    .line 281
    :cond_4
    :goto_3
    return-void
.end method

.method public maskAt(II)I
    .locals 4

    .line 276
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->world:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    invoke-static {p1, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    invoke-static {p2, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    div-int/lit8 v2, p2, 0x10

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    div-int/lit8 v3, v3, 0x10

    mul-int/2addr v2, v3

    div-int/lit8 v3, p1, 0x10

    add-int/2addr v2, v3

    aget v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tileMasks:[[B

    aget-object v0, v1, v0

    and-int/lit8 p2, p2, 0xf

    mul-int/lit8 p2, p2, 0x10

    and-int/lit8 p1, p1, 0xf

    add-int/2addr p2, p1

    aget-byte v1, v0, p2

    :goto_0
    return v1

    .line 277
    :cond_1
    if-ltz p1, :cond_3

    if-ltz p2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    if-ge p1, v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    if-lt p2, v0, :cond_2

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    mul-int/2addr p2, v0

    add-int/2addr p2, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->mask:[B

    shr-int/lit8 v0, p2, 0x2

    aget-byte p1, p1, v0

    and-int/lit8 p2, p2, 0x3

    mul-int/lit8 p2, p2, 0x2

    shr-int/2addr p1, p2

    and-int/lit8 p1, p1, 0x3

    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method public previewImage()Landroid/graphics/Bitmap;
    .locals 13

    .line 293
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->world:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    return-object v0

    .line 294
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    const/16 v2, 0x10

    div-int/2addr v1, v2

    .line 295
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    array-length v5, v5

    if-ge v4, v5, :cond_3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    aget v5, v5, v4

    if-gez v5, :cond_2

    :cond_1
    goto :goto_2

    :cond_2
    rem-int v6, v4, v1

    mul-int/2addr v6, v2

    div-int v7, v4, v1

    mul-int/2addr v7, v2

    move v8, v3

    :goto_1
    if-ge v8, v2, :cond_1

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tilePixels:[[I

    aget-object v9, v9, v5

    mul-int/lit8 v10, v8, 0x10

    add-int v11, v7, v8

    iget v12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    mul-int/2addr v11, v12

    add-int/2addr v11, v6

    invoke-static {v9, v10, v0, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 296
    :cond_3
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
