.class public final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;
.super Ljava/lang/Object;
.source "SwordsSerpentsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;,
        Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;
    }
.end annotation


# static fields
.field public static final GAME_ID:Ljava/lang/String; = "swords_and_serpents_nes"


# instance fields
.field final artwork:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final behavior:[I

.field final cells:[B

.field public final enemies:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;",
            ">;"
        }
    .end annotation
.end field

.field public final events:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;",
            ">;"
        }
    .end annotation
.end field

.field final locks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field public final wraps:[Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/16 v2, 0x10

    new-array v3, v2, [Z

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->wraps:[Z

    .line 53
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->locks:Ljava/util/List;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->artwork:Ljava/util/Map;

    .line 55
    new-array v3, v2, [Ljava/util/List;

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->events:[Ljava/util/List;

    new-array v3, v2, [Ljava/util/Map;

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->enemies:[Ljava/util/Map;

    const-string v3, "maps/mazes.bin"

    const/16 v4, 0x2000

    invoke-static {v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->cells:[B

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->cells:[B

    array-length v3, v3

    if-ne v3, v4, :cond_16

    const-string v3, "SHA-256"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->cells:[B

    invoke-virtual {v4, v5}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->hex([B)Ljava/lang/String;

    move-result-object v4

    const-string v5, "3c6a99138aa00ca5e81a0fc70c6e5db80f051ab27d22d6e83542e42c04828425"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 56
    const-string v4, "maps/catalog.json"

    const/high16 v5, 0x40000

    invoke-static {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "game"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "swords_and_serpents_nes"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    const-string v6, "width"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v2, :cond_15

    const-string v6, "height"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v2, :cond_15

    const-string v6, "bytesPerLevel"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const/16 v7, 0x200

    if-ne v6, v7, :cond_15

    const-string v6, "boundaryBehavior"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->ints(Lorg/json/JSONArray;)[I

    move-result-object v6

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->behavior:[I

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->behavior:[I

    array-length v6, v6

    if-ne v6, v2, :cond_14

    const-string v6, "levels"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ne v7, v2, :cond_13

    const/4 v8, 0x0

    :goto_0
    const-string v9, "id"

    if-ge v8, v2, :cond_1

    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    if-ne v9, v8, :cond_0

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->wraps:[Z

    const-string v11, "wraps"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    aput-boolean v10, v9, v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->events:[Ljava/util/List;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    aput-object v10, v9, v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->enemies:[Ljava/util/Map;

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    aput-object v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Level identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 57
    :cond_1
    const-string v4, "maps/events.json"

    const/high16 v8, 0x200000

    invoke-static {v1, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ne v8, v2, :cond_12

    const/4 v8, 0x0

    const/4 v10, 0x0

    :goto_1
    if-ge v8, v2, :cond_5

    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v11, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    if-ne v12, v8, :cond_4

    const-string v12, "events"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    const/4 v13, 0x0

    :goto_2
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_3

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    invoke-direct {v14, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;-><init>(ILorg/json/JSONObject;)V

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->y:I

    mul-int/2addr v15, v2

    iget v7, v14, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->x:I

    add-int/2addr v15, v7

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v12, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->events:[Ljava/util/List;

    aget-object v7, v7, v8

    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Shadowed event"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Event identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    const/16 v4, 0x362

    if-ne v10, v4, :cond_11

    .line 58
    const-string v4, "maps/items.json"

    invoke-static {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v7, "lockedDoors"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v7, 0x0

    :goto_3
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    const-string v9, "level"

    if-ge v7, v8, :cond_6

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->locks:Ljava/util/List;

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v11, "x"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v12, "y"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "facing"

    invoke-virtual {v8, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v14, "flagAddress"

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    filled-new-array {v9, v11, v12, v13, v8}, [I

    move-result-object v8

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_6
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->locks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v7, 0xf

    if-ne v4, v7, :cond_10

    .line 59
    const-string v4, "battle/enemies.json"

    invoke-static {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_4
    if-ge v5, v2, :cond_9

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-ne v8, v5, :cond_8

    const-string v8, "enemies"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v8, 0x0

    :goto_5
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_7

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;

    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-direct {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;-><init>(Lorg/json/JSONObject;)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->enemies:[Ljava/util/Map;

    aget-object v11, v11, v5

    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->id:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_8
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Enemy level identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    const/16 v2, 0x53

    if-ne v6, v2, :cond_f

    .line 60
    const-string v2, "battle/art.json"

    const/high16 v4, 0x80000

    invoke-static {v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "rows"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x0

    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    const/4 v5, 0x0

    :goto_6
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_d

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "file"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "[0-9]{3}-[0-3]\\.png"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "battle/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x20000

    invoke-static {v1, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v7

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->hex([B)Ljava/lang/String;

    move-result-object v8

    const-string v9, "sha256"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    array-length v8, v7

    const/4 v9, 0x0

    invoke-static {v7, v9, v8, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v7

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/16 v10, 0x100

    if-gt v8, v10, :cond_a

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/16 v10, 0xf0

    if-gt v8, v10, :cond_a

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->artwork:Ljava/util/Map;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "model"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "variant"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_6

    :cond_a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native artwork bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native artwork mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native artwork path"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_d
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->artwork:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v2, 0x23

    if-ne v1, v2, :cond_e

    .line 61
    return-void

    .line 60
    :cond_e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native artwork coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 59
    :cond_f
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native enemy coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 58
    :cond_10
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native lock coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 57
    :cond_11
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native event coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_12
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Event level count"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 56
    :cond_13
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original level count"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_14
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native boundary table"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_15
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original map catalog"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 55
    :cond_16
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original maze mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static arrival([I)Ljava/lang/String;
    .locals 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "To level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    aget v1, p0, v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p0, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    aget p0, p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static compass(I)Ljava/lang/String;
    .locals 1

    .line 68
    if-nez p0, :cond_0

    const-string p0, "north"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "east"

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string p0, "south"

    goto :goto_0

    :cond_2
    const-string p0, "west"

    :goto_0
    return-object p0
.end method

.method static data(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/swords_and_serpents_nes/"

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

    const-string v0, "Native asset size"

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

    .line 70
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

.method static ints(Lorg/json/JSONArray;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-direct {v1, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public art(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;)Landroid/graphics/Bitmap;
    .locals 3

    .line 66
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->artwork:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->model:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->palette:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    :goto_0
    return-object p1
.end method

.method public boundary(IIII)I
    .locals 2

    .line 62
    if-ltz p1, :cond_1

    const/16 v0, 0xf

    if-gt p1, v0, :cond_1

    if-ltz p2, :cond_1

    if-gt p2, v0, :cond_1

    if-ltz p3, :cond_1

    if-gt p3, v0, :cond_1

    if-ltz p4, :cond_1

    const/4 v1, 0x3

    if-gt p4, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->cells:[B

    mul-int/lit16 p1, p1, 0x200

    mul-int/lit8 p3, p3, 0x10

    add-int/2addr p3, p2

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    div-int/lit8 p2, p4, 0x2

    add-int/2addr p1, p2

    aget-byte p1, v1, p1

    and-int/lit16 p1, p1, 0xff

    rem-int/lit8 p4, p4, 0x2

    if-nez p4, :cond_0

    ushr-int/lit8 p1, p1, 0x4

    goto :goto_0

    :cond_0
    and-int/2addr p1, v0

    :goto_0
    return p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native maze coordinate"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public boundaryBehavior(I)I
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->behavior:[I

    and-int/lit8 p1, p1, 0xf

    aget p1, v0, p1

    return p1
.end method

.method public enemy(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->enemies:[Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    aget-object v0, v0, v1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyType:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;

    return-object p1
.end method

.method public locked(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;III)Z
    .locals 6

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->locks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v3, 0x0

    aget v4, v1, v3

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    if-ne v4, v5, :cond_0

    aget v4, v1, v2

    if-ne v4, p2, :cond_0

    const/4 v4, 0x2

    aget v4, v1, v4

    if-ne v4, p3, :cond_0

    const/4 v4, 0x3

    aget v4, v1, v4

    if-ne v4, p4, :cond_0

    const/4 p2, 0x4

    aget p2, v1, p2

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->flag(I)I

    move-result p1

    const/16 p2, 0xff

    if-eq p1, p2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :cond_2
    :goto_0
    return v2
.end method
