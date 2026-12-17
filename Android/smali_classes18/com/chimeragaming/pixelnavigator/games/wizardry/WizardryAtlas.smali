.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;
.super Ljava/lang/Object;
.source "WizardryAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;,
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;,
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;
    }
.end annotation


# instance fields
.field final cells:[B

.field public final enemies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;",
            ">;"
        }
    .end annotation
.end field

.field public final fieldEvents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;",
            ">;"
        }
    .end annotation
.end field

.field public final markers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;",
            ">;"
        }
    .end annotation
.end field

.field public final stairs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->enemies:Ljava/util/Map;

    .line 22
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->fieldEvents:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->stairs:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->markers:Ljava/util/List;

    .line 23
    const-string v2, "mazes.bin"

    const/16 v3, 0x1f40

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->bytes(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->cells:[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->cells:[B

    array-length v2, v2

    if-ne v2, v3, :cond_14

    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->cells:[B

    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->hex([B)Ljava/lang/String;

    move-result-object v2

    const-string v3, "b4ab0f3d5053d09d526fc64bff9a571b74b1819d00baba0cd701ebe33305666d"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "catalog.json"

    const/high16 v5, 0x20000

    invoke-static {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->bytes(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "version"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v4, v6, :cond_0

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v5, :cond_13

    :cond_0
    const-string v3, "width"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x14

    if-ne v3, v4, :cond_13

    const-string v3, "height"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v4, :cond_13

    const-string v3, "levels"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v7, 0xa

    if-ne v4, v7, :cond_12

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_11

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "id"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    add-int/lit8 v8, v8, 0x1

    if-ne v11, v8, :cond_10

    const-string v11, "special"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v11, 0x0

    :goto_1
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_f

    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    const-string v12, "type"

    invoke-virtual {v15, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v13, "parameters"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    const-string v7, "items"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const-string v4, "name"

    const/16 v21, 0x0

    if-eqz v5, :cond_3

    move-object/from16 v16, v21

    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v6, v1, :cond_2

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v22, v3

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    move-object/from16 v17, v5

    move-object/from16 v23, v7

    const/4 v5, 0x1

    invoke-virtual {v12, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    if-ne v3, v7, :cond_1

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    :cond_1
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    move-object/from16 v5, v17

    move-object/from16 v3, v22

    move-object/from16 v7, v23

    goto :goto_2

    :cond_2
    move-object/from16 v22, v3

    move-object/from16 v23, v7

    move-object/from16 v19, v16

    goto :goto_3

    :cond_3
    move-object/from16 v22, v3

    move-object/from16 v23, v7

    move-object/from16 v19, v21

    :goto_3
    const-string v1, "x"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v5, "y"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v16

    const/4 v7, 0x1

    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v17

    const/4 v7, 0x2

    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v18

    move v12, v8

    move-object v7, v13

    move v13, v3

    move v3, v14

    move v14, v6

    move-object v6, v15

    move v15, v3

    invoke-static/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->create(IIIIIIILjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;

    move-result-object v12

    if-eqz v12, :cond_4

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->fieldEvents:Ljava/util/List;

    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const/16 v12, 0xc

    const/16 v13, 0xa

    if-eq v3, v13, :cond_6

    const/16 v13, 0x20

    if-eq v3, v13, :cond_6

    if-ne v3, v12, :cond_5

    goto :goto_4

    :cond_5
    move-object/from16 v19, v2

    goto/16 :goto_8

    :cond_6
    :goto_4
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->getInt(I)I

    move-result v15

    if-ne v3, v12, :cond_7

    const-string v13, "enemies"

    goto :goto_5

    :cond_7
    move-object/from16 v13, v23

    :goto_5
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    if-eqz v13, :cond_9

    const/4 v14, 0x0

    :goto_6
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v14, v12, :cond_9

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    move-object/from16 v19, v2

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v15, :cond_8

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v21, v2

    :cond_8
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v19

    const/16 v12, 0xc

    goto :goto_6

    :cond_9
    move-object/from16 v19, v2

    move-object/from16 v17, v21

    if-eqz v17, :cond_c

    if-ltz v15, :cond_b

    const/16 v2, 0x64

    if-gt v15, v2, :cond_b

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x28

    if-gt v2, v4, :cond_b

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->markers:Ljava/util/List;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    const/16 v12, 0xc

    if-ne v3, v12, :cond_a

    const/16 v21, 0x1

    goto :goto_7

    :cond_a
    const/16 v21, 0x0

    :goto_7
    move-object v12, v4

    move v13, v8

    move/from16 v16, v15

    move/from16 v15, v18

    move/from16 v18, v21

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;-><init>(IIIILjava/lang/String;Z)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native marker identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c
    :goto_8
    if-eqz v3, :cond_d

    const/4 v4, 0x1

    const/4 v6, 0x2

    const/16 v7, 0xa

    goto :goto_9

    :cond_d
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    const/4 v6, 0x2

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    if-ltz v14, :cond_e

    const/16 v7, 0x13

    if-gt v14, v7, :cond_e

    if-ltz v15, :cond_e

    if-gt v15, v7, :cond_e

    if-ltz v3, :cond_e

    if-gt v3, v7, :cond_e

    if-ltz v5, :cond_e

    if-gt v5, v7, :cond_e

    if-ltz v2, :cond_e

    const/16 v7, 0xa

    if-gt v2, v7, :cond_e

    if-eq v2, v8, :cond_e

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->stairs:Ljava/util/List;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;

    move-object/from16 v20, v12

    move-object v1, v13

    move v13, v8

    move/from16 v16, v3

    move/from16 v17, v5

    move/from16 v18, v2

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;-><init>(IIIIII)V

    move-object/from16 v2, v20

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_9
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p1

    move v5, v6

    move-object/from16 v2, v19

    move-object/from16 v3, v22

    move v6, v4

    goto/16 :goto_1

    :cond_e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native stair bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f
    move-object/from16 v19, v2

    move-object/from16 v22, v3

    move v4, v6

    move v6, v5

    move-object/from16 v1, p1

    move v6, v4

    goto/16 :goto_0

    :cond_10
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Maze identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_11
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->loadBattle(Landroid/content/Context;)V

    return-void

    :cond_12
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Maze count"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_13
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Maze catalog version"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_14
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Maze data mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static bytes(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maps/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method

.method static data(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/wizardry_proving_grounds_nes/"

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

    const/16 v0, 0x1000

    :try_start_1
    new-array v0, v0, [B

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
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Map size"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object p2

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
.end method

.method static hex([B)Ljava/lang/String;
    .locals 6

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public boundary(IIII)I
    .locals 3

    .line 28
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v1, 0xa

    if-gt p1, v1, :cond_0

    if-ltz p2, :cond_0

    const/16 v1, 0x13

    if-gt p2, v1, :cond_0

    if-ltz p3, :cond_0

    if-gt p3, v1, :cond_0

    if-ltz p4, :cond_0

    const/4 v1, 0x3

    if-gt p4, v1, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->cells:[B

    sub-int/2addr p1, v0

    mul-int/lit16 p1, p1, 0x320

    mul-int/lit8 p3, p3, 0x14

    add-int/2addr p1, p3

    add-int/2addr p1, p2

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    mul-int/lit8 p4, p4, 0x2

    shr-int/2addr p1, p4

    and-int/2addr p1, v1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Maze cell"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method loadBattle(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    :try_start_0
    const-string v0, "battle/enemies.json"

    const/high16 v1, 0x40000

    invoke-static {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "version"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_5

    const-string v0, "enemies"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x65

    if-ne v1, v2, :cond_4

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    move v3, v2

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;-><init>(Lorg/json/JSONObject;)V

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->id:I

    if-ne v5, v3, :cond_2

    move v5, v2

    :goto_1
    const/4 v6, 0x2

    if-ge v5, v6, :cond_1

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "battle/%03d-%d.png"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x10000

    invoke-static {p1, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v6

    array-length v7, v6

    invoke-static {v6, v2, v7, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    const/16 v8, 0x100

    if-gt v7, v8, :cond_0

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const/16 v8, 0xf0

    if-gt v7, v8, :cond_0

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->art:[Landroid/graphics/Bitmap;

    aput-object v6, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native enemy art bounds"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->enemies:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Enemy identity"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-void

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Enemy count"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Enemy catalog version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    return-void
.end method
