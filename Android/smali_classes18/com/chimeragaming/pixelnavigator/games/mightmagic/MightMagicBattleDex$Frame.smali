.class final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;
.super Landroid/graphics/drawable/Drawable;
.source "MightMagicBattleDex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field final bitmap:Landroid/graphics/Bitmap;

.field final density:F

.field final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 55
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->paint:Landroid/graphics/Paint;

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->density:F

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "shared/might_and_magic_nes/battledex_frame.png"

    invoke-virtual {p1, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    invoke-static {p1, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v1

    if-eqz p1, :cond_0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    :cond_1
    :goto_1
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 56
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_0

    return-void

    :cond_0
    const/high16 v3, 0x428c0000    # 70.0f

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->density:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v4, 0x8c

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    sub-int/2addr v5, v4

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    const/4 v7, 0x0

    filled-new-array {v7, v4, v5, v6}, [I

    move-result-object v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v6, v4

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    filled-new-array {v7, v4, v6, v8}, [I

    move-result-object v4

    iget v6, v2, Landroid/graphics/Rect;->left:I

    iget v8, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v8, v3

    iget v9, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v9, v3

    iget v10, v2, Landroid/graphics/Rect;->right:I

    filled-new-array {v6, v8, v9, v10}, [I

    move-result-object v6

    iget v8, v2, Landroid/graphics/Rect;->top:I

    iget v9, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v9, v3

    iget v10, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v10, v3

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    filled-new-array {v8, v9, v10, v2}, [I

    move-result-object v2

    move v3, v7

    :goto_0
    const/4 v8, 0x3

    if-ge v3, v8, :cond_2

    move v9, v7

    :goto_1
    if-ge v9, v8, :cond_1

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->bitmap:Landroid/graphics/Bitmap;

    new-instance v11, Landroid/graphics/Rect;

    aget v12, v5, v9

    aget v13, v4, v3

    add-int/lit8 v14, v9, 0x1

    aget v15, v5, v14

    add-int/lit8 v16, v3, 0x1

    aget v7, v4, v16

    invoke-direct {v11, v12, v13, v15, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Landroid/graphics/Rect;

    aget v9, v6, v9

    aget v12, v2, v3

    aget v13, v6, v14

    aget v15, v2, v16

    invoke-direct {v7, v9, v12, v13, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v11, v7, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    move v9, v14

    const/4 v7, 0x0

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 57
    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
