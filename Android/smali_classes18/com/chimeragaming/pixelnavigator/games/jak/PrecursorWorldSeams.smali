.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSeams;
.super Ljava/lang/Object;
.source "PrecursorWorldSeams.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static entries(Ljava/util/List;Lorg/json/JSONArray;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;",
            "Lorg/json/JSONArray;",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 16
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 17
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 19
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 20
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 21
    move-object/from16 v4, p1

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 22
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 23
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v14, v7

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 24
    if-nez v14, :cond_1

    move-object/from16 v7, p2

    goto/16 :goto_4

    .line 26
    :cond_1
    const-string v7, "worldToPixel"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 27
    const-string v7, "pixelsPerX"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v15, v7

    .line 28
    const-string v7, "pixelsPerZ"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v5, v7

    .line 29
    move-object/from16 v13, p3

    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 30
    if-eqz v9, :cond_3

    .line 32
    const-string v7, "beach"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const-string v7, "village1"

    :cond_2
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 33
    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSeams;->sharesCoordinates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 34
    move-object v7, v14

    move-object v8, v6

    move v10, v15

    move v11, v5

    move-object/from16 v12, p4

    invoke-static/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSeams;->entry(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Ljava/lang/String;Lorg/json/JSONArray;FFLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    :cond_3
    move-object/from16 v7, p2

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 38
    if-nez v12, :cond_4

    goto/16 :goto_4

    .line 39
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "--"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 40
    move v11, v2

    :goto_2
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v11, v8, :cond_8

    .line 41
    invoke-virtual {v12, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 42
    const-string v9, "name"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 43
    const-string v10, "rect"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 44
    if-eqz v10, :cond_7

    invoke-virtual {v9, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    move/from16 v16, v11

    move-object/from16 v17, v12

    goto :goto_3

    .line 45
    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 46
    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSeams;->sharesCoordinates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 47
    move-object v8, v14

    move/from16 v16, v11

    move v11, v15

    move-object/from16 v17, v12

    move v12, v5

    move-object/from16 v13, p4

    invoke-static/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSeams;->entry(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Ljava/lang/String;Lorg/json/JSONArray;FFLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 46
    :cond_6
    move/from16 v16, v11

    move-object/from16 v17, v12

    goto :goto_3

    .line 44
    :cond_7
    move/from16 v16, v11

    move-object/from16 v17, v12

    .line 40
    :goto_3
    add-int/lit8 v11, v16, 0x1

    move-object/from16 v13, p3

    move-object/from16 v12, v17

    goto :goto_2

    .line 20
    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 50
    :cond_9
    return-object v1
.end method

.method private static entry(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Ljava/lang/String;Lorg/json/JSONArray;FFLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 62
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    const/4 v6, 0x3

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    .line 63
    if-le v5, v3, :cond_0

    if-le v2, v4, :cond_0

    .line 64
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasX:F

    div-float v6, v6, p3

    .line 65
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasZ:F

    div-float v7, v7, p4

    .line 66
    new-instance v20, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "seam:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, p5

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, ".png"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    int-to-float v3, v3

    mul-float v8, v3, v6

    add-float v12, v1, v8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    int-to-float v4, v4

    mul-float v8, v4, v7

    add-float v13, v1, v8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    int-to-float v5, v5

    mul-float/2addr v5, v6

    add-float v14, v1, v5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    int-to-float v2, v2

    mul-float/2addr v2, v7

    add-float v15, v1, v2

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    div-float v3, v3, p3

    add-float v16, v1, v3

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    div-float v4, v4, p4

    add-float v17, v1, v4

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasX:F

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasZ:F

    const-string v10, ""

    move-object/from16 v8, v20

    move/from16 v18, v1

    move/from16 v19, v0

    invoke-direct/range {v8 .. v19}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFFFFFFF)V

    return-object v20

    .line 63
    :cond_0
    new-instance v0, Lorg/json/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid world seam bounds for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static sharesCoordinates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)Z
    .locals 4

    .line 54
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 56
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    sub-float/2addr v1, v2

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    sub-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    sub-float/2addr v1, p0

    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget p0, p0, Landroid/graphics/RectF;->top:F

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    sub-float/2addr p0, p1

    sub-float/2addr v1, p0

    .line 57
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v2

    if-gez p0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 56
    :goto_0
    return v0
.end method
