.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;
.super Ljava/lang/Object;
.source "DragonQuestIVTileAssets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;
    }
.end annotation


# instance fields
.field final catalog:Lorg/json/JSONObject;

.field final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->context:Landroid/content/Context;

    const/high16 p1, 0x200000

    const/4 v0, 0x0

    const-string v1, "maps/tiled_fields/catalog-r8.json"

    invoke-virtual {p0, v1, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->json(Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->catalog:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->catalog:Lorg/json/JSONObject;

    const-string v0, "version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native tile catalog"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method bytes(Ljava/lang/String;I)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    const-string v0, "maps/tiled_fields/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_quest_iv/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    sub-int v4, p2, v2

    if-gt v3, v4, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/io/IOException;

    const-string v1, "Native tile asset bounds"

    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object p2

    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p2

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile asset path"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method json(Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object p1

    if-eqz p3, :cond_1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile asset identity"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    new-instance p2, Lorg/json/JSONObject;

    new-instance p3, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-direct {p3, p1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p2
.end method

.method scene(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->catalog:Lorg/json/JSONObject;

    const-string v2, "scenes"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    return-object v1

    :cond_0
    const-string v2, "file"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x200000

    const-string v5, "sha256"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->json(Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "models"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x800

    if-gt v3, v4, :cond_d

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 19
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_c

    .line 20
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "instance"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v15, "width"

    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v14, "height"

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v10, "count"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v10, "gridOffset"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v6, "definitionOffset"

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    sub-int v6, v10, v6

    const-string v10, "tilePixels"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    move-object/from16 v22, v1

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v10

    const-string v1, "columns"

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    move-object/from16 v16, v14

    const-string v14, "texture"

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-ltz v9, :cond_b

    move-object/from16 v17, v15

    const v15, 0xffff

    if-gt v9, v15, :cond_b

    const/4 v15, 0x1

    if-lt v12, v15, :cond_b

    const/16 v15, 0x400

    if-gt v12, v15, :cond_b

    const/4 v15, 0x1

    if-lt v13, v15, :cond_b

    const/16 v15, 0x400

    if-gt v13, v15, :cond_b

    const/4 v15, 0x1

    if-lt v11, v15, :cond_b

    const/16 v15, 0x400

    if-gt v11, v15, :cond_b

    const/16 v15, 0x10

    if-eq v10, v15, :cond_2

    const/16 v15, 0x20

    if-ne v10, v15, :cond_1

    goto :goto_1

    :cond_1
    move-object v2, v0

    goto/16 :goto_5

    :cond_2
    :goto_1
    const/4 v15, 0x1

    if-lt v1, v15, :cond_b

    const/16 v15, 0x10

    if-gt v1, v15, :cond_b

    const-string v15, "[0-9a-f]{64}"

    invoke-virtual {v14, v15}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_b

    const-string v15, "grid"

    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    move/from16 v19, v10

    const-string v10, "blank"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    move-object/from16 v20, v14

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v14

    move/from16 v23, v7

    mul-int v7, v12, v13

    if-ne v14, v7, :cond_a

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ne v7, v11, :cond_a

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v7

    new-array v14, v7, [I

    move-object/from16 v24, v5

    new-array v5, v11, [Z

    move-object/from16 v25, v2

    new-array v2, v11, [I

    const/4 v0, 0x0

    :goto_2
    if-ge v0, v7, :cond_4

    invoke-virtual {v15, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v21

    aput v21, v14, v0

    aget v21, v14, v0

    if-ltz v21, :cond_3

    move/from16 v21, v7

    aget v7, v14, v0

    if-ge v7, v11, :cond_3

    add-int/lit8 v0, v0, 0x1

    move/from16 v7, v21

    goto :goto_2

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native tile index"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    const/4 v0, 0x0

    :goto_3
    if-ge v0, v11, :cond_5

    invoke-virtual {v10, v0}, Lorg/json/JSONArray;->getBoolean(I)Z

    move-result v7

    aput-boolean v7, v5, v0

    const-string v7, "nativeDefinitions"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v15, 0x5

    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    ushr-int/lit8 v7, v7, 0x8

    and-int/lit8 v7, v7, 0x3

    aput v7, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_5
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;

    move/from16 v7, v19

    move-object v10, v0

    move v8, v11

    move v11, v9

    move-object/from16 v19, v14

    move-object/from16 v26, v16

    move-object/from16 v15, v20

    move v14, v8

    move/from16 v28, v8

    move-object/from16 v27, v15

    move-object/from16 v8, v17

    const/16 v29, 0x1

    move v15, v6

    move/from16 v16, v7

    move/from16 v17, v1

    move-object/from16 v18, v19

    move-object/from16 v19, v2

    move-object/from16 v20, v5

    move-object/from16 v21, v27

    invoke-direct/range {v10 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;-><init>(IIIIIII[I[I[ZLjava/lang/String;)V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    .line 21
    move-object/from16 v0, v27

    invoke-interface {v4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    move-object/from16 v2, p0

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->catalog:Lorg/json/JSONObject;

    const-string v6, "textures"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    move-object/from16 v6, v25

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/high16 v10, 0x800000

    invoke-virtual {v2, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object v9

    move-object/from16 v10, v24

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    new-instance v11, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v11}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v12, 0x0

    iput-boolean v12, v11, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    iput-boolean v12, v11, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    array-length v13, v9

    invoke-static {v9, v12, v13, v11}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-ne v11, v8, :cond_6

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    move-object/from16 v11, v26

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    if-ne v8, v5, :cond_6

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    mul-int v8, v7, v1

    if-ne v5, v8, :cond_6

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int v11, v28, v1

    add-int/lit8 v11, v11, -0x1

    div-int/2addr v11, v1

    mul-int v1, v7, v11

    if-ne v5, v1, :cond_6

    invoke-interface {v4, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native tile atlas dimensions"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native tile texel identity"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    move-object/from16 v2, p0

    move-object/from16 v10, v24

    move-object/from16 v6, v25

    const/4 v12, 0x0

    .line 19
    :goto_4
    add-int/lit8 v7, v23, 0x1

    move-object v0, v2

    move-object v2, v6

    move-object v5, v10

    move-object/from16 v1, v22

    goto/16 :goto_0

    .line 20
    :cond_9
    move-object/from16 v2, p0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Repeated native tile instance"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    move-object v2, v0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native tile source counts"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    move-object v2, v0

    :goto_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native tile definition bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 22
    :cond_c
    move-object v2, v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

    invoke-direct {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    return-object v0

    .line 18
    :cond_d
    move-object v2, v0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native tiled field count"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
