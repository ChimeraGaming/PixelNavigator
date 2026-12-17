.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;
.super Ljava/lang/Object;
.source "CrownMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;,
        Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;,
        Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;
    }
.end annotation


# static fields
.field private static final ROOT:Ljava/lang/String; = "games/pokemon_crown/"

.field private static final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->states:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static asset(Landroid/view/View;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pokemon_crown/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 58
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 59
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 60
    :cond_1
    return-object p1

    .line 57
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static clamp(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V
    .locals 5

    .line 220
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    if-nez v0, :cond_0

    return-void

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 222
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 223
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    mul-float/2addr v4, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float/2addr v4, v0

    div-float/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 224
    neg-float v2, v1

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    neg-float v1, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    .line 225
    return-void
.end method

.method public static draw(Landroid/view/View;Landroid/graphics/Canvas;)Z
    .locals 16

    .line 104
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->state(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    move-result-object v8

    const/4 v9, 0x0

    if-eqz v8, :cond_6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    if-nez v1, :cond_0

    move v1, v9

    goto/16 :goto_1

    .line 106
    :cond_0
    :try_start_0
    const-string v1, "battleOpponents"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 107
    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    return v9

    .line 108
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->position(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->baseline:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    return v9

    .line 109
    :cond_2
    const v1, -0xfdf8ef

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 110
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v10, 0x0

    invoke-virtual {v1, v10, v10, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 111
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    .line 112
    if-eqz v11, :cond_4

    .line 113
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 114
    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    mul-float v6, v1, v2

    .line 115
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v6

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    add-float v4, v1, v2

    .line 116
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v6

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    add-float v5, v1, v2

    .line 117
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 118
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 119
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->bitmap(Landroid/view/View;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/RectF;

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v6

    add-float/2addr v12, v4

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v6

    add-float/2addr v13, v5

    invoke-direct {v3, v4, v5, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v12, 0x0

    invoke-virtual {v7, v2, v12, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 120
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objects:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objects:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objectLeft:I

    int-to-float v13, v13

    mul-float/2addr v13, v6

    add-float/2addr v13, v4

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objectTop:I

    int-to-float v14, v14

    mul-float/2addr v14, v6

    add-float/2addr v14, v5

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objectLeft:I

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objects:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    add-int/2addr v15, v9

    int-to-float v9, v15

    mul-float/2addr v9, v6

    add-float/2addr v9, v4

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objectTop:I

    iget-object v10, v11, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;->objects:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    add-int/2addr v15, v10

    int-to-float v10, v15

    mul-float/2addr v10, v6

    add-float/2addr v10, v5

    invoke-direct {v3, v13, v14, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v7, v2, v12, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 121
    :cond_3
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->draw(Landroid/graphics/Canvas;)V

    .line 122
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    move-object/from16 v1, p0

    move-object v2, v8

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->targets(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;FFF)V

    .line 123
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 125
    :cond_4
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, -0x1000000

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v11, :cond_5

    const-string v3, "Loading map "

    goto :goto_0

    :cond_5
    const-string v3, "Map "

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   Tap Map to return"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41c80000    # 25.0f

    mul-float/2addr v4, v5

    invoke-virtual {v7, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 127
    invoke-static {v0, v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->itemLabel(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    const/4 v0, 0x1

    return v0

    .line 129
    :catch_0
    move-exception v0

    const-string v1, "CrownMapBrowser"

    const-string v2, "Could not draw linked map"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    const/4 v1, 0x0

    return v1

    .line 104
    :cond_6
    move v1, v9

    :goto_1
    return v1
.end method

.method public static drawLabel(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 1

    .line 178
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    if-eqz v0, :cond_0

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->itemLabel(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static itemLabel(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Landroid/graphics/Canvas;)V
    .locals 7

    .line 180
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemExpires:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 182
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr p0, v0

    const v0, 0x40133333    # 2.3f

    div-float/2addr p0, v0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 183
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p0

    .line 184
    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result p0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    .line 185
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 186
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    sub-float v6, p0, v0

    div-float/2addr v1, v5

    sub-float v5, v2, v1

    add-float/2addr p0, v0

    add-float/2addr v2, v1

    invoke-direct {v4, v6, v5, p0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p0, 0x0

    invoke-virtual {p2, p1, p0, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 187
    return-void

    .line 180
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$open$0(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;ILcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;Landroid/view/View;)V
    .locals 1

    .line 277
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->generation:I

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Map picture unavailable."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    :goto_0
    invoke-virtual {p3}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method static synthetic lambda$open$1(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;Landroid/view/View;I)V
    .locals 7

    .line 264
    nop

    .line 266
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "layout_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->maps:Lorg/json/JSONObject;

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "layout"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 267
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "maps/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->mapAsset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 268
    if-eqz v2, :cond_1

    .line 269
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->objectLayers:Lorg/json/JSONObject;

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 270
    if-eqz v3, :cond_0

    .line 271
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "objects/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->mapAsset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v1

    array-length v5, v1

    invoke-static {v1, v4, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    move-object v1, v0

    .line 272
    :goto_0
    :try_start_2
    const-string v4, "left"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "top"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    .line 270
    :cond_0
    move-object v1, v0

    move v3, v4

    .line 274
    :goto_1
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    invoke-direct {v5, v2, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;II)V

    .line 275
    move-object v0, v5

    goto :goto_2

    .line 268
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Map image unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 275
    :catch_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Linked map unavailable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "CrownMapBrowser"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 276
    :goto_2
    nop

    .line 277
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p3, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;ILcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;Landroid/view/View;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 278
    return-void
.end method

.method private static makeItemLabel(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;)Landroid/graphics/Bitmap;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 233
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "hud/native/font_normal.bin"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v2

    const-string v3, "hud/native/width_normal.bin"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v3

    .line 234
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "hud/native/font_map.json"

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 235
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->item:I

    if-gez v5, :cond_0

    const-string v5, "items/hidden_item.png"

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "hud/native/icons/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->item:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_0
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    .line 236
    array-length v5, v0

    const/4 v6, 0x0

    invoke-static {v0, v6, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 237
    if-eqz v0, :cond_7

    .line 238
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->name:Ljava/lang/String;

    .line 239
    move v5, v6

    move v7, v5

    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0xac

    if-ge v5, v8, :cond_1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {v1, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    aget-byte v5, v3, v5

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v7, v5

    move v5, v8

    goto :goto_1

    .line 240
    :cond_1
    const/16 v5, 0x3a

    add-int/2addr v7, v5

    const/16 v8, 0x24

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v8, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 241
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 242
    new-instance v10, Landroid/graphics/Rect;

    const/16 v11, 0x20

    const/16 v12, 0x22

    const/4 v14, 0x2

    invoke-direct {v10, v6, v14, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v11, 0x0

    invoke-virtual {v8, v0, v11, v10, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 243
    const v0, -0x888889

    invoke-virtual {v15, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v13, 0x42300000    # 44.0f

    const/high16 v0, 0x42080000    # 34.0f

    const/high16 v11, 0x422c0000    # 43.0f

    const/high16 v12, 0x40000000    # 2.0f

    move-object v10, v8

    move v5, v14

    move v14, v0

    move-object v0, v15

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 244
    const/16 v10, 0x100

    new-array v10, v10, [I

    .line 245
    move v12, v6

    const/16 v11, 0x3a

    :goto_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_6

    .line 246
    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v1, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    aget-byte v14, v3, v12

    and-int/lit16 v14, v14, 0xff

    invoke-static {v10, v6}, Ljava/util/Arrays;->fill([II)V

    .line 247
    move v15, v6

    :goto_3
    const/16 v6, 0xe

    const/16 v9, 0x10

    if-ge v15, v6, :cond_5

    const/4 v6, 0x0

    :goto_4
    invoke-static {v9, v14}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v6, v5, :cond_4

    .line 248
    mul-int/lit8 v5, v12, 0x40

    div-int/lit8 v17, v15, 0x8

    const/16 v16, 0x2

    mul-int/lit8 v17, v17, 0x2

    div-int/lit8 v18, v6, 0x8

    add-int v17, v17, v18

    mul-int/lit8 v17, v17, 0x10

    add-int v5, v5, v17

    and-int/lit8 v17, v15, 0x7

    mul-int/lit8 v17, v17, 0x2

    add-int v5, v5, v17

    aget-byte v9, v2, v5

    and-int/lit16 v9, v9, 0xff

    move-object/from16 v18, v1

    const/4 v1, 0x1

    add-int/2addr v5, v1

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v5, v9

    and-int/lit8 v9, v6, 0x7

    rsub-int/lit8 v9, v9, 0x7

    const/16 v16, 0x2

    mul-int/lit8 v9, v9, 0x2

    shr-int/2addr v5, v9

    and-int/lit8 v5, v5, 0x3

    .line 249
    mul-int/lit8 v9, v15, 0x10

    add-int/2addr v9, v6

    if-ne v5, v1, :cond_2

    const/4 v1, -0x1

    move v5, v1

    const/4 v1, 0x2

    goto :goto_5

    :cond_2
    const/4 v1, 0x2

    if-ne v5, v1, :cond_3

    const v5, -0xcfcfd0

    goto :goto_5

    :cond_3
    const/4 v5, 0x0

    :goto_5
    aput v5, v10, v9

    .line 247
    add-int/lit8 v6, v6, 0x1

    move v5, v1

    move-object/from16 v1, v18

    const/16 v9, 0x10

    goto :goto_4

    :cond_4
    move-object/from16 v18, v1

    const/4 v1, 0x2

    add-int/lit8 v15, v15, 0x1

    move v5, v1

    move-object/from16 v1, v18

    const/4 v6, 0x0

    const/16 v9, 0xac

    goto :goto_3

    .line 251
    :cond_5
    move-object/from16 v18, v1

    move v1, v5

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v6, 0x10

    invoke-static {v10, v6, v6, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 252
    int-to-float v6, v11

    const/high16 v9, 0x41300000    # 11.0f

    invoke-virtual {v8, v5, v6, v9, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    add-int/2addr v11, v14

    .line 245
    move v5, v1

    move v12, v13

    move-object/from16 v1, v18

    const/4 v6, 0x0

    const/16 v9, 0xac

    goto/16 :goto_2

    .line 254
    :cond_6
    return-object v7

    .line 237
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Item icon unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static map(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMapGroup"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "getMapNumber"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mapAsset(Landroid/view/View;Ljava/lang/String;)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    const-string v0, "assetPack"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    const-string v1, "com.chimeragaming.pixelnavigator.assets.GameAssetPack"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 66
    const-string v2, "com.chimeragaming.pixelnavigator.assets.GameAssetPackStore"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 67
    const-string v3, "INSTANCE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 68
    const-class v4, Landroid/content/Context;

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/lang/String;

    filled-new-array {v4, v1, v5, v6}, [Ljava/lang/Class;

    move-result-object v1

    const-string v4, "open"

    invoke-virtual {v2, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 69
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "games/pokemon_crown/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p0, v0, p1, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/InputStream;

    .line 70
    if-eqz p0, :cond_2

    .line 71
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 72
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 73
    :cond_1
    return-object p1

    .line 69
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 70
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Map package unavailable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    :goto_1
    if-eqz p0, :cond_3

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static open(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;)V
    .locals 3

    .line 257
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->maps:Lorg/json/JSONObject;

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "This exit depends on a game event."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 259
    :cond_0
    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "location"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->map(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    .line 260
    :goto_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    if-nez v1, :cond_2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->position(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->baseline:Ljava/lang/String;

    .line 261
    :cond_2
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->returnMap:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    const/4 v0, 0x0

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    .line 262
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->generation:I

    .line 263
    const-string v1, "worker"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, p2, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;Landroid/view/View;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 279
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    goto :goto_1

    :catch_0
    move-exception p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    .line 281
    :goto_1
    return-void
.end method

.method private static position(Landroid/view/View;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    const-string v0, "location"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 87
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->map(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "getX"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "getY"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V
    .locals 2

    .line 95
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->generation:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->baseline:Ljava/lang/String;

    .line 96
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->returnMap:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->captured:Z

    .line 97
    return-void
.end method

.method public static returnToLive(Landroid/view/View;)V
    .locals 2

    .line 99
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 100
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    .line 101
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->returnToLive(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 102
    :cond_1
    return-void
.end method

.method private static showItem(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;)V
    .locals 4

    .line 227
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->name:Ljava/lang/String;

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemName:Ljava/lang/String;

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->item:I

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemId:I

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;

    .line 228
    :try_start_0
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->makeItemLabel(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemLabel:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    const-string v0, "CrownMapBrowser"

    const-string v1, "Item picture unavailable"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 229
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x9c4

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->itemExpires:J

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0, v2, v3}, Landroid/view/View;->postInvalidateDelayed(J)V

    .line 230
    return-void
.end method

.method private static span(Landroid/view/MotionEvent;)F
    .locals 5

    .line 218
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    float-to-double v3, v1

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    sub-float/2addr v0, p0

    float-to-double v0, v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p0, v0

    :goto_0
    return p0
.end method

.method private static state(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;
    .locals 3

    .line 90
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    .line 91
    if-nez v0, :cond_0

    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;-><init>(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catch_1
    move-exception p0

    :goto_0
    const-string v1, "CrownMapBrowser"

    const-string v2, "Map links unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    :cond_0
    :goto_1
    return-object v0
.end method

.method private static targets(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;FFF)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->maps:Lorg/json/JSONObject;

    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v3, v3, p5

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 154
    const-string v3, "warps"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 155
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x0

    const-string v8, "target"

    const/high16 v9, 0x41800000    # 16.0f

    const/high16 v10, 0x3f000000    # 0.5f

    if-ge v5, v6, :cond_3

    .line 156
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 157
    const-string v11, "127:127"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->returnMap:Ljava/lang/String;

    if-eqz v11, :cond_1

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->returnMap:Ljava/lang/String;

    .line 158
    :cond_1
    const-string v11, "x"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v9

    mul-float v11, v11, p5

    add-float v11, p3, v11

    const-string v12, "y"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v10

    mul-float/2addr v6, v9

    mul-float v6, v6, p5

    add-float v6, p4, v6

    .line 159
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v9, v11, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v9

    if-eqz v9, :cond_2

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    new-instance v12, Landroid/graphics/RectF;

    sub-float v13, v11, v2

    sub-float v14, v6, v2

    add-float/2addr v11, v2

    add-float/2addr v6, v2

    invoke-direct {v12, v13, v14, v11, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {v10, v12, v8, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;-><init>(Landroid/graphics/RectF;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 161
    :cond_3
    const-string v3, "connections"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 162
    move v5, v4

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_e

    .line 163
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->maps:Lorg/json/JSONObject;

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 164
    if-nez v11, :cond_4

    move-object v13, v7

    move v12, v9

    move v11, v10

    goto/16 :goto_7

    .line 165
    :cond_4
    const-string v12, "direction"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "shift"

    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v14, "width"

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v7, "height"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 166
    const/4 v10, 0x1

    if-eq v12, v10, :cond_a

    const/4 v10, 0x2

    if-ne v12, v10, :cond_5

    goto :goto_4

    .line 170
    :cond_5
    const/4 v10, 0x3

    if-eq v12, v10, :cond_7

    const/4 v14, 0x4

    if-ne v12, v14, :cond_6

    goto :goto_2

    :cond_6
    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x41800000    # 16.0f

    const/4 v13, 0x0

    goto/16 :goto_7

    .line 171
    :cond_7
    :goto_2
    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v14

    mul-int/lit8 v14, v14, 0x10

    int-to-float v14, v14

    mul-float v14, v14, p5

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v13, v7

    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v7

    mul-int/lit8 v7, v7, 0x10

    int-to-float v7, v7

    mul-float v7, v7, p5

    .line 172
    if-ne v12, v10, :cond_8

    const/high16 v10, 0x3f000000    # 0.5f

    goto :goto_3

    :cond_8
    int-to-float v9, v15

    const/high16 v10, 0x3f000000    # 0.5f

    sub-float/2addr v9, v10

    move v10, v9

    :goto_3
    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v10, v9

    mul-float v10, v10, p5

    add-float v9, p3, v10

    .line 173
    cmpg-float v10, v7, v14

    if-gtz v10, :cond_9

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x41800000    # 16.0f

    const/4 v13, 0x0

    goto :goto_7

    :cond_9
    new-instance v10, Landroid/graphics/RectF;

    sub-float v11, v9, v2

    add-float v12, p4, v14

    add-float/2addr v9, v2

    add-float v7, p4, v7

    invoke-direct {v10, v11, v12, v9, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x41800000    # 16.0f

    goto :goto_6

    .line 167
    :cond_a
    :goto_4
    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v7

    mul-int/lit8 v7, v7, 0x10

    int-to-float v7, v7

    mul-float v7, v7, p5

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v13, v10

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    mul-int/lit8 v10, v10, 0x10

    int-to-float v10, v10

    mul-float v10, v10, p5

    .line 168
    const/4 v11, 0x1

    if-ne v12, v11, :cond_b

    int-to-float v9, v9

    const/high16 v11, 0x3f000000    # 0.5f

    sub-float/2addr v9, v11

    goto :goto_5

    :cond_b
    const/high16 v11, 0x3f000000    # 0.5f

    move v9, v11

    :goto_5
    const/high16 v12, 0x41800000    # 16.0f

    mul-float/2addr v9, v12

    mul-float v9, v9, p5

    add-float v9, p4, v9

    .line 169
    cmpg-float v13, v10, v7

    if-gtz v13, :cond_c

    const/4 v13, 0x0

    goto :goto_7

    :cond_c
    new-instance v13, Landroid/graphics/RectF;

    add-float v7, p3, v7

    sub-float v14, v9, v2

    add-float v10, p3, v10

    add-float/2addr v9, v2

    invoke-direct {v13, v7, v14, v10, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 170
    move-object v10, v13

    .line 175
    :goto_6
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-static {v7, v10}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v7

    if-eqz v7, :cond_d

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v13, 0x0

    invoke-direct {v9, v10, v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;-><init>(Landroid/graphics/RectF;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_d
    const/4 v13, 0x0

    .line 162
    :goto_7
    add-int/lit8 v5, v5, 0x1

    move v10, v11

    move v9, v12

    move-object v7, v13

    goto/16 :goto_1

    .line 177
    :cond_e
    return-void
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 16

    .line 189
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 190
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    .line 191
    const/4 v7, 0x0

    const/4 v8, 0x0

    if-nez v4, :cond_6

    .line 192
    iput-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    .line 193
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const v11, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v13, v5, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 194
    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    sub-float v13, v5, v13

    float-to-double v13, v13

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    sub-float v15, v6, v15

    float-to-double v8, v15

    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v8, v8

    .line 195
    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->map:Ljava/lang/String;

    if-nez v9, :cond_1

    const/high16 v9, 0x447a0000    # 1000.0f

    sub-float/2addr v8, v9

    .line 196
    :cond_1
    cmpg-float v9, v8, v11

    if-gez v9, :cond_2

    iput-object v12, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    move v11, v8

    .line 193
    :cond_2
    const/4 v8, 0x0

    goto :goto_0

    .line 198
    :cond_3
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    if-nez v8, :cond_5

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    if-eqz v8, :cond_4

    goto :goto_1

    :cond_4
    move v8, v3

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v8, 0x1

    :goto_2
    iput-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->captured:Z

    .line 199
    iput v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastX:F

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->downX:F

    iput v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastY:F

    iput v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->downY:F

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->moved:Z

    iput v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->span:F

    .line 201
    :cond_6
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->captured:Z

    if-nez v8, :cond_7

    return v3

    .line 202
    :cond_7
    const/4 v8, 0x5

    if-ne v4, v8, :cond_8

    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->moved:Z

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->span(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->span:F

    goto/16 :goto_6

    .line 203
    :cond_8
    const/4 v8, 0x2

    if-ne v4, v8, :cond_e

    .line 204
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->downX:F

    sub-float v3, v5, v3

    float-to-double v3, v3

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->downY:F

    sub-float v8, v6, v8

    float-to-double v8, v8

    invoke-static {v3, v4, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v3, v3, v8

    if-lez v3, :cond_9

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->moved:Z

    goto :goto_3

    :cond_9
    const/4 v3, 0x1

    .line 205
    :goto_3
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    if-eqz v4, :cond_d

    .line 206
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-le v4, v3, :cond_b

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->span(Landroid/view/MotionEvent;)F

    move-result v1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->span:F

    cmpl-float v3, v3, v7

    if-lez v3, :cond_a

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    mul-float/2addr v4, v1

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->span:F

    div-float/2addr v4, v7

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    div-float/2addr v4, v3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    sub-float v7, v5, v7

    sub-float/2addr v3, v7

    mul-float/2addr v3, v4

    add-float/2addr v3, v5

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    sub-float/2addr v3, v7

    iput v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    sub-float v7, v6, v7

    sub-float/2addr v3, v7

    mul-float/2addr v3, v4

    add-float/2addr v3, v6

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float/2addr v3, v4

    iput v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    :cond_a
    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->span:F

    goto :goto_4

    .line 207
    :cond_b
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->moved:Z

    if-eqz v1, :cond_c

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastX:F

    sub-float v3, v5, v3

    add-float/2addr v1, v3

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panX:F

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastY:F

    sub-float v3, v6, v3

    add-float/2addr v1, v3

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->panY:F

    .line 208
    :cond_c
    :goto_4
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->clamp(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    .line 210
    :cond_d
    iput v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastX:F

    iput v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastY:F

    goto :goto_6

    .line 211
    :cond_e
    const/4 v5, 0x6

    if-ne v4, v5, :cond_10

    iput v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->span:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-nez v0, :cond_f

    const/4 v3, 0x1

    :cond_f
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastX:F

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->lastY:F

    goto :goto_6

    .line 212
    :cond_10
    const/4 v1, 0x1

    if-ne v4, v1, :cond_13

    .line 213
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->moved:Z

    if-nez v1, :cond_12

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    if-eqz v1, :cond_12

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->map:Ljava/lang/String;

    if-nez v1, :cond_11

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->showItem(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;)V

    goto :goto_5

    :cond_11
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->map:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->open(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;)V

    :goto_5
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->performClick()Z

    .line 214
    :cond_12
    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->captured:Z

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    goto :goto_6

    .line 215
    :cond_13
    const/4 v0, 0x0

    const/4 v1, 0x3

    if-ne v4, v1, :cond_14

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->captured:Z

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    .line 216
    :cond_14
    :goto_6
    const/4 v0, 0x1

    return v0
.end method

.method public static update(Landroid/view/View;Landroid/graphics/Canvas;FFF)V
    .locals 14

    .line 133
    move-object v0, p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->state(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    move-result-object v7

    if-eqz v7, :cond_7

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->current:Ljava/lang/String;

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 134
    :cond_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 136
    :try_start_0
    const-string v1, "location"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    .line 137
    :cond_1
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->map(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v1, p0

    move-object v2, v7

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->targets(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;FFF)V

    .line 138
    const-string v1, "unclaimedMapItems"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 139
    if-nez v1, :cond_2

    return-void

    .line 140
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v0, v2

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v2, v2, p4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 141
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 142
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getKind"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 143
    const-string v4, "pickup"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "hidden"

    if-nez v4, :cond_3

    :try_start_1
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 144
    :cond_3
    const-string v4, "getX"

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    const/high16 v8, 0x3f000000    # 0.5f

    add-float/2addr v4, v8

    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v4, v9

    mul-float v4, v4, p4

    add-float v4, p2, v4

    const-string v10, "getY"

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v8

    mul-float/2addr v10, v9

    mul-float v10, v10, p4

    add-float v8, p3, v10

    .line 145
    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v9, v4, v8}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v9

    if-nez v9, :cond_4

    goto :goto_0

    .line 146
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "getName"

    new-array v11, v5, [Ljava/lang/Class;

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v9, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 147
    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

    new-instance v11, Landroid/graphics/RectF;

    sub-float v12, v4, v0

    sub-float v13, v8, v0

    add-float/2addr v4, v0

    add-float/2addr v8, v0

    invoke-direct {v11, v12, v13, v4, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v2, -0x1

    goto :goto_1

    :cond_5
    const-string v3, "getItemId"

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    :goto_1
    const/4 v3, 0x0

    invoke-direct {v10, v11, v3, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;-><init>(Landroid/graphics/RectF;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 148
    goto/16 :goto_0

    .line 149
    :cond_6
    goto :goto_2

    :catch_0
    move-exception v0

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 150
    :goto_2
    return-void

    .line 133
    :cond_7
    :goto_3
    return-void
.end method
