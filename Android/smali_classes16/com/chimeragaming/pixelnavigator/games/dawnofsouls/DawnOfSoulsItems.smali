.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;
.super Ljava/lang/Object;
.source "DawnOfSoulsItems.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItemSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/final_fantasy_i_ii_dawn_of_souls_mob22/"


# instance fields
.field private cachedSocItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;",
            ">;"
        }
    .end annotation
.end field

.field private cachedSocKey:I

.field private final chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

.field private final closed:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;",
            ">;>;"
        }
    .end annotation
.end field

.field private final opened:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

.field private final socFloors:Lorg/json/JSONObject;

.field private final socMaps:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->maps:Ljava/util/Map;

    .line 23
    const/4 v2, 0x4

    new-array v2, v2, [Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    .line 25
    const/4 v2, -0x1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->cachedSocKey:I

    .line 26
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->cachedSocItems:Ljava/util/List;

    .line 29
    const-string v2, "items/catalog.json"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 30
    const-string v3, "flagAddress"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/32 v5, 0x2002074

    cmp-long v3, v3, v5

    if-nez v3, :cond_3

    const-string v3, "flagBytes"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_3

    .line 31
    const-string v3, "flagOrder"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "lsb-first"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 33
    const-string v3, "socMaps"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->socMaps:Lorg/json/JSONObject;

    const-string v3, "socFloors"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->socFloors:Lorg/json/JSONObject;

    .line 34
    const-string v3, "maps"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 35
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 36
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    .line 37
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 38
    nop

    :goto_1
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v6, v9, :cond_1

    .line 39
    invoke-virtual {v7, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 40
    const-string v10, "id"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 41
    if-ltz v12, :cond_0

    const/16 v10, 0x100

    if-ge v12, v10, :cond_0

    .line 42
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;

    const-string v11, "x"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v11, "y"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v11, "kind"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 43
    const-string v11, "contents"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v16

    const-string v11, "label"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object v11, v10

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;-><init>(IIILjava/lang/String;JLjava/lang/String;)V

    .line 42
    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 41
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid native chest ID"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 45
    :cond_1
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->maps:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    goto :goto_0

    .line 47
    :cond_2
    const-string v3, "sprites/catalog.json"

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "objects"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 48
    const-string v4, "chest"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "frames"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 49
    const-string v4, "chestClosedFrame"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->frame(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    move-result-object v4

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->closed:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    .line 50
    const-string v4, "chestOpenedFrame"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->frame(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->opened:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    .line 51
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->closed:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    aput-object v4, v2, v6

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->opened:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    const/4 v5, 0x1

    aput-object v4, v2, v5

    .line 52
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    const-string v4, "085b9edc"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->frame(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v2, v5

    .line 53
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    const-string v4, "085b9ee6"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->frame(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    move-result-object v1

    const/4 v3, 0x3

    aput-object v1, v2, v3

    .line 54
    return-void

    .line 32
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Chest collection format differs from native FF1"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static frame(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/final_fantasy_i_ii_dawn_of_souls_mob22/sprites/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 109
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 110
    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 111
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const-string v2, "width"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const-string v2, "height"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 113
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    const-string v2, "offsetX"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "offsetY"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v1, v0, v2, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;-><init>(Landroid/graphics/Bitmap;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 113
    :cond_0
    return-object v1

    .line 112
    :cond_1
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Native chest artwork is incomplete"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
.end method

.method private static json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/final_fantasy_i_ii_dawn_of_souls_mob22/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 102
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 103
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 104
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 104
    :cond_1
    return-object v0

    .line 101
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method


# virtual methods
.method public chest(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
    .locals 2

    .line 94
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->collected(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Z

    move-result v0

    .line 95
    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->temporary:Z

    if-eqz v1, :cond_0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->mode:I

    if-nez p1, :cond_0

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actorModeMask:I

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_0

    add-int/lit8 v0, v0, 0x2

    .line 96
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->chestFrames:[Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    aget-object p1, p1, v0

    return-object p1
.end method

.method chest(Z)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
    .locals 0

    .line 98
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->opened:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->closed:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    :goto_0
    return-object p1
.end method

.method public collected(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Z
    .locals 1

    .line 91
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->temporary:Z

    if-eqz v0, :cond_1

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socCollectedMask:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->id:I

    and-int/lit16 p1, p1, 0x7fff

    const/4 v0, 0x1

    shl-int p1, v0, p1

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->id:I

    invoke-virtual {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestCollected(I)Z

    move-result v0

    :goto_0
    return v0
.end method

.method items(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->maps:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 57
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public items(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->items(I)Ljava/util/List;

    move-result-object v2

    .line 61
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    const/16 v4, 0x87

    if-lt v3, v4, :cond_a

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socValid:Z

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 62
    :cond_0
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socDungeon:I

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socFloor:I

    shl-int/lit8 v4, v4, 0xc

    or-int/2addr v3, v4

    .line 63
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->cachedSocKey:I

    if-eq v3, v4, :cond_4

    .line 64
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 65
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->socMaps:Lorg/json/JSONObject;

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 66
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->socFloors:Lorg/json/JSONObject;

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socDungeon:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 67
    if-eqz v2, :cond_3

    if-eqz v5, :cond_3

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socFloor:I

    if-ltz v6, :cond_3

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socFloor:I

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 68
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socFloor:I

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v5

    .line 69
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 70
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "ordinal"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 71
    if-ltz v8, :cond_2

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lt v8, v9, :cond_1

    goto :goto_1

    .line 72
    :cond_1
    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 73
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;

    const v10, 0x8000

    or-int v11, v8, v10

    const-string v8, "x"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v8, "y"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 74
    const-string v8, "kind"

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v8, "contents"

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v16

    const-string v8, "label"

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 75
    const-string v9, "mode"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    const/16 v18, 0x1

    move-object v10, v15

    move-object v7, v15

    move-wide/from16 v15, v16

    move-object/from16 v17, v8

    invoke-direct/range {v10 .. v19}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;-><init>(IIILjava/lang/String;JLjava/lang/String;ZI)V

    .line 73
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    :cond_2
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 78
    :cond_3
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->cachedSocItems:Ljava/util/List;

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->cachedSocKey:I

    .line 80
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 81
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;->cachedSocItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;

    .line 82
    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->temporary:Z

    if-nez v5, :cond_6

    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestsVisible:Z

    if-eqz v5, :cond_5

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 83
    :cond_6
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->id:I

    and-int/lit16 v5, v5, 0x7fff

    .line 84
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socPresenceMask:I

    const/4 v7, 0x1

    shl-int v5, v7, v5

    and-int/2addr v5, v6

    if-nez v5, :cond_7

    goto :goto_2

    .line 85
    :cond_7
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->mode:I

    if-eqz v5, :cond_8

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actorModeMask:I

    and-int/lit8 v5, v5, 0x10

    if-nez v5, :cond_8

    goto :goto_2

    .line 86
    :cond_8
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    goto :goto_2

    .line 88
    :cond_9
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 61
    :cond_a
    :goto_3
    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestsVisible:Z

    if-eqz v1, :cond_b

    goto :goto_4

    :cond_b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    :goto_4
    return-object v2
.end method
