.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;
.super Ljava/lang/Object;
.source "PoolRadianceAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;,
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;
    }
.end annotation


# static fields
.field public static final GAME_ID:Ljava/lang/String; = "pool_of_radiance_nes"


# instance fields
.field final actorNames:[Ljava/lang/String;

.field public final chr:[B

.field public final colors:[I

.field final itemNames:[Ljava/lang/String;

.field final items:Lorg/json/JSONObject;

.field final layouts:[[B

.field public final prg:[B

.field final programs:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;",
            ">;"
        }
    .end annotation
.end field

.field final rewardGroups:Lorg/json/JSONArray;

.field final terrain:[B

.field final terrainArt:[Landroid/graphics/Bitmap;

.field final world:Lorg/json/JSONObject;

.field final worlds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->rom(Landroid/content/Context;)[B

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;-><init>(Landroid/content/Context;[B)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[B)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const/16 v3, 0x40

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->colors:[I

    .line 20
    const/16 v4, 0x21

    new-array v4, v4, [[B

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->layouts:[[B

    const/16 v4, 0x75

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->actorNames:[Ljava/lang/String;

    const/16 v4, 0xe2

    new-array v5, v4, [Ljava/lang/String;

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->itemNames:[Ljava/lang/String;

    const/16 v5, 0x80

    new-array v6, v5, [Landroid/graphics/Bitmap;

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrainArt:[Landroid/graphics/Bitmap;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->worlds:Ljava/util/Map;

    .line 28
    array-length v6, v2

    const v7, 0xa0010

    if-ne v6, v7, :cond_f

    const-string v6, "MD5"

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    array-length v8, v2

    const/16 v9, 0x10

    invoke-static {v2, v9, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->hex([B)Ljava/lang/String;

    move-result-object v6

    const-string v8, "859542620628afcc2b7103b7a27bd72f"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    const v6, 0x80010

    invoke-static {v2, v9, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->prg:[B

    invoke-static {v2, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->chr:[B

    .line 29
    const/16 v2, 0x1e

    new-array v6, v2, [Ljava/util/Map;

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->programs:[Ljava/util/Map;

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v2, :cond_0

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->programs:[Ljava/util/Map;

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    aput-object v10, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 30
    :cond_0
    const-string v2, "maps/mazes.bin"

    const v7, 0x9c40

    invoke-static {v1, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v2

    const-string v7, "SHA-256"

    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->hex([B)Ljava/lang/String;

    move-result-object v8

    const-string v10, "efaaa7d62dbe064b0bc0c10b01d80126458a06955103a9c781486c887319094b"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    const-string v8, "maps/catalog.json"

    const v10, 0x186a0

    invoke-static {v1, v8, v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v10, "levels"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    const/16 v11, 0x1a

    if-ne v10, v11, :cond_d

    move v10, v6

    :goto_1
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v11

    const/16 v12, 0x20

    const-string v13, "id"

    if-ge v10, v11, :cond_2

    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v14, "payloadOffset"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    if-ltz v13, :cond_1

    if-gt v13, v12, :cond_1

    if-ltz v11, :cond_1

    add-int/lit16 v12, v11, 0x400

    array-length v14, v2

    if-gt v12, v14, :cond_1

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->layouts:[[B

    invoke-static {v2, v11, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    aput-object v11, v14, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original maze bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 31
    :cond_2
    const-string v2, "battle/actors.json"

    const/high16 v8, 0x40000

    invoke-static {v1, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v10, "actors"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v10

    const/16 v11, 0x74

    if-ne v10, v11, :cond_c

    move v10, v6

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_3

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->actorNames:[Ljava/lang/String;

    const-string v15, "nameId"

    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v5, "name"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v14, v15

    add-int/lit8 v10, v10, 0x1

    const/16 v5, 0x80

    goto :goto_2

    .line 32
    :cond_3
    const-string v2, "maps/items.json"

    const/high16 v5, 0x100000

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->items:Lorg/json/JSONObject;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->items:Lorg/json/JSONObject;

    const-string v5, "items"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ne v5, v4, :cond_b

    move v4, v6

    :goto_3
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_6

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v10, "identifiedNameBytes"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move v14, v6

    :goto_4
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_5

    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->getInt(I)I

    move-result v15

    if-ge v15, v12, :cond_4

    const v16, 0xe000

    add-int v15, v15, v16

    :cond_4
    int-to-char v15, v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_5
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->itemNames:[Ljava/lang/String;

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_6
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->items:Lorg/json/JSONObject;

    const-string v4, "rewardGroups"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->rewardGroups:Lorg/json/JSONArray;

    .line 33
    const-string v2, "battle/palette.json"

    const/16 v4, 0x4e20

    invoke-static {v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "colors"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move v4, v6

    :goto_5
    if-ge v4, v3, :cond_7

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v5

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->colors:[I

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v11

    shl-int/2addr v11, v9

    const/4 v12, 0x1

    invoke-virtual {v5, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v12

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v11, v12

    const/4 v12, 0x2

    invoke-virtual {v5, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    or-int/2addr v5, v11

    aput v5, v10, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 34
    :cond_7
    const-string v2, "world/terrain.bin"

    const/16 v3, 0x870

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrain:[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrain:[B

    array-length v2, v2

    if-ne v2, v3, :cond_a

    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrain:[B

    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->hex([B)Ljava/lang/String;

    move-result-object v2

    const-string v3, "f37341163e943d3a62a1945bfa06e623a8e15c71f3ae3e42989a37f881a3c92f"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v2, "world/catalog.json"

    const/16 v3, 0x2710

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->json(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->world:Lorg/json/JSONObject;

    const-string v2, "world/original-metatiles.png"

    invoke-static {v1, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object v1

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v6, v2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    array-length v3, v1

    invoke-static {v1, v6, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/16 v3, 0x100

    if-ne v2, v3, :cond_9

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/16 v3, 0x80

    if-ne v2, v3, :cond_9

    :goto_6
    if-ge v6, v3, :cond_8

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrainArt:[Landroid/graphics/Bitmap;

    rem-int/lit8 v4, v6, 0x10

    mul-int/2addr v4, v9

    div-int/lit8 v5, v6, 0x10

    mul-int/2addr v5, v9

    invoke-static {v1, v4, v5, v9, v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 35
    :cond_8
    return-void

    .line 34
    :cond_9
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original wilderness art"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original wilderness mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 32
    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original item coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 31
    :cond_c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original actor coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 30
    :cond_d
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original maze coverage"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Original maze mismatch"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 28
    :cond_f
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Select the supported Pool of Radiance cartridge."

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

    .line 63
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

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pool_of_radiance_nes/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->bytes(Ljava/io/InputStream;I)[B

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

.method static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 60
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x3a

    if-le v0, v2, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x37

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static hex([B)Ljava/lang/String;
    .locals 6

    .line 65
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

    .line 65
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->data(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-direct {v1, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 61
    const-string v0, "nativeLoot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Items"

    goto :goto_0

    :cond_0
    const-string v0, "nativeConversation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Interaction"

    goto :goto_0

    :cond_1
    const-string v0, "partyChoice"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Party action"

    goto :goto_0

    :cond_2
    const-string v0, "battle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Encounter"

    goto :goto_0

    :cond_3
    const-string v0, "hazard"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Hazard"

    goto :goto_0

    :cond_4
    const-string v0, "choice"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "Choice"

    goto :goto_0

    :cond_5
    const-string v0, "region"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "Area transition"

    goto :goto_0

    :cond_6
    const-string p0, "Event"

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$analyze$0(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 50
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static rom(Landroid/content/Context;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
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

    const-string v4, "pool_of_radiance_nes"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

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

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "content:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "file:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    :goto_1
    const v0, 0xa0010

    :try_start_0
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_3

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Select the Pool of Radiance cartridge."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Game profile unavailable"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public actorName(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;)Ljava/lang/String;
    .locals 2

    .line 39
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->nameId:I

    if-lez v0, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->nameId:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->actorNames:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->actorNames:[Ljava/lang/String;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->nameId:I

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->name:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method public analyze(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;
    .locals 46
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/16 v0, 0x400

    new-array v10, v0, [I

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-nez v0, :cond_0

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->hasLayout(I)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    invoke-direct {v0, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Ljava/util/List;[I)V

    return-object v0

    :cond_0
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    const/16 v1, 0x10

    if-eqz v0, :cond_1

    const/16 v0, 0x30

    move v11, v0

    goto :goto_0

    :cond_1
    move v11, v1

    :goto_0
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v0, :cond_2

    const/16 v1, 0x2d

    :cond_2
    move v12, v1

    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    new-array v0, v6, [I

    aput v6, v0, v16

    goto :goto_1

    :cond_3
    new-array v0, v15, [I

    aput v16, v0, v16

    aput v6, v0, v6

    :goto_1
    move-object v5, v0

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v0, :cond_4

    const/16 v0, 0x19

    goto :goto_2

    :cond_4
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    :goto_2
    move v4, v0

    :goto_3
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v0, :cond_5

    const/16 v0, 0x1b

    goto :goto_4

    :cond_5
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    :goto_4
    if-gt v4, v0, :cond_1e

    array-length v2, v5

    move/from16 v1, v16

    :goto_5
    if-ge v1, v2, :cond_1d

    aget v0, v5, v1

    move/from16 v15, v16

    :goto_6
    if-ge v15, v12, :cond_1c

    move/from16 v3, v16

    :goto_7
    if-ge v3, v11, :cond_1b

    move-object/from16 v18, v9

    move/from16 v9, v16

    :goto_8
    const/4 v6, 0x4

    if-ge v9, v6, :cond_1a

    .line 46
    move/from16 v17, v0

    move-object/from16 v0, p0

    move/from16 v19, v1

    move-object/from16 v1, p1

    move/from16 v20, v2

    move v2, v3

    move/from16 v21, v6

    move v6, v3

    move v3, v15

    move/from16 v22, v4

    move v4, v9

    move-object/from16 v23, v5

    move/from16 v5, v17

    move/from16 v25, v6

    move/from16 v24, v11

    const/4 v11, 0x1

    move/from16 v6, v22

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->program(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;IIIII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;

    move-result-object v0

    move/from16 v1, v17

    invoke-virtual {v0, v1, v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->run(II)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v2

    iget-boolean v3, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-nez v3, :cond_8

    if-nez v1, :cond_8

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    move/from16 v4, v25

    invoke-virtual {v7, v3, v4, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->permission(IIII)I

    move-result v3

    mul-int/lit8 v5, v15, 0x10

    add-int/2addr v5, v4

    mul-int/lit8 v5, v5, 0x4

    add-int/2addr v5, v9

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v17, 0x7144

    aget v6, v6, v17

    const/16 v11, 0x80

    if-lt v6, v11, :cond_6

    const/4 v6, 0x2

    goto :goto_9

    :cond_6
    if-nez v3, :cond_7

    const/4 v6, 0x1

    goto :goto_9

    :cond_7
    move/from16 v6, v16

    :goto_9
    aput v6, v10, v5

    goto :goto_a

    :cond_8
    move/from16 v4, v25

    .line 47
    :goto_a
    if-eqz v2, :cond_19

    const-string v3, "region"

    const-string v5, "nativeTravel"

    if-nez v1, :cond_a

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    :cond_9
    move-object/from16 v32, v10

    move/from16 v3, v22

    goto/16 :goto_13

    .line 48
    :cond_a
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_b

    :cond_b
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_b
    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    move-object/from16 v17, v6

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "stairs"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    const/16 v25, -0x5b95

    const-string v26, "!"

    const v27, -0xb32601

    const-string v28, "I"

    const v29, -0x7f1f4e

    move-object/from16 v32, v10

    const-string v10, "?"

    if-nez v8, :cond_12

    const-string v8, "trap door"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_12

    const-string v8, "ladder"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_c

    goto :goto_e

    :cond_c
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_d

    :cond_d
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "nativeLoot"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    move/from16 v29, v27

    move-object/from16 v3, v28

    goto :goto_11

    :cond_e
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "battle"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "hazard"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    goto :goto_c

    :cond_f
    const v29, -0x516701

    move-object v3, v10

    goto :goto_11

    :cond_10
    :goto_c
    move/from16 v29, v25

    move-object/from16 v3, v26

    goto :goto_11

    :cond_11
    :goto_d
    const-string v3, "T"

    goto :goto_11

    :cond_12
    :goto_e
    const-string v3, "down"

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_13

    const-string v3, "D"

    goto :goto_f

    :cond_13
    const-string v3, "up"

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_14

    const-string v3, "U"

    goto :goto_f

    :cond_14
    const-string v3, "S"

    :goto_f
    const-string v5, "stairs going down"

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_15

    const-string v6, "Stairs down"

    goto :goto_10

    :cond_15
    const-string v5, "stairs going up"

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_16

    const-string v6, "Stairs up"

    goto :goto_10

    :cond_16
    move-object/from16 v6, v17

    :goto_10
    move-object/from16 v17, v6

    .line 49
    :goto_11
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->source:I

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v5

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    invoke-virtual {v7, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->outcomes(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;I)I

    move-result v0

    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_17

    move-object/from16 v27, v26

    goto :goto_12

    :cond_17
    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_18

    move/from16 v25, v27

    move-object/from16 v27, v28

    goto :goto_12

    .line 50
    :cond_18
    move-object/from16 v27, v3

    move/from16 v25, v29

    :goto_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v3, v22

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->source:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v13, v0, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    filled-new-array {v4, v15, v9}, [I

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v28

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->source:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v29

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v25, v17

    move-object/from16 v26, v11

    filled-new-array/range {v25 .. v31}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v14, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    .line 47
    :cond_19
    move-object/from16 v32, v10

    move/from16 v3, v22

    .line 45
    :goto_13
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v8, p1

    move v0, v1

    move/from16 v1, v19

    move/from16 v2, v20

    move-object/from16 v5, v23

    move/from16 v11, v24

    move-object/from16 v10, v32

    const/4 v6, 0x1

    move/from16 v45, v4

    move v4, v3

    move/from16 v3, v45

    goto/16 :goto_8

    :cond_1a
    move/from16 v19, v1

    move/from16 v20, v2

    move-object/from16 v23, v5

    move/from16 v21, v6

    move-object/from16 v32, v10

    move/from16 v24, v11

    move v1, v0

    move/from16 v45, v4

    move v4, v3

    move/from16 v3, v45

    add-int/lit8 v0, v4, 0x1

    move-object/from16 v8, p1

    move v4, v3

    move-object/from16 v9, v18

    const/4 v6, 0x1

    move v3, v0

    move v0, v1

    move/from16 v1, v19

    goto/16 :goto_7

    :cond_1b
    move/from16 v19, v1

    move/from16 v20, v2

    move v3, v4

    move-object/from16 v23, v5

    move-object/from16 v18, v9

    move-object/from16 v32, v10

    move/from16 v24, v11

    const/16 v21, 0x4

    move v1, v0

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v8, p1

    move/from16 v1, v19

    const/4 v6, 0x1

    goto/16 :goto_6

    :cond_1c
    move/from16 v19, v1

    move/from16 v20, v2

    move v3, v4

    move-object/from16 v23, v5

    move-object/from16 v18, v9

    move-object/from16 v32, v10

    move/from16 v24, v11

    const/16 v21, 0x4

    add-int/lit8 v1, v19, 0x1

    move-object/from16 v8, p1

    const/4 v6, 0x1

    const/4 v15, 0x2

    goto/16 :goto_5

    :cond_1d
    move v3, v4

    move-object/from16 v23, v5

    move-object/from16 v18, v9

    move-object/from16 v32, v10

    move/from16 v24, v11

    add-int/lit8 v4, v3, 0x1

    move-object/from16 v8, p1

    const/4 v6, 0x1

    const/4 v15, 0x2

    goto/16 :goto_3

    .line 52
    :cond_1e
    move-object/from16 v18, v9

    move-object/from16 v32, v10

    move/from16 v24, v11

    const/16 v21, 0x4

    invoke-interface {v13}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    mul-int v11, v24, v12

    mul-int/lit8 v11, v11, 0x4

    if-ne v3, v11, :cond_1f

    goto :goto_14

    :cond_1f
    new-instance v3, Ljava/util/TreeSet;

    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    const/4 v6, 0x1

    aget v8, v5, v6

    mul-int v8, v8, v24

    aget v5, v5, v16

    add-int/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_20
    :goto_16
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2c

    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    new-instance v5, Ljava/util/ArrayDeque;

    invoke-direct {v5}, Ljava/util/ArrayDeque;-><init>()V

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :goto_17
    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_26

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_21

    goto :goto_17

    :cond_21
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    rem-int v8, v6, v24

    div-int v9, v6, v24

    if-lez v8, :cond_22

    add-int/lit8 v10, v6, -0x1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v8, v8, 0x1

    move/from16 v10, v24

    if-ge v8, v10, :cond_23

    add-int/lit8 v8, v6, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_23
    if-lez v9, :cond_24

    sub-int v8, v6, v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v9, v9, 0x1

    if-ge v9, v12, :cond_25

    add-int/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_25
    move/from16 v24, v10

    goto :goto_17

    :cond_26
    move/from16 v10, v24

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v8, 0x0

    move-wide/from16 v19, v8

    :goto_18
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_27

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    rem-int v11, v6, v10

    move v13, v12

    int-to-double v11, v11

    add-double/2addr v8, v11

    div-int/2addr v6, v10

    int-to-double v11, v6

    add-double v19, v19, v11

    move v12, v13

    goto :goto_18

    :cond_27
    move v13, v12

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v8, v5

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v5

    int-to-double v5, v5

    div-double v19, v19, v5

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, -0x1

    const-wide v11, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_19
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_29

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    move-object/from16 v17, v0

    rem-int v0, v15, v10

    move-object/from16 v22, v5

    move/from16 v23, v6

    int-to-double v5, v0

    sub-double/2addr v5, v8

    move-wide/from16 v24, v8

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    div-int v0, v15, v10

    move/from16 v26, v13

    move-object v9, v14

    int-to-double v13, v0

    sub-double v13, v13, v19

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    add-double/2addr v5, v7

    cmpg-double v0, v5, v11

    if-gez v0, :cond_28

    move-wide v11, v5

    move v6, v15

    goto :goto_1a

    :cond_28
    move/from16 v6, v23

    :goto_1a
    move-object/from16 v7, p0

    move-object v14, v9

    move-object/from16 v0, v17

    move-object/from16 v5, v22

    move-wide/from16 v8, v24

    move/from16 v13, v26

    goto :goto_19

    :cond_29
    move-object/from16 v17, v0

    move/from16 v23, v6

    move/from16 v26, v13

    move-object v9, v14

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move/from16 v39, v16

    :cond_2a
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    const/4 v6, 0x1

    aget v7, v5, v6

    mul-int/2addr v7, v10

    aget v8, v5, v16

    add-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2a

    const/4 v7, 0x2

    aget v5, v5, v7

    shl-int v5, v6, v5

    or-int v39, v39, v5

    goto :goto_1b

    :cond_2b
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    const/4 v6, 0x6

    aget-object v6, v0, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v34

    rem-int v35, v23, v10

    div-int v36, v23, v10

    const/4 v6, 0x5

    aget-object v6, v0, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v37

    aget-object v6, v0, v21

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v38

    aget-object v40, v0, v16

    const/4 v6, 0x1

    aget-object v41, v0, v6

    const/4 v7, 0x2

    aget-object v42, v0, v7

    const/4 v8, 0x3

    aget-object v0, v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v43

    move-object/from16 v33, v5

    move-object/from16 v44, v4

    invoke-direct/range {v33 .. v44}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;-><init>(IIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/Set;)V

    move-object/from16 v0, v18

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v7, p0

    move-object v14, v9

    move/from16 v24, v10

    move-object/from16 v0, v17

    move/from16 v12, v26

    goto/16 :goto_16

    :cond_2c
    move-object/from16 v17, v0

    move/from16 v26, v12

    move-object v9, v14

    move-object/from16 v0, v18

    move/from16 v10, v24

    const/4 v6, 0x1

    const/4 v7, 0x2

    move-object/from16 v7, p0

    move-object/from16 v0, v17

    goto/16 :goto_14

    .line 53
    :cond_2d
    move-object/from16 v0, v18

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    move-object/from16 v2, p1

    move-object/from16 v3, v32

    invoke-direct {v1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Ljava/util/List;[I)V

    return-object v1
.end method

.method appendReward(Ljava/lang/StringBuilder;[I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    array-length v0, p2

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x3

    aget v0, p2, v0

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    const/4 v2, 0x4

    aget v2, p2, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const-string v3, "\n"

    if-lez v2, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gold"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const/4 v0, 0x5

    aget v1, p2, v0

    if-lez v1, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v0, p2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gems"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const/4 v0, 0x7

    aget p2, p2, v0

    const/4 v0, 0x1

    if-lt p2, v0, :cond_6

    const/16 v1, 0x9a

    if-le p2, v1, :cond_3

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->rewardGroups:Lorg/json/JSONArray;

    sub-int/2addr p2, v0

    invoke-virtual {v1, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "entries"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_6

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "itemId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_5

    const/16 v4, 0xe2

    if-ge v2, v4, :cond_5

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->itemNames:[Ljava/lang/String;

    aget-object v2, v5, v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "charges"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, " (charges "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    const-string v2, "nativeGroup"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "\nRandom item reward"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    :goto_2
    return-void
.end method

.method public boundary(IIII)I
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->layouts:[[B

    aget-object p1, v0, p1

    div-int/lit8 v0, p4, 0x2

    mul-int/lit16 v0, v0, 0x100

    mul-int/lit8 p3, p3, 0x10

    add-int/2addr v0, p3

    add-int/2addr v0, p2

    aget-byte p1, p1, v0

    and-int/lit8 p2, p4, 0x1

    if-nez p2, :cond_0

    const/4 p2, 0x4

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    shr-int/2addr p1, p2

    and-int/lit8 p1, p1, 0xf

    return p1
.end method

.method public describe(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    const/4 v0, 0x0

    move v5, v0

    :goto_0
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->faceMask:I

    const/4 v8, 0x1

    shl-int v2, v8, v5

    and-int/2addr v1, v2

    if-nez v1, :cond_0

    const/4 v1, 0x3

    if-ge v5, v1, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget v3, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->x:I

    iget v4, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->y:I

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->method:I

    iget v7, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->region:I

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->program(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;IIIII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;

    move-result-object v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->method:I

    invoke-virtual {v1, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->run(II)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v2

    if-nez v2, :cond_1

    const-string p1, "This event is no longer active."

    return-object p1

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move v4, v0

    :goto_1
    const/16 v5, 0x18

    if-ge v4, v5, :cond_c

    if-eqz v2, :cond_c

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v6, "text"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "\n\n"

    if-eqz v5, :cond_3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v7, "nativeLoot"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->values:[I

    invoke-virtual {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->appendReward(Ljava/lang/StringBuilder;[I)V

    :goto_2
    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->resume(I)V

    invoke-virtual {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->next(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "choice"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->options:[Ljava/lang/String;

    array-length v2, v1

    move v4, v0

    :goto_3
    if-ge v4, v2, :cond_5

    aget-object v5, v1, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_5
    const-string v1, "Choose in the game."

    goto :goto_4

    :cond_6
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "battle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v2, 0x6dd5

    aget v1, v1, v2

    if-eqz v1, :cond_c

    const-string v1, "\n\nEncounter"

    goto :goto_4

    :cond_7
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "region"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v1, "\n\nArea transition."

    :goto_4
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_8
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v5, "nativeConversation"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->source:I

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v2

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->outcomes(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;I)I

    move-result v1

    and-int/2addr v1, v8

    if-eqz v1, :cond_9

    const-string v1, "\n\nA battle is a possible outcome of this interaction."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    const-string v1, "\n\nContinue the interaction in the game."

    goto :goto_4

    :cond_a
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    const-string v4, "nativeTravel"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "\n\nTravel or map interaction."

    goto :goto_4

    :cond_b
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_c
    :goto_5
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->faceMask:I

    const/16 v2, 0xf

    if-eq v1, v2, :cond_e

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-nez p1, :cond_e

    const-string p1, "\n\nFacing: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "south"

    const-string v1, "west"

    const-string v2, "north"

    const-string v4, "east"

    filled-new-array {v2, v4, p1, v1}, [Ljava/lang/String;

    move-result-object p1

    :goto_6
    const/4 v1, 0x4

    if-ge v0, v1, :cond_e

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->faceMask:I

    shl-int v2, v8, v0

    and-int/2addr v1, v2

    if-eqz v1, :cond_d

    aget-object v1, p1, v0

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_e
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hasLayout(I)Z
    .locals 1

    .line 36
    if-ltz p1, :cond_0

    const/16 v0, 0x21

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->layouts:[[B

    aget-object p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method outcomes(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;I)I
    .locals 16

    .line 56
    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x2

    mul-int/lit8 v0, p2, 0x2

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v6, 0x6dd5

    aget v5, v5, v6

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_0

    move v5, v7

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    add-int/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    move v5, v6

    :cond_1
    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v8, 0x2000

    if-ge v0, v8, :cond_10

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    div-int/lit8 v8, v0, 0x2

    and-int/lit8 v0, v0, 0x1

    :try_start_0
    invoke-virtual {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v10, 0x24

    if-ne v9, v10, :cond_3

    if-eqz v0, :cond_1

    or-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    const/16 v10, 0x27

    if-ne v9, v10, :cond_7

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    array-length v11, v10

    move v12, v6

    move v13, v12

    :goto_2
    if-ge v12, v11, :cond_6

    aget-object v14, v10, v12

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    if-eqz v15, :cond_4

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    if-ne v15, v4, :cond_5

    :cond_4
    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->value:I

    if-eqz v14, :cond_5

    move v13, v7

    :cond_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_6
    if-eqz v13, :cond_7

    or-int/lit8 v5, v5, 0x2

    :cond_7
    const/16 v10, 0x1c

    if-ne v9, v10, :cond_8

    move v0, v6

    :cond_8
    const/16 v10, 0xb

    if-ne v9, v10, :cond_9

    move v0, v7

    :cond_9
    if-eqz v9, :cond_1

    const/16 v10, 0x13

    if-eq v9, v10, :cond_1

    const/16 v10, 0x20

    if-eq v9, v10, :cond_1

    const/16 v10, 0x38

    if-ne v9, v10, :cond_a

    goto :goto_1

    :cond_a
    if-eq v9, v7, :cond_e

    if-ne v9, v4, :cond_b

    goto :goto_5

    :cond_b
    const/16 v10, 0x25

    if-eq v9, v10, :cond_d

    const/16 v10, 0x26

    if-ne v9, v10, :cond_c

    goto :goto_3

    :cond_c
    const/16 v10, 0x16

    if-lt v9, v10, :cond_f

    const/16 v10, 0x1b

    if-gt v9, v10, :cond_f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    invoke-virtual {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v9

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    mul-int/2addr v9, v4

    add-int/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_d
    :goto_3
    move v9, v4

    :goto_4
    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    array-length v10, v10

    if-ge v9, v10, :cond_f

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    aget-object v10, v10, v9

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    mul-int/2addr v10, v4

    add-int/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_e
    :goto_5
    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    aget-object v10, v10, v6

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    mul-int/2addr v10, v4

    add-int/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    if-ne v9, v7, :cond_f

    goto/16 :goto_1

    :cond_f
    :goto_6
    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    mul-int/2addr v8, v4

    add-int/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_1

    :cond_10
    return v5
.end method

.method public permission(IIII)I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->layouts:[[B

    aget-object p1, v0, p1

    mul-int/lit8 p3, p3, 0x10

    add-int/lit16 p3, p3, 0x300

    add-int/2addr p3, p2

    aget-byte p1, p1, p3

    and-int/lit16 p1, p1, 0xff

    mul-int/lit8 p4, p4, 0x2

    shr-int/2addr p1, p4

    and-int/lit8 p1, p1, 0x3

    return p1
.end method

.method public program(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;IIII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->program(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;IIIII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;

    move-result-object p1

    return-object p1
.end method

.method public program(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;IIIII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->prg:[B

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->programs:[Ljava/util/Map;

    aget-object v5, v0, p6

    move-object v0, v6

    move v4, p6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;-><init>([B[B[BILjava/util/Map;)V

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    if-eq p6, v0, :cond_0

    iget-object p6, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v0, 0x7612

    const/16 v2, 0x7632

    invoke-static {p6, v0, v2, v1}, Ljava/util/Arrays;->fill([IIII)V

    :cond_0
    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz p1, :cond_1

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p6, 0x75d5

    aput p2, p1, p6

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p6, 0x75d6

    aput p3, p1, p6

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    mul-int/lit8 p4, p4, 0x2

    const/16 p6, 0x605

    aput p4, p1, p6

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p4, 0x606

    aput p2, p1, p4

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p2, 0x607

    aput p3, p1, p2

    goto :goto_0

    :cond_1
    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p6, 0x600

    aput p2, p1, p6

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p2, 0x601

    aput p3, p1, p2

    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p2, 0x602

    aput p4, p1, p2

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeCell()V

    :goto_0
    iget-object p1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/4 p2, 0x3

    if-ne p5, p2, :cond_2

    const/4 v1, 0x1

    :cond_2
    const/16 p2, 0x7152

    aput v1, p1, p2

    return-object v6
.end method

.method questMask(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)I
    .locals 6

    .line 40
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_2

    aget v4, v1, v2

    invoke-virtual {p1, v4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->read(I)I

    move-result v4

    const/4 v5, 0x3

    if-ne v2, v5, :cond_0

    const/16 v5, 0x80

    goto :goto_1

    :cond_0
    const/16 v5, 0xfe

    :goto_1
    if-lt v4, v5, :cond_1

    const/4 v4, 0x1

    shl-int/2addr v4, v2

    or-int/2addr v3, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3

    nop

    :array_0
    .array-data 4
        0x76c7
        0x76c8
        0x76c6
        0x76bb
        0x76c9
        0x76c5
    .end array-data
.end method

.method public richText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 11

    .line 57
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const v4, 0xe000

    sub-int/2addr v3, v4

    if-ltz v3, :cond_4

    const/16 v4, 0x1f

    if-le v3, v4, :cond_0

    goto :goto_3

    :cond_0
    const/16 v4, 0x40

    new-array v4, v4, [I

    move v5, v1

    :goto_1
    const/16 v6, 0x8

    const/4 v7, 0x1

    if-ge v5, v6, :cond_3

    move v8, v1

    :goto_2
    if-ge v8, v6, :cond_2

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->chr:[B

    mul-int/lit8 v10, v3, 0x10

    add-int/2addr v10, v6

    add-int/2addr v10, v5

    aget-byte v9, v9, v10

    rsub-int/lit8 v10, v8, 0x7

    shr-int/2addr v9, v10

    and-int/2addr v9, v7

    if-eqz v9, :cond_1

    mul-int/lit8 v9, v5, 0x8

    add-int/2addr v9, v8

    const v10, -0x1c1201

    aput v10, v4, v9

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v6, v6, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v1, v1, v3, v3}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    new-instance v3, Landroid/text/style/ImageSpan;

    invoke-direct {v3, v4, v7}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    add-int/lit8 v4, v2, 0x1

    const/16 v5, 0x21

    invoke-virtual {v0, v3, v2, v4, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method public terrain(IILcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrain:[B

    mul-int/lit8 v1, p2, 0x30

    add-int/2addr v1, p1

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, p3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->questMask(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)I

    move-result p3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->world:Lorg/json/JSONObject;

    const-string v2, "special"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_2

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "row"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, p2, :cond_1

    const-string v6, "column"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, p1, :cond_1

    const-string p1, "flagIndex"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    shl-int p1, v5, p1

    and-int/2addr p1, p3

    if-eqz p1, :cond_0

    const-string p1, "tile"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    and-int/lit8 p1, p3, 0x20

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->world:Lorg/json/JSONObject;

    const-string p3, "riverReplacements"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/16 p3, 0x21

    if-ge p2, p3, :cond_3

    goto :goto_1

    :cond_3
    move v2, v5

    :goto_1
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "source"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    const-string p3, "target"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p3

    sub-int/2addr p3, v5

    :goto_2
    if-ltz p3, :cond_5

    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v1

    if-ne v0, v1, :cond_4

    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->getInt(I)I

    move-result p1

    return p1

    :cond_4
    add-int/lit8 p3, p3, -0x1

    goto :goto_2

    :cond_5
    return v0
.end method

.method public declared-synchronized worldArt(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)Landroid/graphics/Bitmap;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 42
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->questMask(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->worlds:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    :goto_0
    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x300

    const/16 v3, 0x2d0

    invoke-static {v2, v3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    move v5, v4

    :goto_1
    const/16 v6, 0x2d

    if-ge v5, v6, :cond_2

    move v6, v4

    :goto_2
    const/16 v7, 0x30

    if-ge v6, v7, :cond_1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrainArt:[Landroid/graphics/Bitmap;

    invoke-virtual {p0, v6, v5, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->terrain(IILcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)I

    move-result v8

    and-int/lit8 v8, v8, 0x7f

    aget-object v7, v7, v8

    mul-int/lit8 v8, v6, 0x10

    int-to-float v8, v8

    mul-int/lit8 v9, v5, 0x10

    int-to-float v9, v9

    invoke-virtual {v2, v7, v8, v9, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->worlds:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    const/4 v2, 0x2

    if-le p1, v2, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->worlds:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->worlds:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 42
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
