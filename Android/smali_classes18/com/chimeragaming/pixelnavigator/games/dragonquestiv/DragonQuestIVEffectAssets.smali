.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;
.super Ljava/lang/Object;
.source "DragonQuestIVEffectAssets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;
    }
.end annotation


# instance fields
.field final catalog:Lorg/json/JSONObject;

.field final context:Landroid/content/Context;

.field final trig:[B


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->context:Landroid/content/Context;

    const/high16 p1, 0x200000

    const/4 v0, 0x0

    const-string v1, "maps/animated_fields/catalog-r6.json"

    invoke-virtual {p0, v1, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->json(Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->catalog:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->catalog:Lorg/json/JSONObject;

    const-string v0, "version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string p1, "maps/animated_fields/sincos.bin"

    const/16 v0, 0x4000

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->trig:[B

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->trig:[B

    array-length p1, p1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->trig:[B

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->catalog:Lorg/json/JSONObject;

    const-string v1, "sincosSha256"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native angle table identity"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native effect catalog version"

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

    .line 11
    const-string v0, "maps/animated_fields/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->context:Landroid/content/Context;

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

    const-string v1, "Native effect file bounds"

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

    const-string p2, "Native effect path"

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

    .line 12
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->bytes(Ljava/lang/String;I)[B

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

    const-string p2, "Native effect definition identity"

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

.method scene(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->catalog:Lorg/json/JSONObject;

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

    const/high16 v4, 0x800000

    const-string v5, "sha256"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->json(Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "models"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    .line 15
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "headerOffset"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v11, "frameTableOffset"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const/4 v12, 0x4

    if-lt v10, v12, :cond_d

    const/high16 v13, 0x200000

    if-gt v10, v13, :cond_d

    if-lt v11, v12, :cond_d

    if-gt v11, v13, :cond_d

    const-string v12, "texture"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "[0-9a-f]{64}"

    invoke-virtual {v12, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_c

    const-string v13, "frames"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v14, 0x1

    if-lt v13, v14, :cond_b

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    const v15, 0xffff

    if-gt v13, v15, :cond_b

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    new-array v7, v13, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v13, :cond_6

    invoke-virtual {v9, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 v17, v1

    const-string v1, "first"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    move-object/from16 v24, v6

    const-string v6, "duration"

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    move-object/from16 v25, v9

    const-string v9, "center"

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    move/from16 v26, v13

    const-string v13, "quads"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-ltz v1, :cond_5

    const v15, 0xffff

    if-gt v1, v15, :cond_5

    if-ltz v6, :cond_5

    const/16 v15, 0xff

    if-gt v6, v15, :cond_5

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v15

    move-object/from16 v27, v5

    const/4 v5, 0x2

    if-ne v15, v5, :cond_5

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    rem-int/lit8 v15, v15, 0x18

    if-nez v15, :cond_5

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    const/16 v5, 0x17e8

    if-gt v15, v5, :cond_5

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v15, 0x2

    div-int/2addr v5, v15

    new-array v15, v5, [B

    move-object/from16 v28, v2

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v5, :cond_2

    mul-int/lit8 v0, v2, 0x2

    move-object/from16 v29, v4

    invoke-virtual {v13, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move-object/from16 v30, v3

    const/16 v3, 0x10

    invoke-static {v4, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    const/16 v16, 0x1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v13, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v0

    if-ltz v4, :cond_1

    if-ltz v0, :cond_1

    mul-int/lit8 v4, v4, 0x10

    add-int/2addr v4, v0

    int-to-byte v0, v4

    aput-byte v0, v15, v2

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, v29

    move-object/from16 v3, v30

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect frame encoding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    move-object/from16 v30, v3

    move-object/from16 v29, v4

    div-int/lit8 v5, v5, 0xc

    add-int/2addr v8, v5

    const v0, 0x186a0

    if-gt v8, v0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    const/16 v4, -0x8000

    if-lt v2, v4, :cond_3

    const/16 v5, 0x7fff

    if-gt v2, v5, :cond_3

    if-lt v3, v4, :cond_3

    if-gt v3, v5, :cond_3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;

    move-object/from16 v18, v4

    move/from16 v19, v1

    move/from16 v20, v6

    move/from16 v21, v2

    move/from16 v22, v3

    move-object/from16 v23, v15

    invoke-direct/range {v18 .. v23}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;-><init>(IIII[B)V

    aput-object v4, v7, v14

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v6, v24

    move-object/from16 v9, v25

    move/from16 v13, v26

    move-object/from16 v5, v27

    move-object/from16 v2, v28

    move-object/from16 v4, v29

    move-object/from16 v3, v30

    const v15, 0xffff

    goto/16 :goto_1

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect center bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect piece budget"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect frame bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 16
    :cond_6
    move-object/from16 v17, v1

    move-object/from16 v28, v2

    move-object/from16 v30, v3

    move-object/from16 v29, v4

    move-object/from16 v27, v5

    move-object/from16 v24, v6

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;

    invoke-direct {v0, v10, v11, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;-><init>(II[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;Ljava/lang/String;)V

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v2, v30

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;

    if-nez v0, :cond_a

    .line 17
    move-object/from16 v0, v29

    invoke-interface {v0, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    move-object/from16 v1, p0

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->catalog:Lorg/json/JSONObject;

    const-string v4, "textures"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    move-object/from16 v4, v28

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x1000000

    invoke-virtual {v1, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object v5

    move-object/from16 v6, v27

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v9, 0x0

    iput-boolean v9, v7, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    iput-boolean v9, v7, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    array-length v10, v5

    invoke-static {v5, v9, v10, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    const-string v10, "width"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    if-ne v7, v10, :cond_7

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const-string v10, "height"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v7, v3, :cond_7

    invoke-interface {v0, v12, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native effect texture dimensions"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native effect texture identity"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    const/4 v9, 0x0

    move-object/from16 v1, p0

    move-object/from16 v6, v27

    move-object/from16 v4, v28

    .line 18
    :goto_3
    move-object v3, v2

    move-object v2, v4

    move-object v5, v6

    move-object/from16 v6, v24

    move-object v4, v0

    move-object v0, v1

    move-object/from16 v1, v17

    goto/16 :goto_0

    .line 16
    :cond_a
    move-object/from16 v1, p0

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Duplicate native effect header"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 15
    :cond_b
    move-object v1, v0

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native effect sequence bounds"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    move-object v1, v0

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native effect texture key"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    move-object v1, v0

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native effect source offsets"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 18
    :cond_e
    move-object v1, v0

    move-object v2, v3

    move-object v0, v4

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->trig:[B

    invoke-direct {v3, v2, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;-><init>(Ljava/util/Map;Ljava/util/Map;[B)V

    return-object v3
.end method
