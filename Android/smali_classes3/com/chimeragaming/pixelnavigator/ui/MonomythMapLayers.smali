.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;
.super Ljava/lang/Object;
.source "MonomythMapLayers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;
    }
.end annotation


# static fields
.field private static final MAPS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;",
            ">;"
        }
    .end annotation
.end field

.field private static final PRIORITY:[I

.field private static final ROOT:Ljava/lang/String; = "games/pokemon_monomyth/"

.field private static catalog:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    .line 26
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->PRIORITY:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x2
        0x2
        0x2
        0x2
        0x1
        0x2
        0x1
        0x2
        0x1
        0x2
        0x1
        0x2
        0x1
        0x0
        0x0
        0x2
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([BI)I
    .locals 0

    .line 22
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->word([BI)I

    move-result p0

    return p0
.end method

.method private static bytes(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pokemon_monomyth/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 33
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    .line 34
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    add-int/2addr v2, v1

    if-gt v2, p2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native map asset exceeds bound"

    invoke-direct {p2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 35
    :cond_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 35
    :cond_2
    return-object p2

    .line 32
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1

    .line 31
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid native map asset path"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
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

.method private static number(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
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

.method public static occlude(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V
    .locals 19

    .line 57
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    if-eqz v1, :cond_12

    if-eqz v2, :cond_12

    if-eqz v3, :cond_12

    const/4 v4, 0x0

    cmpg-float v4, p7, v4

    if-gtz v4, :cond_0

    goto/16 :goto_a

    .line 58
    :cond_0
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    monitor-enter v4

    :try_start_0
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    invoke-virtual {v5, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v5, :cond_1

    return-void

    .line 59
    :cond_1
    nop

    .line 61
    const/4 v4, -0x1

    :try_start_1
    const-string v6, "location"

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 62
    if-eqz v0, :cond_f

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->key:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getMapGroup"

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "getMapNumber"

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_7

    .line 63
    :cond_2
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->priority(Ljava/lang/Object;)I

    move-result v0

    .line 64
    const/high16 v6, 0x41800000    # 16.0f

    if-gez v0, :cond_3

    .line 65
    iget v0, v3, Landroid/graphics/RectF;->left:F

    iget v7, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v0, v7

    sub-float v0, v0, p5

    div-float v0, v0, p7

    div-float/2addr v0, v6

    sub-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 66
    iget v7, v3, Landroid/graphics/RectF;->bottom:F

    sub-float v7, v7, p6

    div-float v7, v7, p7

    div-float/2addr v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 67
    sget-object v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->PRIORITY:[I

    invoke-virtual {v5, v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->cell(II)I

    move-result v0

    ushr-int/lit8 v0, v0, 0xc

    and-int/lit8 v0, v0, 0xf

    aget v0, v8, v0

    .line 69
    :cond_3
    const/4 v7, 0x1

    if-gt v0, v7, :cond_4

    .line 87
    nop

    .line 69
    return-void

    .line 70
    :cond_4
    iget v8, v3, Landroid/graphics/RectF;->left:F

    sub-float v8, v8, p5

    div-float v8, v8, p7

    div-float/2addr v8, v6

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v8, v8

    const/4 v9, 0x0

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 71
    iget v10, v3, Landroid/graphics/RectF;->top:F

    sub-float v10, v10, p6

    div-float v10, v10, p7

    div-float/2addr v10, v6

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v10, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 72
    iget v11, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->width:I

    sub-int/2addr v11, v7

    iget v12, v3, Landroid/graphics/RectF;->right:F

    sub-float v12, v12, p5

    div-float v12, v12, p7

    div-float/2addr v12, v6

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v12, v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 73
    iget v12, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->height:I

    sub-int/2addr v12, v7

    iget v13, v3, Landroid/graphics/RectF;->bottom:F

    sub-float v13, v13, p6

    div-float v13, v13, p7

    div-float/2addr v13, v6

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->floor(D)D

    move-result-wide v13

    double-to-int v6, v13

    invoke-static {v12, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 74
    if-gt v8, v11, :cond_e

    if-le v10, v6, :cond_5

    goto/16 :goto_6

    .line 75
    :cond_5
    nop

    .line 76
    move v12, v10

    :goto_0
    const/4 v13, 0x2

    if-gt v12, v6, :cond_9

    if-nez v9, :cond_9

    move v14, v8

    :goto_1
    if-gt v14, v11, :cond_8

    invoke-virtual {v5, v14, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->cell(II)I

    move-result v15

    and-int/lit16 v15, v15, 0x3ff

    invoke-virtual {v5, v15, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->hasInk(II)Z

    move-result v16

    if-nez v16, :cond_7

    if-le v0, v13, :cond_6

    invoke-virtual {v5, v15, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->hasInk(II)Z

    move-result v15

    if-eqz v15, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_7
    :goto_2
    move v9, v7

    :cond_8
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 77
    :cond_9
    if-nez v9, :cond_a

    .line 87
    nop

    .line 77
    return-void

    .line 78
    :cond_a
    const/4 v9, 0x0

    invoke-virtual {v1, v3, v9}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v4

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 79
    nop

    :goto_3
    if-gt v10, v6, :cond_d

    move v12, v8

    :goto_4
    if-gt v12, v11, :cond_c

    .line 80
    invoke-virtual {v5, v12, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->cell(II)I

    move-result v14

    and-int/lit16 v14, v14, 0x3ff

    .line 81
    new-instance v15, Landroid/graphics/RectF;

    mul-int/lit8 v9, v12, 0x10

    int-to-float v9, v9

    mul-float v9, v9, p7

    add-float v9, p5, v9

    mul-int/lit8 v7, v10, 0x10

    int-to-float v7, v7

    mul-float v7, v7, p7

    add-float v7, p6, v7

    add-int/lit8 v12, v12, 0x1

    mul-int/lit8 v13, v12, 0x10

    int-to-float v13, v13

    mul-float v13, v13, p7

    add-float v13, p5, v13

    add-int/lit8 v17, v10, 0x1

    move/from16 v18, v6

    mul-int/lit8 v6, v17, 0x10

    int-to-float v6, v6

    mul-float v6, v6, p7

    add-float v6, p6, v6

    invoke-direct {v15, v9, v7, v13, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 82
    const/4 v6, 0x2

    if-le v0, v6, :cond_b

    const/4 v6, 0x1

    invoke-virtual {v5, v14, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->layer(II)Landroid/graphics/Bitmap;

    move-result-object v7

    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->paint:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v1, v7, v13, v15, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_5

    :cond_b
    const/4 v6, 0x1

    .line 83
    :goto_5
    const/4 v7, 0x2

    invoke-virtual {v5, v14, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->layer(II)Landroid/graphics/Bitmap;

    move-result-object v9

    iget-object v13, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->paint:Landroid/graphics/Paint;

    const/4 v14, 0x0

    invoke-virtual {v1, v9, v14, v15, v13}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 79
    move v13, v7

    const/4 v9, 0x0

    move v7, v6

    move/from16 v6, v18

    goto :goto_4

    :cond_c
    move/from16 v18, v6

    move v6, v7

    move v7, v13

    add-int/lit8 v10, v10, 0x1

    const/4 v9, 0x0

    move v7, v6

    move/from16 v6, v18

    goto :goto_3

    .line 85
    :cond_d
    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->mask:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    if-ltz v4, :cond_10

    goto :goto_8

    :cond_e
    :goto_6
    nop

    .line 74
    return-void

    .line 87
    :cond_f
    :goto_7
    nop

    .line 62
    return-void

    .line 87
    :catchall_0
    move-exception v0

    goto :goto_9

    .line 86
    :catch_0
    move-exception v0

    :try_start_2
    const-string v2, "MonomythMap"

    const-string v3, "Native foreground unavailable"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    if-ltz v4, :cond_10

    :goto_8
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 88
    :cond_10
    return-void

    .line 87
    :goto_9
    if-ltz v4, :cond_11

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_11
    throw v0

    .line 58
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 57
    :cond_12
    :goto_a
    return-void
.end method

.method public static prepare(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 12

    .line 40
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 42
    :cond_0
    :try_start_0
    const-string v0, "config"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 43
    const-string v1, "pokemon_monomyth"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getGameId"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 44
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMapGroup"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "getMapNumber"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 45
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->key:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    monitor-exit p1

    return-void

    :cond_2
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 46
    :try_start_2
    move-object p1, p0

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 47
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;

    monitor-enter v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->catalog:Lorg/json/JSONObject;

    if-nez v1, :cond_3

    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "native/catalog.json"

    const/high16 v5, 0x200000

    invoke-static {p1, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->bytes(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v3

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->catalog:Lorg/json/JSONObject;

    :cond_3
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->catalog:Lorg/json/JSONObject;

    const-string v2, "maps"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 48
    :try_start_4
    const-string v0, "width"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v0, "height"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 49
    const-string v0, "tileset"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v2, 0xea00

    invoke-static {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->bytes(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v9

    const-string v0, "cells"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    mul-int v3, v7, v8

    mul-int/lit8 v3, v3, 0x2

    invoke-static {p1, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->bytes(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v10

    .line 50
    array-length p1, v9

    if-ne p1, v2, :cond_6

    array-length p1, v10

    if-eq p1, v3, :cond_4

    goto :goto_1

    .line 51
    :cond_4
    const/4 p1, 0x4

    new-array v11, p1, [I

    const-string v0, "border"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    :goto_0
    if-ge v4, p1, :cond_5

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v1

    aput v1, v11, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 52
    :cond_5
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;

    move-object v5, p1

    invoke-direct/range {v5 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;-><init>(Ljava/lang/String;II[B[B[I)V

    .line 53
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    monitor-enter v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 50
    :cond_6
    :goto_1
    return-void

    .line 47
    :catchall_1
    move-exception p1

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 45
    :catchall_2
    move-exception v0

    :try_start_9
    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    .line 54
    :catch_0
    move-exception p1

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    monitor-enter p1

    :try_start_b
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->MAPS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p1

    :goto_2
    nop

    .line 55
    return-void

    .line 54
    :catchall_3
    move-exception p0

    monitor-exit p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    throw p0

    .line 40
    :cond_7
    :goto_3
    return-void
.end method

.method private static word([BI)I
    .locals 1

    .line 89
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method
