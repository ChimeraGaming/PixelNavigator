.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;
.super Ljava/lang/Object;
.source "FinalFantasyVIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$FrameKey;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/final_fantasy_vi_advance/"

.field private static final FRAME_LIMIT:J = 0x800000L


# instance fields
.field private actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;

.field private final context:Landroid/content/Context;

.field private frameBytes:J

.field private final frames:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$FrameKey;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private gameCode:Ljava/lang/String;

.field private final maps:[Lorg/json/JSONObject;

.field private retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

.field private retainedFlags:Ljava/lang/String;

.field private retainedKey:[B

.field private retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/16 v0, 0x1b0

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    .line 29
    new-instance v0, Ljava/util/LinkedHashMap;

    const/16 v1, 0x60

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frames:Ljava/util/LinkedHashMap;

    .line 38
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->context:Landroid/content/Context;

    .line 39
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "maps/catalog.json"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 40
    const-string v0, "schema"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v3, :cond_2

    const-string v0, "game"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "final_fantasy_vi_advance"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 41
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->catalog(Lorg/json/JSONObject;)V

    .line 42
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;

    const-string v1, "actorTables"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "fieldTables"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;-><init>([B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;

    .line 43
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->isSupported()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 44
    return-void

    .line 43
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported native actor tables"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 40
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported Final Fantasy VI atlas"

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

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/16 v0, 0x1b0

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    .line 29
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x60

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frames:Ljava/util/LinkedHashMap;

    .line 45
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->context:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->catalog(Lorg/json/JSONObject;)V

    return-void
.end method

.method private bytes(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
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

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_vi_advance/"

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

    .line 60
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

    .line 61
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 60
    :cond_1
    return-object v1

    .line 59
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

    .line 58
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid atlas path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private catalog(Lorg/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    const-string v0, "sourceRom"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "gameCode"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->gameCode:Ljava/lang/String;

    .line 48
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 49
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 50
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 51
    if-ltz v2, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    aget-object v3, v3, v2

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    aput-object v1, v3, v2

    .line 49
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 51
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native map ID"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 53
    :cond_1
    return-void
.end method

.method private static geometry([[B[I[III[I[B)[B
    .locals 6

    .line 181
    array-length v0, p0

    const/16 v1, 0x24

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    aget-object v4, p0, v3

    array-length v4, v4

    add-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-array v0, v1, [B

    .line 182
    move v1, v2

    move v3, v1

    :goto_1
    const/4 v4, 0x3

    if-ge v1, v4, :cond_1

    add-int/lit8 v4, v3, 0x1

    aget v5, p1, v1

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 v3, v4, 0x1

    aget v5, p1, v1

    ushr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    add-int/lit8 v4, v3, 0x1

    aget v5, p2, v1

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 v3, v4, 0x1

    aget v5, p2, v1

    ushr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    aget-object v4, p0, v1

    aget-object v5, p0, v1

    array-length v5, v5

    invoke-static {v4, v2, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v4, p0, v1

    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 183
    :cond_1
    array-length p0, p5

    move p1, v2

    :goto_2
    if-ge p1, p0, :cond_2

    aget p2, p5, p1

    add-int/lit8 v1, v3, 0x1

    int-to-byte v4, p2

    aput-byte v4, v0, v3

    add-int/lit8 v3, v1, 0x1

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 184
    :cond_2
    nop

    :goto_3
    const/4 p0, 0x4

    if-ge v2, p0, :cond_3

    mul-int/lit8 p0, v2, 0x2

    add-int/lit8 p0, p0, 0x8

    invoke-static {p6, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result p0

    and-int/lit8 p0, p0, 0xc

    add-int/lit8 p1, v3, 0x1

    int-to-byte p0, p0

    aput-byte p0, v0, v3

    add-int/lit8 v2, v2, 0x1

    move v3, p1

    goto :goto_3

    .line 185
    :cond_3
    add-int/lit8 p0, v3, 0x1

    int-to-byte p1, p3

    aput-byte p1, v0, v3

    add-int/lit8 p1, p0, 0x1

    ushr-int/lit8 p2, p3, 0x8

    int-to-byte p2, p2

    aput-byte p2, v0, p0

    add-int/lit8 p0, p1, 0x1

    int-to-byte p2, p4

    aput-byte p2, v0, p1

    ushr-int/lit8 p1, p4, 0x8

    int-to-byte p1, p1

    aput-byte p1, v0, p0

    return-object v0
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

    .line 64
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 65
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

    .line 66
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_vi_advance/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 67
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 68
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 68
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

    .line 66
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

    .line 65
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid atlas image path"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static key(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;[I)[B
    .locals 9

    .line 116
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramBg:[B

    array-length v0, v0

    const/16 v1, 0x200

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0xc

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v2, v5

    array-length v6, v6

    add-int/2addr v0, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 117
    :cond_0
    new-array v0, v0, [B

    .line 118
    move v2, v4

    move v3, v2

    :goto_1
    const/4 v5, 0x3

    const/16 v6, 0x8

    if-ge v2, v5, :cond_1

    add-int/lit8 v5, v3, 0x1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerWidths:[I

    aget v7, v7, v2

    int-to-byte v7, v7

    aput-byte v7, v0, v3

    add-int/lit8 v3, v5, 0x1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerWidths:[I

    aget v7, v7, v2

    ushr-int/2addr v7, v6

    int-to-byte v7, v7

    aput-byte v7, v0, v5

    add-int/lit8 v5, v3, 0x1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerHeights:[I

    aget v7, v7, v2

    int-to-byte v7, v7

    aput-byte v7, v0, v3

    add-int/lit8 v3, v5, 0x1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerHeights:[I

    aget v7, v7, v2

    ushr-int/lit8 v6, v7, 0x8

    int-to-byte v6, v6

    aput-byte v6, v0, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    aget-object v5, v5, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    aget-object v6, v6, v2

    array-length v6, v6

    invoke-static {v5, v4, v0, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    aget-object v5, v5, v2

    array-length v5, v5

    add-int/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 119
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->palette:[B

    invoke-static {v2, v4, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v1

    .line 120
    array-length v1, p1

    move v2, v4

    :goto_2
    if-ge v2, v1, :cond_2

    aget v5, p1, v2

    add-int/lit8 v7, v3, 0x1

    int-to-byte v8, v5

    aput-byte v8, v0, v3

    add-int/lit8 v3, v7, 0x1

    ushr-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v0, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 121
    :cond_2
    new-array p1, v6, [I

    fill-array-data p1, :array_0

    move v1, v4

    :goto_3
    if-ge v1, v6, :cond_4

    aget v2, p1, v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    if-nez v2, :cond_3

    and-int/lit16 v5, v5, 0xf00

    :cond_3
    add-int/lit8 v2, v3, 0x1

    int-to-byte v7, v5

    aput-byte v7, v0, v3

    add-int/lit8 v3, v2, 0x1

    ushr-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 122
    :cond_4
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramBg:[B

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramBg:[B

    array-length p0, p0

    invoke-static {p1, v4, v0, v3, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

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

.method private static phases(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)[I
    .locals 5

    .line 113
    const/16 v0, 0x8

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    mul-int/lit8 v2, v1, 0x2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->backgroundCameras:[I

    aget v3, v3, v2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraX:I

    sub-int/2addr v3, v4

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->backgroundCameras:[I

    aget v3, v3, v2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraY:I

    sub-int/2addr v3, v4

    aput v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static render(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;[[B[I[III[I[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;
    .locals 39
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    move-object/from16 v13, p7

    move-object/from16 v14, p8

    move-object/from16 v15, p9

    array-length v0, v8

    const/4 v6, 0x3

    if-ne v0, v6, :cond_23

    array-length v0, v9

    if-ne v0, v6, :cond_23

    array-length v0, v10

    if-ne v0, v6, :cond_23

    .line 126
    const/4 v5, 0x0

    move v0, v5

    :goto_0
    if-ge v0, v6, :cond_1

    aget v1, v9, v0

    if-lez v1, :cond_0

    aget v1, v10, v0

    if-lez v1, :cond_0

    aget-object v1, v8, v0

    array-length v1, v1

    aget v2, v9, v0

    aget v3, v10, v0

    mul-int/2addr v2, v3

    if-ne v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native layout size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_1
    const/16 v0, 0x100

    new-array v4, v0, [I

    move v1, v5

    :goto_1
    if-ge v1, v0, :cond_2

    mul-int/lit8 v2, v1, 0x2

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->rgb(I)I

    move-result v2

    aput v2, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 128
    :cond_2
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v16, v4

    move/from16 v4, p5

    move v8, v5

    move-object/from16 v5, p6

    move-object/from16 v6, p8

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->geometry([[B[I[III[I[B)[B

    move-result-object v0

    .line 129
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->geometry:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_3

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->geometry:[B

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->planes:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previous:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    .line 130
    :cond_3
    const/high16 v0, 0x10000

    new-array v6, v0, [[I

    const/4 v5, 0x4

    new-array v4, v5, [[I

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v0

    const/16 v2, 0x8

    ushr-int/2addr v0, v2

    and-int/lit8 v18, v0, 0xf

    .line 131
    move v1, v8

    :goto_2
    const/16 v19, 0x2

    const/16 v20, 0x1

    if-ge v1, v5, :cond_15

    .line 132
    shl-int v21, v20, v1

    and-int v21, v18, v21

    if-nez v21, :cond_4

    move v10, v1

    move-object v1, v3

    move-object/from16 v37, v4

    move-object/from16 v25, v6

    const/16 v30, 0x3

    goto/16 :goto_e

    .line 133
    :cond_4
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->planes:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

    aget-object v0, v0, v1

    .line 134
    if-eqz v0, :cond_5

    invoke-virtual {v0, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->matches([B[B)Z

    move-result v22

    if-eqz v22, :cond_5

    .line 135
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->pixels:[I

    aput-object v5, v4, v1

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->image:Landroid/graphics/Bitmap;

    mul-int/lit8 v19, v1, 0x2

    add-int/lit8 v8, v19, 0x8

    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v8

    const/4 v2, 0x3

    and-int/lit8 v22, v8, 0x3

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v19, v5

    move-object/from16 v20, v0

    move/from16 v21, v1

    invoke-direct/range {v19 .. v24}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;-><init>(Landroid/graphics/Bitmap;IIII)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v10, v1

    move/from16 v30, v2

    move-object v1, v3

    move-object/from16 v37, v4

    move-object/from16 v25, v6

    goto/16 :goto_e

    .line 134
    :cond_5
    const/4 v2, 0x3

    .line 137
    const/16 v0, 0x400

    new-array v8, v0, [Z

    .line 138
    mul-int v0, v11, v12

    new-array v5, v0, [I

    aput-object v5, v4, v1

    mul-int/lit8 v0, v1, 0x2

    aget v2, p6, v0

    add-int/lit8 v22, v0, 0x1

    aget v9, p6, v22

    move-object/from16 v22, v3

    const/16 v3, 0x8

    add-int/2addr v0, v3

    invoke-static {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v23

    ushr-int/lit8 v19, v23, 0x2

    const/16 v17, 0x3

    and-int/lit8 v3, v19, 0x3

    mul-int/lit16 v3, v3, 0x4000

    .line 140
    move/from16 v19, v3

    const/16 v3, 0x8

    invoke-static {v2, v3}, Ljava/lang/Math;->floorMod(II)I

    move-result v10

    move/from16 v23, v0

    invoke-static {v9, v3}, Ljava/lang/Math;->floorMod(II)I

    move-result v0

    .line 141
    neg-int v0, v0

    const/16 v24, 0x0

    :goto_3
    if-ge v0, v12, :cond_14

    neg-int v3, v10

    :goto_4
    if-ge v3, v11, :cond_13

    .line 142
    add-int v27, v3, v2

    add-int v28, v0, v9

    .line 143
    const v29, 0x8000

    if-nez v1, :cond_8

    .line 144
    const/16 v30, 0x0

    move/from16 v33, v0

    move/from16 v31, v10

    move/from16 v32, v23

    const/4 v10, 0x5

    move-object/from16 v0, p0

    move/from16 v34, v1

    move/from16 v1, v30

    move/from16 v17, v2

    move-object/from16 v2, p1

    move/from16 v36, v3

    move-object/from16 v35, v22

    move-object/from16 v3, p2

    move-object/from16 v37, v4

    move-object/from16 v4, p3

    move-object/from16 v38, v5

    const/4 v10, 0x4

    move/from16 v5, v27

    move-object/from16 v25, v6

    move/from16 v6, v28

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->word(I[[B[I[III)I

    move-result v6

    .line 145
    aget v0, p6, v10

    add-int v27, v27, v0

    sub-int v5, v27, v17

    const/4 v0, 0x5

    aget v1, p6, v0

    add-int v28, v28, v1

    sub-int v22, v28, v9

    const/4 v1, 0x1

    move-object/from16 v0, p0

    move v10, v6

    move/from16 v6, v22

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->word(I[[B[I[III)I

    move-result v5

    .line 146
    and-int v0, v10, v29

    if-eqz v0, :cond_6

    and-int/lit16 v0, v10, 0x3ff

    if-eqz v0, :cond_6

    move v5, v10

    goto :goto_5

    :cond_6
    and-int v0, v5, v29

    if-eqz v0, :cond_7

    and-int/lit16 v0, v5, 0x3ff

    if-eqz v0, :cond_7

    goto :goto_5

    :cond_7
    const/4 v5, 0x0

    .line 147
    :goto_5
    move/from16 v10, v34

    const/16 v30, 0x3

    goto :goto_6

    :cond_8
    move/from16 v33, v0

    move/from16 v34, v1

    move/from16 v17, v2

    move/from16 v36, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v5

    move-object/from16 v25, v6

    move/from16 v31, v10

    move-object/from16 v35, v22

    move/from16 v32, v23

    move/from16 v10, v34

    const/4 v6, 0x3

    if-ge v10, v6, :cond_9

    add-int/lit8 v1, v10, -0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, v27

    move/from16 v30, v6

    move/from16 v6, v28

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->word(I[[B[I[III)I

    move-result v0

    and-int/lit16 v0, v0, 0x7fff

    or-int v5, v0, v29

    goto :goto_6

    .line 148
    :cond_9
    move/from16 v30, v6

    const/4 v1, 0x2

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, v27

    move/from16 v6, v28

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->word(I[[B[I[III)I

    move-result v0

    and-int/lit16 v0, v0, 0x7fff

    const v1, 0x8100

    add-int/2addr v0, v1

    const v1, 0xffff

    and-int v5, v0, v1

    .line 149
    :goto_6
    if-nez v10, :cond_a

    if-nez v5, :cond_a

    move/from16 v22, v9

    move/from16 v6, v33

    move/from16 v3, v36

    move-object/from16 v13, v38

    goto/16 :goto_d

    .line 150
    :cond_a
    div-int/lit8 v3, v19, 0x20

    and-int/lit16 v0, v5, 0x3ff

    add-int/2addr v3, v0

    const v0, 0xfc00

    and-int/2addr v0, v5

    or-int/2addr v0, v3

    aput-boolean v20, v8, v3

    ushr-int/lit8 v1, v5, 0xc

    shl-int v2, v20, v1

    or-int v2, v24, v2

    aget-object v4, v25, v0

    .line 151
    if-nez v4, :cond_11

    .line 152
    mul-int/lit8 v1, v1, 0x10

    mul-int/lit8 v3, v3, 0x20

    if-ltz v3, :cond_10

    add-int/lit8 v4, v3, 0x20

    array-length v6, v15

    if-gt v4, v6, :cond_10

    const/16 v4, 0x40

    new-array v4, v4, [I

    .line 153
    const/4 v6, 0x0

    :goto_7
    move/from16 v22, v9

    const/16 v9, 0x8

    if-ge v6, v9, :cond_f

    move/from16 v23, v2

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v9, :cond_e

    .line 154
    and-int/lit16 v9, v5, 0x400

    if-eqz v9, :cond_b

    rsub-int/lit8 v9, v2, 0x7

    goto :goto_9

    :cond_b
    move v9, v2

    :goto_9
    and-int/lit16 v13, v5, 0x800

    if-eqz v13, :cond_c

    rsub-int/lit8 v13, v6, 0x7

    goto :goto_a

    :cond_c
    move v13, v6

    :goto_a
    const/16 v24, 0x4

    mul-int/lit8 v13, v13, 0x4

    add-int/2addr v13, v3

    div-int/lit8 v26, v9, 0x2

    add-int v13, v13, v26

    aget-byte v13, v15, v13

    and-int/lit16 v13, v13, 0xff

    and-int/lit8 v9, v9, 0x1

    mul-int/lit8 v9, v9, 0x4

    ushr-int v9, v13, v9

    and-int/lit8 v9, v9, 0xf

    .line 155
    if-eqz v9, :cond_d

    mul-int/lit8 v13, v6, 0x8

    add-int/2addr v13, v2

    add-int/2addr v9, v1

    aget v9, v16, v9

    aput v9, v4, v13

    .line 153
    :cond_d
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v13, p7

    const/16 v9, 0x8

    goto :goto_8

    :cond_e
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v13, p7

    move/from16 v9, v22

    move/from16 v2, v23

    goto :goto_7

    .line 157
    :cond_f
    move/from16 v23, v2

    aput-object v4, v25, v0

    goto :goto_b

    .line 152
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native background tile outside graphics"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    :cond_11
    move/from16 v23, v2

    move/from16 v22, v9

    .line 159
    :goto_b
    move/from16 v3, v36

    neg-int v0, v3

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sub-int v2, v11, v3

    const/16 v5, 0x8

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v2, v0

    .line 160
    move/from16 v6, v33

    neg-int v9, v6

    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_c
    if-ge v9, v5, :cond_12

    add-int v1, v6, v9

    if-ge v1, v12, :cond_12

    mul-int/lit8 v5, v9, 0x8

    add-int/2addr v5, v0

    mul-int/2addr v1, v11

    add-int/2addr v1, v3

    add-int/2addr v1, v0

    move-object/from16 v13, v38

    invoke-static {v4, v5, v13, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v9, v9, 0x1

    const/16 v5, 0x8

    goto :goto_c

    :cond_12
    move-object/from16 v13, v38

    .line 141
    move/from16 v24, v23

    :goto_d
    add-int/lit8 v3, v3, 0x8

    move v0, v6

    move v1, v10

    move-object v5, v13

    move/from16 v2, v17

    move/from16 v9, v22

    move-object/from16 v6, v25

    move/from16 v17, v30

    move/from16 v10, v31

    move/from16 v23, v32

    move-object/from16 v22, v35

    move-object/from16 v4, v37

    move-object/from16 v13, p7

    goto/16 :goto_4

    :cond_13
    move-object/from16 v37, v4

    move-object v13, v5

    move-object/from16 v25, v6

    move/from16 v31, v10

    move/from16 v30, v17

    move-object/from16 v35, v22

    move/from16 v32, v23

    move v6, v0

    move v10, v1

    move/from16 v17, v2

    move/from16 v22, v9

    add-int/lit8 v0, v6, 0x8

    move-object/from16 v6, v25

    move/from16 v17, v30

    move/from16 v10, v31

    move-object/from16 v22, v35

    const/16 v3, 0x8

    move-object/from16 v13, p7

    goto/16 :goto_3

    .line 162
    :cond_14
    move v10, v1

    move-object/from16 v37, v4

    move-object v13, v5

    move-object/from16 v25, v6

    move/from16 v30, v17

    move-object/from16 v35, v22

    move/from16 v32, v23

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v11, v12, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v0, v9

    move-object v1, v13

    move-object v3, v8

    move/from16 v4, v24

    move-object/from16 v5, p9

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;-><init>([ILandroid/graphics/Bitmap;[ZI[B[B)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->planes:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

    aput-object v9, v0, v10

    .line 163
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->image:Landroid/graphics/Bitmap;

    move/from16 v2, v32

    invoke-static {v14, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v2

    and-int/lit8 v22, v2, 0x3

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v19, v0

    move-object/from16 v20, v1

    move/from16 v21, v10

    invoke-direct/range {v19 .. v24}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;-><init>(Landroid/graphics/Bitmap;IIII)V

    move-object/from16 v1, v35

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    :goto_e
    add-int/lit8 v0, v10, 0x1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v13, p7

    move-object v3, v1

    move-object/from16 v6, v25

    move-object/from16 v4, v37

    const/16 v2, 0x8

    const/4 v5, 0x4

    const/4 v8, 0x0

    move v1, v0

    goto/16 :goto_2

    .line 165
    :cond_15
    move-object v1, v3

    move-object/from16 v37, v4

    const/16 v30, 0x3

    const/4 v0, 0x4

    new-array v2, v0, [I

    const/4 v3, 0x0

    aput v3, v2, v3

    aput v20, v2, v20

    aput v19, v2, v19

    aput v30, v2, v30

    move/from16 v3, v20

    :goto_f
    if-ge v3, v0, :cond_17

    aget v0, v2, v3

    move v4, v3

    :goto_10
    if-lez v4, :cond_16

    add-int/lit8 v5, v4, -0x1

    aget v6, v2, v5

    mul-int/lit8 v6, v6, 0x2

    const/16 v8, 0x8

    add-int/2addr v6, v8

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v6

    and-int/lit8 v6, v6, 0x3

    mul-int/lit8 v9, v0, 0x2

    add-int/2addr v9, v8

    invoke-static {v14, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v8

    and-int/lit8 v8, v8, 0x3

    if-le v6, v8, :cond_16

    aget v5, v2, v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, -0x1

    goto :goto_10

    :cond_16
    aput v0, v2, v4

    add-int/lit8 v3, v3, 0x1

    const/4 v0, 0x4

    goto :goto_f

    .line 166
    :cond_17
    const/16 v0, 0x8

    new-array v3, v0, [I

    const/4 v4, 0x0

    aput v18, v3, v4

    const/4 v5, 0x0

    :goto_11
    const/4 v4, 0x4

    if-ge v5, v4, :cond_18

    add-int/lit8 v4, v5, 0x1

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v0

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    and-int/lit8 v5, v5, 0x3

    aput v5, v3, v4

    move v5, v4

    goto :goto_11

    .line 167
    :cond_18
    const/16 v0, 0x50

    invoke-static {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v4

    const/4 v5, 0x5

    aput v4, v3, v5

    const/4 v4, 0x6

    const/16 v5, 0x52

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v6

    aput v6, v3, v4

    const/16 v4, 0x54

    invoke-static {v14, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v6

    const/4 v8, 0x7

    aput v6, v3, v8

    .line 168
    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previous:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    if-eqz v6, :cond_19

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->effects:[I

    invoke-static {v3, v6}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v6

    if-eqz v6, :cond_19

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->backdrop:I

    const/4 v8, 0x0

    aget v9, v16, v8

    if-ne v6, v9, :cond_19

    move/from16 v6, v20

    goto :goto_12

    :cond_19
    const/4 v6, 0x0

    .line 169
    :goto_12
    if-eqz v6, :cond_1c

    move v8, v6

    const/4 v6, 0x0

    :goto_13
    const/4 v9, 0x4

    if-ge v6, v9, :cond_1b

    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previousPixels:[[I

    aget-object v9, v9, v6

    move-object/from16 v10, v37

    aget-object v13, v10, v6

    if-ne v9, v13, :cond_1a

    move/from16 v9, v20

    goto :goto_14

    :cond_1a
    const/4 v9, 0x0

    :goto_14
    and-int/2addr v8, v9

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v37, v10

    goto :goto_13

    :cond_1b
    move-object/from16 v10, v37

    move v6, v8

    goto :goto_15

    :cond_1c
    move-object/from16 v10, v37

    .line 170
    :goto_15
    if-eqz v6, :cond_1d

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previous:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    return-object v0

    .line 171
    :cond_1d
    mul-int v6, v11, v12

    new-array v8, v6, [I

    invoke-static {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v0

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    invoke-static {v14, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v4

    const/4 v9, 0x0

    aget v13, v16, v9

    .line 172
    const/4 v9, 0x0

    :goto_16
    if-ge v9, v6, :cond_22

    .line 173
    nop

    .line 174
    move/from16 v27, v13

    const/4 v14, 0x0

    const/4 v15, 0x5

    :goto_17
    move/from16 p1, v6

    const/4 v6, 0x4

    if-ge v14, v6, :cond_21

    aget v17, v2, v14

    aget-object v18, v10, v17

    if-nez v18, :cond_1e

    :goto_18
    goto :goto_19

    :cond_1e
    aget-object v18, v10, v17

    aget v18, v18, v9

    ushr-int/lit8 v19, v18, 0x18

    if-nez v19, :cond_1f

    goto :goto_18

    :goto_19
    const/4 v6, 0x5

    goto :goto_1a

    :cond_1f
    const/4 v6, 0x5

    if-ne v15, v6, :cond_20

    move/from16 v15, v17

    move/from16 v27, v18

    :goto_1a
    add-int/lit8 v14, v14, 0x1

    move/from16 v6, p1

    goto :goto_17

    :cond_20
    move/from16 v30, v17

    move/from16 v28, v18

    goto :goto_1b

    :cond_21
    const/4 v6, 0x5

    move/from16 v30, v6

    move/from16 v28, v13

    .line 175
    :goto_1b
    const/16 v34, 0x0

    move/from16 v29, v15

    move/from16 v31, v0

    move/from16 v32, v5

    move/from16 v33, v4

    invoke-static/range {v27 .. v34}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->effect(IIIIIIIZ)I

    move-result v14

    aput v14, v8, v9

    .line 172
    add-int/lit8 v9, v9, 0x1

    move/from16 v6, p1

    goto :goto_16

    .line 177
    :cond_22
    iput-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->effects:[I

    const/4 v0, 0x0

    aget v0, v16, v0

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->backdrop:I

    iput-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previousPixels:[[I

    .line 178
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v11, v12, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;-><init>(Landroid/graphics/Bitmap;Ljava/util/List;)V

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previous:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->previous:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    return-object v0

    .line 125
    :cond_23
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native layout count"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static rgb(I)I
    .locals 3

    .line 195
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
.method declared-synchronized actor(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;
    .locals 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    monitor-enter p0

    .line 215
    const/4 v3, 0x0

    if-eqz v0, :cond_1a

    if-eqz v2, :cond_1a

    :try_start_0
    iget-boolean v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->player:Z

    if-nez v4, :cond_1a

    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->objectWindow:Z

    if-nez v4, :cond_1a

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->width:I

    if-lez v4, :cond_1a

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->height:I

    if-lez v4, :cond_1a

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    array-length v4, v4

    const v5, 0x8000

    if-ne v4, v5, :cond_1a

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->palette:[B

    array-length v4, v4

    const/16 v5, 0x400

    if-eq v4, v5, :cond_0

    goto/16 :goto_10

    .line 216
    :cond_0
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->screenWidth:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->screenHeight:I

    if-lez v4, :cond_19

    if-lez v5, :cond_19

    const/16 v6, 0x80

    if-gt v4, v6, :cond_19

    if-le v5, v6, :cond_1

    goto/16 :goto_f

    .line 217
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    const/4 v12, 0x0

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v3

    and-int/lit8 v3, v3, 0x40

    const/4 v6, 0x1

    if-eqz v3, :cond_2

    move v3, v6

    goto :goto_0

    :cond_2
    move v3, v12

    :goto_0
    iget-boolean v7, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->bpp8:Z

    if-eqz v7, :cond_3

    const/4 v7, 0x2

    goto :goto_1

    :cond_3
    move v7, v6

    :goto_1
    const/16 v9, 0x20

    const/16 v10, 0x8

    if-eqz v3, :cond_4

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->width:I

    div-int/2addr v3, v10

    mul-int/2addr v3, v7

    goto :goto_2

    :cond_4
    move v3, v9

    .line 218
    :goto_2
    mul-int v13, v4, v5

    new-array v14, v13, [I

    .line 219
    iget-boolean v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->affine:Z

    if-eqz v11, :cond_5

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->attr1:I

    ushr-int/lit8 v11, v11, 0x9

    and-int/lit8 v11, v11, 0x1f

    mul-int/2addr v11, v9

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->oam:[B

    add-int/lit8 v12, v11, 0x6

    invoke-static {v15, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v12

    int-to-short v12, v12

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->oam:[B

    add-int/lit8 v9, v11, 0xe

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v9

    int-to-short v9, v9

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->oam:[B

    add-int/lit8 v8, v11, 0x16

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v8

    int-to-short v8, v8

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->oam:[B

    add-int/lit8 v11, v11, 0x1e

    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v11

    int-to-short v11, v11

    goto :goto_3

    :cond_5
    const/16 v12, 0x100

    move v11, v12

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 220
    :goto_3
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    const/16 v10, 0x4c

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v10

    iget-boolean v15, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->mosaic:Z

    if-eqz v15, :cond_6

    ushr-int/lit8 v15, v10, 0x8

    and-int/lit8 v15, v15, 0xf

    add-int/2addr v15, v6

    goto :goto_4

    :cond_6
    move v15, v6

    :goto_4
    iget-boolean v6, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->mosaic:Z

    if-eqz v6, :cond_7

    ushr-int/lit8 v6, v10, 0xc

    and-int/lit8 v6, v6, 0xf

    const/4 v10, 0x1

    add-int/2addr v6, v10

    move v10, v6

    goto :goto_5

    :cond_7
    const/4 v10, 0x1

    .line 221
    :goto_5
    const/4 v6, 0x0

    :goto_6
    if-ge v6, v5, :cond_15

    move/from16 v19, v13

    const/4 v13, 0x0

    :goto_7
    if-ge v13, v4, :cond_14

    .line 222
    rem-int v20, v13, v15

    sub-int v20, v13, v20

    rem-int v21, v6, v10

    sub-int v21, v6, v21

    .line 223
    move/from16 v22, v10

    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->affine:Z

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

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->width:I

    const/16 v17, 0x2

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v10, v9

    mul-int v20, v20, v8

    mul-int v21, v21, v11

    add-int v20, v20, v21

    shr-int/lit8 v9, v20, 0x8

    move/from16 v24, v8

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->height:I

    div-int/lit8 v8, v8, 0x2

    add-int v21, v9, v8

    move/from16 v8, v21

    const/4 v9, 0x1

    goto :goto_9

    .line 224
    :cond_8
    move/from16 v24, v8

    move/from16 v23, v9

    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->flipX:Z

    if-eqz v8, :cond_9

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->width:I

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    sub-int v20, v8, v20

    :cond_9
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->flipY:Z

    if-eqz v8, :cond_a

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->height:I

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    sub-int v21, v8, v21

    goto :goto_8

    :cond_a
    const/4 v9, 0x1

    :goto_8
    move/from16 v10, v20

    move/from16 v8, v21

    .line 225
    :goto_9
    if-ltz v10, :cond_13

    if-ltz v8, :cond_13

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->width:I

    if-ge v10, v9, :cond_13

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->height:I

    if-lt v8, v9, :cond_b

    move/from16 v20, v3

    const/16 v16, 0x20

    const/16 v17, 0x2

    const/16 v18, 0x8

    goto/16 :goto_d

    .line 226
    :cond_b
    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->tile:I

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

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->bpp8:Z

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

    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->bpp8:Z

    if-eqz v8, :cond_d

    const/4 v8, 0x1

    goto :goto_b

    :cond_d
    const/4 v8, 0x2

    :goto_b
    div-int/2addr v3, v8

    add-int/2addr v9, v3

    if-ltz v9, :cond_12

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    array-length v3, v3

    if-lt v9, v3, :cond_e

    const/16 v17, 0x2

    const/16 v18, 0x8

    goto :goto_d

    .line 227
    :cond_e
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    aget-byte v3, v3, v9

    and-int/lit16 v3, v3, 0xff

    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->bpp8:Z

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

    .line 228
    :cond_10
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->bpp8:Z

    if-eqz v8, :cond_11

    goto :goto_c

    :cond_11
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->paletteBank:I

    mul-int/lit8 v8, v8, 0x10

    add-int/2addr v3, v8

    :goto_c
    const/4 v8, 0x2

    mul-int/2addr v3, v8

    add-int/lit16 v3, v3, 0x200

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->palette:[B

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v3

    and-int/lit8 v8, v3, 0x1f

    ushr-int/lit8 v9, v3, 0x5

    and-int/lit8 v9, v9, 0x1f

    ushr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    .line 229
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

    .line 226
    :cond_12
    const/16 v17, 0x2

    const/16 v18, 0x8

    goto :goto_d

    .line 225
    :cond_13
    move/from16 v20, v3

    const/16 v16, 0x20

    const/16 v17, 0x2

    const/16 v18, 0x8

    .line 221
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

    .line 231
    :cond_15
    move/from16 v19, v13

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$FrameKey;

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->priority:I

    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->semiTransparent:Z

    move-object v6, v0

    move v7, v4

    move v8, v5

    move-object v11, v14

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$FrameKey;-><init>(IIIZ[I)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_16

    monitor-exit p0

    return-object v3

    .line 232
    :cond_16
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v4, v5, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->priority:I

    iget-boolean v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->semiTransparent:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v6, v4

    move-object v7, v3

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;-><init>(Landroid/graphics/Bitmap;IIIZ)V

    .line 233
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v5, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;-><init>(Landroid/graphics/Bitmap;IILjava/util/List;)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frameBytes:J

    move/from16 v0, v19

    int-to-long v5, v0

    const-wide/16 v7, 0x8

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frameBytes:J

    .line 234
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 235
    :goto_e
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/16 v4, 0x60

    if-gt v3, v4, :cond_17

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frameBytes:J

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

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frameBytes:J

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$FrameKey;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$FrameKey;->pixels:[I

    array-length v3, v3

    int-to-long v9, v3

    mul-long/2addr v9, v7

    sub-long/2addr v4, v9

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->frameBytes:J

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_e

    .line 236
    :cond_18
    monitor-exit p0

    return-object v2

    .line 216
    :cond_19
    :goto_f
    monitor-exit p0

    return-object v3

    .line 214
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 215
    :cond_1a
    :goto_10
    monitor-exit p0

    return-object v3
.end method

.method actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;

    if-nez v0, :cond_0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->fieldActors:Ljava/util/List;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->actorGraphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method declared-synchronized map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 72
    const/4 v2, 0x0

    if-eqz v0, :cond_17

    :try_start_0
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->field:Z

    if-nez v3, :cond_0

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-eqz v3, :cond_17

    :cond_0
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->transitioning:Z

    if-nez v3, :cond_17

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    if-ltz v3, :cond_17

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    array-length v4, v4

    if-lt v3, v4, :cond_1

    goto/16 :goto_8

    .line 73
    :cond_1
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->gameCode:Ljava/lang/String;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->romCode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 74
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->maps:[Lorg/json/JSONObject;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    aget-object v3, v3, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_2

    monitor-exit p0

    return-object v2

    .line 75
    :cond_2
    :try_start_1
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->widthTiles:I

    mul-int/lit8 v4, v4, 0x10

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->heightTiles:I

    mul-int/lit8 v15, v5, 0x10

    .line 76
    if-lez v4, :cond_15

    if-lez v15, :cond_15

    const/16 v5, 0x1000

    if-gt v4, v5, :cond_15

    if-gt v15, v5, :cond_15

    .line 77
    const-string v5, "chests"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 78
    const/4 v13, 0x0

    move v6, v13

    :goto_0
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/16 v12, 0x31

    if-ge v6, v7, :cond_4

    invoke-virtual {v14, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->chestOpened(I)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    const/16 v12, 0x30

    :goto_1
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 79
    :cond_4
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 80
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-eqz v5, :cond_5

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    if-eqz v5, :cond_5

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->id:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    if-ne v5, v6, :cond_5

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedFlags:Ljava/lang/String;

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 81
    :cond_5
    :try_start_2
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->palette:[B

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->rgb(I)I

    move-result v16

    .line 82
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    const/4 v6, 0x3

    if-nez v5, :cond_b

    .line 83
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    array-length v2, v2

    if-ne v2, v6, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramBg:[B

    array-length v2, v2

    const v5, 0x8000

    if-ne v2, v5, :cond_a

    .line 84
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;

    if-eqz v2, :cond_6

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    if-eqz v2, :cond_6

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->id:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    if-eq v2, v5, :cond_7

    :cond_6
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;

    const-string v5, "source"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;-><init>([B)V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;

    .line 85
    :cond_7
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->phases(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)[I

    move-result-object v2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->key(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;[I)[B

    move-result-object v10

    .line 86
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    if-eqz v5, :cond_9

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->id:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    if-ne v5, v6, :cond_9

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedKey:[B

    invoke-static {v10, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 87
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->layers:Ljava/util/List;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedFlags:Ljava/lang/String;

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_8
    move-object v6, v2

    move-object/from16 v20, v10

    move-object/from16 v21, v11

    move v2, v12

    move/from16 v17, v13

    move-object/from16 v19, v14

    goto :goto_2

    .line 89
    :cond_9
    :try_start_3
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerWidths:[I

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerHeights:[I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->palette:[B

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    move-object/from16 v18, v14

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramBg:[B

    move-object/from16 v19, v9

    move v9, v4

    move-object/from16 v20, v10

    move v10, v15

    move-object/from16 v21, v11

    move-object v11, v2

    move v2, v12

    move-object/from16 v12, v19

    const/16 v17, 0x0

    move-object/from16 v19, v18

    invoke-static/range {v5 .. v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->render(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;[[B[I[III[I[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

    move-result-object v5

    .line 90
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;->image:Landroid/graphics/Bitmap;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;->layers:Ljava/util/List;

    .line 92
    :goto_2
    move-object v11, v5

    move-object v10, v6

    move/from16 v13, v16

    move v5, v2

    move-object/from16 v2, v20

    goto/16 :goto_4

    .line 83
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native background data unavailable"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 92
    :cond_b
    move-object/from16 v21, v11

    move v5, v12

    move/from16 v17, v13

    move-object/from16 v19, v14

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    if-eqz v7, :cond_c

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->id:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    if-ne v7, v8, :cond_c

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->layers:Ljava/util/List;

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->backdropColor:I

    move-object v10, v6

    move-object v11, v7

    move v13, v8

    goto/16 :goto_4

    .line 94
    :cond_c
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedSource:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const-string v8, "image"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->image(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 95
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    if-ne v9, v4, :cond_14

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    if-ne v9, v15, :cond_14

    .line 96
    const-string v9, "layers"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 97
    move/from16 v13, v17

    :goto_3
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v13, v11, :cond_e

    .line 98
    invoke-virtual {v9, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "image"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v1, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->image(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v23

    const-string v12, "index"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v14, "priority"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 99
    if-ltz v12, :cond_d

    if-gt v12, v6, :cond_d

    if-ltz v11, :cond_d

    if-gt v11, v6, :cond_d

    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    if-ne v14, v4, :cond_d

    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    if-ne v14, v15, :cond_d

    .line 100
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v22, v14

    move/from16 v24, v12

    move/from16 v25, v11

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;-><init>(Landroid/graphics/Bitmap;IIII)V

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 99
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native background plane"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_e
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    const-string v7, "backdropColor"

    const/high16 v9, -0x1000000

    invoke-virtual {v3, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    move-object v11, v6

    move v13, v7

    move-object v10, v8

    .line 104
    :goto_4
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 105
    move/from16 v7, v17

    :goto_5
    invoke-virtual/range {v19 .. v19}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_13

    .line 106
    move-object/from16 v8, v19

    invoke-virtual {v8, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v12, "id"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v14, "tileX"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v5, "tileY"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 107
    if-ltz v12, :cond_11

    move-object/from16 v19, v8

    const/16 v8, 0x200

    if-ge v12, v8, :cond_12

    if-ltz v14, :cond_12

    if-ltz v5, :cond_12

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->widthTiles:I

    if-ge v14, v8, :cond_12

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->heightTiles:I

    if-lt v5, v8, :cond_f

    move-object/from16 v14, v21

    const/16 v9, 0x31

    goto :goto_7

    .line 108
    :cond_f
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;

    mul-int/lit8 v14, v14, 0x10

    add-int/lit8 v24, v14, 0x8

    mul-int/lit8 v5, v5, 0x10

    add-int/lit8 v25, v5, 0x8

    const-string v5, "label"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v14, v21

    invoke-virtual {v14, v7}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v9, 0x31

    if-ne v5, v9, :cond_10

    const/4 v5, 0x1

    move/from16 v27, v5

    goto :goto_6

    :cond_10
    move/from16 v27, v17

    :goto_6
    move-object/from16 v22, v8

    move/from16 v23, v12

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;-><init>(IIILjava/lang/String;Z)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 107
    :cond_11
    move-object/from16 v19, v8

    :cond_12
    move-object/from16 v14, v21

    const/16 v9, 0x31

    .line 105
    :goto_7
    add-int/lit8 v7, v7, 0x1

    move v5, v9

    move-object/from16 v21, v14

    goto :goto_5

    .line 110
    :cond_13
    move-object/from16 v14, v21

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    move-object v5, v12

    move v6, v0

    move v7, v4

    move v8, v15

    move-object v0, v12

    move-object v12, v3

    invoke-direct/range {v5 .. v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;-><init>(IIILjava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedFlags:Ljava/lang/String;

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retainedKey:[B

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 95
    :cond_14
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native image dimensions differ"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native map dimensions"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 73
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Map data is for a different ROM region"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 71
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 72
    :cond_17
    :goto_8
    monitor-exit p0

    return-object v2
.end method
