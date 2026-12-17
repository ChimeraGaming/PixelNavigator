.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;
.super Ljava/lang/Object;
.source "Bof2GbaItems.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;
    }
.end annotation


# static fields
.field private static final ASSET:Ljava/lang/String; = "games/breath_of_fire_ii_gba/items/catalog.json"


# instance fields
.field private final areas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;",
            ">;>;"
        }
    .end annotation
.end field

.field private final density:F

.field private final edge:Landroid/graphics/Paint;

.field private final fill:Landroid/graphics/Paint;

.field private final legend:Landroid/graphics/Paint;

.field private final number:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 24

    .line 29
    move-object/from16 v1, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->fill:Landroid/graphics/Paint;

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->edge:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->legend:Landroid/graphics/Paint;

    .line 30
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    .line 31
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 32
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/breath_of_fire_ii_gba/items/catalog.json"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    :try_start_1
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 34
    const/16 v0, 0x1000

    :try_start_2
    new-array v0, v0, [B

    .line 35
    :goto_0
    invoke-virtual {v5, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    const/4 v9, 0x0

    if-eq v7, v8, :cond_0

    invoke-virtual {v6, v0, v9, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 36
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v8, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 37
    const-string v7, "formatVersion"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-ne v7, v2, :cond_b

    .line 38
    const-string v7, "areas"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 39
    move v7, v9

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_9

    .line 40
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 41
    const-string v10, "areaId"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 42
    if-ltz v10, :cond_7

    const/16 v11, 0x300

    if-lt v10, v11, :cond_1

    move-object/from16 v23, v0

    goto/16 :goto_4

    .line 43
    :cond_1
    const-string v11, "pickups"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 44
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 45
    move v12, v9

    :goto_2
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_6

    .line 46
    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 47
    const-string v14, "xTile"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v15, "yTile"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 48
    const-string v9, "widthTiles"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v4, "heightTiles"

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 49
    const-string v2, "itemId"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    const-string v2, "flagIndex"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 50
    if-ltz v14, :cond_5

    if-ltz v15, :cond_5

    move-object/from16 v22, v8

    const/4 v8, 0x1

    if-lt v9, v8, :cond_4

    if-lt v4, v8, :cond_4

    if-ltz v19, :cond_4

    if-ltz v2, :cond_4

    const/16 v8, 0x100

    if-lt v2, v8, :cond_2

    move-object/from16 v23, v0

    goto :goto_3

    .line 51
    :cond_2
    const-string v8, "name"

    move-object/from16 v23, v0

    const-string v0, ""

    invoke-virtual {v13, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;

    int-to-float v13, v14

    int-to-float v9, v9

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v9, v14

    add-float/2addr v13, v9

    const/high16 v9, 0x41800000    # 16.0f

    mul-float v17, v13, v9

    int-to-float v13, v15

    int-to-float v4, v4

    div-float/2addr v4, v14

    add-float/2addr v13, v4

    mul-float v18, v13, v9

    .line 53
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v0, "Item"

    :cond_3
    move-object/from16 v21, v0

    move-object/from16 v16, v8

    move/from16 v20, v2

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;-><init>(FFIILjava/lang/String;)V

    .line 52
    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 50
    :cond_4
    move-object/from16 v23, v0

    goto :goto_3

    :cond_5
    move-object/from16 v23, v0

    move-object/from16 v22, v8

    .line 45
    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v8, v22

    move-object/from16 v0, v23

    const/4 v2, 0x1

    const/4 v9, 0x0

    goto/16 :goto_2

    .line 55
    :cond_6
    move-object/from16 v23, v0

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v11}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .line 42
    :cond_7
    move-object/from16 v23, v0

    .line 39
    :cond_8
    :goto_4
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v23

    const/4 v2, 0x1

    const/4 v9, 0x0

    goto/16 :goto_1

    .line 57
    :cond_9
    :try_start_3
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v5, :cond_a

    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 59
    :cond_a
    goto :goto_7

    .line 37
    :cond_b
    :try_start_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "BOF2 item catalog version"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 32
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_6
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_7
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v5, :cond_c

    :try_start_8
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object v4, v0

    :try_start_9
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_6
    throw v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 57
    :catch_0
    move-exception v0

    .line 58
    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 60
    :goto_7
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->areas:Ljava/util/Map;

    .line 61
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xd2

    const/16 v3, 0x42

    const/16 v4, 0xff

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->fill:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 63
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->edge:Landroid/graphics/Paint;

    const/16 v2, 0x1c

    const/16 v3, 0x15

    const/16 v5, 0x9

    invoke-static {v2, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 64
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->edge:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 65
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    invoke-static {v2, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 66
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 67
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 68
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 69
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->legend:Landroid/graphics/Paint;

    const/16 v2, 0xe5

    const/16 v3, 0x9b

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->legend:Landroid/graphics/Paint;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 71
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->legend:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 72
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->legend:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float/2addr v3, v2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    const/high16 v5, -0x1000000

    invoke-virtual {v0, v3, v2, v4, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 73
    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;I[BFFFFF)V
    .locals 16

    .line 77
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->areas:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 78
    if-eqz v1, :cond_6

    if-eqz v8, :cond_6

    array-length v2, v8

    const/16 v3, 0x20

    if-ge v2, v3, :cond_0

    goto/16 :goto_3

    .line 79
    :cond_0
    const/high16 v2, 0x41500000    # 13.0f

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float v9, v3, v2

    .line 80
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->edge:Landroid/graphics/Paint;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v3, v10

    const/high16 v4, 0x40a00000    # 5.0f

    div-float v4, v9, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 81
    nop

    .line 82
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 83
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;

    .line 84
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->flagIndex:I

    shr-int/lit8 v3, v3, 0x3

    aget-byte v3, v8, v3

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->flagIndex:I

    and-int/lit8 v4, v4, 0x7

    const/4 v5, 0x1

    shl-int v4, v5, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    goto :goto_0

    .line 85
    :cond_1
    add-int/lit8 v13, v1, 0x1

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->x:F

    sub-float v1, v1, p4

    mul-float v1, v1, p6

    add-float v14, p7, v1

    .line 88
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->y:F

    sub-float v1, v1, p5

    mul-float v1, v1, p6

    add-float v5, p8, v1

    .line 89
    sub-float v1, v5, v9

    const/high16 v2, 0x40c00000    # 6.0f

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float/2addr v3, v2

    sub-float v15, v1, v3

    .line 90
    add-float v1, v14, v9

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_3

    add-float v3, v15, v9

    cmpg-float v1, v3, v2

    if-ltz v1, :cond_3

    sub-float v1, v14, v9

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_3

    sub-float v1, v15, v9

    .line 91
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    goto :goto_1

    .line 92
    :cond_2
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->edge:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v14

    move v4, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 93
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v14, v15, v9, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 94
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->edge:Landroid/graphics/Paint;

    invoke-virtual {v7, v14, v15, v9, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 95
    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    .line 96
    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    add-float/2addr v2, v3

    div-float/2addr v2, v10

    sub-float/2addr v15, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->number:Landroid/graphics/Paint;

    .line 95
    invoke-virtual {v7, v1, v14, v15, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 97
    nop

    .line 83
    :cond_3
    :goto_1
    move v1, v13

    goto/16 :goto_0

    .line 98
    :cond_4
    const/high16 v1, 0x41600000    # 14.0f

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float/2addr v2, v1

    .line 99
    const/high16 v1, 0x41c00000    # 24.0f

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float/2addr v3, v1

    .line 100
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 101
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->legend:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 102
    const/high16 v4, 0x41a80000    # 21.0f

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->density:F

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    .line 103
    goto :goto_2

    .line 104
    :cond_5
    return-void

    .line 78
    :cond_6
    :goto_3
    return-void
.end method
