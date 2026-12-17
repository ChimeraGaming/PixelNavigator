.class public final Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;
.super Ljava/lang/Object;
.source "MapItemTapLabels.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;,
        Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;
    }
.end annotation


# static fields
.field private static final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static asset(Landroid/view/View;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pokemon_unbound/hud/native/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 60
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x1000

    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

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

    .line 59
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

.method public static clear(Landroid/view/View;)V
    .locals 1

    .line 18
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->targets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public static draw(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 8

    .line 88
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->expires:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr p0, v1

    const v1, 0x40133333    # 2.3f

    div-float/2addr p0, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 90
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p0

    .line 91
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 92
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    sub-float/2addr v5, v1

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v7

    div-float/2addr v2, v6

    sub-float/2addr v7, v2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v6

    add-float/2addr v6, v1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {v4, v5, v7, v6, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v0, 0x0

    invoke-virtual {p1, v3, v0, v4, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 93
    return-void

    .line 88
    :cond_1
    :goto_0
    return-void
.end method

.method public static isTracking(Landroid/view/View;)Z
    .locals 1

    .line 19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static label(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->font:[B

    if-nez v0, :cond_0

    const-string v0, "font_normal.bin"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->font:[B

    const-string v0, "width_normal.bin"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->widths:[B

    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "native.json"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "characters"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->characters:Lorg/json/JSONObject;

    const-string v1, "items"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->items:Lorg/json/JSONObject;

    .line 65
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->items:Lorg/json/JSONObject;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->item:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, "name"

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 66
    :goto_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->pictures:Ljava/util/Map;

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->item:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 67
    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "items/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->item:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x0

    array-length v3, v1

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->pictures:Ljava/util/Map;

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->item:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Item picture unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 68
    :cond_3
    :goto_1
    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->nativeLabel(Landroid/view/View;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static nativeLabel(Landroid/view/View;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$1;)V

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v5, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :cond_0
    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->font:[B

    if-nez v5, :cond_1

    const-string v5, "font_normal.bin"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->font:[B

    const-string v5, "width_normal.bin"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->widths:[B

    new-instance v5, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    const-string v7, "native.json"

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    const-string v7, "UTF-8"

    invoke-direct {v6, v0, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "characters"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->characters:Lorg/json/JSONObject;

    const-string v0, "items"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->items:Lorg/json/JSONObject;

    .line 73
    :cond_1
    const/4 v0, 0x0

    move v5, v0

    move v6, v5

    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xac

    if-ge v5, v7, :cond_2

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->widths:[B

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->characters:Lorg/json/JSONObject;

    add-int/lit8 v10, v5, 0x1

    invoke-virtual {v1, v5, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    aget-byte v5, v7, v5

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v6, v5

    move v5, v10

    goto :goto_0

    .line 74
    :cond_2
    const/16 v5, 0x3a

    add-int/2addr v6, v5

    const/16 v7, 0x24

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v15, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 75
    const/4 v14, 0x2

    if-eqz v2, :cond_3

    new-instance v9, Landroid/graphics/Rect;

    const/16 v10, 0x20

    const/16 v11, 0x22

    invoke-direct {v9, v0, v14, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v7, v2, v4, v9, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_3
    const v2, -0x888889

    invoke-virtual {v15, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v12, 0x42300000    # 44.0f

    const/high16 v13, 0x42080000    # 34.0f

    const/high16 v10, 0x422c0000    # 43.0f

    const/high16 v11, 0x40000000    # 2.0f

    move-object v9, v7

    move v2, v14

    move-object v14, v15

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 76
    const/16 v4, 0x100

    new-array v4, v4, [I

    .line 77
    move v9, v0

    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_8

    .line 78
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->characters:Lorg/json/JSONObject;

    add-int/lit8 v11, v9, 0x1

    invoke-virtual {v1, v9, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->widths:[B

    aget-byte v10, v10, v9

    and-int/lit16 v10, v10, 0xff

    invoke-static {v4, v0}, Ljava/util/Arrays;->fill([II)V

    .line 79
    move v12, v0

    :goto_2
    const/16 v13, 0xe

    const/16 v14, 0x10

    if-ge v12, v13, :cond_7

    move v13, v0

    :goto_3
    invoke-static {v14, v10}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v13, v0, :cond_6

    .line 80
    mul-int/lit8 v0, v9, 0x40

    div-int/lit8 v16, v12, 0x8

    mul-int/lit8 v16, v16, 0x2

    div-int/lit8 v17, v13, 0x8

    add-int v16, v16, v17

    mul-int/lit8 v16, v16, 0x10

    add-int v0, v0, v16

    and-int/lit8 v16, v12, 0x7

    mul-int/lit8 v16, v16, 0x2

    add-int v0, v0, v16

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->font:[B

    aget-byte v8, v8, v0

    and-int/lit16 v8, v8, 0xff

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->font:[B

    const/4 v2, 0x1

    add-int/2addr v0, v2

    aget-byte v0, v14, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v8

    and-int/lit8 v8, v13, 0x7

    rsub-int/lit8 v8, v8, 0x7

    const/4 v14, 0x2

    mul-int/2addr v8, v14

    shr-int/2addr v0, v8

    and-int/lit8 v0, v0, 0x3

    .line 81
    mul-int/lit8 v8, v12, 0x10

    add-int/2addr v8, v13

    if-ne v0, v2, :cond_4

    const/4 v0, -0x1

    const/4 v2, 0x2

    goto :goto_4

    :cond_4
    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    const v0, -0xcfcfd0

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_4
    aput v0, v4, v8

    .line 79
    add-int/lit8 v13, v13, 0x1

    const/4 v0, 0x0

    const/16 v8, 0xac

    const/16 v14, 0x10

    goto :goto_3

    :cond_6
    add-int/lit8 v12, v12, 0x1

    const/4 v0, 0x0

    const/16 v8, 0xac

    goto :goto_2

    .line 83
    :cond_7
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v8, 0x10

    invoke-static {v4, v8, v8, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    int-to-float v8, v5

    const/high16 v9, 0x41300000    # 11.0f

    invoke-virtual {v7, v0, v8, v9, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    add-int/2addr v5, v10

    .line 77
    move v9, v11

    const/4 v0, 0x0

    const/16 v8, 0xac

    goto/16 :goto_1

    .line 85
    :cond_8
    return-object v6
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    .line 43
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    .line 44
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_4

    .line 45
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    .line 46
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->targets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->x:F

    sub-float v5, v2, v5

    float-to-double v5, v5

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->y:F

    sub-float v7, v3, v7

    float-to-double v7, v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->radius:F

    cmpg-float v6, v5, v6

    if-gtz v6, :cond_1

    cmpg-float v6, v5, p1

    if-gez v6, :cond_1

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    move p1, v5

    goto :goto_0

    .line 47
    :cond_2
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    if-nez p0, :cond_3

    return v1

    :cond_3
    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->downX:F

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->downY:F

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->moved:Z

    .line 48
    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v4, v6, :cond_5

    .line 49
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    if-eqz p1, :cond_9

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->downX:F

    sub-float/2addr v2, p1

    float-to-double v4, v2

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->downY:F

    sub-float/2addr v3, p1

    float-to-double v2, v3

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p0

    int-to-double p0, p0

    cmpl-double p0, v2, p0

    if-lez p0, :cond_9

    iput-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->moved:Z

    goto :goto_2

    .line 50
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-ne v2, v7, :cond_7

    .line 51
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    if-eqz p1, :cond_6

    iget-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->moved:Z

    if-nez p1, :cond_6

    .line 52
    :try_start_0
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->label(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->expires:J

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0, v3, v4}, Landroid/view/View;->postInvalidateDelayed(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->label:Landroid/graphics/Bitmap;

    .line 53
    :goto_1
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return v7

    .line 54
    :cond_6
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    goto :goto_2

    .line 55
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p0

    const/4 v2, 0x3

    if-eq p0, v2, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p0

    const/4 p1, 0x5

    if-ne p0, p1, :cond_9

    :cond_8
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    .line 56
    :cond_9
    :goto_2
    return v1
.end method

.method public static update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V
    .locals 18

    .line 21
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$1;)V

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->states:Ljava/util/Map;

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->targets:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 23
    :try_start_0
    const-string v3, "com.chimeragaming.pixelnavigator.PixelNavigatorSettings"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "INSTANCE"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 24
    const-string v4, "boolean"

    const-class v5, Landroid/content/Context;

    const-class v6, Ljava/lang/String;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 25
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "show_pickup_items"

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v4, v5, v7}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 26
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v7, "show_hidden_items"

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array {v5, v7, v8}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 27
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 28
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    invoke-virtual {v5, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 29
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v7, "getUnclaimedMapItems"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    invoke-virtual {v5, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 30
    new-array v6, v8, [Ljava/lang/Object;

    move-object/from16 v7, p2

    invoke-virtual {v5, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 31
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v9, "getKind"

    new-array v10, v8, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v8, [Ljava/lang/Object;

    invoke-virtual {v9, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 32
    if-eqz v4, :cond_2

    const-string v10, "pickup"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    :cond_2
    if-eqz v2, :cond_1

    const-string v10, "hidden"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_0

    .line 33
    :cond_3
    const-string v9, "getX"

    new-array v10, v8, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v8, [Ljava/lang/Object;

    invoke-virtual {v9, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    const/high16 v11, 0x41800000    # 16.0f

    mul-float/2addr v9, v11

    mul-float v9, v9, p5

    add-float v13, p3, v9

    .line 34
    const-string v9, "getY"

    new-array v12, v8, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v12, v8, [Ljava/lang/Object;

    invoke-virtual {v9, v6, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v10

    mul-float/2addr v9, v11

    mul-float v9, v9, p5

    add-float v14, p4, v9

    .line 35
    float-to-int v9, v13

    float-to-int v10, v14

    invoke-virtual {v3, v9, v10}, Landroid/graphics/Rect;->contains(II)Z

    move-result v9

    if-nez v9, :cond_4

    goto :goto_0

    .line 36
    :cond_4
    const-string v9, "getName"

    new-array v10, v8, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v8, [Ljava/lang/Object;

    invoke-virtual {v9, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v17, v9

    check-cast v17, Ljava/lang/String;

    .line 37
    const-string v9, "getItemId"

    new-array v10, v8, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 38
    if-eqz v17, :cond_5

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->targets:Ljava/util/List;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x41400000    # 12.0f

    mul-float/2addr v9, v10

    const/high16 v10, 0x41000000    # 8.0f

    mul-float v10, v10, p5

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v15

    move-object v12, v7

    invoke-direct/range {v12 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;-><init>(FFFILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    :cond_5
    goto/16 :goto_0

    .line 40
    :cond_6
    goto :goto_1

    :catch_0
    move-exception v0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 41
    :goto_1
    return-void
.end method
