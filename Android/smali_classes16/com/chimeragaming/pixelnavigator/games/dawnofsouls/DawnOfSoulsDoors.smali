.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;
.super Ljava/lang/Object;
.source "DawnOfSoulsDoors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/final_fantasy_i_ii_dawn_of_souls_mob22/doors/"


# instance fields
.field private final context:Landroid/content/Context;

.field private final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private final maps:Lorg/json/JSONObject;

.field private final tilesets:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->frames:Ljava/util/Map;

    .line 28
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->context:Landroid/content/Context;

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "games/final_fantasy_i_ii_dawn_of_souls_mob22/doors/catalog.json"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 30
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 31
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 32
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 33
    const-string v0, "maps"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->maps:Lorg/json/JSONObject;

    const-string v0, "tilesets"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->tilesets:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 35
    :cond_1
    return-void

    .line 29
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method


# virtual methods
.method drawings(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actorModeMask:I

    and-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->maps:Lorg/json/JSONObject;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 40
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_4

    .line 41
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->tilesets:Lorg/json/JSONObject;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->tilesetId:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "frames"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 42
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 43
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_9

    .line 44
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 45
    const-string v6, "tileX"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "tileY"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 46
    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorX:I

    if-ne v6, v8, :cond_2

    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorY:I

    if-eq v7, v8, :cond_8

    :cond_2
    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorOtherX:I

    if-ne v6, v8, :cond_3

    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorOtherY:I

    if-ne v7, v8, :cond_3

    .line 47
    goto/16 :goto_3

    .line 48
    :cond_3
    const-string v8, "frame"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 49
    const-string v8, "file"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->frames:Ljava/util/Map;

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    .line 50
    if-nez v9, :cond_7

    .line 51
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->context:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "games/final_fantasy_i_ii_dawn_of_souls_mob22/doors/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9

    .line 52
    :try_start_0
    new-instance v10, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v10}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v3, v10, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 53
    const/4 v11, 0x0

    invoke-static {v9, v11, v10}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 54
    if-eqz v10, :cond_5

    .line 55
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    const-string v12, "offsetX"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "offsetY"

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v11, v10, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;-><init>(Landroid/graphics/Bitmap;II)V

    .line 56
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;->frames:Ljava/util/Map;

    invoke-interface {v5, v8, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    if-eqz v9, :cond_4

    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 59
    :cond_4
    move-object v9, v11

    goto :goto_2

    .line 54
    :cond_5
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Missing native door frame"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    :catchall_0
    move-exception p1

    if-eqz v9, :cond_6

    :try_start_2
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    throw p1

    .line 59
    :cond_7
    :goto_2
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;

    mul-int/lit8 v6, v6, 0x10

    add-int/lit8 v6, v6, 0x8

    mul-int/lit8 v7, v7, 0x10

    add-int/lit8 v7, v7, 0x8

    invoke-direct {v5, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;-><init>(IILcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    :cond_8
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 61
    :cond_9
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 40
    :cond_a
    :goto_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
