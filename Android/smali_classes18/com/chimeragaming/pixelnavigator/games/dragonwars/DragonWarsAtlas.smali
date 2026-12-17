.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;
.super Ljava/lang/Object;
.source "DragonWarsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;
    }
.end annotation


# static fields
.field public static final GAME_ID:Ljava/lang/String; = "dragon_wars_nes"


# instance fields
.field public final areaNames:[Ljava/lang/String;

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

.field public final chr:[B

.field final context:Landroid/content/Context;

.field public final enemyNames:[Ljava/lang/String;

.field final entries:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;",
            ">;"
        }
    .end annotation
.end field

.field public final flags:[I

.field final hashes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final heights:[I

.field public final itemNames:[Ljava/lang/String;

.field final maps:[[B

.field final patches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;",
            ">;"
        }
    .end annotation
.end field

.field public final prg:[B

.field final programs:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;",
            ">;"
        }
    .end annotation
.end field

.field public final widths:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->rom(Landroid/content/Context;)[B

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;-><init>(Landroid/content/Context;[B)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[B)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 12
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const/16 v3, 0x20

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->heights:[I

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->flags:[I

    new-array v4, v3, [Ljava/lang/String;

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->areaNames:[Ljava/lang/String;

    const/16 v4, 0x100

    new-array v5, v4, [Ljava/lang/String;

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->itemNames:[Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->enemyNames:[Ljava/lang/String;

    new-array v4, v3, [[B

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->maps:[[B

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->patches:Ljava/util/List;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hashes:Ljava/util/Map;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->artwork:Ljava/util/Map;

    .line 12
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->context:Landroid/content/Context;

    array-length v4, v2

    const v5, 0x60010

    if-ne v4, v5, :cond_13

    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hex([B)Ljava/lang/String;

    move-result-object v6

    const-string v7, "37079e812285e857d1d7ac0b23e69d56713f9f3cfc1fef8785278f8e4be4321f"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    const/16 v6, 0x10

    const v7, 0x40010

    invoke-static {v2, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    invoke-static {v2, v7, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->chr:[B

    new-array v2, v3, [Ljava/util/List;

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->entries:[Ljava/util/List;

    new-array v2, v3, [Ljava/util/Map;

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->programs:[Ljava/util/Map;

    const-string v2, "maps/maps.bin"

    const/16 v5, 0x5a70

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v2

    array-length v6, v2

    if-ne v6, v5, :cond_12

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hex([B)Ljava/lang/String;

    move-result-object v4

    const-string v5, "a0cec8e6b81c47b90bba70cb77ea0ca63cc477bf3f35c43cb6aae8346eddac73"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    const-string v4, "maps/catalog.json"

    const v5, 0x186a0

    invoke-static {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "maps"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ne v6, v3, :cond_11

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const-string v8, "bytes"

    const/4 v9, 0x2

    if-ge v7, v3, :cond_2

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "id"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    if-ne v11, v7, :cond_1

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    const-string v12, "width"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    aput v12, v11, v7

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->heights:[I

    const-string v12, "height"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    aput v12, v11, v7

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->flags:[I

    const-string v12, "flags"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    aput v12, v11, v7

    const-string v11, "payloadOffset"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    aget v10, v10, v7

    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    aget v12, v12, v7

    if-ne v10, v12, :cond_0

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->heights:[I

    aget v10, v10, v7

    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    aget v12, v12, v7

    if-ne v10, v12, :cond_0

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    aget v10, v10, v7

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->heights:[I

    aget v12, v12, v7

    mul-int/2addr v10, v12

    mul-int/2addr v10, v9

    if-ne v8, v10, :cond_0

    if-ltz v11, :cond_0

    add-int/2addr v8, v11

    array-length v9, v2

    if-gt v8, v9, :cond_0

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->maps:[[B

    invoke-static {v2, v11, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    aput-object v8, v9, v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->entries:[Ljava/util/List;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    aput-object v9, v8, v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->programs:[Ljava/util/Map;

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    aput-object v9, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original map bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original map identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 13
    :cond_2
    const-string v2, "maps/names.json"

    const v4, 0x30d40

    invoke-static {v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "areas"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->areaNames:[Ljava/lang/String;

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->strings(Lorg/json/JSONArray;[Ljava/lang/String;)V

    const-string v4, "items"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->itemNames:[Ljava/lang/String;

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->strings(Lorg/json/JSONArray;[Ljava/lang/String;)V

    const-string v4, "enemies"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->enemyNames:[Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->strings(Lorg/json/JSONArray;[Ljava/lang/String;)V

    const-string v2, "maps/passages.json"

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "rows"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v7, 0x1f

    if-ne v5, v7, :cond_10

    move v5, v6

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v10, 0x1

    if-ge v5, v7, :cond_3

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;-><init>()V

    const-string v12, "map"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->area:I

    const-string v12, "x"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->x:I

    const-string v12, "y"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->y:I

    const-string v12, "flag"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->flag:I

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    invoke-virtual {v12, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v12

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->a:I

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v10}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    iput v7, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->b:I

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->patches:Ljava/util/List;

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 14
    :cond_3
    move v2, v6

    :goto_2
    if-ge v2, v3, :cond_c

    const/16 v5, 0xf

    if-ge v2, v5, :cond_4

    const/16 v7, 0xa

    goto :goto_3

    :cond_4
    const/16 v7, 0xb

    :goto_3
    if-ge v2, v5, :cond_5

    move v5, v2

    goto :goto_4

    :cond_5
    add-int/lit8 v5, v2, -0xf

    :goto_4
    mul-int/lit16 v7, v7, 0x4000

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    mul-int/2addr v5, v9

    add-int/2addr v5, v7

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->word([BI)I

    move-result v5

    move v8, v6

    :goto_5
    const/16 v11, 0x3e8

    if-ge v8, v11, :cond_b

    add-int v11, v7, v5

    add-int/lit16 v11, v11, -0x8000

    if-lt v11, v7, :cond_a

    add-int/lit8 v12, v11, 0x3

    add-int/lit16 v13, v7, 0x4000

    if-gt v12, v13, :cond_a

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    invoke-static {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v12

    const/16 v13, 0xff

    if-ne v12, v13, :cond_6

    move v15, v9

    goto/16 :goto_8

    :cond_6
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;

    invoke-direct {v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;-><init>()V

    iput v5, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->source:I

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    invoke-static {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v12

    iput v12, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->x:I

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    add-int/lit8 v13, v11, 0x1

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v12

    iput v12, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->y:I

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    add-int/lit8 v11, v11, 0x2

    invoke-static {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v11

    ushr-int/lit8 v12, v11, 0x4

    iput v12, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->x:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    aget v13, v13, v2

    if-ge v12, v13, :cond_9

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->y:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->heights:[I

    aget v13, v13, v2

    if-ge v12, v13, :cond_9

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    const/4 v13, 0x4

    if-gt v12, v13, :cond_9

    and-int/lit8 v11, v11, 0xf

    new-array v12, v9, [I

    const/4 v14, 0x3

    aput v14, v12, v10

    aput v11, v12, v6

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v11, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [[I

    iput-object v11, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->triggers:[[I

    add-int/lit8 v5, v5, 0x3

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    const/16 v11, 0x800

    new-array v11, v11, [B

    const/16 v3, 0x2000

    new-array v3, v3, [B

    iget v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->x:I

    iget v10, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->y:I

    iget v9, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    if-ne v9, v13, :cond_7

    const/16 v18, 0x0

    goto :goto_6

    :cond_7
    iget v9, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    move/from16 v18, v9

    :goto_6
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->programs:[Ljava/util/Map;

    aget-object v20, v9, v2

    const/16 v19, 0x0

    move-object v9, v11

    move-object v11, v14

    move-object v13, v9

    move-object v9, v14

    move-object v14, v3

    move-object v3, v15

    move v15, v2

    move/from16 v16, v6

    move/from16 v17, v10

    invoke-direct/range {v11 .. v20}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;-><init>([B[B[BIIIIILjava/util/Map;)V

    const/4 v6, 0x0

    :goto_7
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->triggers:[[I

    array-length v10, v10

    if-ge v6, v10, :cond_8

    add-int v10, v7, v5

    add-int/lit16 v10, v10, -0x8000

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->triggers:[[I

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    invoke-static {v12, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v12

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    add-int/lit8 v14, v10, 0x1

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v13

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    const/4 v15, 0x2

    add-int/2addr v10, v15

    invoke-static {v14, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->word([BI)I

    move-result v10

    filled-new-array {v12, v13, v10}, [I

    move-result-object v10

    aput-object v10, v11, v6

    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->triggers:[[I

    aget-object v10, v10, v6

    aget v10, v10, v15

    invoke-virtual {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->outcomes(I)I

    add-int/lit8 v5, v5, 0x4

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_8
    const/4 v15, 0x2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->entries:[Ljava/util/List;

    aget-object v6, v6, v2

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move v9, v15

    const/16 v3, 0x20

    const/4 v6, 0x0

    const/4 v10, 0x1

    goto/16 :goto_5

    :cond_9
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original event bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original event address"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    move v15, v9

    :goto_8
    add-int/lit8 v2, v2, 0x1

    move v9, v15

    const/16 v3, 0x20

    const/4 v6, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2

    .line 15
    :cond_c
    const-string v2, "battle/art.json"

    const/high16 v3, 0x80000

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x156

    if-ne v2, v3, :cond_f

    const/4 v6, 0x0

    :goto_9
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v6, v2, :cond_e

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "file"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "[0-9]{2}-[0-9]{3}-[01]\\.png"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hashes:Ljava/util/Map;

    const-string v5, "sha256"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_d
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original portrait path"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 16
    :cond_e
    return-void

    .line 15
    :cond_f
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original portrait coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 13
    :cond_10
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original passage coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 12
    :cond_11
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original map coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_12
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original maze mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_13
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Select the supported Dragon Wars prototype cartridge."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static bytes(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    :try_start_0
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Original file bounds"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method static data(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/dragon_wars_nes/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->bytes(Ljava/io/InputStream;I)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
.end method

.method static hex([B)Ljava/lang/String;
    .locals 6

    .line 27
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

.method static json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-direct {v1, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static rom(Landroid/content/Context;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "com.chimeragaming.pixelnavigator.GameRegistry"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "find"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "INSTANCE"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v4, "dragon_wars_nes"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-string v4, "com.chimeragaming.pixelnavigator.library.GameRomStore"

    invoke-virtual {v1, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v4, Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    const-string v5, "path"

    invoke-virtual {v1, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "Select the Dragon Wars cartridge."

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "content:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "file:"

    if-nez v3, :cond_1

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    :goto_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    :goto_2
    const v0, 0x60010

    :try_start_0
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_4
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_5

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Game profile unavailable"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static strings(Lorg/json/JSONArray;[Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    array-length v1, p1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Original name coverage"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static u([BI)I
    .locals 1

    .line 27
    if-ltz p1, :cond_0

    array-length v0, p0

    if-ge p1, v0, :cond_0

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Original byte bounds"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static word([BI)I
    .locals 1

    .line 27
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public analyze(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;
    .locals 38
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->entries:[Ljava/util/List;

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget-object v3, v3, v4

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->triggers:[[I

    array-length v9, v8

    const-string v10, "?"

    const-string v12, "Interaction"

    const v13, -0x516701

    move-object/from16 v20, v10

    move-object/from16 v18, v12

    move/from16 v21, v13

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_1
    if-ge v12, v9, :cond_1e

    aget-object v15, v8, v12

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->prg:[B

    move-object/from16 v32, v3

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->ram:[B

    move-object/from16 v19, v8

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->sram:[B

    move/from16 v33, v9

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    move-object/from16 v34, v2

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->x:I

    move/from16 v35, v13

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->y:I

    move/from16 v36, v12

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    move-object/from16 v37, v10

    const/4 v10, 0x4

    if-ne v12, v10, :cond_0

    const/16 v29, 0x0

    goto :goto_2

    :cond_0
    iget v10, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    move/from16 v29, v10

    :goto_2
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->programs:[Ljava/util/Map;

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget-object v31, v10, v12

    const/16 v30, 0x0

    move-object/from16 v22, v11

    move-object/from16 v23, v14

    move-object/from16 v24, v3

    move-object/from16 v25, v8

    move/from16 v26, v9

    move/from16 v27, v2

    move/from16 v28, v13

    invoke-direct/range {v22 .. v31}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;-><init>([B[B[BIIIIILjava/util/Map;)V

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v3, 0xb8

    const/4 v8, 0x0

    aget v9, v15, v8

    aput v9, v2, v3

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v3, 0xb9

    const/4 v8, 0x1

    aget v9, v15, v8

    aput v9, v2, v3

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v3, 0x5eb

    aget v9, v15, v8

    aput v9, v2, v3

    const/4 v2, 0x2

    aget v3, v15, v2

    invoke-virtual {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->run(I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v3

    move-object/from16 v10, v20

    move/from16 v13, v35

    const/4 v9, 0x0

    :goto_3
    if-eqz v3, :cond_1c

    const/16 v12, 0x18

    if-ge v9, v12, :cond_1c

    iget-object v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v14, "text"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    iget-object v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->text:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->text:Ljava/lang/String;

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v12, "stair"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_1

    const-string v12, "ladder"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_6

    :cond_1
    const-string v10, "down"

    invoke-virtual {v3, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    const-string v12, "U"

    const-string v13, "D"

    if-eqz v10, :cond_2

    move-object v10, v13

    goto :goto_4

    :cond_2
    const-string v10, "up"

    invoke-virtual {v3, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v10, v12

    goto :goto_4

    :cond_3
    const-string v3, "S"

    move-object v10, v3

    :goto_4
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "Stairs down"

    :goto_5
    move-object/from16 v18, v3

    goto :goto_6

    :cond_4
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "Stairs up"

    goto :goto_5

    :cond_5
    const-string v3, "Stairs / ladder"

    goto :goto_5

    :goto_6
    const v21, -0x7f1f4e

    :cond_6
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->resume(I)V

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->next()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v3

    move v13, v8

    goto :goto_7

    :cond_7
    const/4 v12, 0x0

    iget-object v15, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v14, "portrait"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->resume(I)V

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->next()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v3

    :goto_7
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    :cond_8
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v12, "loot"

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v12, " x"

    const-string v15, "I"

    if-eqz v9, :cond_e

    const/4 v2, 0x0

    :goto_8
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    array-length v9, v9

    if-ge v2, v9, :cond_c

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    aget v9, v9, v2

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    add-int/lit8 v17, v2, 0x1

    aget v11, v11, v17

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    add-int/lit8 v17, v2, 0x2

    aget v14, v14, v17

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v11, v14

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "loot:"

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->node:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->args:[I

    const/16 v16, 0x0

    aget v14, v14, v16

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, ":"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    add-int/lit8 v17, v2, 0x3

    aget v14, v14, v17

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    const/16 v8, 0xec

    if-ne v9, v8, :cond_9

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " gold"

    :goto_9
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_a

    :cond_9
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->itemNames:[Ljava/lang/String;

    aget-object v9, v14, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    if-le v11, v9, :cond_a

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_9

    :cond_a
    const-string v9, ""

    goto :goto_9

    :goto_a
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    add-int/lit8 v2, v2, 0x4

    const/4 v8, 0x1

    goto/16 :goto_8

    :cond_c
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "Items"

    goto :goto_b

    :cond_d
    move-object/from16 v23, v6

    move-object/from16 v2, v37

    const/4 v9, 0x0

    goto/16 :goto_11

    :cond_e
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v9, "item"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "item:"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->node:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->itemNames:[Ljava/lang/String;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    const/4 v8, 0x0

    aget v3, v3, v8

    aget-object v2, v2, v3

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    const-string v2, "Item"

    :goto_b
    move-object/from16 v18, v2

    move-object/from16 v23, v6

    move-object/from16 v20, v15

    move-object/from16 v2, v37

    const/4 v9, 0x0

    const/4 v13, 0x1

    const v21, -0xb32601

    goto/16 :goto_12

    :cond_10
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v9, "requiresItem"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Requires "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->itemNames:[Ljava/lang/String;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    const/4 v9, 0x0

    aget v3, v3, v9

    aget-object v3, v8, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v6

    move-object/from16 v20, v10

    move-object/from16 v2, v37

    :goto_c
    const/4 v9, 0x0

    const/4 v13, 0x1

    goto/16 :goto_12

    :cond_11
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v9, "travel"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_14

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "To "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->areaNames:[Ljava/lang/String;

    const/4 v11, 0x0

    aget v12, v3, v11

    aget-object v9, v9, v12

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    aget v11, v3, v9

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v2, v3, v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v37

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const-string v10, "T"

    const-string v18, "Area transition"

    const v21, -0x7f1f4e

    :cond_12
    move-object/from16 v23, v6

    :cond_13
    :goto_d
    move-object/from16 v20, v10

    goto :goto_c

    :cond_14
    move-object/from16 v2, v37

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v9, "battle"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v14, "!"

    if-eqz v8, :cond_16

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "Encounter"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v11, 0x0

    :goto_e
    iget-object v13, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    const/4 v15, 0x0

    aget v13, v13, v15

    if-ge v11, v13, :cond_15

    iget-object v13, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    mul-int/lit8 v15, v11, 0x3

    add-int/lit8 v17, v15, 0x1

    aget v13, v13, v17

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    add-int/lit8 v18, v15, 0x2

    aget v9, v9, v18

    move-object/from16 v23, v6

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    add-int/lit8 v15, v15, 0x3

    aget v6, v6, v15

    const-string v15, "\n"

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v18, v10

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->enemyNames:[Ljava/lang/String;

    aget-object v10, v10, v13

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " (distance "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/4 v10, 0x1

    add-int/2addr v6, v10

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v9, 0x29

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v10, v18

    move-object/from16 v6, v23

    goto :goto_e

    :cond_15
    move-object/from16 v23, v6

    move-object/from16 v18, v10

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v20, v14

    const/4 v9, 0x0

    const/4 v13, 0x1

    const/16 v21, -0x5b95

    goto/16 :goto_12

    :cond_16
    move-object/from16 v23, v6

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v8, "choice"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18

    const-string v6, "Choose in the game."

    invoke-virtual {v5, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->node:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-virtual {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->outcomes(I)I

    move-result v3

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17

    and-int/lit8 v6, v3, 0x1

    if-eqz v6, :cond_17

    const-string v18, "Items / interaction"

    move-object v10, v15

    const v21, -0xb32601

    goto/16 :goto_d

    :cond_17
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_13

    const-string v18, "Encounter / interaction"

    move-object v10, v14

    const/16 v21, -0x5b95

    goto/16 :goto_d

    :cond_18
    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v8, "payment"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_19

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Choose a party member in the game. Requires "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    const/4 v9, 0x0

    aget v8, v8, v9

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    const/4 v11, 0x1

    aget v3, v3, v11

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v8

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " gold."

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :goto_f
    move-object/from16 v20, v10

    move v13, v11

    goto :goto_12

    :cond_19
    const/4 v9, 0x0

    const/4 v11, 0x1

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v8, "interaction"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v8, "partyEffect"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v8, "chance"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v8, "blocked"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1d

    :cond_1a
    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->text:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1b

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->text:Ljava/lang/String;

    goto :goto_10

    :cond_1b
    const-string v3, "Continue this interaction in the game."

    :goto_10
    invoke-virtual {v5, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1c
    move-object/from16 v23, v6

    move-object/from16 v2, v37

    const/4 v9, 0x0

    :cond_1d
    :goto_11
    move-object/from16 v20, v10

    :goto_12
    add-int/lit8 v12, v36, 0x1

    move-object v10, v2

    move-object/from16 v8, v19

    move-object/from16 v6, v23

    move-object/from16 v3, v32

    move/from16 v9, v33

    move-object/from16 v2, v34

    goto/16 :goto_1

    .line 21
    :cond_1e
    move-object/from16 v34, v2

    move-object/from16 v32, v3

    move/from16 v35, v13

    if-nez v35, :cond_1f

    move-object/from16 v3, v32

    move-object/from16 v2, v34

    goto/16 :goto_0

    :cond_1f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "\n\n"

    if-eqz v5, :cond_21

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_20

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_20
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13

    :cond_21
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_22

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_22
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_23

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_14

    :cond_23
    iget v3, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    const/4 v5, 0x4

    if-ge v3, v5, :cond_24

    const-string v3, "\nFacing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "south"

    const-string v6, "west"

    const-string v8, "north"

    const-string v9, "east"

    filled-new-array {v8, v9, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->facing:I

    aget-object v5, v5, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v5, 0x2e

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_24
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    iget v15, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->source:I

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->x:I

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Header;->y:I

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v19

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v14, v3

    move/from16 v16, v5

    move/from16 v17, v4

    move-object/from16 v22, v2

    invoke-direct/range {v14 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)V

    move-object/from16 v2, v34

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v32

    goto/16 :goto_0

    :cond_25
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->cells(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)[B

    move-result-object v1

    invoke-direct {v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;-><init>(I[BLjava/util/List;)V

    return-object v3
.end method

.method public declared-synchronized art(III)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 22
    :try_start_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "%02d-%03d-%d.png"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    and-int/lit8 p3, p3, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hashes:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    :try_start_1
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->artwork:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_1

    :goto_0
    monitor-exit p0

    return-object p2

    :cond_1
    :try_start_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->context:Landroid/content/Context;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "battle/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const v0, 0x186a0

    invoke-static {p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p2

    const-string p3, "SHA-256"

    invoke-static {p3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p3

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hex([B)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->hashes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    new-instance p3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    array-length v1, p2

    invoke-static {p2, v0, v1, p3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    const/16 v0, 0x100

    if-gt p3, v0, :cond_3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    const/16 v0, 0xf0

    if-gt p3, v0, :cond_3

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->artwork:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    const/16 v0, 0x18

    if-le p3, v0, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->artwork:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->clear()V

    :cond_2
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->artwork:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Original portrait bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1
    throw p1

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Original portrait mismatch"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 22
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public boundary(I[BIII)I
    .locals 5

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    aget v0, v0, p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->heights:[I

    aget v1, v1, p1

    if-nez p5, :cond_0

    mul-int/2addr p4, v0

    add-int/2addr p4, p3

    mul-int/lit8 p4, p4, 0x2

    aget-byte p1, p2, p4

    and-int/lit8 p1, p1, 0xf

    return p1

    :cond_0
    const/4 v2, 0x3

    if-ne p5, v2, :cond_1

    mul-int/2addr p4, v0

    add-int/2addr p4, p3

    mul-int/lit8 p4, p4, 0x2

    aget-byte p1, p2, p4

    and-int/lit16 p1, p1, 0xff

    ushr-int/lit8 p1, p1, 0x4

    return p1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p5, v4, :cond_3

    add-int/2addr p3, v4

    if-lt p3, v0, :cond_2

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->flags:[I

    aget p1, p5, p1

    and-int/2addr p1, v2

    if-nez p1, :cond_2

    return v3

    :cond_2
    mul-int/2addr p4, v0

    rem-int/2addr p3, v0

    add-int/2addr p4, p3

    mul-int/lit8 p4, p4, 0x2

    aget-byte p1, p2, p4

    and-int/lit16 p1, p1, 0xff

    ushr-int/lit8 p1, p1, 0x4

    return p1

    :cond_3
    add-int/2addr p4, v4

    if-lt p4, v1, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->flags:[I

    aget p1, p5, p1

    and-int/2addr p1, v2

    if-nez p1, :cond_4

    return v3

    :cond_4
    rem-int/2addr p4, v1

    mul-int/2addr p4, v0

    add-int/2addr p4, p3

    mul-int/lit8 p4, p4, 0x2

    aget-byte p1, p2, p4

    and-int/lit8 p1, p1, 0xf

    return p1
.end method

.method public cells(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)[B
    .locals 8

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->maps:[[B

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->patches:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->area:I

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    if-ne v4, v5, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->flag:I

    div-int/lit8 v4, v4, 0x8

    add-int/lit16 v4, v4, 0x6a38

    invoke-virtual {p1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->read(I)I

    move-result v4

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->flag:I

    and-int/lit8 v5, v5, 0x7

    const/4 v6, 0x1

    shl-int v5, v6, v5

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->y:I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->widths:[I

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget v5, v5, v7

    mul-int/2addr v4, v5

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->x:I

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    mul-int/lit8 v4, v4, 0x2

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->a:I

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    add-int/2addr v4, v6

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Patch;->b:I

    int-to-byte v3, v3

    aput-byte v3, v0, v4

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public richText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 13

    .line 23
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v1, 0x4

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x1

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    move v2, v3

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_5

    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v6, 0xe000

    sub-int/2addr v5, v6

    if-ltz v5, :cond_4

    const/16 v6, 0xff

    if-le v5, v6, :cond_0

    goto :goto_3

    :cond_0
    div-int/lit8 v6, v5, 0x40

    aget v6, v1, v6

    mul-int/lit16 v6, v6, 0x400

    rem-int/lit8 v5, v5, 0x40

    mul-int/lit8 v5, v5, 0x10

    add-int/2addr v6, v5

    const/16 v5, 0x40

    new-array v5, v5, [I

    move v7, v3

    :goto_1
    const/16 v8, 0x8

    if-ge v7, v8, :cond_3

    move v9, v3

    :goto_2
    if-ge v9, v8, :cond_2

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->chr:[B

    add-int v11, v6, v7

    aget-byte v10, v10, v11

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->chr:[B

    add-int/2addr v11, v8

    aget-byte v11, v12, v11

    or-int/2addr v10, v11

    rsub-int/lit8 v11, v9, 0x7

    shr-int/2addr v10, v11

    and-int/2addr v10, v4

    if-eqz v10, :cond_1

    mul-int/lit8 v10, v7, 0x8

    add-int/2addr v10, v9

    const v11, -0x1c1201

    aput v11, v5, v10

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v8, v8, v9}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v6, v7, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v6, v3}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v6, v3, v3, v5, v5}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    new-instance v5, Landroid/text/style/ImageSpan;

    invoke-direct {v5, v6, v4}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    add-int/lit8 v6, v2, 0x1

    const/16 v7, 0x21

    invoke-virtual {v0, v5, v2, v6, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_5
    return-object v0
.end method
