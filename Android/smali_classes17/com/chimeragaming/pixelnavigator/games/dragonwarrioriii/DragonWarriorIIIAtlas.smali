.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;
.super Ljava/lang/Object;
.source "DragonWarriorIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Part;
    }
.end annotation


# static fields
.field public static final ROOT:Ljava/lang/String; = "games/dragon_warrior_iii/"


# instance fields
.field final actorGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;

.field final assets:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;

.field final backgroundGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;

.field final bridge:[B

.field current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

.field currentScene:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

.field final glyphs:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field public final header:[B

.field lastGraphics0:[B

.field lastGraphics1:[B

.field lastLayout0:[B

.field lastLayout1:[B

.field lastPalette:[B

.field lastRoom:[B

.field lastSceneKey:[B

.field lastWorldState:I

.field final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

.field sourcePath:Ljava/lang/String;

.field final town:[B

.field final volcano:[B

.field final waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;)V

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->maps:Ljava/util/Map;

    .line 22
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x80

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->glyphs:Ljava/util/LinkedHashMap;

    .line 28
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastWorldState:I

    .line 32
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->assets:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;

    .line 33
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "maps/catalog.json"

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 34
    const-string v0, "sourceRom"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "cartridgeHeader"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->header:[B

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->header:[B

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->header:[B

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->header:[B

    array-length v0, v0

    const/16 v2, 0x50

    if-ne v0, v2, :cond_7

    .line 37
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v2, v1

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->maps:Ljava/util/Map;

    const-string v5, "key"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 38
    :cond_1
    const-string v0, "nativeScenes"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_2

    move-object v0, v2

    goto :goto_2

    :cond_2
    const-string v3, "waterfall"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 39
    :goto_2
    const-string v3, "attributes"

    if-nez v0, :cond_3

    move-object v4, v2

    goto :goto_3

    :cond_3
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    const-string v5, "tilemap"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v6

    const-string v7, "objects"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v7

    const-string v8, "backgroundX"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v4, v5, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;-><init>([B[B[BI)V

    :goto_3
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    .line 40
    const-string v0, "actorTables"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 41
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;

    const-string v5, "graphics"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->objects:[B

    :goto_4
    invoke-direct {v4, v5, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;-><init>([B[B[B)V

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;

    .line 42
    const-string v0, "nativeWorldPrograms"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "town"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->town:[B

    const-string v2, "volcano"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->volcano:[B

    const-string v2, "bridge"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bridge:[B

    .line 43
    const-string v0, "backgroundAnimations"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "programs"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 44
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 45
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "frames"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    new-array v7, v6, [[B

    move v8, v1

    :goto_6
    if-ge v8, v6, :cond_5

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v9

    aput-object v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_5
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 46
    :cond_6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;

    invoke-direct {v0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;-><init>(Lorg/json/JSONObject;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->backgroundGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;

    .line 47
    return-void

    .line 36
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native cartridge identity"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static asset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/dragon_warrior_iii/"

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

    .line 54
    const/16 v0, 0x4000

    :try_start_1
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 54
    :cond_1
    return-object v0

    .line 53
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
.end method

.method static color([BI)I
    .locals 1

    .line 240
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result p0

    and-int/lit8 p1, p0, 0x1f

    shl-int/lit8 p1, p1, 0x13

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    shr-int/lit8 v0, p0, 0x5

    and-int/lit8 v0, v0, 0x1f

    shl-int/lit8 v0, v0, 0xb

    or-int/2addr p1, v0

    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    shl-int/lit8 p0, p0, 0x3

    or-int/2addr p0, p1

    return p0
.end method

.method static integer([BI)I
    .locals 1

    .line 59
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method static knownForIds(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;[I)Z
    .locals 10

    .line 196
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    new-array v0, v0, [Z

    .line 197
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_5

    aget v5, p2, v3

    if-gez v5, :cond_0

    :goto_1
    goto :goto_3

    :cond_0
    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    if-lt v5, v6, :cond_1

    return v2

    :cond_1
    aget-boolean v6, v0, v5

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    aput-boolean v4, v0, v5

    .line 198
    move v6, v2

    :goto_2
    const/4 v7, 0x4

    if-ge v6, v7, :cond_4

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->metatiles:[B

    mul-int/lit8 v8, v5, 0x8

    add-int/2addr v8, v6

    add-int/lit8 v9, v8, 0x4

    aget-byte v7, v7, v9

    and-int/lit8 v7, v7, 0x8

    if-eqz v7, :cond_3

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->metatiles:[B

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v7

    xor-int/lit16 v7, v7, 0x80

    mul-int/lit8 v7, v7, 0x10

    const v8, 0x8800

    add-int/2addr v7, v8

    invoke-virtual {p0, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->knownAt(II)Z

    move-result v7

    if-nez v7, :cond_3

    return v2

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 197
    :cond_4
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 200
    :cond_5
    return v4
.end method

.method static synthetic lambda$new$0(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->asset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static localMetatile(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;II)I
    .locals 6

    .line 205
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    .line 206
    const/16 v0, 0xcb1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v0

    if-eqz v0, :cond_0

    and-int/lit8 p0, p2, 0x3

    shl-int/lit8 p0, p0, 0x8

    add-int/2addr p1, p0

    return p1

    .line 207
    :cond_0
    and-int/lit8 v0, p2, 0x1e

    const/4 v1, 0x1

    shr-int/2addr v0, v1

    const/16 v2, 0xcee

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v2

    .line 208
    const/16 v3, 0xf

    if-eq v0, v3, :cond_4

    .line 209
    and-int/2addr v2, v1

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    move v3, v1

    goto :goto_0

    .line 210
    :cond_1
    move v3, v0

    :goto_0
    const/16 v4, 0xc88

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v5

    if-eq v3, v5, :cond_4

    const/16 v5, 0xc89

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v5

    if-eq v3, v5, :cond_4

    .line 211
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v3

    if-eqz v3, :cond_2

    const/16 p1, 0xcea

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p1

    const/16 p2, 0xceb

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p2

    goto :goto_1

    .line 212
    :cond_2
    if-eqz v0, :cond_4

    const/16 p1, 0xcec

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result p0

    if-eqz v2, :cond_3

    sub-int/2addr v0, v1

    add-int/2addr p0, v0

    :cond_3
    and-int/lit16 p1, p0, 0xff

    shr-int/lit8 p2, p0, 0x8

    .line 215
    :cond_4
    :goto_1
    and-int/lit8 p0, p2, 0x1

    shl-int/lit8 p0, p0, 0x8

    add-int/2addr p1, p0

    return p1
.end method

.method static same([B[B)Z
    .locals 0

    .line 60
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0
.end method

.method static sceneBounds(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;II)[I
    .locals 6

    .line 186
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    filled-new-array {v1, v1, p1, p2}, [I

    move-result-object p0

    return-object p0

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v2, 0xc8a

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v3, 0xc8b

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    .line 188
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v4, 0xc8c

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v3

    add-int/lit8 v3, v3, 0xa

    mul-int/lit8 v3, v3, 0x10

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v5, 0xc8d

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v4

    add-int/lit8 v4, v4, 0x9

    mul-int/lit8 v4, v4, 0x10

    .line 189
    if-le v3, v0, :cond_4

    if-gt v4, v2, :cond_1

    goto :goto_1

    .line 190
    :cond_1
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 191
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    add-int/lit16 v5, v5, 0xa0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    add-int/lit16 p0, p0, 0x90

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 192
    if-le v3, v0, :cond_3

    if-gt p0, v2, :cond_2

    goto :goto_0

    .line 193
    :cond_2
    filled-new-array {v0, v2, v3, p0}, [I

    move-result-object p0

    return-object p0

    .line 192
    :cond_3
    :goto_0
    filled-new-array {v1, v1, p1, p2}, [I

    move-result-object p0

    return-object p0

    .line 189
    :cond_4
    :goto_1
    filled-new-array {v1, v1, p1, p2}, [I

    move-result-object p0

    return-object p0
.end method

.method static u([BI)I
    .locals 0

    .line 57
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method static word([BI)I
    .locals 1

    .line 58
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public declared-synchronized actor(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;
    .locals 13

    monitor-enter p0

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->actorTiles(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;)[B

    move-result-object v0

    .line 243
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->bank:I

    if-nez v1, :cond_0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->bank1Tiles(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)[B

    move-result-object v1

    .line 244
    :goto_0
    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    and-int/lit16 v2, v2, 0xfe

    goto :goto_1

    :cond_1
    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    :goto_1
    mul-int/2addr v2, v3

    .line 245
    if-nez v0, :cond_3

    if-ltz v2, :cond_2

    iget v4, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v2

    array-length v5, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-le v4, v5, :cond_3

    :cond_2
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 246
    :cond_3
    if-eqz v0, :cond_4

    :goto_2
    goto :goto_3

    :cond_4
    :try_start_1
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v2

    invoke-static {v1, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    goto :goto_2

    :goto_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->palette:[B

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->palette:I

    const/16 v4, 0x8

    mul-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x40

    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->palette:I

    mul-int/2addr v5, v4

    add-int/lit8 v5, v5, 0x48

    invoke-static {v1, v2, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 247
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flags:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 248
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->glyphs:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 249
    const/4 v6, 0x0

    if-nez v5, :cond_a

    .line 250
    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    mul-int/2addr v5, v4

    new-array v5, v5, [I

    .line 251
    move v7, v6

    :goto_4
    iget v8, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    if-ge v7, v8, :cond_9

    .line 252
    iget-boolean v8, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flipY:Z

    if-eqz v8, :cond_5

    iget v8, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    add-int/lit8 v8, v8, -0x1

    sub-int/2addr v8, v7

    goto :goto_5

    :cond_5
    move v8, v7

    :goto_5
    div-int/lit8 v9, v8, 0x8

    mul-int/2addr v9, v3

    and-int/lit8 v8, v8, 0x7

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v9, v8

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v8

    add-int/lit8 v9, v9, 0x1

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v9

    .line 253
    move v10, v6

    :goto_6
    if-ge v10, v4, :cond_8

    iget-boolean v11, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flipX:Z

    if-eqz v11, :cond_6

    move v11, v10

    goto :goto_7

    :cond_6
    rsub-int/lit8 v11, v10, 0x7

    :goto_7
    shr-int v12, v8, v11

    and-int/lit8 v12, v12, 0x1

    shr-int v11, v9, v11

    and-int/lit8 v11, v11, 0x1

    shl-int/lit8 v11, v11, 0x1

    or-int/2addr v11, v12

    mul-int/lit8 v12, v7, 0x8

    add-int/2addr v12, v10

    if-nez v11, :cond_7

    move v11, v6

    goto :goto_8

    :cond_7
    mul-int/lit8 v11, v11, 0x2

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->color([BI)I

    move-result v11

    :goto_8
    aput v11, v5, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 251
    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 255
    :cond_9
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v4, v0, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->glyphs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v2, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    :cond_a
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v1, :cond_b

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenX:I

    goto :goto_9

    :cond_b
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldX:I

    :goto_9
    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz p1, :cond_c

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenY:I

    goto :goto_a

    :cond_c
    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldY:I

    :goto_a
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Part;

    iget-boolean p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->behindBG:Z

    invoke-direct {v2, v5, v6, v6, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Part;-><init>(Landroid/graphics/Bitmap;IIZ)V

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, v5, v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Frame;-><init>(Landroid/graphics/Bitmap;IILjava/util/List;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 241
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized actors(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 61
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->actors(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 61
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method bytes(Ljava/lang/String;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->assets:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;

    invoke-interface {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$AssetSource;->read(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    .line 49
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native asset path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method currentCells()[I
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    :goto_0
    return-object v0
.end method

.method public declared-synchronized map(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;
    .locals 44
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 66
    :try_start_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->backgroundGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;

    invoke-virtual {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->frame(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    move-result-object v2

    .line 67
    if-eqz v0, :cond_0

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v3, :cond_0

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->sceneMap(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 68
    :cond_0
    const/4 v3, 0x0

    if-eqz v0, :cond_43

    :try_start_1
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->field:Z

    if-nez v4, :cond_1

    goto/16 :goto_29

    .line 69
    :cond_1
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->maps:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v4, :cond_2

    monitor-exit p0

    return-object v3

    .line 70
    :cond_2
    :try_start_2
    const-string v5, "widthTiles"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    if-ne v5, v6, :cond_42

    const-string v5, "heightTiles"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->heightTiles:I

    if-eq v5, v6, :cond_3

    goto/16 :goto_28

    .line 71
    :cond_3
    const-string v5, "header"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 73
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/16 v8, 0x17

    if-ge v7, v8, :cond_5

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->header:[B

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v8

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq v8, v9, :cond_4

    monitor-exit p0

    return-object v3

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 74
    :cond_5
    :try_start_3
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    const/4 v7, 0x1

    if-eqz v5, :cond_7

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_1

    :cond_6
    move v5, v6

    goto :goto_2

    :cond_7
    :goto_1
    move v5, v7

    .line 75
    :goto_2
    const-string v8, "source"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 76
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    if-eqz v9, :cond_8

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->sourcePath:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    :cond_8
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    invoke-virtual {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v10

    invoke-direct {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;-><init>([B)V

    iput-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->sourcePath:Ljava/lang/String;

    .line 77
    :cond_9
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->palette:[B

    const/16 v9, 0x40

    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v8

    .line 78
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    const/16 v10, 0x1800

    const/16 v11, 0x800

    invoke-static {v9, v11, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    .line 79
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    array-length v12, v12

    const/16 v13, 0x2000

    if-ne v12, v13, :cond_a

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    invoke-static {v12, v11, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v10

    goto :goto_3

    :cond_a
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->graphics1:[B

    const/16 v11, 0x1000

    invoke-static {v10, v11}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v10

    .line 80
    :goto_3
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    array-length v11, v11

    const v12, 0x8800

    if-eq v11, v13, :cond_c

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->overlays:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_b
    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->bank:I

    if-ne v14, v7, :cond_b

    iget-boolean v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->known:Z

    if-eqz v14, :cond_b

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->data:[B

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->destination:I

    sub-int/2addr v15, v12

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->length:I

    invoke-static {v14, v6, v10, v15, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_4

    .line 81
    :cond_c
    iget-boolean v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    const/4 v13, 0x2

    if-eqz v11, :cond_d

    move-object v11, v3

    goto :goto_5

    :cond_d
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    aget-object v11, v11, v13

    :goto_5
    iget-boolean v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v14, :cond_e

    move-object v14, v3

    goto :goto_6

    :cond_e
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    aget-object v14, v14, v7

    .line 82
    :goto_6
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v16, 0xc88

    aget-byte v15, v15, v16

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v17, 0xc89

    aget-byte v12, v12, v17

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v18, 0xcb1

    aget-byte v3, v3, v18

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v19, 0xcea

    aget-byte v13, v13, v19

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v20, 0xceb

    aget-byte v7, v7, v20

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v21, 0xcec

    aget-byte v6, v6, v21

    move-object/from16 v21, v4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v22, 0xced

    aget-byte v4, v4, v22

    move-object/from16 v22, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v23, 0xcee

    aget-byte v2, v2, v23

    move-object/from16 v23, v14

    const/16 v14, 0x8

    move-object/from16 v24, v11

    new-array v11, v14, [B

    const/16 v20, 0x0

    aput-byte v15, v11, v20

    const/4 v15, 0x1

    aput-byte v12, v11, v15

    const/4 v12, 0x2

    aput-byte v3, v11, v12

    const/4 v3, 0x3

    aput-byte v13, v11, v3

    const/4 v12, 0x4

    aput-byte v7, v11, v12

    const/4 v7, 0x5

    aput-byte v6, v11, v7

    const/4 v6, 0x6

    aput-byte v4, v11, v6

    const/4 v4, 0x7

    aput-byte v2, v11, v4

    .line 83
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->worldState(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)I

    move-result v2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    const/16 v6, 0x10

    mul-int/2addr v4, v6

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->heightTiles:I

    mul-int/2addr v7, v6

    invoke-static {v0, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->sceneBounds(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;II)[I

    move-result-object v4

    .line 84
    if-nez v5, :cond_14

    .line 85
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    invoke-virtual {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->boundsMatch([I)Z

    move-result v7

    if-nez v7, :cond_f

    const/4 v7, 0x1

    goto :goto_7

    :cond_f
    const/4 v7, 0x0

    :goto_7
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_11

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;

    iget-boolean v14, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->collected:Z

    invoke-virtual {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->opened(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z

    move-result v15

    if-eq v14, v15, :cond_10

    const/4 v7, 0x1

    goto :goto_9

    :cond_10
    const/16 v14, 0x8

    goto :goto_8

    .line 86
    :cond_11
    :goto_9
    if-eqz v7, :cond_13

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_a
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_12

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;

    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;

    invoke-virtual {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->opened(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z

    move-result v6

    invoke-direct {v15, v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;Z)V

    invoke-interface {v7, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x10

    goto :goto_a

    :cond_12
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->key:Ljava/lang/String;

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->name:Ljava/lang/String;

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->width:I

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->height:I

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->mask:[B

    move/from16 v39, v2

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->world:Z

    move-object/from16 v40, v11

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    move-object/from16 v41, v10

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    move-object/from16 v42, v9

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tilePixels:[[I

    move-object/from16 v43, v8

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tileMasks:[[B

    move-object/from16 v25, v6

    move-object/from16 v26, v13

    move-object/from16 v27, v14

    move/from16 v28, v15

    move/from16 v29, v12

    move-object/from16 v30, v3

    move-object/from16 v31, v0

    move/from16 v32, v2

    move-object/from16 v33, v7

    move-object/from16 v34, v11

    move-object/from16 v35, v10

    move-object/from16 v36, v9

    move-object/from16 v37, v8

    move-object/from16 v38, v4

    invoke-direct/range {v25 .. v38}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;-><init>(Ljava/lang/String;Ljava/lang/String;IILandroid/graphics/Bitmap;[BZLjava/util/List;[I[Landroid/graphics/Bitmap;[[I[[B[I)V

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    goto :goto_b

    :cond_13
    move/from16 v39, v2

    move-object/from16 v43, v8

    move-object/from16 v42, v9

    move-object/from16 v41, v10

    move-object/from16 v40, v11

    goto :goto_b

    .line 84
    :cond_14
    move/from16 v39, v2

    move-object/from16 v43, v8

    move-object/from16 v42, v9

    move-object/from16 v41, v10

    move-object/from16 v40, v11

    .line 88
    :goto_b
    if-nez v5, :cond_1d

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastPalette:[B

    move-object/from16 v2, v43

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->same([B[B)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastGraphics0:[B

    move-object/from16 v3, v42

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->same([B[B)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastGraphics1:[B

    move-object/from16 v10, v41

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->same([B[B)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastLayout0:[B

    move-object/from16 v11, v24

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->same([B[B)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastLayout1:[B

    move-object/from16 v14, v23

    invoke-static {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->same([B[B)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastRoom:[B

    move-object/from16 v6, v40

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->same([B[B)Z

    move-result v0

    if-eqz v0, :cond_17

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastWorldState:I

    move/from16 v7, v39

    if-ne v7, v0, :cond_16

    move-object/from16 v0, v22

    iget-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->known:Z

    if-nez v8, :cond_15

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    invoke-static {v0, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->knownForIds(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;[I)Z

    move-result v8

    if-eqz v8, :cond_1e

    :cond_15
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_16
    move-object/from16 v0, v22

    goto :goto_d

    :cond_17
    move-object/from16 v0, v22

    move/from16 v7, v39

    goto :goto_d

    :cond_18
    move-object/from16 v0, v22

    goto :goto_c

    :cond_19
    move-object/from16 v0, v22

    move-object/from16 v14, v23

    goto :goto_c

    :cond_1a
    move-object/from16 v0, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    :goto_c
    move/from16 v7, v39

    move-object/from16 v6, v40

    goto :goto_d

    :cond_1b
    move-object/from16 v0, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v10, v41

    goto :goto_d

    :cond_1c
    move-object/from16 v0, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v10, v41

    move-object/from16 v3, v42

    goto :goto_d

    :cond_1d
    move-object/from16 v0, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v10, v41

    move-object/from16 v3, v42

    move-object/from16 v2, v43

    .line 89
    :cond_1e
    :goto_d
    :try_start_4
    const-string v8, "width"

    move-object/from16 v9, v21

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v12, "height"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    move-object/from16 v13, p1

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    move-object/from16 v40, v6

    iget v6, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->heightTiles:I

    mul-int/2addr v15, v6

    .line 90
    if-nez v5, :cond_1f

    iget-boolean v6, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v6, :cond_1f

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastWorldState:I

    if-ne v7, v6, :cond_1f

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->cells:[I

    goto :goto_e

    :cond_1f
    new-array v6, v15, [I

    .line 91
    :goto_e
    move/from16 v39, v7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->currentCells()[I

    move-result-object v7

    if-eq v6, v7, :cond_20

    const/4 v7, -0x1

    invoke-static {v6, v7}, Ljava/util/Arrays;->fill([II)V

    .line 92
    :cond_20
    iget-boolean v7, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    move-object/from16 v41, v10

    if-eqz v7, :cond_24

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->currentCells()[I

    move-result-object v7

    if-eq v6, v7, :cond_24

    .line 93
    const-string v7, "cells"

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v7

    const-string v10, "knownRegion"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 94
    move-object/from16 v42, v3

    const/4 v3, 0x1

    invoke-virtual {v10, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v22

    const/4 v3, 0x3

    invoke-virtual {v10, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v10

    .line 95
    move/from16 v3, v22

    :goto_f
    move-object/from16 v23, v4

    add-int v4, v22, v10

    if-ge v3, v4, :cond_23

    const/4 v4, 0x0

    :goto_10
    move/from16 v24, v10

    const/16 v10, 0x100

    if-ge v4, v10, :cond_22

    .line 96
    move-object/from16 v25, v9

    sub-int v9, v3, v22

    mul-int/2addr v9, v10

    add-int/2addr v9, v4

    const/4 v10, 0x2

    mul-int/2addr v9, v10

    .line 97
    if-nez v4, :cond_21

    const/16 v9, 0x1400

    goto :goto_11

    :cond_21
    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result v9

    invoke-virtual {v1, v13, v4, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->worldWord(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;III)I

    move-result v9

    .line 98
    :goto_11
    mul-int/lit16 v10, v3, 0x100

    add-int/2addr v10, v4

    and-int/lit16 v9, v9, 0x3ff

    aput v9, v6, v10

    .line 95
    add-int/lit8 v4, v4, 0x1

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto :goto_10

    :cond_22
    move-object/from16 v25, v9

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, v23

    move/from16 v10, v24

    goto :goto_f

    .line 100
    :cond_23
    move-object/from16 v25, v9

    goto :goto_13

    .line 92
    :cond_24
    move-object/from16 v42, v3

    move-object/from16 v23, v4

    move-object/from16 v25, v9

    .line 100
    iget-boolean v3, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-nez v3, :cond_25

    .line 101
    const/4 v3, 0x0

    :goto_12
    if-ge v3, v15, :cond_25

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v4

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v7

    invoke-static {v13, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->localMetatile(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;II)I

    move-result v4

    aput v4, v6, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 103
    :cond_25
    :goto_13
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    new-array v3, v3, [[I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    new-array v4, v4, [[B

    .line 104
    array-length v7, v6

    const/4 v9, 0x0

    :goto_14
    if-ge v9, v7, :cond_34

    aget v10, v6, v9

    .line 105
    if-gez v10, :cond_26

    move-object/from16 v32, v0

    move/from16 v16, v5

    move-object/from16 v34, v6

    move/from16 v22, v7

    move/from16 v29, v8

    move-object/from16 v24, v11

    move/from16 v30, v12

    move-object/from16 v21, v14

    move/from16 v28, v15

    const/16 v36, 0x8

    goto/16 :goto_1c

    .line 106
    :cond_26
    move/from16 v22, v7

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-lt v10, v7, :cond_27

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 107
    :cond_27
    :try_start_5
    aget-object v7, v3, v10

    if-eqz v7, :cond_28

    move-object/from16 v32, v0

    move/from16 v16, v5

    move-object/from16 v34, v6

    move/from16 v29, v8

    move-object/from16 v24, v11

    move/from16 v30, v12

    move-object/from16 v21, v14

    move/from16 v28, v15

    const/16 v36, 0x8

    goto/16 :goto_1c

    .line 108
    :cond_28
    move-object/from16 v21, v14

    const/16 v7, 0x100

    new-array v14, v7, [I

    move-object/from16 v24, v11

    new-array v11, v7, [B

    .line 109
    const/4 v7, 0x0

    :goto_15
    move-object/from16 v34, v6

    const/4 v6, 0x4

    if-ge v7, v6, :cond_33

    .line 110
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->metatiles:[B

    mul-int/lit8 v27, v10, 0x8

    move/from16 v28, v15

    add-int v15, v27, v7

    invoke-static {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v6

    move/from16 v29, v8

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->metatiles:[B

    add-int/lit8 v15, v15, 0x4

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v8

    .line 111
    and-int/lit8 v15, v8, 0x8

    move/from16 v30, v12

    if-nez v15, :cond_29

    move-object/from16 v12, v42

    goto :goto_16

    :cond_29
    move-object/from16 v12, v41

    :goto_16
    xor-int/lit16 v6, v6, 0x80

    const/16 v27, 0x10

    mul-int/lit8 v6, v6, 0x10

    .line 112
    if-eqz v15, :cond_2a

    move/from16 v16, v5

    const v15, 0x8800

    add-int v5, v6, v15

    const/4 v15, 0x1

    invoke-virtual {v0, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->knownAt(II)Z

    move-result v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez v5, :cond_2b

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :cond_2a
    move/from16 v16, v5

    .line 113
    :cond_2b
    add-int/lit8 v5, v6, 0x10

    :try_start_6
    array-length v15, v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-le v5, v15, :cond_2c

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 114
    :cond_2c
    const/4 v5, 0x0

    :goto_17
    const/16 v15, 0x8

    if-ge v5, v15, :cond_32

    .line 115
    and-int/lit8 v15, v8, 0x40

    if-eqz v15, :cond_2d

    rsub-int/lit8 v15, v5, 0x7

    goto :goto_18

    :cond_2d
    move v15, v5

    :goto_18
    const/16 v18, 0x2

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v6

    :try_start_7
    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v31

    add-int/lit8 v15, v15, 0x1

    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v15

    .line 116
    move-object/from16 v32, v0

    const/4 v0, 0x0

    :goto_19
    move/from16 v33, v6

    const/16 v6, 0x8

    if-ge v0, v6, :cond_31

    .line 117
    and-int/lit8 v6, v8, 0x20

    if-eqz v6, :cond_2e

    move v6, v0

    goto :goto_1a

    :cond_2e
    rsub-int/lit8 v6, v0, 0x7

    :goto_1a
    shr-int v35, v31, v6

    const/16 v19, 0x1

    and-int/lit8 v35, v35, 0x1

    shr-int v6, v15, v6

    and-int/lit8 v6, v6, 0x1

    shl-int/lit8 v6, v6, 0x1

    or-int v6, v35, v6

    .line 118
    shr-int/lit8 v35, v7, 0x1

    const/16 v36, 0x8

    mul-int/lit8 v35, v35, 0x8

    add-int v35, v35, v5

    const/16 v37, 0x10

    mul-int/lit8 v35, v35, 0x10

    and-int/lit8 v37, v7, 0x1

    mul-int/lit8 v37, v37, 0x8

    add-int v35, v35, v37

    add-int v35, v35, v0

    .line 119
    and-int/lit8 v37, v8, 0x7

    const/16 v38, 0x4

    mul-int/lit8 v37, v37, 0x4

    add-int v37, v37, v6

    move-object/from16 v38, v12

    const/16 v18, 0x2

    mul-int/lit8 v12, v37, 0x2

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->color([BI)I

    move-result v12

    aput v12, v14, v35

    .line 120
    if-nez v6, :cond_2f

    const/4 v6, 0x0

    goto :goto_1b

    :cond_2f
    and-int/lit16 v6, v8, 0x80

    if-eqz v6, :cond_30

    const/4 v6, 0x3

    goto :goto_1b

    :cond_30
    const/4 v6, 0x1

    :goto_1b
    int-to-byte v6, v6

    aput-byte v6, v11, v35

    .line 116
    add-int/lit8 v0, v0, 0x1

    move/from16 v6, v33

    move-object/from16 v12, v38

    goto :goto_19

    .line 114
    :cond_31
    move/from16 v36, v6

    move-object/from16 v38, v12

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v32

    move/from16 v6, v33

    goto/16 :goto_17

    .line 109
    :cond_32
    move-object/from16 v32, v0

    move/from16 v36, v15

    add-int/lit8 v7, v7, 0x1

    move/from16 v5, v16

    move/from16 v15, v28

    move/from16 v8, v29

    move/from16 v12, v30

    move-object/from16 v6, v34

    goto/16 :goto_15

    .line 124
    :cond_33
    move-object/from16 v32, v0

    move/from16 v16, v5

    move/from16 v29, v8

    move/from16 v30, v12

    move/from16 v28, v15

    const/16 v36, 0x8

    aput-object v14, v3, v10

    aput-object v11, v4, v10

    .line 104
    :goto_1c
    add-int/lit8 v9, v9, 0x1

    move/from16 v5, v16

    move-object/from16 v14, v21

    move/from16 v7, v22

    move-object/from16 v11, v24

    move/from16 v15, v28

    move/from16 v8, v29

    move/from16 v12, v30

    move-object/from16 v0, v32

    move-object/from16 v6, v34

    goto/16 :goto_14

    .line 127
    :cond_34
    move/from16 v16, v5

    move-object/from16 v34, v6

    move/from16 v29, v8

    move-object/from16 v24, v11

    move/from16 v30, v12

    move-object/from16 v21, v14

    move/from16 v28, v15

    .line 128
    iget-boolean v0, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v0, :cond_39

    .line 129
    if-nez v16, :cond_35

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    goto :goto_1d

    :cond_35
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x1

    invoke-static {v5, v5, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_1d
    const/4 v5, 0x0

    new-array v6, v5, [B

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    new-array v7, v7, [Landroid/graphics/Bitmap;

    .line 130
    move v8, v5

    :goto_1e
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->source:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    if-ge v8, v9, :cond_38

    aget-object v9, v3, v8

    if-eqz v9, :cond_37

    .line 131
    if-nez v16, :cond_36

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tilePixels:[[I

    if-eqz v9, :cond_36

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tilePixels:[[I

    array-length v9, v9

    if-ge v8, v9, :cond_36

    aget-object v9, v3, v8

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tilePixels:[[I

    aget-object v10, v10, v8

    invoke-static {v9, v10}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v9

    if-eqz v9, :cond_36

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;->tiles:[Landroid/graphics/Bitmap;

    aget-object v9, v9, v8

    aput-object v9, v7, v8

    goto :goto_1f

    .line 132
    :cond_36
    aget-object v9, v3, v8

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v11, 0x10

    invoke-static {v9, v11, v11, v10}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    aput-object v9, v7, v8

    .line 130
    :cond_37
    :goto_1f
    add-int/lit8 v8, v8, 0x1

    goto :goto_1e

    :cond_38
    move-object/from16 v31, v6

    move-object/from16 v35, v7

    move/from16 v7, v29

    move/from16 v8, v30

    move-object/from16 v30, v0

    goto/16 :goto_24

    .line 135
    :cond_39
    const/4 v5, 0x0

    mul-int v8, v29, v30

    new-array v0, v8, [I

    const/4 v6, 0x3

    add-int/2addr v8, v6

    const/4 v6, 0x4

    div-int/2addr v8, v6

    new-array v6, v8, [B

    .line 136
    move v7, v5

    :goto_20
    move/from16 v15, v28

    if-ge v7, v15, :cond_3d

    .line 137
    aget v8, v34, v7

    if-gez v8, :cond_3a

    const/16 v18, 0x2

    const/16 v28, 0x3

    goto :goto_23

    :cond_3a
    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    rem-int v9, v7, v9

    const/16 v10, 0x10

    mul-int/2addr v9, v10

    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    div-int v11, v7, v11

    mul-int/2addr v11, v10

    .line 138
    move v12, v5

    :goto_21
    if-ge v12, v10, :cond_3c

    .line 139
    add-int v14, v11, v12

    mul-int v14, v14, v29

    add-int/2addr v14, v9

    aget-object v5, v3, v8

    move/from16 v16, v9

    mul-int/lit8 v9, v12, 0x10

    invoke-static {v5, v9, v0, v14, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    const/4 v5, 0x0

    :goto_22
    if-ge v5, v10, :cond_3b

    add-int v19, v14, v5

    shr-int/lit8 v22, v19, 0x2

    aget-byte v26, v6, v22

    aget-object v27, v4, v8

    add-int v28, v9, v5

    aget-byte v27, v27, v28

    const/16 v28, 0x3

    and-int/lit8 v27, v27, 0x3

    and-int/lit8 v19, v19, 0x3

    const/16 v18, 0x2

    mul-int/lit8 v19, v19, 0x2

    shl-int v19, v27, v19

    or-int v10, v26, v19

    int-to-byte v10, v10

    aput-byte v10, v6, v22

    add-int/lit8 v5, v5, 0x1

    const/16 v10, 0x10

    goto :goto_22

    .line 138
    :cond_3b
    const/16 v18, 0x2

    const/16 v28, 0x3

    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v16

    const/4 v5, 0x0

    const/16 v10, 0x10

    goto :goto_21

    :cond_3c
    const/16 v18, 0x2

    const/16 v28, 0x3

    .line 136
    :goto_23
    add-int/lit8 v7, v7, 0x1

    move/from16 v28, v15

    const/4 v5, 0x0

    goto :goto_20

    .line 143
    :cond_3d
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v7, v29

    move/from16 v8, v30

    invoke-static {v0, v7, v8, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v30, v0

    move-object/from16 v31, v6

    const/16 v35, 0x0

    .line 145
    :goto_24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v5, "pickups"

    move-object/from16 v6, v25

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 146
    if-eqz v5, :cond_3f

    const/4 v9, 0x0

    :goto_25
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_3f

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "type"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v13, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->treasureStatus(II)I

    move-result v11

    if-ltz v11, :cond_3e

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;

    invoke-direct {v11, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;-><init>(Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3e
    add-int/lit8 v9, v9, 0x1

    goto :goto_25

    .line 147
    :cond_3f
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v26

    const-string v9, "name"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    iget-boolean v6, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    move-object/from16 v25, v5

    move/from16 v28, v7

    move/from16 v29, v8

    move/from16 v32, v6

    move-object/from16 v33, v0

    move-object/from16 v36, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v23

    invoke-direct/range {v25 .. v38}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;-><init>(Ljava/lang/String;Ljava/lang/String;IILandroid/graphics/Bitmap;[BZLjava/util/List;[I[Landroid/graphics/Bitmap;[[I[[B[I)V

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    .line 148
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastPalette:[B

    move-object/from16 v0, v42

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastGraphics0:[B

    move-object/from16 v10, v41

    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastGraphics1:[B

    move-object/from16 v0, v40

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastRoom:[B

    move/from16 v0, v39

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastWorldState:I

    .line 149
    if-nez v24, :cond_40

    const/4 v0, 0x0

    goto :goto_26

    :cond_40
    invoke-virtual/range {v24 .. v24}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :goto_26
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastLayout0:[B

    if-nez v21, :cond_41

    const/4 v3, 0x0

    goto :goto_27

    :cond_41
    invoke-virtual/range {v21 .. v21}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [B

    :goto_27
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastLayout1:[B

    .line 150
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return-object v0

    .line 70
    :cond_42
    :goto_28
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 68
    :cond_43
    :goto_29
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 65
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized observe(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V
    .locals 1

    monitor-enter p0

    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->backgroundGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->frame(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 63
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized resetTracking()V
    .locals 1

    monitor-enter p0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->backgroundGraphics:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 64
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method sceneMap(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 155
    :cond_0
    const/4 v2, 0x0

    move v4, v2

    :goto_0
    const/16 v5, 0x400

    if-ge v4, v5, :cond_2

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    add-int/lit16 v6, v4, 0x1800

    aget-byte v5, v5, v6

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->tilemap:[B

    aget-byte v6, v6, v4

    if-eq v5, v6, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 158
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->backgroundX:I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    const/16 v5, 0x40

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_3

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    const/16 v6, 0x9a

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v4

    goto :goto_1

    :cond_3
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    const/16 v6, 0x42

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v4

    .line 159
    :goto_1
    const/16 v6, 0x1041

    new-array v6, v6, [B

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    const/16 v8, 0x800

    const/16 v9, 0x1000

    invoke-static {v7, v8, v6, v2, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->palette:[B

    invoke-static {v7, v2, v6, v9, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v5, 0x1040

    int-to-byte v7, v4

    aput-byte v7, v6, v5

    .line 160
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->currentScene:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    if-eqz v5, :cond_4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastSceneKey:[B

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->currentScene:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    return-object v1

    .line 161
    :cond_4
    const/16 v5, 0x5a00

    new-array v5, v5, [I

    const/16 v7, 0x1680

    new-array v15, v7, [B

    .line 162
    move v7, v2

    :goto_2
    const/16 v9, 0x90

    const/16 v10, 0xa0

    if-ge v7, v9, :cond_a

    move v9, v2

    :goto_3
    if-ge v9, v10, :cond_9

    .line 163
    add-int v11, v9, v3

    and-int/lit16 v11, v11, 0xff

    add-int v12, v7, v4

    and-int/lit16 v12, v12, 0xff

    shr-int/lit8 v13, v12, 0x3

    mul-int/lit8 v13, v13, 0x20

    shr-int/lit8 v14, v11, 0x3

    add-int/2addr v13, v14

    .line 164
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->tilemap:[B

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v14

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->waterfall:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->attributes:[B

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v2

    .line 165
    and-int/lit8 v13, v2, 0x40

    and-int/lit8 v12, v12, 0x7

    if-eqz v13, :cond_5

    rsub-int/lit8 v12, v12, 0x7

    :cond_5
    and-int/lit8 v13, v2, 0x20

    and-int/lit8 v11, v11, 0x7

    if-eqz v13, :cond_6

    goto :goto_4

    :cond_6
    rsub-int/lit8 v11, v11, 0x7

    .line 166
    :goto_4
    xor-int/lit16 v13, v14, 0x80

    mul-int/lit8 v13, v13, 0x10

    add-int/2addr v13, v8

    mul-int/lit8 v12, v12, 0x2

    add-int/2addr v13, v12

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v12

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    const/16 v17, 0x1

    add-int/lit8 v13, v13, 0x1

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v13

    .line 167
    shr-int/2addr v12, v11

    and-int/lit8 v12, v12, 0x1

    shr-int v11, v13, v11

    and-int/lit8 v11, v11, 0x1

    shl-int/lit8 v11, v11, 0x1

    or-int/2addr v11, v12

    mul-int/lit16 v12, v7, 0xa0

    add-int/2addr v12, v9

    .line 168
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->palette:[B

    and-int/lit8 v14, v2, 0x7

    mul-int/lit8 v14, v14, 0x4

    add-int/2addr v14, v11

    mul-int/lit8 v14, v14, 0x2

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->color([BI)I

    move-result v13

    aput v13, v5, v12

    .line 169
    if-nez v11, :cond_7

    const/16 v17, 0x0

    goto :goto_5

    :cond_7
    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_8

    const/16 v17, 0x3

    :cond_8
    :goto_5
    shr-int/lit8 v2, v12, 0x2

    aget-byte v11, v15, v2

    and-int/lit8 v12, v12, 0x3

    mul-int/lit8 v12, v12, 0x2

    shl-int v12, v17, v12

    or-int/2addr v11, v12

    int-to-byte v11, v11

    aput-byte v11, v15, v2

    .line 162
    add-int/lit8 v9, v9, 0x1

    const/4 v2, 0x0

    goto/16 :goto_3

    :cond_9
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x0

    goto/16 :goto_2

    .line 171
    :cond_a
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v10, v9, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v14

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v17

    const/4 v2, 0x0

    new-array v3, v2, [I

    const/16 v21, 0x0

    filled-new-array {v2, v2, v10, v9}, [I

    move-result-object v22

    const-string v10, "scene-waterfall"

    const-string v11, "Waterfall"

    const/16 v12, 0xa0

    const/16 v13, 0x90

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v9, v1

    move-object/from16 v18, v3

    invoke-direct/range {v9 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;-><init>(Ljava/lang/String;Ljava/lang/String;IILandroid/graphics/Bitmap;[BZLjava/util/List;[I[Landroid/graphics/Bitmap;[[I[[B[I)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->currentScene:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->lastSceneKey:[B

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->currentScene:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$MapImage;

    return-object v1
.end method

.method worldState(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)I
    .locals 3

    .line 217
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v1, 0xc0c

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v2, 0xc0d

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v2, 0x2dd

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v1, 0x2de

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method worldWord(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;III)I
    .locals 4

    .line 220
    if-nez p2, :cond_0

    const/16 p1, 0x1400

    return p1

    .line 221
    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapVariant:I

    if-nez v0, :cond_6

    .line 222
    shr-int/lit8 v0, p4, 0xa

    and-int/lit8 v0, v0, 0xf

    .line 223
    const/16 v1, 0xc

    const/4 v2, 0x7

    const/4 v3, 0x1

    if-ne v0, v1, :cond_3

    .line 224
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v1, 0xc0c

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    if-nez v0, :cond_1

    return p4

    .line 225
    :cond_1
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p1

    and-int/lit8 p1, p1, 0x3

    if-ne p1, v3, :cond_2

    const/4 p1, 0x0

    return p1

    .line 226
    :cond_2
    and-int/lit8 p1, p3, 0xf

    sub-int/2addr p1, v2

    mul-int/lit8 p1, p1, 0x5

    and-int/lit8 p2, p2, 0xf

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x2

    .line 227
    if-ltz p1, :cond_4

    add-int/lit8 p2, p1, 0x1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->town:[B

    array-length p3, p3

    if-ge p2, p3, :cond_4

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->town:[B

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result p1

    return p1

    .line 228
    :cond_3
    const/16 v1, 0xd

    if-ne v0, v1, :cond_4

    .line 229
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v0, 0xc0d

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p1

    mul-int/lit8 v0, p1, 0x20

    and-int/lit8 p3, p3, 0xf

    mul-int/lit8 p3, p3, 0x4

    and-int/lit8 p2, p2, 0xf

    add-int/2addr p3, p2

    add-int/lit8 p3, p3, -0x5

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p3, v0

    .line 230
    if-ge p1, v2, :cond_5

    if-lt p3, v0, :cond_5

    add-int/lit8 p2, p3, 0x1

    add-int/2addr p1, v3

    mul-int/lit8 p1, p1, 0x20

    if-ge p2, p1, :cond_5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->volcano:[B

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->word([BI)I

    move-result p1

    const p2, 0xff00

    and-int p3, p1, p2

    if-eq p3, p2, :cond_5

    return p1

    .line 228
    :cond_4
    nop

    .line 232
    :cond_5
    goto :goto_1

    .line 233
    :cond_6
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v1, 0x2dd

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_9

    const/16 v0, 0x75

    if-ne p3, v0, :cond_9

    const/16 v0, 0x84

    if-eq p2, v0, :cond_7

    const/16 v1, 0x85

    if-ne p2, v1, :cond_9

    :cond_7
    if-ne p2, v0, :cond_8

    const p1, 0x8017

    goto :goto_0

    :cond_8
    const p1, 0x80db

    :goto_0
    return p1

    .line 234
    :cond_9
    and-int/lit16 v0, p4, 0x100

    if-nez v0, :cond_a

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v0, 0x2de

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p1

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_a

    const/16 p1, 0x72

    if-lt p2, p1, :cond_a

    const/16 v0, 0x76

    if-gt p2, v0, :cond_a

    const/16 v1, 0x73

    if-lt p3, v1, :cond_a

    if-gt p3, v0, :cond_a

    .line 235
    sub-int/2addr p3, v1

    mul-int/lit8 p3, p3, 0x5

    add-int/2addr p3, p2

    sub-int/2addr p3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->bridge:[B

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->u([BI)I

    move-result p1

    return p1

    .line 238
    :cond_a
    :goto_1
    return p4
.end method
