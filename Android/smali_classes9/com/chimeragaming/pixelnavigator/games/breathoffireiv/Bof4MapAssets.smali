.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;
.super Ljava/lang/Object;
.source "Bof4MapAssets.java"


# static fields
.field private static final ASSETS:Ljava/lang/String; = "com.chimeragaming.pixelnavigator.assets."

.field private static arenaCatalog:Lorg/json/JSONObject;

.field private static final arenaCrops:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile arenaSignature:Ljava/lang/String;

.field private static final images:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 13
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/4 v3, 0x4

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->images:Ljava/util/Map;

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCrops:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized arena(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 7

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;

    monitor-enter v0

    .line 46
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaSignature:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return-object v2

    .line 48
    :cond_0
    :try_start_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCatalog:Lorg/json/JSONObject;

    if-nez v1, :cond_1

    const-string v1, "battle/catalog.json"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCatalog:Lorg/json/JSONObject;

    .line 49
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCatalog:Lorg/json/JSONObject;

    const-string v3, "arenas"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 50
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaSignature:Ljava/lang/String;

    const-string v6, "signature"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v1, "file"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->image(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    :catch_0
    move-exception p0

    :cond_3
    nop

    .line 52
    monitor-exit v0

    return-object v2

    .line 45
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized arenaCrop(Landroid/graphics/Bitmap;F)Landroid/graphics/Rect;
    .locals 25

    const-class v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;

    monitor-enter v1

    .line 56
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getGenerationId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 57
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCrops:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    monitor-exit v1

    return-object v2

    .line 58
    :cond_0
    const/4 v2, 0x2

    :try_start_1
    new-array v2, v2, [I

    const/4 v3, 0x1

    const/16 v4, 0x81

    aput v4, v2, v3

    const/4 v5, 0x0

    aput v4, v2, v5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    .line 59
    move v4, v5

    :goto_0
    const/16 v6, 0x80

    if-ge v4, v6, :cond_3

    move v7, v5

    :goto_1
    if-ge v7, v6, :cond_2

    .line 60
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    sub-int/2addr v8, v3

    int-to-float v9, v7

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v9, v11

    int-to-float v11, v6

    div-float/2addr v9, v11

    float-to-int v9, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    sub-int/2addr v9, v3

    int-to-float v12, v4

    add-float/2addr v12, v10

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v12, v10

    div-float/2addr v12, v11

    float-to-int v10, v12

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    move-object/from16 v10, p0

    invoke-virtual {v10, v8, v9}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v8

    .line 62
    add-int/lit8 v9, v4, 0x1

    aget-object v11, v2, v9

    add-int/lit8 v12, v7, 0x1

    aget-object v13, v2, v4

    aget v13, v13, v12

    aget-object v9, v2, v9

    aget v9, v9, v7

    add-int/2addr v13, v9

    aget-object v9, v2, v4

    aget v7, v9, v7

    sub-int/2addr v13, v7

    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v7

    const/16 v9, 0xf0

    if-lt v7, v9, :cond_1

    const v7, 0xffffff

    and-int/2addr v7, v8

    if-eqz v7, :cond_1

    move v7, v3

    goto :goto_2

    :cond_1
    move v7, v5

    :goto_2
    add-int/2addr v13, v7

    aput v13, v11, v12

    .line 59
    move v7, v12

    goto :goto_1

    :cond_2
    move-object/from16 v10, p0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 64
    :cond_3
    move-object/from16 v10, p0

    .line 65
    const/4 v3, 0x0

    const-wide v7, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move v4, v6

    :goto_3
    const/4 v9, 0x4

    if-lt v4, v9, :cond_a

    if-nez v3, :cond_a

    .line 66
    int-to-float v11, v4

    mul-float v11, v11, p1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v11, v12

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    if-lt v11, v9, :cond_9

    if-le v11, v6, :cond_4

    move-object/from16 v21, v2

    move v9, v6

    goto/16 :goto_8

    .line 67
    :cond_4
    move v9, v5

    :goto_4
    add-int v12, v9, v4

    if-gt v12, v6, :cond_8

    move v13, v5

    :goto_5
    add-int v14, v13, v11

    if-gt v14, v6, :cond_7

    .line 68
    aget-object v15, v2, v12

    aget v15, v15, v14

    aget-object v16, v2, v9

    aget v16, v16, v14

    sub-int v15, v15, v16

    aget-object v16, v2, v12

    aget v16, v16, v13

    sub-int v15, v15, v16

    aget-object v16, v2, v9

    aget v16, v16, v13

    add-int v15, v15, v16

    .line 69
    mul-int v5, v11, v4

    if-eq v15, v5, :cond_5

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move-wide/from16 v17, v7

    move v15, v9

    move/from16 v20, v11

    move v9, v6

    goto/16 :goto_6

    .line 70
    :cond_5
    move-wide/from16 v17, v7

    int-to-double v6, v13

    move-wide/from16 v19, v6

    int-to-double v5, v11

    move v15, v9

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v8

    add-double v19, v19, v5

    const/16 v5, 0x80

    int-to-double v6, v5

    div-double/2addr v6, v8

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    sub-double v2, v19, v6

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    move-wide/from16 v23, v6

    int-to-double v5, v15

    move/from16 v20, v11

    int-to-double v10, v4

    div-double/2addr v10, v8

    add-double/2addr v5, v10

    sub-double v5, v5, v23

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    add-double/2addr v2, v5

    .line 71
    cmpg-double v5, v2, v17

    if-gez v5, :cond_6

    new-instance v5, Landroid/graphics/Rect;

    add-int/lit8 v6, v13, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    mul-int/2addr v6, v7

    int-to-float v6, v6

    const/16 v9, 0x80

    int-to-float v7, v9

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/lit8 v8, v15, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    mul-int/2addr v8, v10

    int-to-float v8, v8

    div-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    add-int/lit8 v14, v14, -0x1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    mul-int/2addr v14, v10

    int-to-float v10, v14

    div-float/2addr v10, v7

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    add-int/lit8 v11, v12, -0x1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    mul-int/2addr v11, v14

    int-to-float v11, v11

    div-float/2addr v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v5, v6, v8, v10, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    move-wide v7, v2

    move-object v3, v5

    goto :goto_7

    :cond_6
    const/16 v9, 0x80

    .line 67
    :goto_6
    move-wide/from16 v7, v17

    move-object/from16 v3, v22

    :goto_7
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v10, p0

    move v6, v9

    move v9, v15

    move/from16 v11, v20

    move-object/from16 v2, v21

    const/4 v5, 0x0

    goto/16 :goto_5

    :cond_7
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move-wide/from16 v17, v7

    move v15, v9

    move/from16 v20, v11

    move v9, v6

    add-int/lit8 v2, v15, 0x1

    move-object/from16 v10, p0

    const/4 v5, 0x0

    move v9, v2

    move-object/from16 v2, v21

    goto/16 :goto_4

    :cond_8
    move-object/from16 v21, v2

    move v9, v6

    goto :goto_8

    .line 66
    :cond_9
    move-object/from16 v21, v2

    move v9, v6

    .line 65
    :goto_8
    add-int/lit8 v4, v4, -0x1

    move-object/from16 v10, p0

    move v6, v9

    move-object/from16 v2, v21

    const/4 v5, 0x0

    goto/16 :goto_3

    .line 74
    :cond_a
    if-nez v3, :cond_b

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v3, v5, v5, v2, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 75
    :cond_b
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCrops:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/16 v4, 0x8

    if-le v2, v4, :cond_c

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCrops:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    :cond_c
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCrops:Ljava/util/Map;

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    return-object v3

    .line 55
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static clearArena()V
    .locals 1

    .line 54
    const/4 v0, 0x0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaSignature:Ljava/lang/String;

    return-void
.end method

.method public static declared-synchronized image(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->images:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 34
    :cond_0
    :try_start_1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->images:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_1
    if-eqz p0, :cond_3

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catch_0
    move-exception p0

    .line 35
    :cond_3
    :goto_1
    monitor-exit v0

    return-object v1

    .line 32
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 27
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 28
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 29
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 29
    :cond_1
    return-object v0

    .line 26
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

.method public static open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    const-string v0, "com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "com.chimeragaming.pixelnavigator.assets.GameAssetPackStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "com.chimeragaming.pixelnavigator.assets.GameAssetPack"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 22
    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "find"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "INSTANCE"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v6, "breath_of_fire_iv"

    filled-new-array {p0, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 23
    const-class v3, Landroid/content/Context;

    const-class v6, Ljava/lang/String;

    const-class v7, Ljava/lang/String;

    filled-new-array {v3, v2, v6, v7}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "open"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "maps/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/breath_of_fire_iv/maps/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, v0, v3, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/InputStream;

    return-object p0
.end method

.method public static updateArena([B[B)V
    .locals 6

    .line 38
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    array-length v1, p0

    const/16 v2, 0x1000

    if-ne v1, v2, :cond_3

    if-eqz p1, :cond_3

    array-length v1, p1

    const/16 v2, 0x400

    if-eq v1, v2, :cond_0

    goto :goto_3

    .line 40
    :cond_0
    :try_start_0
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/4 v1, 0x6

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    aget v5, v2, v4

    aput-byte v3, p0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 41
    :cond_1
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v1, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 42
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v1, p1

    :goto_1
    if-ge v3, v1, :cond_2

    aget-byte v2, p1, v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%02x"

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaSignature:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    goto :goto_2

    :catch_0
    move-exception p0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaSignature:Ljava/lang/String;

    .line 44
    :goto_2
    return-void

    .line 38
    :cond_3
    :goto_3
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaSignature:Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x101
        0x102
        0x103
        0x121
        0x122
        0x123
    .end array-data
.end method
