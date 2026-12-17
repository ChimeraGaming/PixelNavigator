.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;
.super Ljava/lang/Object;
.source "Bof4WorldMap.java"


# static fields
.field private static data:Lorg/json/JSONObject;

.field private static terrain:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static coordinate(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 3

    .line 21
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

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
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 p0, -0x1

    return p0
.end method

.method private static declared-synchronized data(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 5

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;

    monitor-enter v0

    .line 12
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->data:Lorg/json/JSONObject;

    if-eqz v1, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->data:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    monitor-exit v0

    return-object p0

    .line 13
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "games/breath_of_fire_iv/world/routes.json"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 14
    :try_start_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 15
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 16
    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->data:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 17
    if-eqz p0, :cond_3

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    .line 13
    :catchall_0
    move-exception v1

    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_5
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 17
    :catch_0
    move-exception p0

    .line 18
    :cond_3
    :goto_2
    :try_start_6
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->data:Lorg/json/JSONObject;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit v0

    return-object p0

    .line 11
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static draw(Landroid/graphics/Canvas;Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;F)V
    .locals 28

    .line 27
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->data(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    .line 28
    const/high16 v7, 0x41900000    # 18.0f

    mul-float/2addr v7, v6

    const/high16 v8, 0x42400000    # 48.0f

    mul-float/2addr v8, v6

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v9, v7

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x41a00000    # 20.0f

    mul-float/2addr v11, v6

    sub-float/2addr v10, v11

    .line 29
    const/4 v11, -0x1

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v12, 0x41700000    # 15.0f

    mul-float/2addr v12, v6

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v12, 0x41d80000    # 27.0f

    mul-float/2addr v12, v6

    const-string v13, "WORLD MAP"

    invoke-virtual {v0, v13, v7, v12, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 30
    if-eqz v3, :cond_d

    cmpg-float v13, v9, v7

    if-lez v13, :cond_d

    cmpg-float v13, v10, v8

    if-gtz v13, :cond_0

    goto/16 :goto_6

    .line 31
    :cond_0
    const-string v13, "X"

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->coordinate(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v13

    const-string v14, "Y"

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->coordinate(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    .line 32
    const-string v14, "world/terrain.png"

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->image(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v14

    .line 33
    if-nez v14, :cond_1

    return-void

    .line 34
    :cond_1
    :try_start_0
    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->terrain:Lorg/json/JSONObject;

    if-nez v15, :cond_2

    const-string v15, "world/terrain.json"

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->terrain:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :cond_2
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->terrain:Lorg/json/JSONObject;

    const-string v15, "renderScale"

    move/from16 v16, v6

    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    double-to-float v1, v5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->terrain:Lorg/json/JSONObject;

    const-string v6, "margin"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    double-to-float v5, v5

    .line 36
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->terrain:Lorg/json/JSONObject;

    const-string v15, "projectedMinX"

    move/from16 v17, v12

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v11

    double-to-float v6, v11

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->terrain:Lorg/json/JSONObject;

    const-string v12, "projectedMinY"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v11

    double-to-float v11, v11

    .line 37
    div-float/2addr v5, v1

    sub-float/2addr v6, v5

    const/high16 v12, 0x41000000    # 8.0f

    div-float/2addr v6, v12

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v15, v1

    div-float/2addr v15, v12

    add-float/2addr v15, v6

    .line 38
    sub-float/2addr v11, v5

    div-float/2addr v11, v12

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    div-float/2addr v5, v12

    add-float/2addr v5, v11

    .line 39
    sub-float v1, v9, v7

    sub-float/2addr v15, v6

    div-float v12, v1, v15

    sub-float v18, v10, v8

    sub-float/2addr v5, v11

    move/from16 p2, v1

    div-float v1, v18, v5

    invoke-static {v12, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v1, v1, p4

    .line 40
    add-float v12, v7, v9

    const/high16 v18, 0x40000000    # 2.0f

    div-float v12, v12, v18

    move-object/from16 v19, v3

    int-to-float v3, v13

    sub-float/2addr v3, v6

    mul-float/2addr v3, v1

    sub-float/2addr v12, v3

    mul-float/2addr v15, v1

    invoke-static {v12, v15, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->offset(FFFF)F

    move-result v12

    add-float v20, v8, v10

    div-float v20, v20, v18

    move/from16 v21, v3

    int-to-float v3, v2

    sub-float/2addr v3, v11

    mul-float/2addr v3, v1

    move/from16 v22, v2

    sub-float v2, v20, v3

    mul-float/2addr v5, v1

    invoke-static {v2, v5, v8, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->offset(FFFF)F

    move-result v2

    .line 41
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v0, v7, v8, v9, v10}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 42
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    new-instance v8, Landroid/graphics/RectF;

    add-float/2addr v15, v12

    add-float/2addr v5, v2

    invoke-direct {v8, v12, v2, v15, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    invoke-virtual {v0, v14, v5, v8, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 44
    const-string v8, "routes"

    move-object/from16 v10, v19

    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v14, "nodes"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 45
    const/16 v14, 0x57

    const/16 v15, 0x4d

    const/16 v5, 0x40

    invoke-static {v5, v14, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v5, v16, v18

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 46
    if-eqz v8, :cond_5

    move v14, v7

    :goto_0
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_5

    .line 47
    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v15

    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 48
    move-object/from16 v20, v8

    const/4 v8, 0x0

    :goto_1
    move/from16 v23, v9

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_4

    invoke-virtual {v15, v8}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v9

    move/from16 v18, v5

    move-object/from16 v24, v15

    const/4 v15, 0x0

    invoke-virtual {v9, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float/2addr v5, v12

    const/4 v15, 0x1

    invoke-virtual {v9, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v9, v11

    mul-float/2addr v9, v1

    add-float/2addr v9, v2

    if-nez v8, :cond_3

    invoke-virtual {v7, v5, v9}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    :cond_3
    invoke-virtual {v7, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v8, v8, 0x1

    move/from16 v5, v18

    move/from16 v9, v23

    move-object/from16 v15, v24

    goto :goto_1

    .line 49
    :cond_4
    move/from16 v18, v5

    const/4 v15, 0x1

    invoke-virtual {v0, v7, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 46
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v8, v20

    move/from16 v9, v23

    const/4 v7, 0x0

    goto :goto_0

    :cond_5
    move/from16 v18, v5

    move/from16 v23, v9

    .line 51
    nop

    .line 52
    const-string v5, "name"

    const-wide v8, 0x7fefffffffffffffL    # Double.MAX_VALUE

    if-eqz v10, :cond_9

    move-wide v14, v8

    const/4 v8, 0x0

    const/16 v19, 0x0

    :goto_3
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_8

    .line 53
    invoke-virtual {v10, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v7, "x"

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    move-object/from16 v20, v10

    const-string v10, "y"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    move/from16 v24, v3

    sub-int v3, v13, v7

    move/from16 v25, v8

    move-object/from16 v26, v9

    int-to-double v8, v3

    sub-int v3, v22, v10

    move-object/from16 v27, v4

    int-to-double v3, v3

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpg-double v8, v3, v14

    if-gez v8, :cond_6

    move-wide v14, v3

    move-object/from16 v19, v26

    .line 54
    :cond_6
    int-to-float v3, v7

    sub-float/2addr v3, v6

    mul-float/2addr v3, v1

    add-float/2addr v3, v12

    int-to-float v4, v10

    sub-float/2addr v4, v11

    mul-float/2addr v4, v1

    add-float/2addr v4, v2

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v10, v27

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v7, 0xac

    const/16 v8, 0x6d

    const/16 v9, 0xcb

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x40400000    # 3.0f

    mul-float v8, v16, v7

    invoke-virtual {v0, v3, v4, v8, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 55
    move-object/from16 v7, v26

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 56
    const v8, 0x3fe66666    # 1.8f

    cmpl-float v8, p4, v8

    if-ltz v8, :cond_7

    const-string v8, "Crossroads"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    const/high16 v8, 0x41200000    # 10.0f

    mul-float v8, v8, v16

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v8, -0x1

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v8, 0x40c00000    # 6.0f

    mul-float v8, v8, v16

    add-float/2addr v3, v8

    const/high16 v8, 0x40a00000    # 5.0f

    mul-float v8, v8, v16

    sub-float/2addr v4, v8

    invoke-virtual {v0, v7, v3, v4, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 52
    :cond_7
    add-int/lit8 v8, v25, 0x1

    move-object v4, v10

    move-object/from16 v10, v20

    move/from16 v3, v24

    goto/16 :goto_3

    :cond_8
    move/from16 v24, v3

    move-object v10, v4

    move-wide v8, v14

    move-object/from16 v1, v19

    goto :goto_4

    :cond_9
    move/from16 v24, v3

    move-object v10, v4

    const/4 v1, 0x0

    .line 58
    :goto_4
    if-ltz v13, :cond_a

    if-ltz v22, :cond_a

    .line 59
    add-float v12, v12, v21

    add-float v2, v2, v24

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move/from16 v6, v18

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v3, 0xdd

    const/16 v4, 0xef

    const/16 v6, 0x42

    invoke-static {v6, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v6, v16, v3

    invoke-virtual {v0, v12, v2, v6, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v6, v16, v3

    invoke-virtual {v0, v12, v2, v6, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 61
    :cond_a
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->restore()V

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x41400000    # 12.0f

    mul-float v6, v16, v2

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v2, -0x1

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    if-eqz v1, :cond_b

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpg-double v2, v8, v2

    if-gez v2, :cond_b

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_b
    const-string v1, "Travelling"

    .line 63
    :goto_5
    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  X "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  Y "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v22

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x3f266666    # 0.65f

    mul-float v2, v2, p2

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpl-float v3, v3, v2

    if-lez v3, :cond_c

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    mul-float/2addr v3, v2

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v3, v2

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_c
    move/from16 v6, v17

    move/from16 v9, v23

    invoke-virtual {v0, v1, v9, v6, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 64
    return-void

    .line 34
    :catch_0
    move-exception v0

    return-void

    .line 30
    :cond_d
    :goto_6
    return-void
.end method

.method private static offset(FFFF)F
    .locals 1

    .line 24
    sub-float v0, p3, p2

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    add-float/2addr p2, p3

    sub-float/2addr p2, p1

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr p2, p0

    goto :goto_0

    :cond_0
    sub-float/2addr p3, p1

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    :goto_0
    return p2
.end method
