.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;
.super Ljava/lang/Object;
.source "DawnOfSoulsTitleArt.java"


# instance fields
.field final crystals:Landroid/graphics/Bitmap;

.field final hdLogos:[Landroid/graphics/Bitmap;

.field final hdPaint:Landroid/graphics/Paint;

.field final heading:Landroid/graphics/Bitmap;

.field final left:Landroid/graphics/Bitmap;

.field final paint:Landroid/graphics/Paint;

.field final panels:[Landroid/graphics/Bitmap;

.field final prompt:Landroid/graphics/Bitmap;

.field final right:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x3

    new-array v1, v0, [Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->panels:[Landroid/graphics/Bitmap;

    new-array v1, v0, [Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdLogos:[Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->paint:Landroid/graphics/Paint;

    .line 16
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x7

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdPaint:Landroid/graphics/Paint;

    .line 18
    const/16 v1, 0xf0

    const/16 v2, 0xa0

    const-string v3, "crystals.png"

    invoke-static {p1, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->crystals:Landroid/graphics/Bitmap;

    const/16 v1, 0x68

    const/16 v2, 0x19

    const-string v3, "heading.png"

    invoke-static {p1, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->heading:Landroid/graphics/Bitmap;

    .line 19
    const-string v1, "prompt.png"

    const/16 v2, 0xe8

    const/16 v3, 0x18

    invoke-static {p1, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->prompt:Landroid/graphics/Bitmap;

    const-string v1, "left.png"

    invoke-static {p1, v1, v3, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->left:Landroid/graphics/Bitmap;

    const-string v1, "right.png"

    invoke-static {p1, v1, v3, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->right:Landroid/graphics/Bitmap;

    .line 20
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->panels:[Landroid/graphics/Bitmap;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "selection-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x90

    const/16 v6, 0x38

    invoke-static {p1, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 21
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdLogos:[Landroid/graphics/Bitmap;

    const-string v2, "final-fantasy-i-hd.png"

    const/16 v3, 0x1ba

    const/16 v4, 0x55f

    invoke-static {p1, v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hd(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v0, v1

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdLogos:[Landroid/graphics/Bitmap;

    const-string v2, "final-fantasy-ii-hd.png"

    const/16 v3, 0x1d7

    invoke-static {p1, v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hd(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdLogos:[Landroid/graphics/Bitmap;

    const/16 v2, 0x5dd

    const/16 v3, 0x227

    const-string v4, "bestiary-supplied-hd.png"

    invoke-static {p1, v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hd(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v0, v2

    .line 24
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 25
    return-void
.end method

.method static hd(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dawn-of-souls-title-hd/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 35
    :try_start_0
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 36
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p2, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p2, p3, :cond_1

    .line 37
    nop

    .line 38
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 37
    :cond_0
    return-object v0

    .line 36
    :cond_1
    :try_start_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid HD title: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 34
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
.end method

.method static image(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/final_fantasy_i_ii_dawn_of_souls_mob22/menu/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 28
    :try_start_0
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 29
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p2, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p2, p3, :cond_1

    .line 30
    nop

    .line 31
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 30
    :cond_0
    return-object v0

    .line 29
    :cond_1
    :try_start_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid title art: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;III)V
    .locals 16

    .line 41
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p2

    int-to-float v8, v0

    const/high16 v0, 0x43700000    # 240.0f

    div-float v1, v8, v0

    move/from16 v2, p3

    int-to-float v9, v2

    const/high16 v2, 0x43200000    # 160.0f

    div-float v3, v9, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v11

    mul-float v4, v11, v0

    sub-float v4, v8, v4

    const/high16 v12, 0x40000000    # 2.0f

    div-float v13, v4, v12

    .line 42
    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-float v1, v3

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 43
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->crystals:Landroid/graphics/Bitmap;

    mul-float/2addr v0, v5

    sub-float v0, v8, v0

    div-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v4, v0

    mul-float/2addr v2, v5

    sub-float v0, v9, v2

    div-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v14, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v14

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 44
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->heading:Landroid/graphics/Bitmap;

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v11

    add-float v3, v13, v0

    const/high16 v0, 0x40400000    # 3.0f

    mul-float v4, v11, v0

    move-object/from16 v0, p0

    move v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 45
    const v0, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, v8

    const/high16 v1, 0x43100000    # 144.0f

    div-float/2addr v0, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v9

    const/high16 v3, 0x42600000    # 56.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-float v0, v4

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 46
    mul-float v13, v10, v1

    sub-float v0, v8, v13

    div-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v14, v0

    mul-float/2addr v3, v10

    sub-float v0, v9, v3

    div-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v15, v0

    .line 47
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->panels:[Landroid/graphics/Bitmap;

    aget-object v2, v0, p4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v14

    move v4, v15

    move v5, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 49
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v10

    add-float v2, v14, v1

    add-float/2addr v1, v15

    const/high16 v3, 0x43070000    # 135.0f

    mul-float/2addr v3, v10

    add-float/2addr v3, v14

    const/high16 v4, 0x423c0000    # 47.0f

    mul-float/2addr v10, v4

    add-float/2addr v15, v10

    invoke-direct {v0, v2, v1, v3, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 50
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 51
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdLogos:[Landroid/graphics/Bitmap;

    aget-object v1, v1, p4

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 52
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    .line 53
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    div-float/2addr v3, v12

    sub-float/2addr v5, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    div-float/2addr v4, v12

    sub-float/2addr v10, v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    add-float/2addr v15, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    add-float/2addr v0, v4

    invoke-direct {v2, v5, v10, v15, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->hdPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v7, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 55
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->left:Landroid/graphics/Bitmap;

    const/high16 v0, 0x41c80000    # 25.0f

    mul-float/2addr v0, v11

    sub-float v3, v14, v0

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr v0, v11

    sub-float v0, v9, v0

    div-float v10, v0, v12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    move v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 56
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->right:Landroid/graphics/Bitmap;

    add-float/2addr v14, v13

    add-float v3, v14, v11

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 57
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->prompt:Landroid/graphics/Bitmap;

    const/high16 v0, 0x43680000    # 232.0f

    mul-float/2addr v0, v11

    sub-float/2addr v8, v0

    div-float v3, v8, v12

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr v0, v11

    sub-float v4, v9, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 58
    return-void
.end method

.method draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V
    .locals 3

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p5

    add-float/2addr v1, p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p5

    add-float/2addr v2, p4

    invoke-direct {v0, p3, p4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleArt;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v0, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 61
    return-void
.end method
