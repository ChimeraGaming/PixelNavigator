.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;
.super Ljava/lang/Object;
.source "FinalFantasyIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MapImage"
.end annotation


# instance fields
.field private final cells:[B

.field public final chests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;",
            ">;"
        }
    .end annotation
.end field

.field private final components:[Landroid/graphics/RectF;

.field public final height:I

.field public final image:Landroid/graphics/Bitmap;

.field public final key:Ljava/lang/String;

.field private final masks:[[B

.field public final name:Ljava/lang/String;

.field private final pixels:[[I

.field private final properties:[B

.field private final tiles:[Landroid/graphics/Bitmap;

.field public final width:I

.field public final world:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IILandroid/graphics/Bitmap;ZLjava/util/List;[B[Landroid/graphics/Bitmap;[[I[[B[B[Landroid/graphics/RectF;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Landroid/graphics/Bitmap;",
            "Z",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;",
            ">;[B[",
            "Landroid/graphics/Bitmap;",
            "[[I[[B[B[",
            "Landroid/graphics/RectF;",
            ")V"
        }
    .end annotation

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p13, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->components:[Landroid/graphics/RectF;

    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->properties:[B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->name:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->world:Z

    invoke-static {p7}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->chests:Ljava/util/List;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->pixels:[[I

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->masks:[[B

    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[B
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    return-object p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[B
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->properties:[B

    return-object p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[I
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->pixels:[[I

    return-object p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[B
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->masks:[[B

    return-object p0
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[Landroid/graphics/Bitmap;
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[Landroid/graphics/RectF;
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->components:[Landroid/graphics/RectF;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized bounds(II)Landroid/graphics/RectF;
    .locals 18

    move-object/from16 v1, p0

    monitor-enter p0

    .line 186
    :try_start_0
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->world:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/RectF;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    int-to-float v3, v3

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    int-to-float v4, v4

    invoke-direct {v0, v2, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 187
    :cond_0
    :try_start_1
    div-int/lit8 v0, p1, 0x10

    div-int/lit8 v3, p2, 0x10

    if-ltz v0, :cond_f

    if-ltz v3, :cond_f

    const/16 v4, 0x20

    if-ge v0, v4, :cond_f

    if-lt v3, v4, :cond_1

    goto/16 :goto_7

    .line 188
    :cond_1
    mul-int/lit8 v5, v3, 0x20

    add-int/2addr v5, v0

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->components:[Landroid/graphics/RectF;

    aget-object v6, v6, v5

    if-eqz v6, :cond_2

    new-instance v0, Landroid/graphics/RectF;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->components:[Landroid/graphics/RectF;

    aget-object v2, v2, v5

    invoke-direct {v0, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 189
    :cond_2
    :try_start_2
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->properties:[B

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v6

    const/4 v7, 0x3

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_3

    new-instance v0, Landroid/graphics/RectF;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    int-to-float v3, v3

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    int-to-float v4, v4

    invoke-direct {v0, v2, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 190
    :cond_3
    const/16 v2, 0x400

    :try_start_3
    new-array v6, v2, [I

    new-array v2, v2, [Z

    const/4 v8, 0x0

    aput v5, v6, v8

    const/4 v9, 0x1

    aput-boolean v9, v2, v5

    move v5, v3

    move v10, v5

    move v11, v8

    move v12, v9

    move v3, v0

    .line 191
    :goto_0
    const/4 v13, 0x2

    if-ge v11, v12, :cond_d

    add-int/lit8 v14, v11, 0x1

    aget v11, v6, v11

    rem-int/lit8 v15, v11, 0x20

    div-int/lit8 v11, v11, 0x20

    invoke-static {v0, v15}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 192
    nop

    :goto_1
    const/4 v4, 0x4

    if-ge v8, v4, :cond_c

    if-nez v8, :cond_4

    const/16 v16, -0x1

    goto :goto_2

    :cond_4
    if-ne v8, v9, :cond_5

    move/from16 v16, v9

    goto :goto_2

    :cond_5
    const/16 v16, 0x0

    :goto_2
    add-int v4, v15, v16

    if-ne v8, v13, :cond_6

    const/16 v17, -0x1

    goto :goto_3

    :cond_6
    if-ne v8, v7, :cond_7

    move/from16 v17, v9

    goto :goto_3

    :cond_7
    const/16 v17, 0x0

    :goto_3
    add-int v13, v11, v17

    if-ltz v4, :cond_b

    if-ltz v13, :cond_b

    const/16 v9, 0x20

    if-ge v4, v9, :cond_a

    if-lt v13, v9, :cond_8

    :goto_4
    const/4 v4, 0x1

    goto :goto_5

    :cond_8
    mul-int/lit8 v13, v13, 0x20

    add-int/2addr v13, v4

    aget-boolean v4, v2, v13

    if-nez v4, :cond_a

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->properties:[B

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v9

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v4

    and-int/2addr v4, v7

    if-ne v4, v7, :cond_9

    goto :goto_4

    :cond_9
    const/4 v4, 0x1

    aput-boolean v4, v2, v13

    add-int/lit8 v9, v12, 0x1

    aput v13, v6, v12

    move v12, v9

    goto :goto_5

    :cond_a
    const/4 v4, 0x1

    goto :goto_5

    :cond_b
    move v4, v9

    :goto_5
    add-int/lit8 v8, v8, 0x1

    move v9, v4

    const/16 v4, 0x20

    const/4 v13, 0x2

    goto :goto_1

    .line 193
    :cond_c
    move v4, v9

    move v11, v14

    const/16 v4, 0x20

    const/4 v8, 0x0

    goto :goto_0

    .line 194
    :cond_d
    new-instance v2, Landroid/graphics/RectF;

    const/4 v4, 0x2

    sub-int/2addr v0, v4

    const/4 v8, 0x0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    int-to-float v0, v0

    sub-int/2addr v5, v4

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    int-to-float v4, v4

    add-int/2addr v3, v7

    const/16 v5, 0x20

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/lit8 v3, v3, 0x10

    int-to-float v3, v3

    add-int/2addr v10, v7

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    mul-int/lit8 v5, v5, 0x10

    int-to-float v5, v5

    invoke-direct {v2, v0, v4, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 195
    nop

    :goto_6
    if-ge v8, v12, :cond_e

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->components:[Landroid/graphics/RectF;

    aget v3, v6, v8

    aput-object v2, v0, v3

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_e
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 187
    :cond_f
    :goto_7
    :try_start_4
    new-instance v0, Landroid/graphics/RectF;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    int-to-float v3, v3

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    int-to-float v4, v4

    invoke-direct {v0, v2, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 185
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public draw(Landroid/graphics/Canvas;FFFII)V
    .locals 17

    .line 199
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v3, 0x0

    cmpg-float v3, p4, v3

    if-gtz v3, :cond_0

    return-void

    :cond_0
    neg-float v3, v1

    const/high16 v4, 0x41800000    # 16.0f

    mul-float v4, v4, p4

    div-float/2addr v3, v4

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v3, v5

    neg-float v5, v2

    div-float/2addr v5, v4

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    move/from16 v6, p5

    int-to-float v6, v6

    sub-float/2addr v6, v1

    div-float/2addr v6, v4

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    move/from16 v7, p6

    int-to-float v7, v7

    sub-float/2addr v7, v2

    div-float/2addr v7, v4

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v7, v7

    .line 200
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v8

    .line 201
    iget v9, v8, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    sub-float/2addr v9, v1

    div-float/2addr v9, v4

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v9, v9

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v9, v8, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    sub-float/2addr v9, v2

    div-float/2addr v9, v4

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v9, v9

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 202
    iget v9, v8, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    sub-float/2addr v9, v1

    div-float/2addr v9, v4

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v9, v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    sub-float/2addr v8, v2

    div-float/2addr v8, v4

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v4, v8

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 203
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9}, Landroid/graphics/RectF;-><init>()V

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    div-int/lit8 v10, v10, 0x10

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    div-int/lit8 v11, v11, 0x10

    .line 204
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->world:Z

    if-nez v12, :cond_1

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v11, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 205
    :cond_1
    nop

    :goto_0
    if-ge v5, v4, :cond_3

    move v8, v3

    :goto_1
    if-ge v8, v6, :cond_2

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    invoke-static {v5, v11}, Ljava/lang/Math;->floorMod(II)I

    move-result v13

    mul-int/2addr v13, v10

    invoke-static {v8, v10}, Ljava/lang/Math;->floorMod(II)I

    move-result v14

    add-int/2addr v13, v14

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v12

    mul-int/lit8 v13, v8, 0x10

    int-to-float v13, v13

    mul-float v13, v13, p4

    add-float/2addr v13, v1

    mul-int/lit8 v14, v5, 0x10

    int-to-float v14, v14

    mul-float v14, v14, p4

    add-float/2addr v14, v2

    add-int/lit8 v8, v8, 0x1

    mul-int/lit8 v15, v8, 0x10

    int-to-float v15, v15

    mul-float v15, v15, p4

    add-float/2addr v15, v1

    add-int/lit8 v16, v5, 0x1

    mul-int/lit8 v1, v16, 0x10

    int-to-float v1, v1

    mul-float v1, v1, p4

    add-float/2addr v1, v2

    invoke-virtual {v9, v13, v14, v15, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v12

    const/4 v12, 0x0

    move-object/from16 v13, p1

    invoke-virtual {v13, v1, v12, v9, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move/from16 v1, p2

    goto :goto_1

    :cond_2
    move-object/from16 v13, p1

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p2

    goto :goto_0

    .line 206
    :cond_3
    return-void
.end method

.method public drawWorld(Landroid/graphics/Canvas;FFFII)V
    .locals 1

    .line 197
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->world:Z

    if-eqz v0, :cond_0

    invoke-virtual/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->draw(Landroid/graphics/Canvas;FFFII)V

    :cond_0
    return-void
.end method

.method public maskAt(II)I
    .locals 0

    .line 184
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->opaque(II)Z

    move-result p1

    return p1
.end method

.method public opaque(II)Z
    .locals 4

    .line 181
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->world:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    invoke-static {p1, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    invoke-static {p2, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p2

    goto :goto_0

    :cond_0
    if-ltz p1, :cond_3

    if-ltz p2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    if-ge p1, v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    if-lt p2, v0, :cond_1

    goto :goto_1

    .line 182
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    div-int/lit8 v2, p2, 0x10

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    div-int/lit8 v3, v3, 0x10

    mul-int/2addr v2, v3

    div-int/lit8 v3, p1, 0x10

    add-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->masks:[[B

    aget-object v0, v2, v0

    and-int/lit8 p2, p2, 0xf

    mul-int/lit8 p2, p2, 0x10

    and-int/lit8 p1, p1, 0xf

    add-int/2addr p2, p1

    aget-byte p1, v0, p2

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 181
    :cond_3
    :goto_1
    return v1
.end method

.method public previewImage()Landroid/graphics/Bitmap;
    .locals 12

    .line 209
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    const/16 v2, 0x10

    div-int/2addr v1, v2

    .line 210
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    array-length v5, v5

    if-ge v4, v5, :cond_1

    rem-int v5, v4, v1

    mul-int/2addr v5, v2

    div-int v6, v4, v1

    mul-int/2addr v6, v2

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->pixels:[[I

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->cells:[B

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v8

    aget-object v7, v7, v8

    move v8, v3

    :goto_1
    if-ge v8, v2, :cond_0

    mul-int/lit8 v9, v8, 0x10

    add-int v10, v6, v8

    iget v11, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    mul-int/2addr v10, v11

    add-int/2addr v10, v5

    invoke-static {v7, v9, v0, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 211
    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
