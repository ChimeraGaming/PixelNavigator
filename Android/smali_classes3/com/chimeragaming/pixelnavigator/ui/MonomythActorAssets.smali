.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;
.super Ljava/lang/Object;
.source "MonomythActorAssets.java"


# static fields
.field private static final FILES:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private static final PRIORITIES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROOT:Ljava/lang/String; = "games/pokemon_monomyth/"

.field private static graphics:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 18
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->PRIORITIES:Ljava/util/WeakHashMap;

    .line 19
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->FILES:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static actor(Landroid/content/Context;I)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-ltz p1, :cond_4

    const/16 v1, 0x250

    if-lt p1, v1, :cond_0

    goto :goto_2

    .line 41
    :cond_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->graphics:Lorg/json/JSONObject;

    if-nez v2, :cond_3

    .line 42
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "native/actors.json"

    const/high16 v5, 0x200000

    invoke-static {p0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->read(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 43
    const-string p0, "schema"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    const/4 v3, 0x1

    if-ne p0, v3, :cond_2

    const-string p0, "count"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    if-eq p0, v1, :cond_1

    goto :goto_0

    .line 44
    :cond_1
    const-string p0, "graphics"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->graphics:Lorg/json/JSONObject;

    goto :goto_1

    .line 43
    :cond_2
    :goto_0
    return-object v0

    .line 46
    :cond_3
    :goto_1
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->graphics:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 40
    :cond_4
    :goto_2
    return-object v0
.end method

.method public static declared-synchronized dimensions(Landroid/content/Context;I)[I
    .locals 3

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;

    monitor-enter v0

    .line 56
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->actor(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const-string p1, "width"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string v2, "height"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    filled-new-array {p1, p0}, [I

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    monitor-exit v0

    return-object v1

    .line 55
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 57
    :catch_0
    move-exception p0

    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized frame(Landroid/content/Context;II)[B
    .locals 4

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;

    monitor-enter v0

    .line 61
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->actor(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 62
    if-eqz p1, :cond_5

    if-gez p2, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    const-string v2, "frames"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 64
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt p2, v3, :cond_1

    goto :goto_0

    .line 65
    :cond_1
    invoke-virtual {v2, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "file"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 66
    const-string v2, "native/actor_frames/"

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_2

    monitor-exit v0

    return-object v1

    .line 67
    :cond_2
    const/16 v2, 0x2000

    :try_start_1
    invoke-static {p0, p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->read(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    .line 68
    const-string p2, "width"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2

    const-string v2, "height"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    mul-int/2addr p2, p1

    div-int/lit8 p2, p2, 0x2

    .line 69
    array-length p1, p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, p2, :cond_3

    move-object v1, p0

    :cond_3
    monitor-exit v0

    return-object v1

    .line 64
    :cond_4
    :goto_0
    monitor-exit v0

    return-object v1

    .line 62
    :cond_5
    :goto_1
    monitor-exit v0

    return-object v1

    .line 60
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 70
    :catch_0
    move-exception p0

    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized palette(Landroid/content/Context;I)[B
    .locals 4

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;

    monitor-enter v0

    .line 74
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->actor(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 75
    if-eqz p1, :cond_3

    const-string v2, "palette"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    const-string v2, "palette"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 77
    const-string v2, "native/actor_palettes/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    monitor-exit v0

    return-object v1

    .line 78
    :cond_1
    const/16 v2, 0x20

    :try_start_1
    invoke-static {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->read(Landroid/content/Context;Ljava/lang/String;I)[B

    move-result-object p0

    .line 79
    array-length p1, p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v2, :cond_2

    move-object v1, p0

    :cond_2
    monitor-exit v0

    return-object v1

    .line 75
    :cond_3
    :goto_0
    monitor-exit v0

    return-object v1

    .line 73
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 80
    :catch_0
    move-exception p0

    monitor-exit v0

    return-object v1
.end method

.method public static priority(Ljava/lang/Object;)I
    .locals 2

    .line 53
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->PRIORITIES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->PRIORITIES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static priority(Ljava/lang/Object;I)V
    .locals 2

    .line 49
    if-eqz p0, :cond_1

    if-ltz p1, :cond_1

    const/4 v0, 0x3

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->PRIORITIES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->PRIORITIES:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    .line 51
    return-void

    .line 50
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 49
    :cond_1
    :goto_0
    return-void
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->FILES:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 26
    if-eqz v0, :cond_0

    return-object v0

    .line 27
    :cond_0
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pokemon_monomyth/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 29
    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    .line 30
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    .line 31
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p2, :cond_1

    .line 32
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 31
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native actor asset exceeds its bound"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 34
    :cond_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 35
    const-string v1, ".json"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->FILES:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    :cond_3
    nop

    .line 37
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 36
    :cond_4
    return-object p2

    .line 28
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw p1

    .line 27
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid native actor asset path"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
