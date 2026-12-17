.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;
.super Ljava/lang/Object;
.source "WizardryScenarioAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;,
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;,
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;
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

.field final gameId:Ljava/lang/String;

.field public final markers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;",
            ">;"
        }
    .end annotation
.end field

.field public final notes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;",
            ">;"
        }
    .end annotation
.end field

.field public final stairs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->notes:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->stairs:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    .line 28
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->gameId:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->scenario(Ljava/lang/String;)I

    move-result v3

    const-string v4, "maps/mazes.bin"

    const/16 v5, 0x1c20

    invoke-virtual {v0, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v4

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->cells:[B

    const/4 v13, 0x2

    if-ne v3, v13, :cond_0

    const-string v4, "d02d38fc72b5f1db254fff3a4215e27d230fce9a862429585050a435841b579d"

    goto :goto_0

    :cond_0
    const-string v4, "f5ee42078b8dea1f422a81d0c4a396c3124f76cc1609524d0e0029a754b831fd"

    :goto_0
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->cells:[B

    array-length v6, v6

    if-ne v6, v5, :cond_3a

    const-string v5, "SHA-256"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->cells:[B

    invoke-virtual {v5, v6}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;->hex([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3a

    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "maps/catalog.json"

    const/high16 v7, 0x40000

    invoke-virtual {v0, v1, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "game"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_39

    const-string v2, "width"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const/16 v14, 0x14

    if-ne v2, v14, :cond_39

    const-string v2, "height"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v14, :cond_39

    const-string v2, "bytesPerLevel"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const/16 v5, 0x4b0

    if-ne v2, v5, :cond_39

    .line 29
    new-instance v2, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "maps/items.json"

    const/high16 v8, 0x20000

    invoke-virtual {v0, v1, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    const-string v5, "items"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    const-string v11, "id"

    if-ge v5, v6, :cond_1

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "name"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "\u00a0"

    const-string v11, " of "

    invoke-virtual {v6, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v15, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 30
    :cond_1
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v5, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    const-string v9, "maps/information.json"

    invoke-virtual {v0, v1, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v8

    invoke-direct {v6, v8, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "windows"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_2

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, "text"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 31
    :cond_2
    if-ne v3, v13, :cond_3

    const/16 v5, 0x5a

    goto :goto_3

    :cond_3
    const/16 v5, 0x4e

    :goto_3
    invoke-virtual {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->loadBattle(Landroid/content/Context;I)V

    const-string v1, "levels"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v10, 0x6

    if-ne v4, v10, :cond_38

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v10, :cond_37

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v8, v9, 0x1

    if-ne v5, v8, :cond_36

    const-string v5, "special"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v6, 0x0

    :goto_5
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v6, v4, :cond_35

    invoke-virtual {v7, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "type"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v14, "parameters"

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    if-ne v3, v13, :cond_4

    if-nez v9, :cond_4

    const-string v12, "index"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const/16 v13, 0x9

    if-ne v12, v13, :cond_4

    new-instance v12, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/16 v13, 0x15

    invoke-virtual {v12, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    const/16 v16, 0x7c

    move-object/from16 v26, v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Ljava/lang/String;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v17, 0x1

    const/16 v19, 0x7c

    const/16 v20, -0x1

    move-object/from16 v16, v13

    move-object/from16 v18, v12

    invoke-direct/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;-><init>(ILorg/json/JSONObject;IILjava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_4
    move-object/from16 v26, v1

    :goto_6
    const/4 v5, 0x2

    if-ne v3, v5, :cond_5

    const/4 v12, 0x1

    goto :goto_7

    :cond_5
    move v12, v5

    :goto_7
    const-string v13, "y"

    const-string v1, "x"

    if-eq v10, v12, :cond_2f

    if-ne v3, v5, :cond_6

    move v12, v5

    goto :goto_8

    :cond_6
    const/16 v25, 0xa

    move/from16 v12, v25

    :goto_8
    if-ne v10, v12, :cond_7

    move-object/from16 v28, v2

    move/from16 v27, v6

    move-object/from16 v29, v7

    move/from16 v31, v8

    move-object/from16 v30, v11

    const/16 v32, 0x14

    goto/16 :goto_30

    :cond_7
    if-ne v3, v5, :cond_8

    const/16 v5, 0xd

    goto :goto_9

    :cond_8
    const/16 v5, 0x10

    :goto_9
    if-eq v10, v5, :cond_2c

    const/4 v5, 0x3

    if-ne v3, v5, :cond_9

    const/16 v12, 0xc

    if-ne v10, v12, :cond_9

    move-object/from16 v28, v2

    move/from16 v27, v6

    move-object/from16 v29, v7

    move/from16 v31, v8

    move-object/from16 v30, v11

    const/16 v32, 0x14

    goto/16 :goto_2e

    .line 32
    :cond_9
    const/4 v12, 0x2

    if-ne v3, v12, :cond_a

    const/16 v12, 0xe

    if-eq v10, v12, :cond_b

    :cond_a
    if-ne v3, v5, :cond_f

    const/16 v12, 0x12

    if-ne v10, v12, :cond_f

    :cond_b
    const/4 v1, 0x2

    if-ne v3, v1, :cond_c

    const/4 v5, 0x0

    goto :goto_a

    :cond_c
    move v5, v1

    :goto_a
    invoke-virtual {v14, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v19

    if-ne v3, v1, :cond_d

    const/4 v1, 0x2

    goto :goto_b

    :cond_d
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {v14, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v20

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Ljava/lang/String;

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Ljava/lang/String;

    if-eqz v21, :cond_e

    if-eqz v23, :cond_e

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    const/16 v22, 0x0

    move-object/from16 v16, v5

    move/from16 v17, v8

    move-object/from16 v18, v4

    invoke-direct/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;-><init>(ILorg/json/JSONObject;IILjava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v28, v2

    move/from16 v16, v6

    move-object/from16 v17, v7

    move v14, v8

    move/from16 v18, v9

    move-object/from16 v20, v11

    const/16 v19, 0x6

    const/16 v21, 0x0

    const/16 v32, 0x14

    goto/16 :goto_34

    :cond_e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original exchange identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 34
    :cond_f
    const/4 v12, 0x2

    if-ne v3, v12, :cond_11

    const/16 v12, 0xf

    if-ne v10, v12, :cond_11

    const/4 v12, 0x1

    invoke-virtual {v14, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v17

    if-nez v17, :cond_11

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    const/4 v5, 0x0

    invoke-virtual {v14, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;

    if-eqz v1, :cond_10

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    const/4 v12, 0x2

    invoke-virtual {v14, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v20

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->name:Ljava/lang/String;

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v19, -0x1

    move-object/from16 v16, v10

    move/from16 v17, v8

    move-object/from16 v18, v4

    move-object/from16 v21, v1

    invoke-direct/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;-><init>(ILorg/json/JSONObject;IILjava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v28, v2

    move/from16 v16, v6

    move-object/from16 v17, v7

    move v14, v8

    move/from16 v18, v9

    move-object/from16 v20, v11

    const/16 v19, 0x6

    const/16 v21, 0x0

    const/16 v32, 0x14

    goto/16 :goto_34

    :cond_10
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Fixed enemy identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 35
    :cond_11
    if-eqz v10, :cond_2b

    if-ne v3, v5, :cond_13

    const/16 v12, 0x2c

    if-eq v10, v12, :cond_12

    const/16 v12, 0x2e

    if-eq v10, v12, :cond_12

    goto :goto_c

    :cond_12
    move-object/from16 v28, v2

    move/from16 v16, v6

    move-object/from16 v17, v7

    move v14, v8

    move/from16 v18, v9

    move-object/from16 v20, v11

    const/16 v19, 0x6

    const/16 v21, 0x0

    const/16 v32, 0x14

    goto/16 :goto_34

    .line 36
    :cond_13
    :goto_c
    const/4 v12, 0x0

    invoke-virtual {v14, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    move/from16 v27, v6

    const/4 v12, 0x1

    invoke-virtual {v14, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6

    const/4 v12, 0x2

    invoke-virtual {v14, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v14

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 37
    move-object/from16 v28, v2

    const-string v17, "!"

    const-string v18, "Encounter"

    const-string v2, "?"

    move-object/from16 v29, v7

    const-string v7, ", "

    const-string v19, ""

    move-object/from16 v30, v11

    const-string v11, "\n\n"

    const-string v20, "Information"

    move/from16 v31, v8

    const/4 v8, 0x2

    if-ne v3, v8, :cond_1d

    packed-switch v10, :pswitch_data_0

    :pswitch_0
    move-object v6, v2

    move-object/from16 v18, v20

    :goto_d
    const/4 v5, 0x0

    :goto_e
    const/16 v16, 0x0

    goto/16 :goto_1b

    :pswitch_1
    const-string v18, "Search"

    goto/16 :goto_18

    :pswitch_2
    const-string v18, "Fountain"

    const-string v5, "F"

    :goto_f
    move-object v6, v5

    goto :goto_d

    :pswitch_3
    const-string v18, "Trial passage"

    const-string v12, "Enter alone. This passage leads to the next part of the trial."

    goto/16 :goto_18

    :pswitch_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v12, :cond_14

    goto :goto_10

    :cond_14
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_10
    move-object/from16 v6, v19

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Enter alone while wearing the complete Knight\'s regalia. Entering without it is fatal."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v18, "Regalia trial"

    goto/16 :goto_19

    :pswitch_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v12, :cond_15

    goto :goto_11

    :cond_15
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_11
    move-object/from16 v6, v19

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Enter alone. A larger party returns to the Castle."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v18, "Solo passage"

    goto/16 :goto_18

    :pswitch_6
    const-string v12, "An encounter can occur here. This encounter returns when the game makes this area available again."

    move-object/from16 v6, v17

    const/4 v5, 0x1

    goto :goto_e

    :pswitch_7
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Requires "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v6, 0x82

    if-lt v14, v6, :cond_16

    const/16 v6, 0x89

    goto :goto_12

    :cond_16
    move v6, v14

    :goto_12
    move v8, v14

    :goto_13
    if-gt v8, v6, :cond_18

    if-eq v8, v14, :cond_17

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_17
    move/from16 v16, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v15, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    move/from16 v6, v16

    goto :goto_13

    :cond_18
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v12, :cond_19

    goto :goto_14

    :cond_19
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_14
    move-object/from16 v7, v19

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ". Without a suitable item the party is pushed back."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v18, "Item requirement"

    const-string v5, "K"

    goto/16 :goto_f

    :pswitch_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v12, :cond_1a

    goto :goto_15

    :cond_1a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_15
    move-object/from16 v6, v19

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Spells fizzle while this restriction is active."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v18, "Magic restriction"

    goto :goto_18

    :pswitch_9
    if-nez v5, :cond_1b

    const-string v5, "Wishing well"

    goto :goto_16

    :cond_1b
    const-string v5, "Sage"

    :goto_16
    move-object/from16 v18, v5

    goto :goto_18

    :pswitch_a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v12, :cond_1c

    goto :goto_17

    :cond_1c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_17
    move-object/from16 v6, v19

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Returns the party to the Castle."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v18, "Return to the Castle"

    const-string v5, "T"

    goto/16 :goto_f

    :pswitch_b
    const-string v18, "Spinner"

    const-string v12, "Changes the party\'s facing direction."

    :goto_18
    move-object v6, v2

    goto/16 :goto_d

    :pswitch_c
    const-string v18, "Damaging area"

    const-string v12, "This tile can injure party members."

    goto :goto_19

    :pswitch_d
    const-string v18, "Fatal area"

    const-string v12, "This area can kill the party."

    :goto_19
    move-object v6, v2

    goto :goto_1a

    :pswitch_e
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Drops to level "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " ("

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v18, "Drop to another level"

    const-string v5, "D"

    move-object v6, v5

    :goto_1a
    const/4 v5, 0x0

    const/16 v16, 0x1

    :goto_1b
    move/from16 v23, v5

    move/from16 v22, v16

    move-object/from16 v19, v18

    goto/16 :goto_29

    .line 38
    :cond_1d
    sparse-switch v10, :sswitch_data_0

    move-object v6, v2

    move-object/from16 v19, v20

    :goto_1c
    const/16 v22, 0x0

    :goto_1d
    const/16 v23, 0x0

    goto/16 :goto_29

    :sswitch_0
    const-string v5, "Magic restriction"

    const-string v12, "Spells fizzle while this restriction is active."

    goto/16 :goto_21

    :sswitch_1
    const-string v5, "Damaging area"

    const-string v12, "This tile can injure party members."

    goto/16 :goto_27

    :sswitch_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Drops to level "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " ("

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v5, "Drop"

    const-string v6, "D"

    goto/16 :goto_28

    :sswitch_3
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v5, :cond_1e

    const-string v5, "Guardian"

    goto :goto_1e

    :cond_1e
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->name:Ljava/lang/String;

    :goto_1e
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ". This encounter is skipped while an eligible adventurer carries the Orb of Earithin, the Neutral Crystal, or the Crystal of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x22

    if-ne v10, v6, :cond_1f

    const-string v6, "Evil"

    goto :goto_1f

    :cond_1f
    const-string v6, "Good"

    :goto_1f
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v5, "Crystal guardian"

    const-string v6, "G"

    goto/16 :goto_22

    :sswitch_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Without "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v15, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, ", teleports to "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " on this level."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v5, "Conditional teleport"

    const-string v6, "T"

    goto :goto_22

    :sswitch_5
    const-string v5, "Paid passage"

    goto :goto_21

    :sswitch_6
    const-string v5, "Moat"

    goto/16 :goto_27

    :sswitch_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v12, :cond_20

    goto :goto_20

    :cond_20
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_20
    move-object/from16 v6, v19

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Requires "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v15, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ". Without it the party is pushed back."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v5, "Item requirement"

    const-string v6, "K"

    goto :goto_22

    :sswitch_8
    const-string v5, "Search"

    :goto_21
    move-object v6, v2

    goto :goto_22

    :sswitch_9
    const-string v5, "Pool"

    const-string v6, "F"

    :goto_22
    move-object/from16 v19, v5

    goto/16 :goto_1c

    :sswitch_a
    const/16 v6, 0x4d

    if-ne v5, v6, :cond_21

    const-string v7, "Guardian"

    goto :goto_23

    :cond_21
    move-object/from16 v7, v18

    :goto_23
    if-ne v5, v6, :cond_22

    const-string v8, "G"

    goto :goto_24

    :cond_22
    move-object/from16 v8, v17

    :goto_24
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v11, :cond_23

    move-object/from16 v11, v18

    goto :goto_25

    :cond_23
    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->name:Ljava/lang/String;

    :goto_25
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ". "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    if-ne v5, v6, :cond_24

    const-string v5, "Carry the Neutral Crystal to pass peacefully."

    goto :goto_26

    :cond_24
    const-string v5, "This encounter returns when the game makes this area available again."

    :goto_26
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v19, v7

    move-object v6, v8

    const/16 v22, 0x0

    const/16 v23, 0x1

    goto :goto_29

    :sswitch_b
    const-string v5, "Fatal area"

    const-string v12, "This area can kill the party."

    :goto_27
    move-object v6, v2

    :goto_28
    move-object/from16 v19, v5

    const/16 v22, 0x1

    goto/16 :goto_1d

    .line 39
    :goto_29
    if-eqz v22, :cond_25

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    move-object/from16 v21, v17

    goto :goto_2a

    :cond_25
    move-object/from16 v21, v6

    :goto_2a
    if-eqz v12, :cond_27

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_2b

    :cond_26
    move-object/from16 v20, v12

    goto :goto_2c

    :cond_27
    :goto_2b
    const-string v2, "A native scripted event occurs here."

    move-object/from16 v20, v2

    :goto_2c
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->cells:[B

    mul-int/lit16 v5, v9, 0x4b0

    add-int/lit16 v5, v5, 0x320

    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const/16 v32, 0x14

    mul-int/lit8 v6, v6, 0x14

    add-int/2addr v5, v6

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v5, v1

    aget-byte v1, v2, v5

    and-int/lit16 v1, v1, 0xff

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    move-object/from16 v16, v2

    move/from16 v17, v31

    move-object/from16 v18, v4

    move/from16 v24, v1

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;-><init>(ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)V

    const/4 v1, 0x3

    if-ne v3, v1, :cond_2a

    const/16 v4, 0x22

    if-eq v10, v4, :cond_28

    const/16 v5, 0x24

    if-ne v10, v5, :cond_2a

    :cond_28
    if-ne v10, v4, :cond_29

    move v5, v1

    goto :goto_2d

    :cond_29
    const/4 v5, 0x4

    :goto_2d
    iput v5, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->suppressCrystal:I

    :cond_2a
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->notes:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v18, v9

    move/from16 v16, v27

    move-object/from16 v17, v29

    move-object/from16 v20, v30

    move/from16 v14, v31

    const/16 v19, 0x6

    const/16 v21, 0x0

    goto/16 :goto_34

    .line 35
    :cond_2b
    move-object/from16 v28, v2

    move/from16 v27, v6

    move-object/from16 v29, v7

    move/from16 v31, v8

    move-object/from16 v30, v11

    const/16 v32, 0x14

    move/from16 v18, v9

    move/from16 v16, v27

    move-object/from16 v17, v29

    move-object/from16 v20, v30

    move/from16 v14, v31

    const/16 v19, 0x6

    const/16 v21, 0x0

    goto/16 :goto_34

    .line 31
    :cond_2c
    move-object/from16 v28, v2

    move/from16 v27, v6

    move-object/from16 v29, v7

    move/from16 v31, v8

    move-object/from16 v30, v11

    const/16 v32, 0x14

    :goto_2e
    const/4 v1, 0x2

    if-ne v3, v1, :cond_2d

    const/4 v1, 0x0

    goto :goto_2f

    :cond_2d
    const/4 v1, 0x2

    :goto_2f
    invoke-virtual {v14, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Ljava/lang/String;

    if-eqz v21, :cond_2e

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v20, -0x1

    move-object/from16 v16, v2

    move/from16 v17, v31

    move-object/from16 v18, v4

    invoke-direct/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;-><init>(ILorg/json/JSONObject;IILjava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v18, v9

    move/from16 v16, v27

    move-object/from16 v17, v29

    move-object/from16 v20, v30

    move/from16 v14, v31

    const/16 v19, 0x6

    const/16 v21, 0x0

    goto/16 :goto_34

    :cond_2e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original gift identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2f
    move-object/from16 v28, v2

    move/from16 v27, v6

    move-object/from16 v29, v7

    move/from16 v31, v8

    move-object/from16 v30, v11

    const/16 v32, 0x14

    :goto_30
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const/4 v1, 0x0

    invoke-virtual {v14, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v8

    const/4 v2, 0x1

    invoke-virtual {v14, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v11

    const/4 v4, 0x2

    invoke-virtual {v14, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v12

    const/16 v5, 0x13

    if-gt v8, v5, :cond_34

    const/16 v5, 0x13

    if-gt v11, v5, :cond_34

    const/4 v13, 0x6

    if-gt v12, v13, :cond_34

    if-ne v3, v4, :cond_30

    move v5, v2

    goto :goto_31

    :cond_30
    const/4 v5, 0x2

    :goto_31
    if-ne v10, v5, :cond_31

    move/from16 v14, v31

    if-eq v12, v14, :cond_34

    goto :goto_32

    :cond_31
    move/from16 v14, v31

    :goto_32
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->stairs:Ljava/util/List;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;

    const/4 v1, 0x2

    if-ne v3, v1, :cond_32

    move v1, v2

    :cond_32
    if-ne v10, v1, :cond_33

    goto :goto_33

    :cond_33
    const/4 v2, 0x0

    :goto_33
    move-object v1, v4

    move-object v10, v5

    move v5, v14

    move/from16 v16, v27

    move-object/from16 v17, v29

    move/from16 v18, v9

    move v9, v11

    move/from16 v19, v13

    move-object v13, v10

    move v10, v12

    move-object/from16 v20, v30

    move v11, v3

    const/16 v21, 0x0

    move v12, v2

    invoke-direct/range {v4 .. v12}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;-><init>(IIIIIIIZ)V

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_34
    add-int/lit8 v6, v16, 0x1

    move v8, v14

    move-object/from16 v7, v17

    move/from16 v9, v18

    move/from16 v10, v19

    move-object/from16 v11, v20

    move-object/from16 v1, v26

    move-object/from16 v2, v28

    move/from16 v14, v32

    const/4 v13, 0x2

    goto/16 :goto_5

    :cond_34
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Stair destination"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_35
    move-object/from16 v26, v1

    move-object/from16 v28, v2

    move/from16 v19, v10

    move-object/from16 v20, v11

    move/from16 v32, v14

    const/16 v21, 0x0

    move v14, v8

    move v9, v14

    move/from16 v14, v32

    const/4 v13, 0x2

    goto/16 :goto_4

    :cond_36
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Floor identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 42
    :cond_37
    return-void

    .line 31
    :cond_38
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Scenario floor count"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 28
    :cond_39
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Scenario catalog"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Scenario maze mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_b
        0x8 -> :sswitch_a
        0xe -> :sswitch_9
        0x14 -> :sswitch_8
        0x16 -> :sswitch_7
        0x18 -> :sswitch_6
        0x1a -> :sswitch_7
        0x1c -> :sswitch_5
        0x20 -> :sswitch_4
        0x22 -> :sswitch_3
        0x24 -> :sswitch_3
        0x26 -> :sswitch_2
        0x28 -> :sswitch_1
        0x2a -> :sswitch_0
    .end sparse-switch
.end method

.method public static scenario(Ljava/lang/String;)I
    .locals 1

    .line 7
    const-string v0, "wizardry_knight_of_diamonds_nes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const-string v0, "wizardry_legacy_of_llylgamyn_nes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    return p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Wizardry scenario"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static title(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 8
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->scenario(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const-string p0, "Knight of Diamonds"

    goto :goto_0

    :cond_0
    const-string p0, "Legacy of Llylgamyn"

    :goto_0
    return-object p0
.end method


# virtual methods
.method public boundary(IIII)I
    .locals 3

    .line 45
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/4 v1, 0x6

    if-gt p1, v1, :cond_0

    if-ltz p2, :cond_0

    const/16 v1, 0x13

    if-gt p2, v1, :cond_0

    if-ltz p3, :cond_0

    if-gt p3, v1, :cond_0

    if-ltz p4, :cond_0

    const/4 v1, 0x3

    if-gt p4, v1, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->cells:[B

    sub-int/2addr p1, v0

    mul-int/lit16 p1, p1, 0x4b0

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

.method data(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->gameId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v0, 0x1000

    :try_start_1
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    add-int/2addr v2, v1

    if-gt v2, p3, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p3, Ljava/io/IOException;

    const-string v0, "Scenario asset size"

    invoke-direct {p3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_1
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object p3

    :catchall_0
    move-exception p3

    :try_start_3
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p3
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
.end method

.method loadBattle(Landroid/content/Context;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "battle/enemies.json"

    const/high16 v3, 0x80000

    invoke-virtual {p0, p1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "enemies"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ne v1, p2, :cond_5

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    move v3, v2

    :goto_0
    if-ge v3, p2, :cond_4

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;

    invoke-direct {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;-><init>(Lorg/json/JSONObject;)V

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->id:I

    if-ne v6, v3, :cond_3

    const-string v6, "art"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move v6, v2

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_2

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "identified"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    const-string v9, "nativeDisabled"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_2

    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "battle/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "file"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v9, 0x20000

    invoke-virtual {p0, p1, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v7

    array-length v9, v7

    invoke-static {v7, v2, v9, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    const/16 v10, 0x100

    if-gt v9, v10, :cond_1

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/16 v10, 0xf0

    if-gt v9, v10, :cond_1

    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->art:[Landroid/graphics/Bitmap;

    aput-object v7, v9, v8

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Original portrait bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Enemy identity"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-void

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Enemy count"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
