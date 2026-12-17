.class public final Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;
.super Ljava/lang/Object;
.source "OdysseyMapItemPreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;,
        Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "odyssey_native/"

.field private static final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->states:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static asset(Landroid/view/View;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "odyssey_native/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 124
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 125
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 126
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 126
    :cond_1
    return-object p1

    .line 123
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

    .line 53
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;

    .line 54
    if-eqz p0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    .line 55
    :cond_0
    return-void
.end method

.method public static draw(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 8

    .line 169
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;

    .line 170
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->expires:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 172
    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr p0, v1

    const v1, 0x40133333    # 2.3f

    div-float/2addr p0, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 173
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p0

    .line 174
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 175
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    sub-float/2addr v5, v1

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    .line 176
    invoke-virtual {v7}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v7

    div-float/2addr v2, v6

    sub-float/2addr v7, v2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v6

    add-float/2addr v6, v1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    .line 177
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {v4, v5, v7, v6, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 175
    const/4 v0, 0x0

    invoke-virtual {p1, v3, v0, v4, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 178
    return-void

    .line 170
    :cond_1
    :goto_0
    return-void
.end method

.method private static enabled(Landroid/view/View;Ljava/lang/String;)Z
    .locals 7

    .line 86
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.PixelNavigatorSettings"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 87
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 88
    const-string v3, "boolean"

    const-class v4, Landroid/content/Context;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 89
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p0, p1, v3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 88
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 90
    :catch_0
    move-exception p0

    return v0
.end method

.method private static label(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;)Landroid/graphics/Bitmap;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->font:[B

    if-nez v0, :cond_0

    .line 132
    const-string v0, "font_normal.bin"

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->font:[B

    const-string v0, "width_normal.bin"

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->widths:[B

    .line 133
    new-instance v0, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v5, "font_map.json"

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v5

    const-string v6, "UTF-8"

    invoke-direct {v4, v5, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->characters:Lorg/json/JSONObject;

    .line 135
    :cond_0
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->icons:Ljava/util/Map;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/graphics/Bitmap;

    .line 136
    const/4 v5, 0x0

    if-nez v4, :cond_1

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->id:I

    if-lez v0, :cond_1

    .line 137
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "icons/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->id:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".png"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->asset(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object v0

    array-length v6, v0

    invoke-static {v0, v5, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    move-object v4, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 139
    :goto_0
    if-eqz v4, :cond_1

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->icons:Ljava/util/Map;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    :cond_1
    if-nez v4, :cond_3

    const-string v0, "hidden"

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->kind:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 142
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "games/pokemon_odyssey/items/hidden_item.png"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 143
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 144
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_2

    .line 142
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v2

    .line 146
    :cond_3
    :goto_2
    nop

    .line 147
    move v0, v5

    move v1, v0

    :goto_3
    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xac

    if-ge v0, v6, :cond_4

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->widths:[B

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->characters:Lorg/json/JSONObject;

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->name:Ljava/lang/String;

    add-int/lit8 v10, v0, 0x1

    invoke-virtual {v9, v0, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    aget-byte v0, v6, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v1, v0

    move v0, v10

    goto :goto_3

    .line 148
    :cond_4
    add-int/lit8 v1, v1, 0x36

    const/16 v0, 0x4e

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v1, 0x28

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 149
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 150
    const v8, -0x888889

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v11, 0x42240000    # 41.0f

    const/high16 v12, 0x42140000    # 37.0f

    const/high16 v9, 0x42200000    # 40.0f

    const/high16 v10, 0x40400000    # 3.0f

    move-object v8, v1

    move-object v13, v6

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 151
    if-eqz v4, :cond_5

    new-instance v8, Landroid/graphics/Rect;

    const/4 v9, 0x4

    const/16 v10, 0x24

    invoke-direct {v8, v9, v9, v10, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v9, 0x0

    invoke-virtual {v1, v4, v9, v8, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 152
    :cond_5
    const/16 v4, 0x100

    new-array v4, v4, [I

    .line 153
    const/16 v8, 0x32

    move v9, v5

    :goto_4
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->name:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_a

    .line 154
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->characters:Lorg/json/JSONObject;

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->name:Ljava/lang/String;

    add-int/lit8 v12, v9, 0x1

    invoke-virtual {v11, v9, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->widths:[B

    aget-byte v10, v10, v9

    and-int/lit16 v10, v10, 0xff

    .line 155
    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 156
    move v11, v5

    :goto_5
    const/16 v13, 0xe

    const/16 v14, 0x10

    if-ge v11, v13, :cond_9

    move v13, v5

    :goto_6
    if-ge v13, v14, :cond_8

    .line 157
    mul-int/lit8 v15, v9, 0x40

    div-int/lit8 v16, v11, 0x8

    const/4 v5, 0x2

    mul-int/lit8 v16, v16, 0x2

    div-int/lit8 v17, v13, 0x8

    add-int v16, v16, v17

    mul-int/lit8 v16, v16, 0x10

    add-int v15, v15, v16

    and-int/lit8 v16, v11, 0x7

    mul-int/lit8 v16, v16, 0x2

    add-int v15, v15, v16

    .line 158
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->font:[B

    aget-byte v7, v7, v15

    and-int/lit16 v7, v7, 0xff

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->font:[B

    const/4 v5, 0x1

    add-int/2addr v15, v5

    aget-byte v14, v14, v15

    and-int/lit16 v14, v14, 0xff

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v7, v14

    .line 159
    and-int/lit8 v14, v13, 0x7

    rsub-int/lit8 v14, v14, 0x7

    const/4 v15, 0x2

    mul-int/2addr v14, v15

    shr-int/2addr v7, v14

    and-int/lit8 v7, v7, 0x3

    .line 160
    mul-int/lit8 v14, v11, 0x10

    add-int/2addr v14, v13

    if-ne v7, v5, :cond_6

    const/4 v5, -0x1

    goto :goto_7

    :cond_6
    const/4 v5, 0x2

    if-ne v7, v5, :cond_7

    const v5, -0xcfcfd0

    goto :goto_7

    :cond_7
    const/4 v5, 0x0

    :goto_7
    aput v5, v4, v14

    .line 156
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x0

    const/16 v7, 0xac

    const/16 v14, 0x10

    goto :goto_6

    :cond_8
    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x0

    const/16 v7, 0xac

    goto :goto_5

    .line 162
    :cond_9
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v7, 0x10

    invoke-static {v4, v7, v7, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 163
    int-to-float v7, v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v1, v5, v7, v9, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    add-int/2addr v8, v10

    .line 153
    move v9, v12

    const/4 v5, 0x0

    const/16 v7, 0xac

    goto/16 :goto_4

    .line 165
    :cond_a
    return-object v0
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 10

    .line 94
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 96
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_4

    .line 97
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    .line 98
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->targets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    .line 99
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->x:F

    sub-float v6, v3, v6

    float-to-double v6, v6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->y:F

    sub-float v8, p1, v8

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 100
    iget v7, v4, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->radius:F

    cmpg-float v7, v6, v7

    if-gtz v7, :cond_1

    cmpg-float v7, v6, v2

    if-gez v7, :cond_1

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    move v2, v6

    .line 101
    :cond_1
    goto :goto_0

    .line 102
    :cond_2
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->downX:F

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->downY:F

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->moved:Z

    .line 103
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    if-eqz p0, :cond_3

    move v1, v5

    :cond_3
    return v1

    .line 105
    :cond_4
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    if-nez v6, :cond_5

    return v1

    .line 106
    :cond_5
    const/4 v1, 0x2

    if-ne v2, v1, :cond_7

    .line 107
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->downX:F

    sub-float/2addr v3, v1

    float-to-double v1, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->downY:F

    sub-float/2addr p1, v3

    float-to-double v3, p1

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p0

    int-to-double p0, p0

    cmpl-double p0, v1, p0

    if-lez p0, :cond_6

    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->moved:Z

    .line 108
    :cond_6
    return v5

    .line 110
    :cond_7
    if-ne v2, v5, :cond_9

    .line 111
    iget-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->moved:Z

    if-nez p1, :cond_8

    .line 112
    const-wide/16 v1, 0x9c4

    :try_start_0
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->label(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    add-long/2addr v6, v1

    iput-wide v6, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->expires:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    goto :goto_1

    :catch_0
    move-exception p1

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    const-string v3, "OdysseyMapItemPreview"

    const-string v6, "Item label unavailable"

    invoke-static {v3, v6, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 114
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0, v1, v2}, Landroid/view/View;->postInvalidateDelayed(J)V

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 116
    :cond_8
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    return v5

    .line 118
    :cond_9
    const/4 p0, 0x3

    if-eq v2, p0, :cond_b

    const/4 p0, 0x5

    if-ne v2, p0, :cond_a

    goto :goto_2

    .line 119
    :cond_a
    return v5

    .line 118
    :cond_b
    :goto_2
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    return v5
.end method

.method public static update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/util/List;FFF)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "*>;FFF)V"
        }
    .end annotation

    .line 58
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;

    .line 59
    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$1;)V

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    :cond_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->targets:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 61
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 62
    if-nez p2, :cond_1

    return-void

    .line 63
    :cond_1
    const-string v2, "show_pickup_items"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->enabled(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    const-string v3, "show_hidden_items"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->enabled(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    .line 64
    const/high16 v4, 0x41800000    # 16.0f

    mul-float v4, v4, p5

    .line 65
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v0, v5

    const v5, 0x3fb33333    # 1.4f

    mul-float/2addr v5, v4

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 66
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_2
    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 68
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    .line 69
    const-string v7, "getKind"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v7, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Ljava/lang/String;

    .line 70
    if-eqz v2, :cond_3

    const-string v7, "pickup"

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    :cond_3
    if-eqz v3, :cond_2

    const-string v7, "hidden"

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_0

    .line 71
    :cond_4
    const-string v7, "getX"

    new-array v9, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v7, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    int-to-float v7, v7

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v7, v9

    mul-float/2addr v7, v4

    add-float v7, p3, v7

    .line 72
    const-string v10, "getY"

    new-array v11, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    new-array v11, v8, [Ljava/lang/Object;

    invoke-virtual {v10, v0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v9

    mul-float/2addr v10, v4

    add-float v9, p4, v10

    .line 73
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    float-to-int v11, v7

    float-to-int v14, v9

    invoke-virtual {v10, v11, v14}, Landroid/graphics/Rect;->contains(II)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_0

    .line 74
    :cond_5
    const-string v10, "getName"

    new-array v11, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    new-array v11, v8, [Ljava/lang/Object;

    invoke-virtual {v10, v0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 75
    const-string v11, "getItemId"

    new-array v14, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v11, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v8, v8, [Ljava/lang/Object;

    invoke-virtual {v6, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 76
    if-eqz v10, :cond_6

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "????"

    invoke-virtual {v10, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    :cond_6
    const-string v10, "Item"

    .line 77
    :cond_7
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->targets:Ljava/util/List;

    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    move-object v6, v15

    move v8, v9

    move v9, v5

    move v10, v0

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;-><init>(FFFILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    goto :goto_1

    .line 78
    :catch_0
    move-exception v0

    .line 81
    :goto_1
    goto/16 :goto_0

    .line 82
    :cond_8
    return-void
.end method
