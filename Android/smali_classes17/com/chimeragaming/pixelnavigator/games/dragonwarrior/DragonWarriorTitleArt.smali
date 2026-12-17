.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;
.super Ljava/lang/Object;
.source "DragonWarriorTitleArt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;
    }
.end annotation


# static fields
.field private static final LOGO_SCALE:F = 0.3548387f


# instance fields
.field private final logos:[Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->logos:[Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    .line 12
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    .line 14
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->logos:[Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    const/4 v2, 0x7

    const/16 v3, 0x3a

    const-string v4, "shared/dragon_warrior/title_logo_1.png"

    invoke-static {p1, v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->load(Landroid/content/Context;Ljava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    move-result-object v2

    aput-object v2, v0, v1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->logos:[Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    const/16 v1, 0x8

    const/16 v2, 0x42

    const-string v3, "shared/dragon_warrior/title_logo_2.png"

    invoke-static {p1, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->load(Landroid/content/Context;Ljava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    .line 17
    return-void
.end method

.method private static load(Landroid/content/Context;Ljava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 21
    :try_start_0
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 22
    const/4 v1, 0x0

    invoke-static {p0, v1, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 24
    :cond_0
    if-eqz p1, :cond_6

    .line 25
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v10

    .line 26
    mul-int v2, p0, v1

    new-array v11, v2, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, v11

    move v5, p0

    move v8, p0

    move v9, v1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 27
    nop

    .line 28
    move v7, p0

    move v2, v0

    move v3, v2

    move v4, v3

    move v8, v1

    :goto_0
    if-ge v2, v1, :cond_4

    move v5, v0

    :goto_1
    if-ge v5, p0, :cond_3

    .line 29
    mul-int v6, v2, p0

    add-int/2addr v6, v5

    .line 30
    aget v9, v11, v6

    if-eq v9, v10, :cond_2

    aget v9, v11, v6

    ushr-int/lit8 v9, v9, 0x18

    if-nez v9, :cond_1

    goto :goto_2

    .line 31
    :cond_1
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/lit8 v8, v5, 0x1

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v8, v2, 0x1

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v8, v7

    move v7, v6

    goto :goto_3

    .line 30
    :cond_2
    :goto_2
    aput v0, v11, v6

    .line 28
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_4
    if-ge v7, v3, :cond_5

    if-ge v8, v4, :cond_5

    .line 34
    mul-int v0, v8, p0

    add-int v2, v0, v7

    sub-int v0, v3, v7

    sub-int v5, v4, v8

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object v1, v11

    move v3, p0

    move v4, v0

    invoke-static/range {v1 .. v6}, Landroid/graphics/Bitmap;->createBitmap([IIIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 35
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    sub-int/2addr p2, v7

    sub-int/2addr p3, v8

    invoke-direct {p1, p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;-><init>(Landroid/graphics/Bitmap;II)V

    return-object p1

    .line 33
    :cond_5
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "Title logo is empty"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Title logo unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_7

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw p1
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;IIILandroid/graphics/Bitmap;)V
    .locals 14

    .line 38
    move-object v0, p0

    move-object v7, p1

    move/from16 v1, p2

    int-to-float v1, v1

    const/high16 v2, 0x43200000    # 160.0f

    div-float v3, v1, v2

    move/from16 v4, p3

    int-to-float v4, v4

    const/high16 v5, 0x43100000    # 144.0f

    div-float v6, v4, v5

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v2, v8

    sub-float/2addr v1, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v9, v1, v3

    mul-float/2addr v5, v8

    sub-float/2addr v4, v5

    div-float v10, v4, v3

    .line 39
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xf8

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 40
    add-float v12, v9, v2

    add-float v13, v10, v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v9

    move v3, v10

    move v4, v12

    move v5, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 42
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v1, 0x42c00000    # 96.0f

    mul-float/2addr v1, v8

    add-float/2addr v1, v10

    invoke-virtual {p1, v9, v1, v12, v13}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 43
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v9, v10, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p5

    invoke-virtual {p1, v3, v11, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 44
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->logos:[Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;

    const/4 v2, 0x2

    move/from16 v3, p4

    if-ne v3, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    aget-object v1, v1, v2

    const v2, 0x3eb5ad6b

    mul-float/2addr v2, v8

    .line 45
    const/high16 v3, 0x41080000    # 8.5f

    mul-float/2addr v3, v8

    add-float/2addr v9, v3

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->anchorX:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    sub-float/2addr v9, v3

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v8, v3

    add-float/2addr v10, v8

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->anchorY:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    sub-float/2addr v10, v3

    .line 46
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->image:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    add-float/2addr v5, v9

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    add-float/2addr v1, v10

    invoke-direct {v4, v9, v10, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v11, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 47
    return-void
.end method
