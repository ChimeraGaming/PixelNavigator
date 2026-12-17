.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;
.super Ljava/lang/Object;
.source "FinalFantasyIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Chest;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/final_fantasy_iv_advance/"

.field private static final FRAME_BYTES:J = 0x800000L

.field private static final MAX_ACTOR_SIDE:I = 0x200

.field private static final SHEET_SIZE:I = 0x100

.field private static final TILE:I = 0x10


# instance fields
.field private base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

.field private final context:Landroid/content/Context;

.field private frameBytes:J

.field private final frames:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Lorg/json/JSONArray;

.field private final maps:[Lorg/json/JSONObject;

.field private retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;

.field private retainedFlags:Ljava/lang/String;

.field private final sheets:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;",
            ">;"
        }
    .end annotation
.end field

.field private final tilesets:[Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const/16 v0, 0x1f3

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    const/16 v0, 0x22

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    .line 35
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$1;

    const/4 v1, 0x4

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->sheets:Ljava/util/LinkedHashMap;

    .line 38
    new-instance v0, Ljava/util/LinkedHashMap;

    const/16 v1, 0x60

    invoke-direct {v0, v1, v2, v3}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frames:Ljava/util/LinkedHashMap;

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->context:Landroid/content/Context;

    .line 43
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "maps/catalog.json"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 44
    const-string v0, "schema"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v3, :cond_5

    const-string v0, "game"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "final_fantasy_iv_advance"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 45
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 46
    const/4 v1, 0x0

    move v2, v1

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const-string v4, "id"

    if-ge v2, v3, :cond_2

    .line 47
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 48
    if-ltz v4, :cond_1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    array-length v5, v5

    if-ge v4, v5, :cond_1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    aget-object v5, v5, v4

    if-nez v5, :cond_1

    .line 49
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    aput-object v3, v5, v4

    .line 46
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 48
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native map ID"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 51
    :cond_2
    const-string v0, "tilesets"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 52
    nop

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 53
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 54
    if-ltz v3, :cond_3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    array-length v5, v5

    if-ge v3, v5, :cond_3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    aget-object v5, v5, v3

    if-nez v5, :cond_3

    .line 55
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    aput-object v2, v5, v3

    .line 52
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 54
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native tileset ID"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_4
    const-string v0, "items"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->items:Lorg/json/JSONArray;

    .line 58
    return-void

    .line 44
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported Final Fantasy IV atlas"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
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

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_iv_advance/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 71
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 72
    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    if-eqz v0, :cond_1

    .line 74
    nop

    .line 75
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 74
    :cond_0
    return-object v0

    .line 73
    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Missing Final Fantasy IV atlas image"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v0

    .line 69
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid atlas image path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private bytes(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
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

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_iv_advance/"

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

    .line 63
    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    .line 64
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 65
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 66
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 65
    :cond_1
    return-object v1

    .line 62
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

    .line 61
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid atlas path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private chestLabel(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 144
    const-string v0, "item"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 145
    const v1, 0xffff

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "gil"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " Gil"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 146
    :cond_0
    const-string v1, "itemName"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 147
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->items:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->items:Lorg/json/JSONArray;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 148
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 149
    return-object p1

    .line 148
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Missing native item name"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static compose([I[II)V
    .locals 7

    .line 165
    and-int/lit8 v0, p2, 0xf

    const/16 v1, 0x10

    mul-int/2addr v0, v1

    ushr-int/lit8 p2, p2, 0x4

    mul-int/2addr p2, v1

    .line 166
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    move v4, v2

    :goto_1
    if-ge v4, v1, :cond_1

    .line 167
    add-int v5, p2, v3

    mul-int/lit16 v5, v5, 0x100

    add-int/2addr v5, v0

    add-int/2addr v5, v4

    aget v5, p1, v5

    ushr-int/lit8 v6, v5, 0x18

    if-eqz v6, :cond_0

    mul-int/lit8 v6, v3, 0x10

    add-int/2addr v6, v4

    aput v5, p0, v6

    .line 166
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 169
    :cond_2
    return-void
.end method

.method private load(Lorg/json/JSONObject;ZIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    if-eqz p2, :cond_0

    const-string v0, "terrain"

    goto :goto_0

    :cond_0
    const-string v0, "image"

    :goto_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 132
    const-string v0, "foreground"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v5, v2

    goto :goto_1

    :cond_1
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v5, v0

    .line 133
    :goto_1
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p5, :cond_7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-ne v0, p6, :cond_7

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p5, :cond_7

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p5

    if-ne p5, p6, :cond_7

    .line 134
    :cond_2
    nop

    .line 135
    const/4 p5, 0x0

    if-eqz p2, :cond_5

    .line 136
    const-string p2, "layoutData"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object p2

    const-string p6, "layerCount"

    invoke-virtual {p1, p6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p6

    .line 137
    mul-int v0, p3, p4

    mul-int/2addr v0, p6

    add-int/lit8 v0, v0, 0x4

    .line 138
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p6, v2, :cond_3

    if-ne p6, v1, :cond_4

    :cond_3
    array-length v3, p2

    if-lt v3, v0, :cond_4

    array-length v3, p2

    add-int/2addr v0, v2

    if-gt v3, v0, :cond_4

    invoke-static {p2, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p5

    if-ne p5, p3, :cond_4

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p3

    if-ne p3, p4, :cond_4

    move-object v6, p2

    move v7, p6

    goto :goto_2

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid native map layout"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 135
    :cond_5
    move v7, p5

    move-object v6, v2

    .line 140
    :goto_2
    const-string p2, "chests"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 141
    new-instance p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    const-string p4, "id"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-nez p2, :cond_6

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    :cond_6
    move-object v8, p2

    move-object v1, p3

    move-object v3, p1

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;-><init>(ILorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BILorg/json/JSONArray;)V

    return-object p3

    .line 133
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Atlas image dimensions differ from catalog"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private sheet(I)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->sheets:Ljava/util/LinkedHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;

    if-eqz v2, :cond_0

    return-object v2

    .line 153
    :cond_0
    if-ltz v1, :cond_6

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    array-length v2, v2

    if-ge v1, v2, :cond_6

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    aget-object v2, v2, v1

    if-eqz v2, :cond_6

    .line 154
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->tilesets:[Lorg/json/JSONObject;

    aget-object v2, v2, v1

    const-string v3, "sheets"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 155
    const/4 v3, 0x2

    new-array v4, v3, [[I

    const-string v5, "low"

    const-string v6, "high"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 156
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v3, :cond_5

    .line 157
    aget-object v8, v5, v7

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 158
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/16 v10, 0x100

    if-ne v8, v10, :cond_4

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-ne v8, v10, :cond_4

    .line 159
    const/high16 v8, 0x10000

    new-array v8, v8, [I

    aput-object v8, v4, v7

    aget-object v10, v4, v7

    const/16 v15, 0x100

    const/16 v16, 0x100

    const/4 v11, 0x0

    const/16 v12, 0x100

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 160
    aget-object v8, v4, v7

    array-length v9, v8

    move v10, v6

    :goto_1
    if-ge v10, v9, :cond_3

    aget v11, v8, v10

    ushr-int/lit8 v11, v11, 0x18

    if-eqz v11, :cond_2

    const/16 v12, 0xff

    if-ne v11, v12, :cond_1

    goto :goto_2

    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid native tile transparency"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 156
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 158
    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid native metatile sheet"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 162
    :cond_5
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;

    aget-object v3, v4, v6

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;-><init>([I[I)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->sheets:Ljava/util/LinkedHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    .line 153
    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unknown native tileset"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method declared-synchronized actor(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    monitor-enter p0

    .line 172
    const/4 v3, 0x0

    if-eqz v0, :cond_21

    :try_start_0
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->transitioning:Z

    if-nez v4, :cond_21

    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->field:Z

    if-nez v4, :cond_0

    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->menu:Z

    if-eqz v4, :cond_21

    :cond_0
    if-eqz v2, :cond_21

    iget-boolean v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z

    if-nez v4, :cond_21

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->flags:I

    const/4 v5, 0x1

    and-int/2addr v4, v5

    if-eqz v4, :cond_21

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    if-eqz v4, :cond_21

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    array-length v4, v4

    if-eqz v4, :cond_21

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    array-length v4, v4

    and-int/lit8 v4, v4, 0x1f

    if-nez v4, :cond_21

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    if-eqz v4, :cond_21

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_13

    .line 173
    :cond_1
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunkLimit:I

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_2

    monitor-exit p0

    return-object v3

    .line 174
    :cond_2
    :try_start_1
    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->paletteBank:I

    mul-int/lit8 v6, v6, 0x20

    const/16 v8, 0x200

    add-int/2addr v6, v8

    .line 175
    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->paletteBank:I

    if-ltz v9, :cond_20

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->paletteBank:I

    const/16 v10, 0xf

    if-gt v9, v10, :cond_20

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->palette:[B

    if-eqz v9, :cond_20

    add-int/lit8 v9, v6, 0x20

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->palette:[B

    array-length v11, v11

    if-le v9, v11, :cond_3

    goto/16 :goto_12

    .line 176
    :cond_3
    nop

    .line 177
    mul-int/lit8 v11, v4, 0x4

    new-array v11, v11, [I

    .line 178
    const/high16 v12, -0x80000000

    const v13, 0x7fffffff

    move/from16 v16, v7

    move v14, v13

    move v15, v14

    move v13, v12

    :goto_0
    const/16 v17, 0x3

    const/16 v19, 0x2

    if-ge v7, v4, :cond_a

    .line 179
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;

    .line 180
    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->tile:I

    if-ltz v3, :cond_9

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->tile:I

    add-int/2addr v3, v5

    move/from16 v22, v6

    int-to-long v5, v3

    const-wide/16 v23, 0x20

    mul-long v5, v5, v23

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    array-length v3, v3

    move-object/from16 v23, v11

    int-to-long v10, v3

    cmp-long v3, v5, v10

    if-lez v3, :cond_4

    goto :goto_2

    .line 181
    :cond_4
    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    if-eqz v3, :cond_5

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->x:I

    const/16 v5, 0x8

    add-int/2addr v3, v5

    neg-int v3, v3

    goto :goto_1

    :cond_5
    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->x:I

    .line 182
    :goto_1
    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v14

    iget v5, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->y:I

    invoke-static {v15, v5}, Ljava/lang/Math;->min(II)I

    move-result v15

    add-int/lit8 v5, v3, 0x8

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v5, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->y:I

    const/16 v6, 0x8

    add-int/2addr v5, v6

    invoke-static {v13, v5}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 183
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->packedAttributes:I

    iget v6, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flags:I

    const v10, 0xffff

    and-int/2addr v6, v10

    add-int/2addr v5, v6

    and-int/2addr v5, v10

    .line 184
    and-int/lit16 v6, v5, 0x2000

    if-eqz v6, :cond_6

    move/from16 v17, v19

    .line 185
    :cond_6
    iget-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->world:Z

    if-eqz v6, :cond_7

    add-int/lit8 v17, v17, -0x1

    .line 186
    :cond_7
    iget v6, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->tile:I

    const v10, 0xc000

    and-int/2addr v5, v10

    or-int/2addr v5, v6

    iget-boolean v6, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    if-eqz v6, :cond_8

    xor-int/lit16 v5, v5, 0x4000

    .line 187
    :cond_8
    add-int/lit8 v6, v16, 0x1

    aput v3, v23, v16

    add-int/lit8 v3, v6, 0x1

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->y:I

    aput v8, v23, v6

    add-int/lit8 v6, v3, 0x1

    aput v5, v23, v3

    add-int/lit8 v16, v6, 0x1

    aput v17, v23, v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 178
    add-int/lit8 v7, v7, 0x1

    move/from16 v6, v22

    move-object/from16 v11, v23

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v8, 0x200

    const/16 v10, 0xf

    goto/16 :goto_0

    .line 180
    :cond_9
    :goto_2
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 189
    :cond_a
    move/from16 v22, v6

    move-object/from16 v23, v11

    sub-int/2addr v12, v14

    sub-int/2addr v13, v15

    .line 190
    if-lez v12, :cond_1f

    if-lez v13, :cond_1f

    const/16 v3, 0x200

    if-gt v12, v3, :cond_1f

    if-le v13, v3, :cond_b

    goto/16 :goto_11

    .line 191
    :cond_b
    :try_start_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->palette:[B

    move/from16 v6, v22

    invoke-static {v3, v6, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 192
    iget-boolean v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    if-eqz v5, :cond_c

    const/4 v5, 0x1

    goto :goto_3

    :cond_c
    const/4 v5, 0x0

    :goto_3
    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->world:Z

    if-eqz v0, :cond_d

    move/from16 v0, v19

    goto :goto_4

    :cond_d
    const/4 v0, 0x0

    :goto_4
    or-int/2addr v0, v5

    .line 193
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    move-object/from16 v7, v23

    invoke-direct {v5, v6, v7, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;-><init>([B[I[BI)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_e

    monitor-exit p0

    return-object v0

    .line 194
    :cond_e
    const/16 v0, 0x10

    :try_start_3
    new-array v6, v0, [I

    mul-int v8, v12, v13

    new-array v9, v8, [I

    new-array v10, v8, [I

    .line 195
    const/4 v11, 0x1

    :goto_5
    if-ge v11, v0, :cond_f

    .line 196
    mul-int/lit8 v0, v11, 0x2

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v0

    and-int/lit8 v16, v0, 0x1f

    ushr-int/lit8 v20, v0, 0x5

    and-int/lit8 v20, v20, 0x1f

    ushr-int/lit8 v0, v0, 0xa

    and-int/lit8 v0, v0, 0x1f

    .line 197
    shl-int/lit8 v21, v16, 0x3

    ushr-int/lit8 v16, v16, 0x2

    or-int v16, v21, v16

    const/16 v21, 0x10

    shl-int/lit8 v16, v16, 0x10

    const/high16 v22, -0x1000000

    or-int v16, v16, v22

    shl-int/lit8 v22, v20, 0x3

    ushr-int/lit8 v20, v20, 0x2

    or-int v20, v22, v20

    const/16 v22, 0x8

    shl-int/lit8 v20, v20, 0x8

    or-int v16, v16, v20

    shl-int/lit8 v20, v0, 0x3

    ushr-int/lit8 v0, v0, 0x2

    or-int v0, v20, v0

    or-int v0, v16, v0

    aput v0, v6, v11

    .line 195
    add-int/lit8 v11, v11, 0x1

    move/from16 v0, v21

    goto :goto_5

    .line 200
    :cond_f
    const/4 v0, 0x1

    sub-int/2addr v4, v0

    :goto_6
    if-ltz v4, :cond_15

    .line 201
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->tile:I

    mul-int/lit8 v3, v3, 0x20

    mul-int/lit8 v11, v4, 0x4

    add-int/lit8 v16, v11, 0x2

    aget v0, v7, v16

    .line 202
    move-object/from16 v16, v5

    const/4 v5, 0x0

    :goto_7
    move/from16 v19, v8

    const/16 v8, 0x8

    if-ge v5, v8, :cond_14

    move/from16 v20, v13

    const/4 v13, 0x0

    :goto_8
    if-ge v13, v8, :cond_13

    .line 203
    and-int/lit16 v8, v0, 0x4000

    if-eqz v8, :cond_10

    rsub-int/lit8 v8, v13, 0x7

    goto :goto_9

    :cond_10
    move v8, v13

    :goto_9
    const v21, 0x8000

    and-int v21, v0, v21

    if-eqz v21, :cond_11

    rsub-int/lit8 v21, v5, 0x7

    goto :goto_a

    :cond_11
    move/from16 v21, v5

    .line 204
    :goto_a
    move/from16 v22, v0

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    const/16 v23, 0x4

    mul-int/lit8 v21, v21, 0x4

    add-int v21, v3, v21

    ushr-int/lit8 v23, v8, 0x1

    add-int v21, v21, v23

    aget-byte v0, v0, v21

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v8, v8, 0x1

    const/16 v21, 0x4

    mul-int/lit8 v8, v8, 0x4

    ushr-int/2addr v0, v8

    const/16 v8, 0xf

    and-int/2addr v0, v8

    .line 205
    if-eqz v0, :cond_12

    add-int/lit8 v18, v11, 0x1

    aget v18, v7, v18

    sub-int v18, v18, v15

    add-int v18, v18, v5

    mul-int v18, v18, v12

    aget v21, v7, v11

    add-int v18, v18, v21

    sub-int v18, v18, v14

    add-int v18, v18, v13

    aget v0, v6, v0

    aput v0, v9, v18

    add-int/lit8 v0, v11, 0x3

    aget v0, v7, v0

    aput v0, v10, v18

    .line 202
    :cond_12
    add-int/lit8 v13, v13, 0x1

    move/from16 v0, v22

    const/16 v8, 0x8

    goto :goto_8

    :cond_13
    move/from16 v22, v0

    const/16 v8, 0xf

    add-int/lit8 v5, v5, 0x1

    move/from16 v8, v19

    move/from16 v13, v20

    goto :goto_7

    .line 200
    :cond_14
    move/from16 v20, v13

    const/16 v8, 0xf

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v5, v16

    move/from16 v8, v19

    goto/16 :goto_6

    .line 208
    :cond_15
    move-object/from16 v16, v5

    move/from16 v19, v8

    move/from16 v20, v13

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v13, v20

    invoke-static {v9, v12, v13, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 209
    const/4 v2, 0x4

    new-array v2, v2, [Z

    .line 210
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_b
    move/from16 v5, v19

    if-ge v3, v5, :cond_17

    aget v6, v10, v3

    if-lez v6, :cond_16

    aget-boolean v7, v2, v6

    if-nez v7, :cond_16

    const/4 v7, 0x1

    aput-boolean v7, v2, v6

    add-int/lit8 v4, v4, 0x1

    :cond_16
    add-int/lit8 v3, v3, 0x1

    move/from16 v19, v5

    goto :goto_b

    .line 211
    :cond_17
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 212
    move/from16 v6, v17

    :goto_c
    const/4 v7, 0x1

    if-lt v6, v7, :cond_1c

    .line 213
    aget-boolean v8, v2, v6

    if-nez v8, :cond_18

    goto :goto_f

    .line 214
    :cond_18
    nop

    .line 215
    if-le v4, v7, :cond_1b

    .line 216
    new-array v8, v5, [I

    .line 217
    const/4 v11, 0x0

    :goto_d
    if-ge v11, v5, :cond_1a

    aget v7, v10, v11

    if-ne v7, v6, :cond_19

    aget v7, v9, v11

    aput v7, v8, v11

    :cond_19
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x1

    goto :goto_d

    .line 218
    :cond_1a
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v12, v13, v7}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    goto :goto_e

    .line 215
    :cond_1b
    move-object v7, v0

    .line 220
    :goto_e
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;

    invoke-direct {v8, v7, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;-><init>(Landroid/graphics/Bitmap;III)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    :goto_f
    add-int/lit8 v6, v6, -0x1

    goto :goto_c

    .line 222
    :cond_1c
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v0, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;-><init>(Landroid/graphics/Bitmap;IILjava/util/List;)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frames:Ljava/util/LinkedHashMap;

    move-object/from16 v3, v16

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frameBytes:J

    iget-wide v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->bytes:J

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frameBytes:J

    .line 223
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 224
    :goto_10
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/16 v4, 0x60

    if-gt v3, v4, :cond_1d

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frameBytes:J

    const-wide/32 v5, 0x800000

    cmp-long v3, v3, v5

    if-lez v3, :cond_1e

    :cond_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 225
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frameBytes:J

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;

    iget-wide v6, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->bytes:J

    sub-long/2addr v4, v6

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->frameBytes:J

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 226
    goto :goto_10

    .line 227
    :cond_1e
    monitor-exit p0

    return-object v2

    .line 190
    :cond_1f
    :goto_11
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 175
    :cond_20
    :goto_12
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 171
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 172
    :cond_21
    :goto_13
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0
.end method

.method declared-synchronized map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 79
    const/4 v9, 0x0

    if-eqz v0, :cond_1b

    :try_start_0
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->transitioning:Z

    if-nez v1, :cond_1b

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->field:Z

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->menu:Z

    if-nez v1, :cond_0

    goto/16 :goto_c

    .line 80
    :cond_0
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->world:Z

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    :cond_1
    monitor-exit p0

    return-object v9

    .line 81
    :cond_2
    :try_start_1
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    if-ltz v1, :cond_1a

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    array-length v2, v2

    if-ge v1, v2, :cond_1a

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    aget-object v1, v1, v2

    if-nez v1, :cond_3

    goto/16 :goto_b

    .line 82
    :cond_3
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->maps:[Lorg/json/JSONObject;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    aget-object v2, v1, v2

    const-string v1, "local"

    const-string v3, "kind"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 83
    const-string v1, "gridWidth"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v1, "gridHeight"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 84
    const-string v1, "width"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v1, "height"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 85
    if-lez v11, :cond_19

    if-lez v12, :cond_19

    mul-int/lit8 v1, v11, 0x10

    if-ne v15, v1, :cond_19

    mul-int/lit8 v1, v12, 0x10

    if-ne v14, v1, :cond_19

    if-lez v15, :cond_19

    if-lez v14, :cond_19

    const/16 v1, 0x1000

    if-gt v15, v1, :cond_19

    if-gt v14, v1, :cond_19

    .line 86
    if-eqz v10, :cond_5

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->width:I

    if-ne v1, v11, :cond_4

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->height:I

    if-ne v1, v12, :cond_4

    goto :goto_0

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Atlas dimensions differ from native map"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_5
    :goto_0
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    if-eqz v1, :cond_6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->id:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    if-eq v1, v3, :cond_7

    .line 88
    :cond_6
    move-object/from16 v1, p0

    move v3, v10

    move v4, v11

    move v5, v12

    move v6, v15

    move v7, v14

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->load(Lorg/json/JSONObject;ZIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    move-result-object v1

    .line 89
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iput-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;

    iput-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retainedFlags:Ljava/lang/String;

    .line 91
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 92
    const/4 v3, 0x0

    :goto_1
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v5, 0x31

    if-ge v3, v4, :cond_9

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "switch"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->eventSwitch(I)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_2

    :cond_8
    const/16 v5, 0x30

    :goto_2
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 93
    :cond_9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;

    if-eqz v1, :cond_a

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retainedFlags:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 95
    :cond_a
    :try_start_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 96
    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_3
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v4, v7, :cond_f

    .line 97
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v7, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-ne v13, v5, :cond_b

    const/4 v13, 0x1

    goto :goto_4

    :cond_b
    const/4 v13, 0x0

    .line 98
    :goto_4
    const-string v2, "tileX"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v5, "tileY"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v9, "switch"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 99
    if-ltz v2, :cond_e

    if-ltz v5, :cond_e

    if-ge v2, v11, :cond_e

    if-ge v5, v12, :cond_e

    .line 100
    move/from16 v22, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    move/from16 v23, v11

    const-string v11, ":"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ":"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Chest;

    mul-int/lit8 v2, v2, 0x10

    add-int/lit8 v18, v2, 0x8

    mul-int/lit8 v5, v5, 0x10

    add-int/lit8 v19, v5, 0x8

    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->chestLabel(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v16, v11

    move/from16 v17, v9

    move/from16 v21, v13

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Chest;-><init>(IIILjava/lang/String;Z)V

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_c
    if-eqz v13, :cond_d

    const-string v2, "openTileWord"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    if-eqz v2, :cond_d

    const/4 v6, 0x1

    .line 96
    :cond_d
    add-int/lit8 v4, v4, 0x1

    move/from16 v12, v22

    move/from16 v11, v23

    const/16 v5, 0x31

    goto/16 :goto_3

    .line 99
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native chest position"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_f
    move/from16 v23, v11

    move/from16 v22, v12

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->terrain:Landroid/graphics/Bitmap;

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->foreground:Landroid/graphics/Bitmap;

    .line 104
    if-eqz v6, :cond_18

    .line 105
    if-eqz v10, :cond_17

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->layout:[B

    if-eqz v2, :cond_17

    .line 106
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->metadata:Lorg/json/JSONObject;

    const-string v3, "tileset"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->sheet(I)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;

    move-result-object v2

    .line 108
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->terrain:Landroid/graphics/Bitmap;

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 109
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->foreground:Landroid/graphics/Bitmap;

    if-nez v4, :cond_10

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v15, v14, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_5

    :cond_10
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->foreground:Landroid/graphics/Bitmap;

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 110
    :goto_5
    if-eqz v3, :cond_16

    if-eqz v4, :cond_16

    .line 111
    const/4 v5, 0x0

    :goto_6
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_15

    .line 112
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x31

    if-eq v6, v7, :cond_11

    goto/16 :goto_9

    .line 113
    :cond_11
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    invoke-virtual {v6, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v9, "openTileWord"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    and-int/lit16 v10, v9, 0xff

    .line 114
    if-nez v10, :cond_12

    goto/16 :goto_9

    .line 115
    :cond_12
    const-string v11, "tileX"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v12, "tileY"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    mul-int v12, v6, v23

    add-int/2addr v12, v11

    mul-int v13, v23, v22

    .line 116
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->layout:[B

    add-int/lit8 v16, v12, 0x4

    aget-byte v7, v7, v16

    and-int/lit16 v7, v7, 0xff

    move/from16 v16, v7

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->layerCount:I

    move/from16 v17, v10

    const/4 v10, 0x2

    if-ne v7, v10, :cond_13

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->layout:[B

    add-int/lit8 v13, v13, 0x4

    add-int/2addr v13, v12

    aget-byte v7, v7, v13

    and-int/lit16 v7, v7, 0xff

    goto :goto_7

    :cond_13
    const/4 v7, 0x0

    .line 117
    :goto_7
    ushr-int/lit8 v9, v9, 0x8

    const/4 v10, 0x1

    if-ne v9, v10, :cond_14

    move v9, v7

    move/from16 v7, v17

    goto :goto_8

    :cond_14
    move/from16 v7, v16

    move/from16 v9, v17

    .line 118
    :goto_8
    const/16 v12, 0x100

    new-array v13, v12, [I

    new-array v12, v12, [I

    const/high16 v10, -0x1000000

    invoke-static {v13, v10}, Ljava/util/Arrays;->fill([II)V

    .line 119
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;->low:[I

    invoke-static {v13, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->compose([I[II)V

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;->low:[I

    invoke-static {v13, v10, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->compose([I[II)V

    .line 120
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;->high:[I

    invoke-static {v12, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->compose([I[II)V

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;->high:[I

    invoke-static {v12, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->compose([I[II)V

    .line 122
    mul-int/lit8 v7, v11, 0x10

    mul-int/lit8 v6, v6, 0x10

    const/16 v30, 0x10

    const/16 v31, 0x10

    const/16 v26, 0x0

    const/16 v27, 0x10

    move-object/from16 v24, v3

    move-object/from16 v25, v13

    move/from16 v28, v7

    move/from16 v29, v6

    invoke-virtual/range {v24 .. v31}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 123
    const/16 v30, 0x10

    const/16 v31, 0x10

    const/16 v26, 0x0

    const/16 v27, 0x10

    move-object/from16 v24, v4

    move-object/from16 v25, v12

    move/from16 v28, v7

    move/from16 v29, v6

    invoke-virtual/range {v24 .. v31}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 111
    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_6

    :cond_15
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    goto :goto_a

    .line 110
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot prepare native chest terrain"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 105
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Missing native chest layout"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_18
    move-object/from16 v18, v2

    move-object/from16 v19, v3

    .line 126
    :goto_a
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->id:I

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->base:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->metadata:Lorg/json/JSONObject;

    const-string v5, "name"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v20

    move-object v13, v2

    move v1, v14

    move v14, v3

    move/from16 v16, v1

    invoke-direct/range {v13 .. v20}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;-><init>(IIILjava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;)V

    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;

    .line 127
    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retainedFlags:Ljava/lang/String;

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 85
    :cond_19
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid atlas map dimensions"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 81
    :cond_1a
    :goto_b
    monitor-exit p0

    return-object v9

    .line 78
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 79
    :cond_1b
    :goto_c
    monitor-exit p0

    return-object v9
.end method
