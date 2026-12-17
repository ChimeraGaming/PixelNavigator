.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;
.super Ljava/lang/Object;
.source "FinalFantasyVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$FrameKey;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/final_fantasy_v_advance/"

.field private static final FRAME_LIMIT:J = 0x800000L


# instance fields
.field private actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

.field private final context:Landroid/content/Context;

.field private frameBytes:J

.field private final frames:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$FrameKey;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private final maps:[Lorg/json/JSONObject;

.field private final programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

.field private retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

.field private retainedFlags:Ljava/lang/String;

.field private retainedKey:[B

.field private retainedProgram:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

.field private retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/16 v0, 0x223

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    const/16 v1, 0x60

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frames:Ljava/util/LinkedHashMap;

    .line 35
    const/16 v0, 0x81

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->context:Landroid/content/Context;

    .line 40
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "maps/catalog.json"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 41
    const-string v0, "schema"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v3, :cond_2

    const-string v0, "game"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "final_fantasy_v_advance"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 42
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->catalog(Lorg/json/JSONObject;)V

    .line 43
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    const-string v1, "actorTables"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "fieldTables"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;-><init>([B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    .line 44
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->isSupported()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 45
    return-void

    .line 44
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported native actor tables"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 41
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported Final Fantasy V atlas"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lorg/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/16 v0, 0x223

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x60

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frames:Ljava/util/LinkedHashMap;

    .line 35
    const/16 v0, 0x81

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->context:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->catalog(Lorg/json/JSONObject;)V

    return-void
.end method

.method private bytes(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_v_advance/"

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

    .line 62
    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 62
    :cond_1
    return-object v1

    .line 61
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0

    .line 60
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid atlas path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private catalog(Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    const-string v0, "backgroundPrograms"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 49
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;-><init>(Lorg/json/JSONObject;)V

    aput-object v4, v3, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 50
    :cond_1
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 51
    nop

    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 52
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "id"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 53
    if-ltz v2, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    aget-object v3, v3, v2

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    aput-object v0, v3, v2

    .line 51
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 53
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native map ID"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 55
    :cond_3
    return-void
.end method

.method private image(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 67
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_v_advance/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 69
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 70
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 70
    :cond_1
    return-object v1

    :cond_2
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Missing native map image"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    :catchall_0
    move-exception p1

    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p1

    .line 67
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid atlas image path"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static key(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;I[I)[B
    .locals 8

    .line 125
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramBg:[B

    array-length v0, v0

    add-int/lit16 v0, v0, 0x3238

    new-array v0, v0, [B

    .line 126
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->layouts:[[B

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->layouts:[[B

    array-length v3, v1

    move v4, v2

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v6, v1, v4

    const/16 v7, 0x1000

    invoke-static {v6, v2, v0, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v5, v5, 0x1000

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/16 v5, 0x3000

    .line 127
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->palette:[B

    const/16 v3, 0x200

    invoke-static {v1, v2, v0, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v5, v3

    add-int/lit8 v1, v5, 0x1

    int-to-byte p1, p1

    aput-byte p1, v0, v5

    .line 128
    array-length p1, p2

    move v3, v2

    :goto_1
    const/16 v4, 0x8

    if-ge v3, p1, :cond_2

    aget v5, p2, v3

    add-int/lit8 v6, v1, 0x1

    int-to-byte v7, v5

    aput-byte v7, v0, v1

    add-int/lit8 v1, v6, 0x1

    ushr-int/lit8 v4, v5, 0x8

    int-to-byte v4, v4

    aput-byte v4, v0, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 129
    :cond_2
    new-array p1, v4, [I

    fill-array-data p1, :array_0

    move p2, v2

    :goto_2
    if-ge p2, v4, :cond_5

    aget v3, p1, p2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v5

    if-nez v3, :cond_3

    and-int/lit16 v5, v5, 0xf00

    goto :goto_3

    :cond_3
    const/16 v6, 0x10

    if-ge v3, v6, :cond_4

    and-int/lit8 v5, v5, 0x3

    :cond_4
    :goto_3
    add-int/lit8 v3, v1, 0x1

    int-to-byte v6, v5

    aput-byte v6, v0, v1

    add-int/lit8 v1, v3, 0x1

    ushr-int/2addr v5, v4

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 130
    :cond_5
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramBg:[B

    array-length p1, p1

    if-lez p1, :cond_6

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramBg:[B

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramBg:[B

    array-length p0, p0

    invoke-static {p1, v2, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 131
    :cond_6
    return-object v0

    :array_0
    .array-data 4
        0x0
        0x8
        0xa
        0xc
        0xe
        0x50
        0x52
        0x54
    .end array-data
.end method

.method private static phases(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)[I
    .locals 11

    .line 118
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v1, 0x884

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v0

    const/4 v1, 0x1

    ushr-int/2addr v0, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v3, 0x886

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v2

    ushr-int/2addr v2, v1

    .line 119
    const/4 v3, 0x6

    new-array v3, v3, [I

    const/4 v4, 0x0

    aput v4, v3, v4

    aput v4, v3, v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v6, 0x888

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v5

    ushr-int/2addr v5, v1

    sub-int/2addr v5, v0

    and-int/lit16 v5, v5, 0x3ff

    const/4 v6, 0x2

    aput v5, v3, v6

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v6, 0x88a

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v5

    ushr-int/2addr v5, v1

    sub-int/2addr v5, v2

    and-int/lit16 v5, v5, 0x3ff

    const/4 v6, 0x3

    aput v5, v3, v6

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v7, 0x88c

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v5

    ushr-int/2addr v5, v1

    sub-int/2addr v5, v0

    and-int/lit16 v0, v5, 0x3ff

    const/4 v5, 0x4

    aput v0, v3, v5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v7, 0x88e

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v0

    ushr-int/2addr v0, v1

    sub-int/2addr v0, v2

    and-int/lit16 v0, v0, 0x3ff

    const/4 v2, 0x5

    aput v0, v3, v2

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v0

    const/16 v2, 0x8

    ushr-int/2addr v0, v2

    and-int/lit8 v0, v0, 0xf

    .line 121
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundSources:[I

    array-length v7, v7

    if-ne v7, v5, :cond_2

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundCameras:[I

    array-length v7, v7

    if-ne v7, v2, :cond_2

    move v2, v1

    :goto_0
    if-ge v2, v6, :cond_2

    move v7, v4

    :goto_1
    if-ge v7, v5, :cond_1

    shl-int v8, v1, v7

    and-int/2addr v8, v0

    if-eqz v8, :cond_0

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundSources:[I

    aget v8, v8, v7

    if-ne v8, v2, :cond_0

    mul-int/lit8 v8, v2, 0x2

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundCameras:[I

    mul-int/lit8 v7, v7, 0x2

    aget v9, v9, v7

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraX:I

    sub-int/2addr v9, v10

    and-int/lit16 v9, v9, 0x3ff

    aput v9, v3, v8

    add-int/2addr v8, v1

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundCameras:[I

    add-int/2addr v7, v1

    aget v7, v9, v7

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraY:I

    sub-int/2addr v7, v9

    and-int/lit16 v7, v7, 0x3ff

    aput v7, v3, v8

    goto :goto_2

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 122
    :cond_2
    return-object v3
.end method

.method private static render(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;[[BLcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;[I[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    array-length v5, v1

    const/4 v6, 0x3

    if-ne v5, v6, :cond_18

    array-length v5, v1

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v5, :cond_1

    aget-object v9, v1, v8

    array-length v9, v9

    const/16 v10, 0x1000

    if-ne v9, v10, :cond_0

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native layout size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 135
    :cond_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->graphics:[B

    .line 136
    array-length v8, v4

    const v9, 0x8000

    const/4 v10, 0x4

    const/4 v11, 0x1

    if-ne v8, v9, :cond_2

    const/high16 v5, 0x10000

    new-array v5, v5, [B

    move v8, v7

    :goto_1
    array-length v9, v4

    if-ge v8, v9, :cond_2

    aget-byte v9, v4, v8

    and-int/lit16 v9, v9, 0xff

    mul-int/lit8 v12, v8, 0x2

    and-int/lit8 v13, v9, 0xf

    int-to-byte v13, v13

    aput-byte v13, v5, v12

    add-int/2addr v12, v11

    ushr-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v5, v12

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 137
    :cond_2
    const/16 v4, 0x100

    new-array v8, v4, [I

    move v9, v7

    :goto_2
    if-ge v9, v4, :cond_3

    mul-int/lit8 v12, v9, 0x2

    move-object/from16 v13, p4

    invoke-static {v13, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->rgb(I)I

    move-result v12

    aput v12, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 138
    :cond_3
    new-array v4, v10, [[I

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v12

    const/16 v13, 0x8

    ushr-int/2addr v12, v13

    and-int/lit8 v12, v12, 0xf

    .line 139
    move v15, v7

    :goto_3
    const/high16 v14, 0x100000

    const/16 v16, 0x2

    if-ge v15, v10, :cond_f

    .line 140
    shl-int v17, v11, v15

    and-int v18, v12, v17

    if-eqz v18, :cond_e

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->mask:I

    and-int v10, v10, v17

    if-nez v10, :cond_4

    move-object/from16 v22, v4

    move-object v1, v9

    move/from16 v21, v12

    move v7, v15

    goto/16 :goto_d

    .line 141
    :cond_4
    new-array v10, v14, [I

    aput-object v10, v4, v15

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->sources:[I

    aget v14, v14, v15

    mul-int/lit8 v14, v14, 0x2

    aget v14, p3, v14

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->sources:[I

    aget v7, v7, v15

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v7, v11

    aget v7, p3, v7

    .line 142
    new-array v11, v6, [I

    new-array v6, v13, [I

    .line 143
    const/4 v13, 0x0

    :goto_4
    move/from16 v21, v12

    const/16 v12, 0x80

    if-ge v13, v12, :cond_d

    move-object/from16 v22, v4

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v12, :cond_c

    .line 144
    const/4 v12, 0x0

    :goto_6
    move-object/from16 v23, v9

    const/4 v9, 0x3

    if-ge v12, v9, :cond_5

    .line 145
    mul-int/lit8 v9, v4, 0x8

    mul-int/lit8 v18, v12, 0x2

    aget v19, p3, v18

    add-int v9, v9, v19

    sub-int/2addr v9, v14

    and-int/lit16 v9, v9, 0x3ff

    mul-int/lit8 v19, v13, 0x8

    const/16 v20, 0x1

    add-int/lit8 v18, v18, 0x1

    aget v18, p3, v18

    add-int v19, v19, v18

    sub-int v3, v19, v7

    and-int/lit16 v3, v3, 0x3ff

    .line 146
    ushr-int/lit8 v18, v9, 0x4

    ushr-int/lit8 v19, v3, 0x4

    mul-int/lit8 v19, v19, 0x40

    add-int v18, v18, v19

    aget-object v19, v1, v12

    aget-byte v1, v19, v18

    and-int/lit16 v1, v1, 0xff

    move-object/from16 v18, v10

    and-int/lit16 v10, v1, 0xf0

    shl-int/lit8 v10, v10, 0x2

    and-int/lit8 v19, v1, 0xf

    const/16 v20, 0x1

    shl-int/lit8 v19, v19, 0x1

    or-int v10, v10, v19

    const/16 v19, 0x3

    ushr-int/lit8 v9, v9, 0x3

    and-int/lit8 v9, v9, 0x1

    or-int/2addr v9, v10

    ushr-int/lit8 v3, v3, 0x3

    and-int/lit8 v3, v3, 0x1

    const/4 v10, 0x5

    shl-int/2addr v3, v10

    or-int/2addr v3, v9

    .line 147
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->tiles:[[I

    aget-object v9, v9, v12

    aget v9, v9, v3

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->priority:[[B

    aget-object v10, v10, v12

    aget-byte v3, v10, v3

    and-int/lit8 v3, v3, 0x1

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v3, v9

    shl-int/lit8 v1, v1, 0x11

    or-int/2addr v1, v3

    aput v1, v11, v12

    .line 144
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move-object/from16 v3, p5

    move-object/from16 v10, v18

    move-object/from16 v9, v23

    goto :goto_6

    .line 149
    :cond_5
    move-object/from16 v18, v10

    const/4 v1, 0x0

    invoke-static {v6, v1}, Ljava/util/Arrays;->fill([II)V

    invoke-virtual {v2, v11, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->apply([I[I)V

    aget v1, v6, v15

    const v3, 0xffff

    and-int/2addr v1, v3

    and-int/lit16 v3, v1, 0x3ff

    if-nez v3, :cond_6

    goto/16 :goto_c

    .line 150
    :cond_6
    ushr-int/lit8 v9, v1, 0xc

    mul-int/lit8 v9, v9, 0x10

    mul-int/lit8 v3, v3, 0x40

    .line 151
    const/4 v10, 0x0

    :goto_7
    const/16 v12, 0x8

    if-ge v10, v12, :cond_b

    const/4 v0, 0x0

    :goto_8
    if-ge v0, v12, :cond_a

    .line 152
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_7

    rsub-int/lit8 v12, v0, 0x7

    goto :goto_9

    :cond_7
    move v12, v0

    :goto_9
    and-int/lit16 v2, v1, 0x800

    if-eqz v2, :cond_8

    rsub-int/lit8 v2, v10, 0x7

    goto :goto_a

    :cond_8
    move v2, v10

    :goto_a
    const/16 v19, 0x8

    mul-int/lit8 v2, v2, 0x8

    add-int/2addr v2, v3

    add-int/2addr v2, v12

    aget-byte v2, v5, v2

    and-int/lit8 v2, v2, 0xf

    if-nez v2, :cond_9

    move/from16 v24, v1

    move/from16 v19, v3

    goto :goto_b

    .line 153
    :cond_9
    mul-int/lit8 v12, v4, 0x8

    add-int/2addr v12, v0

    sub-int/2addr v12, v14

    and-int/lit16 v12, v12, 0x3ff

    mul-int/lit8 v19, v13, 0x8

    add-int v19, v19, v10

    move/from16 v24, v1

    sub-int v1, v19, v7

    and-int/lit16 v1, v1, 0x3ff

    move/from16 v19, v3

    const/16 v3, 0x400

    mul-int/2addr v1, v3

    add-int/2addr v1, v12

    add-int/2addr v2, v9

    aget v2, v8, v2

    aput v2, v18, v1

    .line 151
    :goto_b
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, p2

    move/from16 v3, v19

    move/from16 v1, v24

    const/16 v12, 0x8

    goto :goto_8

    :cond_a
    move/from16 v24, v1

    move/from16 v19, v3

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    goto :goto_7

    .line 143
    :cond_b
    :goto_c
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    move-object/from16 v10, v18

    move-object/from16 v9, v23

    const/16 v12, 0x80

    goto/16 :goto_5

    :cond_c
    move-object/from16 v23, v9

    move-object/from16 v18, v10

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    move/from16 v12, v21

    move-object/from16 v4, v22

    goto/16 :goto_4

    .line 156
    :cond_d
    move-object/from16 v22, v4

    move-object/from16 v23, v9

    move-object/from16 v18, v10

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v2, v18

    const/16 v3, 0x400

    invoke-static {v2, v3, v3, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    mul-int/lit8 v2, v15, 0x2

    const/16 v3, 0x8

    add-int/2addr v2, v3

    move-object/from16 v3, p5

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v2

    const/4 v4, 0x3

    and-int/lit8 v17, v2, 0x3

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v14, v0

    move v7, v15

    move-object v15, v1

    move/from16 v16, v7

    invoke-direct/range {v14 .. v19}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;-><init>(Landroid/graphics/Bitmap;IIII)V

    move-object/from16 v1, v23

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 140
    :cond_e
    move-object/from16 v22, v4

    move-object v1, v9

    move/from16 v21, v12

    move v7, v15

    .line 139
    :goto_d
    add-int/lit8 v15, v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object v9, v1

    move/from16 v12, v21

    move-object/from16 v4, v22

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x1

    const/16 v13, 0x8

    move-object/from16 v1, p1

    goto/16 :goto_3

    .line 158
    :cond_f
    move-object/from16 v22, v4

    move-object v1, v9

    const/4 v0, 0x4

    new-array v2, v0, [I

    const/4 v4, 0x0

    aput v4, v2, v4

    const/4 v5, 0x1

    aput v5, v2, v5

    aput v16, v2, v16

    const/4 v6, 0x3

    aput v6, v2, v6

    move v11, v5

    :goto_e
    if-ge v11, v0, :cond_12

    aget v0, v2, v11

    move v5, v11

    :goto_f
    if-lez v5, :cond_10

    add-int/lit8 v6, v5, -0x1

    aget v7, v2, v6

    mul-int/lit8 v7, v7, 0x2

    const/16 v8, 0x8

    add-int/2addr v7, v8

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v7

    const/4 v9, 0x3

    and-int/2addr v7, v9

    mul-int/lit8 v10, v0, 0x2

    add-int/2addr v10, v8

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v10

    and-int/2addr v10, v9

    if-le v7, v10, :cond_11

    aget v6, v2, v6

    aput v6, v2, v5

    add-int/lit8 v5, v5, -0x1

    goto :goto_f

    :cond_10
    const/16 v8, 0x8

    const/4 v9, 0x3

    :cond_11
    aput v0, v2, v5

    add-int/lit8 v11, v11, 0x1

    const/4 v0, 0x4

    goto :goto_e

    .line 159
    :cond_12
    new-array v0, v14, [I

    const/16 v5, 0x50

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v5

    const/16 v6, 0x52

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v15

    const/16 v6, 0x54

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v3

    .line 160
    move v13, v4

    :goto_10
    if-ge v13, v14, :cond_17

    .line 161
    nop

    .line 162
    const/high16 v6, -0x1000000

    move v7, v4

    move v8, v6

    const/4 v9, 0x5

    :goto_11
    const/4 v12, 0x4

    if-ge v7, v12, :cond_16

    aget v10, v2, v7

    aget-object v11, v22, v10

    if-nez v11, :cond_13

    :goto_12
    goto :goto_13

    :cond_13
    aget-object v11, v22, v10

    aget v11, v11, v13

    ushr-int/lit8 v16, v11, 0x18

    if-nez v16, :cond_14

    goto :goto_12

    :goto_13
    const/4 v4, 0x5

    goto :goto_14

    :cond_14
    const/4 v4, 0x5

    if-ne v9, v4, :cond_15

    move v9, v10

    move v8, v11

    :goto_14
    add-int/lit8 v7, v7, 0x1

    const/4 v4, 0x0

    goto :goto_11

    :cond_15
    move v7, v11

    goto :goto_15

    :cond_16
    const/4 v4, 0x5

    move v10, v4

    move v7, v6

    .line 163
    :goto_15
    const/16 v16, 0x0

    move v6, v8

    move v8, v9

    move v9, v10

    move v10, v5

    move v11, v15

    move/from16 v17, v12

    move v12, v3

    move/from16 v18, v13

    move/from16 v13, v16

    invoke-static/range {v6 .. v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVCompositor;->effect(IIIIIIIZ)I

    move-result v6

    aput v6, v0, v18

    .line 160
    add-int/lit8 v13, v18, 0x1

    const/4 v4, 0x0

    goto :goto_10

    .line 165
    :cond_17
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v4, 0x400

    invoke-static {v0, v4, v4, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;-><init>(Landroid/graphics/Bitmap;Ljava/util/List;)V

    return-object v2

    .line 134
    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native layout count"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static rgb(I)I
    .locals 3

    .line 167
    and-int/lit8 v0, p0, 0x1f

    ushr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x1f

    ushr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    shl-int/lit8 v2, v0, 0x3

    ushr-int/lit8 v0, v0, 0x2

    or-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    shl-int/lit8 v2, v1, 0x3

    ushr-int/lit8 v1, v1, 0x2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    shl-int/lit8 v1, p0, 0x3

    or-int/2addr v0, v1

    ushr-int/lit8 p0, p0, 0x2

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method declared-synchronized actor(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;
    .locals 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    monitor-enter p0

    .line 213
    const/4 v3, 0x0

    if-eqz v0, :cond_1a

    if-eqz v2, :cond_1a

    :try_start_0
    iget-boolean v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->player:Z

    if-nez v4, :cond_1a

    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->objectWindow:Z

    if-nez v4, :cond_1a

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    if-lez v4, :cond_1a

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    if-lez v4, :cond_1a

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramObj:[B

    array-length v4, v4

    const v5, 0x8000

    if-ne v4, v5, :cond_1a

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->palette:[B

    array-length v4, v4

    const/16 v5, 0x400

    if-eq v4, v5, :cond_0

    goto/16 :goto_10

    .line 214
    :cond_0
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenWidth:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenHeight:I

    if-lez v4, :cond_19

    if-lez v5, :cond_19

    const/16 v6, 0x80

    if-gt v4, v6, :cond_19

    if-le v5, v6, :cond_1

    goto/16 :goto_f

    .line 215
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    const/4 v12, 0x0

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v3

    and-int/lit8 v3, v3, 0x40

    const/4 v6, 0x1

    if-eqz v3, :cond_2

    move v3, v6

    goto :goto_0

    :cond_2
    move v3, v12

    :goto_0
    iget-boolean v7, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    if-eqz v7, :cond_3

    const/4 v7, 0x2

    goto :goto_1

    :cond_3
    move v7, v6

    :goto_1
    const/16 v9, 0x20

    const/16 v10, 0x8

    if-eqz v3, :cond_4

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    div-int/2addr v3, v10

    mul-int/2addr v3, v7

    goto :goto_2

    :cond_4
    move v3, v9

    .line 216
    :goto_2
    mul-int v13, v4, v5

    new-array v14, v13, [I

    .line 217
    iget-boolean v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    if-eqz v11, :cond_5

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr1:I

    ushr-int/lit8 v11, v11, 0x9

    and-int/lit8 v11, v11, 0x1f

    mul-int/2addr v11, v9

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->oam:[B

    add-int/lit8 v12, v11, 0x6

    invoke-static {v15, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v12

    int-to-short v12, v12

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->oam:[B

    add-int/lit8 v9, v11, 0xe

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v9

    int-to-short v9, v9

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->oam:[B

    add-int/lit8 v8, v11, 0x16

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v8

    int-to-short v8, v8

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->oam:[B

    add-int/lit8 v11, v11, 0x1e

    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v11

    int-to-short v11, v11

    goto :goto_3

    :cond_5
    const/16 v12, 0x100

    move v11, v12

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 218
    :goto_3
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    const/16 v10, 0x4c

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v10

    iget-boolean v15, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->mosaic:Z

    if-eqz v15, :cond_6

    ushr-int/lit8 v15, v10, 0x8

    and-int/lit8 v15, v15, 0xf

    add-int/2addr v15, v6

    goto :goto_4

    :cond_6
    move v15, v6

    :goto_4
    iget-boolean v6, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->mosaic:Z

    if-eqz v6, :cond_7

    ushr-int/lit8 v6, v10, 0xc

    and-int/lit8 v6, v6, 0xf

    const/4 v10, 0x1

    add-int/2addr v6, v10

    move v10, v6

    goto :goto_5

    :cond_7
    const/4 v10, 0x1

    .line 219
    :goto_5
    const/4 v6, 0x0

    :goto_6
    if-ge v6, v5, :cond_15

    move/from16 v19, v13

    const/4 v13, 0x0

    :goto_7
    if-ge v13, v4, :cond_14

    .line 220
    rem-int v20, v13, v15

    sub-int v20, v13, v20

    rem-int v21, v6, v10

    sub-int v21, v6, v21

    .line 221
    move/from16 v22, v10

    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    if-eqz v10, :cond_8

    div-int/lit8 v10, v4, 0x2

    sub-int v20, v20, v10

    div-int/lit8 v10, v5, 0x2

    sub-int v21, v21, v10

    mul-int v10, v12, v20

    mul-int v23, v9, v21

    add-int v10, v10, v23

    const/16 v18, 0x8

    shr-int/lit8 v10, v10, 0x8

    move/from16 v23, v9

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    const/16 v17, 0x2

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v10, v9

    mul-int v20, v20, v8

    mul-int v21, v21, v11

    add-int v20, v20, v21

    shr-int/lit8 v9, v20, 0x8

    move/from16 v24, v8

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    div-int/lit8 v8, v8, 0x2

    add-int v21, v9, v8

    move/from16 v8, v21

    const/4 v9, 0x1

    goto :goto_9

    .line 222
    :cond_8
    move/from16 v24, v8

    move/from16 v23, v9

    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->flipX:Z

    if-eqz v8, :cond_9

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    sub-int v20, v8, v20

    :cond_9
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->flipY:Z

    if-eqz v8, :cond_a

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    sub-int v21, v8, v21

    goto :goto_8

    :cond_a
    const/4 v9, 0x1

    :goto_8
    move/from16 v10, v20

    move/from16 v8, v21

    .line 223
    :goto_9
    if-ltz v10, :cond_13

    if-ltz v8, :cond_13

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    if-ge v10, v9, :cond_13

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    if-lt v8, v9, :cond_b

    move/from16 v20, v3

    const/16 v16, 0x20

    const/16 v17, 0x2

    const/16 v18, 0x8

    goto/16 :goto_d

    .line 224
    :cond_b
    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->tile:I

    div-int/lit8 v20, v8, 0x8

    mul-int v20, v20, v3

    add-int v9, v9, v20

    div-int/lit8 v20, v10, 0x8

    mul-int v20, v20, v7

    add-int v9, v9, v20

    const/16 v16, 0x20

    mul-int/lit8 v9, v9, 0x20

    and-int/lit8 v8, v8, 0x7

    move/from16 v20, v3

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    const/16 v21, 0x4

    if-eqz v3, :cond_c

    const/16 v3, 0x8

    goto :goto_a

    :cond_c
    move/from16 v3, v21

    :goto_a
    mul-int/2addr v8, v3

    add-int/2addr v9, v8

    and-int/lit8 v3, v10, 0x7

    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    if-eqz v8, :cond_d

    const/4 v8, 0x1

    goto :goto_b

    :cond_d
    const/4 v8, 0x2

    :goto_b
    div-int/2addr v3, v8

    add-int/2addr v9, v3

    if-ltz v9, :cond_12

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramObj:[B

    array-length v3, v3

    if-lt v9, v3, :cond_e

    const/16 v17, 0x2

    const/16 v18, 0x8

    goto :goto_d

    .line 225
    :cond_e
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramObj:[B

    aget-byte v3, v3, v9

    and-int/lit16 v3, v3, 0xff

    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    if-nez v8, :cond_f

    and-int/lit8 v8, v10, 0x1

    mul-int/lit8 v8, v8, 0x4

    ushr-int/2addr v3, v8

    and-int/lit8 v3, v3, 0xf

    :cond_f
    if-nez v3, :cond_10

    const/16 v17, 0x2

    const/16 v18, 0x8

    goto :goto_d

    .line 226
    :cond_10
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    if-eqz v8, :cond_11

    goto :goto_c

    :cond_11
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->paletteBank:I

    mul-int/lit8 v8, v8, 0x10

    add-int/2addr v3, v8

    :goto_c
    const/4 v8, 0x2

    mul-int/2addr v3, v8

    add-int/lit16 v3, v3, 0x200

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->palette:[B

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v3

    and-int/lit8 v8, v3, 0x1f

    ushr-int/lit8 v9, v3, 0x5

    and-int/lit8 v9, v9, 0x1f

    ushr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    .line 227
    mul-int v10, v6, v4

    add-int/2addr v10, v13

    shl-int/lit8 v21, v8, 0x3

    const/16 v17, 0x2

    ushr-int/lit8 v8, v8, 0x2

    or-int v8, v21, v8

    shl-int/lit8 v8, v8, 0x10

    const/high16 v21, -0x1000000

    or-int v8, v8, v21

    shl-int/lit8 v21, v9, 0x3

    ushr-int/lit8 v9, v9, 0x2

    or-int v9, v21, v9

    const/16 v18, 0x8

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    shl-int/lit8 v9, v3, 0x3

    or-int/2addr v8, v9

    ushr-int/lit8 v3, v3, 0x2

    or-int/2addr v3, v8

    aput v3, v14, v10

    goto :goto_d

    .line 224
    :cond_12
    const/16 v17, 0x2

    const/16 v18, 0x8

    goto :goto_d

    .line 223
    :cond_13
    move/from16 v20, v3

    const/16 v16, 0x20

    const/16 v17, 0x2

    const/16 v18, 0x8

    .line 219
    :goto_d
    add-int/lit8 v13, v13, 0x1

    move/from16 v3, v20

    move/from16 v10, v22

    move/from16 v9, v23

    move/from16 v8, v24

    goto/16 :goto_7

    :cond_14
    move/from16 v20, v3

    move/from16 v24, v8

    move/from16 v23, v9

    move/from16 v22, v10

    const/16 v16, 0x20

    const/16 v17, 0x2

    const/16 v18, 0x8

    add-int/lit8 v6, v6, 0x1

    move/from16 v13, v19

    goto/16 :goto_6

    .line 229
    :cond_15
    move/from16 v19, v13

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$FrameKey;

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->semiTransparent:Z

    move-object v6, v0

    move v7, v4

    move v8, v5

    move-object v11, v14

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$FrameKey;-><init>(IIIZ[I)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_16

    monitor-exit p0

    return-object v3

    .line 230
    :cond_16
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v4, v5, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    iget-boolean v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->semiTransparent:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v6, v4

    move-object v7, v3

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;-><init>(Landroid/graphics/Bitmap;IIIZ)V

    .line 231
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v5, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;-><init>(Landroid/graphics/Bitmap;IILjava/util/List;)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frameBytes:J

    move/from16 v0, v19

    int-to-long v5, v0

    const-wide/16 v7, 0x8

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frameBytes:J

    .line 232
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 233
    :goto_e
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/16 v4, 0x60

    if-gt v3, v4, :cond_17

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frameBytes:J

    const-wide/32 v5, 0x800000

    cmp-long v3, v3, v5

    if-lez v3, :cond_18

    :cond_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frameBytes:J

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$FrameKey;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$FrameKey;->pixels:[I

    array-length v3, v3

    int-to-long v9, v3

    mul-long/2addr v9, v7

    sub-long/2addr v4, v9

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->frameBytes:J

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_e

    .line 234
    :cond_18
    monitor-exit p0

    return-object v2

    .line 214
    :cond_19
    :goto_f
    monitor-exit p0

    return-object v3

    .line 212
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 213
    :cond_1a
    :goto_10
    monitor-exit p0

    return-object v3
.end method

.method actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    if-nez v0, :cond_0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->fieldActors:Ljava/util/List;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method declared-synchronized map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 74
    const/4 v2, 0x0

    if-eqz v0, :cond_18

    :try_start_0
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    if-eqz v3, :cond_18

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->transitioning:Z

    if-nez v3, :cond_18

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    if-ltz v3, :cond_18

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    array-length v4, v4

    if-lt v3, v4, :cond_0

    goto/16 :goto_9

    .line 75
    :cond_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->maps:[Lorg/json/JSONObject;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    aget-object v3, v3, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    monitor-exit p0

    return-object v2

    .line 76
    :cond_1
    :try_start_1
    const-string v4, "width"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v4, "height"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 77
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->widthTiles:I

    mul-int/lit8 v4, v4, 0x10

    if-ne v7, v4, :cond_17

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->heightTiles:I

    mul-int/lit8 v4, v4, 0x10

    if-ne v8, v4, :cond_17

    if-lez v7, :cond_17

    if-lez v8, :cond_17

    const/16 v4, 0x1000

    if-gt v7, v4, :cond_17

    if-gt v8, v4, :cond_17

    .line 78
    const-string v5, "chests"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 79
    const/4 v9, 0x0

    move v10, v9

    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_3

    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v13, "id"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->chestOpened(I)Z

    move-result v11

    if-eqz v11, :cond_2

    const/16 v12, 0x31

    goto :goto_1

    :cond_2
    const/16 v12, 0x30

    :goto_1
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 80
    :cond_3
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 81
    iget-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    if-eqz v6, :cond_4

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    if-eqz v6, :cond_4

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    if-ne v6, v10, :cond_4

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedFlags:Ljava/lang/String;

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 82
    :cond_4
    nop

    .line 83
    :try_start_2
    iget-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    if-nez v6, :cond_f

    .line 84
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;

    if-eqz v6, :cond_5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    if-eqz v6, :cond_5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    if-eq v6, v10, :cond_7

    :cond_5
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;

    const-string v10, "source"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v10

    invoke-direct {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;-><init>([B)V

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;

    const-string v6, "backgroundProgram"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    const-string v6, "backgroundProgram"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-direct {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;-><init>(Lorg/json/JSONObject;)V

    :cond_6
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedProgram:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    .line 85
    :cond_7
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->phases(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)[I

    move-result-object v2

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundProfile:I

    if-ltz v6, :cond_8

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundProfile:I

    goto :goto_2

    :cond_8
    const-string v6, "nativeProfile"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 86
    :goto_2
    invoke-static {v0, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->key(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;I[I)[B

    move-result-object v10

    .line 87
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    if-eqz v11, :cond_9

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    iget v13, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    if-ne v11, v13, :cond_9

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedKey:[B

    invoke-static {v10, v11}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v11

    if-eqz v11, :cond_9

    .line 88
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->layers:Ljava/util/List;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedFlags:Ljava/lang/String;

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 90
    :cond_9
    if-ltz v6, :cond_e

    :try_start_3
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    array-length v11, v11

    if-ge v6, v11, :cond_e

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    aget-object v11, v11, v6

    if-eqz v11, :cond_e

    .line 91
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->layouts:[[B

    .line 92
    if-nez v11, :cond_b

    const-string v11, "layout"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v11

    array-length v13, v11

    const/16 v15, 0x3000

    if-ne v13, v15, :cond_a

    invoke-static {v11, v9, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    const/16 v9, 0x2000

    invoke-static {v11, v4, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v11, v9, v15}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    filled-new-array {v13, v4, v9}, [[B

    move-result-object v4

    move-object/from16 v16, v4

    goto :goto_3

    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native layouts"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    move-object/from16 v16, v11

    .line 93
    :goto_3
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedProgram:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    if-eqz v4, :cond_c

    const-string v4, "nativeProfile"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-ne v6, v4, :cond_c

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedProgram:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    goto :goto_4

    :cond_c
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->programs:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;

    aget-object v4, v4, v6

    :goto_4
    move-object/from16 v17, v4

    .line 94
    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->palette:[B

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramBg:[B

    move-object/from16 v18, v2

    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move-object/from16 v21, v9

    invoke-static/range {v15 .. v21}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->render(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;[[BLcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;[I[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;

    move-result-object v2

    .line 95
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;->image:Landroid/graphics/Bitmap;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Rendered;->layers:Ljava/util/List;

    move-object/from16 v23, v4

    move-object v4, v2

    move-object/from16 v2, v23

    .line 97
    :cond_d
    move-object v11, v4

    move-object/from16 v23, v10

    move-object v10, v2

    move-object/from16 v2, v23

    goto/16 :goto_6

    .line 90
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unsupported native background profile"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_f
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    if-eqz v4, :cond_10

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    if-ne v4, v6, :cond_10

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->layers:Ljava/util/List;

    move-object v10, v4

    move-object v11, v6

    goto/16 :goto_6

    .line 99
    :cond_10
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const-string v6, "image"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->image(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 100
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    if-ne v9, v7, :cond_16

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    if-ne v9, v8, :cond_16

    .line 101
    const-string v9, "layers"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 102
    const/4 v11, 0x0

    :goto_5
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v11, v13, :cond_12

    .line 103
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    const-string v15, "image"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v1, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->image(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v17

    const-string v15, "index"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v2, "priority"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 104
    if-ltz v15, :cond_11

    const/4 v13, 0x3

    if-gt v15, v13, :cond_11

    if-ltz v2, :cond_11

    if-gt v2, v13, :cond_11

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    if-ne v13, v7, :cond_11

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    if-ne v13, v8, :cond_11

    .line 105
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v16, v13

    move/from16 v18, v15

    move/from16 v19, v2

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;-><init>(Landroid/graphics/Bitmap;IIII)V

    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x0

    goto :goto_5

    .line 104
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native background plane"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 107
    :cond_12
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    move-object v11, v2

    move-object v10, v6

    const/4 v2, 0x0

    .line 109
    :goto_6
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 110
    const/4 v6, 0x0

    :goto_7
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v6, v9, :cond_15

    .line 111
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v13, "id"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v15, "tileX"

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v12, "tileY"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 112
    if-ltz v13, :cond_14

    move-object/from16 v22, v5

    const/16 v5, 0x151

    if-ge v13, v5, :cond_14

    if-ltz v15, :cond_14

    if-ltz v12, :cond_14

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->widthTiles:I

    if-ge v15, v5, :cond_14

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->heightTiles:I

    if-ge v12, v5, :cond_14

    .line 113
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;

    mul-int/lit8 v15, v15, 0x10

    add-int/lit8 v17, v15, 0x8

    mul-int/lit8 v12, v12, 0x10

    add-int/lit8 v18, v12, 0x8

    const-string v12, "label"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v14, v6}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v12, 0x31

    if-ne v9, v12, :cond_13

    const/4 v9, 0x1

    move/from16 v20, v9

    goto :goto_8

    :cond_13
    const/16 v20, 0x0

    :goto_8
    move-object v15, v5

    move/from16 v16, v13

    invoke-direct/range {v15 .. v20}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;-><init>(IIILjava/lang/String;Z)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v22

    goto :goto_7

    .line 112
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native treasure"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 115
    :cond_15
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    const-string v0, "name"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    const-string v0, "backdropColor"

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    move-object v5, v15

    invoke-direct/range {v5 .. v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;-><init>(IIILjava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;I)V

    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedFlags:Ljava/lang/String;

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retainedKey:[B

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 100
    :cond_16
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native image dimensions differ"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Atlas dimensions differ from native map"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 73
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 74
    :cond_18
    :goto_9
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0
.end method
