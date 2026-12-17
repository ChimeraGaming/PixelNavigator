.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;
.super Ljava/lang/Object;
.source "Bof4FieldMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;
    }
.end annotation


# static fields
.field private static final assets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile camera:[B

.field private static containerModels:Lorg/json/JSONObject;

.field private static containerPalette:[S

.field private static containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

.field private static containers:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;",
            ">;"
        }
    .end annotation
.end field

.field private static failed:Ljava/lang/String;

.field private static final meshes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;",
            ">;"
        }
    .end annotation
.end field

.field private static pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;

.field private static running:Z

.field private static final views:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;",
            ">;"
        }
    .end annotation
.end field

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 17
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->worker:Ljava/util/concurrent/ExecutorService;

    .line 18
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;

    const/4 v1, 0x2

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->meshes:Ljava/util/Map;

    .line 21
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$2;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$2;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->views:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->assets:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addContainers(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 196
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containers:[Ljava/util/List;

    const/4 v1, 0x0

    const/16 v2, 0x100

    const/4 v3, 0x0

    if-nez v0, :cond_7

    .line 197
    const-string v0, "container_models.json"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 198
    :try_start_0
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v5, 0x1000

    new-array v5, v5, [B

    .line 199
    :goto_0
    invoke-virtual {v0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_0

    invoke-virtual {v4, v5, v3, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 200
    :cond_0
    new-instance v5, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    const-string v7, "UTF-8"

    invoke-direct {v6, v4, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerModels:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 201
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 202
    :cond_1
    new-instance v0, Ljava/io/BufferedInputStream;

    const-string v4, "containers.bin"

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 203
    :try_start_1
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result p0

    const v4, 0x31434642

    if-ne p0, v4, :cond_5

    .line 204
    const/16 p0, 0x2000

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result p0

    mul-int/lit8 v4, p0, 0x2

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v4

    new-array v5, p0, [S

    sput-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerPalette:[S

    .line 205
    move v5, v3

    :goto_1
    if-ge v5, p0, :cond_2

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerPalette:[S

    mul-int/lit8 v7, v5, 0x2

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v7

    int-to-short v7, v7

    aput-short v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 206
    :cond_2
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;)V

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    .line 207
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    mul-int/2addr v4, v5

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->pixels:[B

    .line 208
    const/4 p0, 0x3

    new-array v4, p0, [Ljava/util/List;

    move v5, v3

    :goto_2
    if-ge v5, p0, :cond_3

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->polygons(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v6

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 209
    :cond_3
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result p0

    const/4 v5, -0x1

    if-ne p0, v5, :cond_4

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containers:[Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 210
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_5

    .line 209
    :cond_4
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Trailing container geometry"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 203
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid container bank"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 202
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    .line 197
    :catchall_2
    move-exception p0

    if-eqz v0, :cond_6

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw p0

    .line 212
    :cond_7
    :goto_5
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerModels:Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_8

    return-void

    .line 213
    :cond_8
    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    array-length p1, p1

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerPalette:[S

    array-length v4, v4

    add-int/2addr v4, p1

    invoke-static {v0, v4}, Ljava/util/Arrays;->copyOf([SI)[S

    move-result-object v0

    iput-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    .line 214
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerPalette:[S

    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerPalette:[S

    array-length v5, v5

    invoke-static {v0, v3, v4, p1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->textures:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerTexture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 216
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 217
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containers:[Ljava/util/List;

    aget-object v5, v5, v2

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    .line 218
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;)V

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    div-int/lit8 v9, p1, 0x10

    add-int/2addr v8, v9

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    .line 219
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    iput-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    goto :goto_7

    .line 221
    :cond_9
    iget-object v5, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->props:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->containerKinds:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    goto :goto_6

    .line 223
    :cond_a
    return-void
.end method

.method private static byteValue(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method private static bytes(Ljava/io/InputStream;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    sub-int v2, p1, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ltz v2, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_1
    return-object v0
.end method

.method public static camera(Ljava/lang/Object;F)Landroid/graphics/Matrix;
    .locals 3

    .line 143
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->find(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->nativeDefault(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x9

    new-array p0, p0, [F

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x0

    aput v1, p0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, p0, v1

    const/4 v1, 0x2

    aput p1, p0, v1

    const/4 p1, 0x3

    aput v2, p0, p1

    const/4 p1, 0x4

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p0, p1

    const/4 p1, 0x5

    aput v2, p0, p1

    const/4 p1, 0x6

    aput v2, p0, p1

    const/4 p1, 0x7

    aput v2, p0, p1

    const/16 p1, 0x8

    aput v1, p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/Matrix;->setValues([F)V

    :cond_0
    return-object v0
.end method

.method private static clamp(F)I
    .locals 1

    .line 301
    const/16 v0, 0xff

    float-to-int p0, p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static collect(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;ILjava/util/List;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;",
            "I",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/util/TreeSet;

    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 277
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    aget-object v1, v1, p1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget v5, v1, v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->sceneFloors:[I

    aget v5, v6, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 278
    :cond_0
    invoke-interface {p3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    aget-object v0, v1, v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 279
    :cond_1
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    aget-object p1, p3, p1

    array-length p3, p1

    :goto_2
    if-ge v3, p3, :cond_2

    aget v0, p1, v3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->scenes:[Ljava/util/List;

    aget-object v0, v1, v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 280
    :cond_2
    return-void
.end method

.method private static containerKey(I[I)Ljava/lang/String;
    .locals 1

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static containerKind(Ljava/lang/Object;I)I
    .locals 0

    .line 101
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->find(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->containerKinds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    :goto_0
    if-nez p0, :cond_1

    const/4 p0, -0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_1
    return p0
.end method

.method public static containerOrigin([BI)[F
    .locals 6

    .line 137
    add-int/lit8 v0, p1, 0xc

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->word([BI)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x46000000    # 8192.0f

    div-float/2addr v0, v1

    add-int/lit8 v2, p1, 0x70

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v2

    int-to-short v2, v2

    int-to-float v2, v2

    const/high16 v3, 0x42000000    # 32.0f

    div-float/2addr v2, v3

    add-float/2addr v0, v2

    const/high16 v2, 0x40800000    # 4.0f

    sub-float/2addr v0, v2

    add-int/lit8 v4, p1, 0x10

    .line 138
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->word([BI)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    add-int/lit8 v5, p1, 0x72

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v5

    int-to-short v5, v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    add-float/2addr v4, v5

    add-int/lit8 v5, p1, 0x14

    .line 139
    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->word([BI)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    add-int/lit8 p1, p1, 0x74

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result p0

    int-to-short p0, p0

    int-to-float p0, p0

    div-float/2addr p0, v3

    add-float/2addr v5, p0

    sub-float/2addr v5, v2

    const/4 p0, 0x3

    new-array p0, p0, [F

    const/4 p1, 0x0

    aput v0, p0, p1

    const/4 p1, 0x1

    aput v4, p0, p1

    const/4 p1, 0x2

    aput v5, p0, p1

    .line 137
    return-object p0
.end method

.method public static containerPicture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;[BI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;
    .locals 4

    .line 109
    add-int/lit8 v0, p2, 0x54

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->containerKinds:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->props:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    return-object p0

    .line 110
    :cond_0
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->objectTransform([BI)[I

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerKey(I[I)Ljava/lang/String;

    move-result-object p2

    .line 111
    monitor-enter p0

    .line 112
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    if-eqz v1, :cond_1

    monitor-exit p0

    return-object v1

    .line 113
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    monitor-exit p0

    return-object v2

    .line 114
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;I[ILjava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 123
    return-object v2

    .line 114
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public static coordinates(Ljava/lang/Object;FFF)[F
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 146
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->find(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->project([FFFF)[F

    move-result-object p0

    return-object p0

    .line 147
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->nativeDefault(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->defaultCamera()[B

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->matrix([B)[F

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->project([FFFF)[F

    move-result-object p0

    return-object p0

    .line 148
    :cond_1
    const-string v0, "Projection"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 149
    const-string v0, "top"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_2

    new-array p0, v3, [F

    aput p1, p0, v2

    aput p3, p0, v1

    return-object p0

    .line 150
    :cond_2
    const-string v0, "iso-ne"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v4, 0x3f333333    # 0.7f

    if-eqz v0, :cond_3

    sub-float p0, p1, p3

    add-float/2addr p1, p3

    mul-float/2addr p1, v4

    sub-float/2addr p1, p2

    new-array p2, v3, [F

    aput p0, p2, v2

    aput p1, p2, v1

    return-object p2

    .line 151
    :cond_3
    const-string v0, "iso-nw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    neg-float p0, p1

    sub-float p1, p0, p3

    add-float/2addr p0, p3

    mul-float/2addr p0, v4

    sub-float/2addr p0, p2

    new-array p2, v3, [F

    aput p1, p2, v2

    aput p0, p2, v1

    return-object p2

    .line 152
    :cond_4
    const-string v0, "iso-se"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    add-float p0, p1, p3

    sub-float/2addr p1, p3

    mul-float/2addr p1, v4

    sub-float/2addr p1, p2

    new-array p2, v3, [F

    aput p0, p2, v2

    aput p1, p2, v1

    return-object p2

    .line 153
    :cond_5
    neg-float p0, p1

    add-float p1, p0, p3

    sub-float/2addr p0, p3

    mul-float/2addr p0, v4

    sub-float/2addr p0, p2

    new-array p2, v3, [F

    aput p1, p2, v2

    aput p0, p2, v1

    return-object p2
.end method

.method private static count(Ljava/io/InputStream;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result p0

    if-ltz p0, :cond_0

    if-gt p0, p1, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid geometry length"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static defaultCamera()[B
    .locals 6

    .line 67
    const/16 v0, 0x9

    new-array v1, v0, [S

    fill-array-data v1, :array_0

    const/16 v2, 0x12

    new-array v2, v2, [B

    .line 68
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    mul-int/lit8 v4, v3, 0x2

    aget-short v5, v1, v3

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    aget-short v5, v1, v3

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2

    :array_0
    .array-data 2
        0xb50s
        0x0s
        0xb50s
        -0x72ds
        -0xc5es
        0x72ds
        0x8bes
        -0xa26s
        -0x8bes
    .end array-data
.end method

.method public static depth(Ljava/lang/Object;FFF)F
    .locals 1

    .line 161
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->find(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->nativeDefault(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->defaultCamera()[B

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->matrix([B)[F

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    .line 162
    :goto_0
    if-nez p0, :cond_2

    sub-float/2addr p1, p3

    const p0, 0x3fb33333    # 1.4f

    mul-float/2addr p2, p0

    add-float/2addr p1, p2

    goto :goto_1

    :cond_2
    const/4 v0, 0x6

    aget v0, p0, v0

    mul-float/2addr v0, p1

    const/4 p1, 0x7

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    const/16 p1, 0x8

    aget p0, p0, p1

    mul-float/2addr p0, p3

    add-float/2addr v0, p0

    neg-float p1, v0

    :goto_1
    return p1
.end method

.method private static drain()V
    .locals 6

    .line 90
    nop

    :goto_0
    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;

    const/4 v2, 0x0

    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->running:Z

    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 93
    :try_start_1
    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->views:Ljava/util/Map;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 94
    if-nez v2, :cond_1

    :try_start_3
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->context:Landroid/content/Context;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->asset:Ljava/lang/Object;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->matrix:[B

    invoke-static {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->render(Landroid/content/Context;Ljava/lang/Object;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    move-result-object v2

    .line 95
    :cond_1
    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->views:Ljava/util/Map;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->key:Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->assets:Ljava/util/Map;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->asset:Ljava/lang/Object;

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 96
    :try_start_5
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->target:Landroid/view/View;

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$002(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;Landroid/view/View;)Landroid/view/View;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->target:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 97
    goto :goto_1

    .line 95
    :catchall_0
    move-exception v2

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 93
    :catchall_1
    move-exception v2

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    throw v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 97
    :catch_0
    move-exception v0

    const-class v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v2

    :try_start_a
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->key:Ljava/lang/String;

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->failed:Ljava/lang/String;

    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    const-string v1, "Bof4FieldMap"

    const-string v2, "Native field rendering failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :goto_1
    goto :goto_0

    .line 97
    :catchall_2
    move-exception v0

    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    throw v0

    .line 90
    :catchall_3
    move-exception v1

    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    throw v1
.end method

.method public static declared-synchronized find(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;
    .locals 2

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v0

    .line 100
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->assets:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object p0

    .line 100
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 58
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static integer(Ljava/io/InputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result p0

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static key(Ljava/lang/Object;[B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Key"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$containerPicture$1(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;I[ILjava/lang/String;)V
    .locals 2

    .line 117
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    move-result-object v1

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->props:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-static {v1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->objectMatrix([F[I)[F

    move-result-object p2

    const/16 v1, 0x280

    invoke-static {v0, p1, p2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->picture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Ljava/util/List;[FI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    move-result-object p1

    .line 118
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 119
    :try_start_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 121
    :cond_0
    monitor-enter p0

    :try_start_3
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    .line 118
    :catchall_1
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 121
    :catchall_2
    move-exception p1

    goto :goto_1

    .line 120
    :catch_0
    move-exception p1

    :try_start_6
    const-string p2, "Bof4FieldMap"

    const-string v0, "Container rotation unavailable"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 121
    monitor-enter p0

    :try_start_7
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit p0

    .line 122
    :goto_0
    return-void

    .line 121
    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw p1

    :goto_1
    monitor-enter p0

    :try_start_8
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    throw p1

    :catchall_4
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw p1
.end method

.method static synthetic lambda$picture$2([FLjava/lang/Integer;Ljava/lang/Integer;)I
    .locals 0

    .line 291
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aget p2, p0, p2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget p0, p0, p1

    invoke-static {p2, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$resolve$0()V
    .locals 0

    .line 80
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->drain()V

    return-void
.end method

.method private static mask(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;)Z
    .locals 16

    .line 179
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 180
    const/4 v2, 0x0

    move v5, v2

    move v6, v5

    move v7, v6

    const/4 v4, 0x0

    :goto_0
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    array-length v8, v8

    if-ge v4, v8, :cond_0

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    aget v8, v8, v4

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    aget v8, v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    aget v8, v8, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 181
    :cond_0
    cmpl-float v4, v5, v2

    const/4 v5, 0x1

    if-nez v4, :cond_1

    cmpl-float v8, v6, v2

    if-nez v8, :cond_1

    cmpl-float v8, v7, v2

    if-nez v8, :cond_1

    return v5

    .line 182
    :cond_1
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->textures:Ljava/util/Map;

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    const/16 v10, 0x10

    mul-int/2addr v9, v10

    .line 183
    if-eqz v8, :cond_c

    if-ltz v9, :cond_c

    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    and-int/lit16 v11, v11, 0x80

    if-eqz v11, :cond_2

    const/16 v10, 0x100

    :cond_2
    add-int/2addr v10, v9

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    array-length v11, v11

    if-le v10, v11, :cond_3

    goto/16 :goto_4

    .line 184
    :cond_3
    nop

    .line 185
    const/16 v10, 0xff

    move v12, v10

    move v13, v12

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    array-length v5, v5

    if-ge v11, v5, :cond_4

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    aget v5, v5, v11

    float-to-int v5, v5

    invoke-static {v13, v5}, Ljava/lang/Math;->min(II)I

    move-result v13

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    aget v5, v5, v11

    float-to-int v5, v5

    invoke-static {v14, v5}, Ljava/lang/Math;->max(II)I

    move-result v14

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    aget v5, v5, v11

    float-to-int v5, v5

    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    aget v5, v5, v11

    float-to-int v5, v5

    invoke-static {v15, v5}, Ljava/lang/Math;->max(II)I

    move-result v15

    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x1

    goto :goto_1

    .line 186
    :cond_4
    nop

    :goto_2
    if-gt v12, v15, :cond_b

    move v1, v13

    :goto_3
    if-gt v1, v14, :cond_a

    .line 187
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->pixels:[B

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    rem-int v3, v12, v3

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    mul-int/2addr v3, v2

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    rem-int v2, v1, v2

    add-int/2addr v3, v2

    aget-byte v2, v11, v3

    and-int/2addr v2, v10

    add-int/2addr v2, v9

    aget-short v2, v5, v2

    const v3, 0xffff

    and-int/2addr v2, v3

    .line 188
    and-int/lit8 v3, v2, 0x1f

    if-eqz v3, :cond_5

    if-nez v4, :cond_7

    :cond_5
    shr-int/lit8 v3, v2, 0x5

    and-int/lit8 v3, v3, 0x1f

    if-eqz v3, :cond_6

    const/4 v3, 0x0

    cmpl-float v5, v6, v3

    if-nez v5, :cond_7

    :cond_6
    shr-int/lit8 v2, v2, 0xa

    and-int/lit8 v2, v2, 0x1f

    if-eqz v2, :cond_8

    const/4 v2, 0x0

    cmpl-float v3, v7, v2

    if-eqz v3, :cond_9

    :cond_7
    const/4 v0, 0x0

    return v0

    :cond_8
    const/4 v2, 0x0

    .line 186
    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_a
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 190
    :cond_b
    const/4 v0, 0x1

    return v0

    .line 183
    :cond_c
    :goto_4
    const/4 v0, 0x0

    return v0
.end method

.method private static material(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;)Z
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->textures:Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    if-ltz v0, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    const/16 v1, 0x10

    mul-int/2addr v0, v1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_0

    const/16 v1, 0x100

    :cond_0
    add-int/2addr v0, v1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    array-length p0, p0

    if-gt v0, p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static matrix([B)[F
    .locals 6

    .line 65
    const/16 v0, 0x9

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v3

    int-to-short v3, v3

    int-to-float v3, v3

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x45800000    # 4096.0f

    mul-float/2addr v4, v5

    div-float/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static mesh(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 225
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->meshes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    if-eqz v2, :cond_0

    return-object v2

    .line 226
    :cond_0
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "geometry/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bin"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 227
    :try_start_0
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result v3

    const v4, 0x31564642

    const v5, 0x32564642

    if-eq v3, v4, :cond_2

    if-ne v3, v5, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native geometry"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 228
    :cond_2
    :goto_0
    const/16 v4, 0x100

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v6

    const/16 v7, 0x2000

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v7

    const/16 v8, 0x20

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v8

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v9

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v10

    .line 229
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    const/4 v12, 0x0

    invoke-direct {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;)V

    mul-int/lit8 v13, v7, 0x2

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v13

    new-array v14, v7, [S

    iput-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v7, :cond_3

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    mul-int/lit8 v5, v15, 0x2

    invoke-static {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v5

    int-to-short v5, v5

    aput-short v5, v14, v15

    add-int/lit8 v15, v15, 0x1

    const v5, 0x32564642

    goto :goto_1

    .line 230
    :cond_3
    const/4 v5, 0x0

    :goto_2
    const/16 v7, 0xff

    if-ge v5, v6, :cond_5

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v7

    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    invoke-direct {v13, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;)V

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v14

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v14

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    if-eqz v14, :cond_4

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    if-eqz v14, :cond_4

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    mul-int/2addr v14, v15

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v14

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->pixels:[B

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->textures:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v14, v7, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Empty texture"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 231
    :cond_5
    new-array v4, v8, [Ljava/util/List;

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    new-array v4, v9, [Ljava/util/List;

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->scenes:[Ljava/util/List;

    new-array v4, v9, [[I

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    new-array v4, v9, [I

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->sceneFloors:[I

    .line 234
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v8, :cond_9

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->polygons(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v6

    aput-object v6, v5, v4

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    aget-object v5, v5, v4

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->material(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->mask(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;)Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_7
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    goto :goto_4

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 235
    :cond_9
    const/4 v4, 0x0

    :goto_5
    if-ge v4, v9, :cond_f

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->sceneFloors:[I

    const v6, 0x32564642

    add-int/lit8 v12, v8, -0x1

    if-ne v3, v6, :cond_a

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v12

    goto :goto_6

    :cond_a
    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    :goto_6
    aput v12, v5, v4

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v12

    new-array v12, v12, [I

    aput-object v12, v5, v4

    const/4 v5, 0x0

    :goto_7
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    aget-object v12, v12, v4

    array-length v12, v12

    if-ge v5, v12, :cond_b

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    aget-object v12, v12, v4

    add-int/lit8 v13, v9, -0x1

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v13

    aput v13, v12, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_b
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->scenes:[Ljava/util/List;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->polygons(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v12

    aput-object v12, v5, v4

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->scenes:[Ljava/util/List;

    aget-object v5, v5, v4

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_c
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->material(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;)Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->mask(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;)Z

    move-result v12

    if-eqz v12, :cond_c

    :cond_d
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    goto :goto_8

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 236
    :cond_f
    const/4 v14, 0x0

    :goto_9
    if-ge v14, v10, :cond_10

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v3

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->props:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->polygons(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 237
    :cond_10
    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, -0x1

    if-ne v3, v4, :cond_11

    .line 238
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 239
    :try_start_1
    invoke-static {v0, v1, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->addContainers(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    move-object v2, v0

    const-string v0, "Bof4FieldMap"

    const-string v3, "Container assets unavailable"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    :goto_a
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->meshes:Ljava/util/Map;

    invoke-interface {v0, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v11

    .line 237
    :cond_11
    :try_start_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Trailing native geometry"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 226
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v1
.end method

.method private static nativeDefault(Ljava/lang/Object;)Z
    .locals 2

    .line 70
    :try_start_0
    const-string v0, "native-default"

    const-string v1, "Projection"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)F
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private static objectMatrix([F[I)[F
    .locals 16

    .line 126
    const/4 v0, 0x0

    aget v1, p1, v0

    int-to-double v1, v1

    const-wide v3, 0x3f5921fb54442d18L    # 0.0015339807878856412

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    aget v2, p1, v0

    int-to-double v5, v2

    mul-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v2, v5

    .line 127
    const/4 v5, 0x1

    aget v6, p1, v5

    int-to-double v6, v6

    mul-double/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    aget v7, p1, v5

    int-to-double v7, v7

    mul-double/2addr v7, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    const/4 v8, 0x2

    aget v9, p1, v8

    int-to-double v9, v9

    mul-double/2addr v9, v3

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    aget v10, p1, v8

    int-to-double v10, v10

    mul-double/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 128
    mul-float v4, v7, v3

    mul-float v10, v1, v6

    mul-float v11, v10, v3

    mul-float v12, v2, v9

    sub-float/2addr v11, v12

    mul-float v12, v2, v6

    mul-float v13, v12, v3

    mul-float v14, v1, v9

    add-float/2addr v13, v14

    mul-float v14, v7, v9

    mul-float/2addr v10, v9

    mul-float v15, v2, v3

    add-float/2addr v10, v15

    mul-float/2addr v12, v9

    mul-float/2addr v3, v1

    sub-float/2addr v12, v3

    neg-float v3, v6

    mul-float/2addr v1, v7

    mul-float/2addr v2, v7

    const/16 v6, 0x9

    new-array v7, v6, [F

    aput v4, v7, v0

    aput v11, v7, v5

    aput v13, v7, v8

    const/4 v4, 0x3

    aput v14, v7, v4

    const/4 v5, 0x4

    aput v10, v7, v5

    const/4 v5, 0x5

    aput v12, v7, v5

    const/4 v5, 0x6

    aput v3, v7, v5

    const/4 v3, 0x7

    aput v1, v7, v3

    const/16 v1, 0x8

    aput v2, v7, v1

    .line 129
    new-array v1, v6, [F

    .line 130
    move v2, v0

    :goto_0
    if-ge v2, v4, :cond_2

    move v3, v0

    :goto_1
    if-ge v3, v4, :cond_1

    .line 131
    const/4 v5, 0x0

    move v6, v0

    :goto_2
    if-ge v6, v4, :cond_0

    mul-int/lit8 v8, v2, 0x3

    add-int/2addr v8, v6

    aget v8, p0, v8

    mul-int/lit8 v9, v6, 0x3

    add-int/2addr v9, v3

    aget v9, v7, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 132
    :cond_0
    mul-int/lit8 v6, v2, 0x3

    add-int/2addr v6, v3

    add-int/lit8 v8, v3, 0x3

    aget v8, p1, v8

    int-to-float v8, v8

    mul-float/2addr v5, v8

    const/high16 v8, 0x45800000    # 4096.0f

    div-float/2addr v5, v8

    aput v5, v1, v6

    .line 130
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 134
    :cond_2
    return-object v1
.end method

.method private static objectTransform([BI)[I
    .locals 7

    .line 103
    add-int/lit8 v0, p1, 0x60

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v0

    and-int/lit16 v1, v0, 0xfff

    add-int/lit8 v0, p1, 0x62

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v0

    and-int/lit16 v2, v0, 0xfff

    add-int/lit8 v0, p1, 0x64

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v0

    and-int/lit16 v3, v0, 0xfff

    add-int/lit8 v0, p1, 0x78

    .line 104
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v0

    int-to-short v4, v0

    add-int/lit8 v0, p1, 0x7a

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v0

    int-to-short v5, v0

    add-int/lit8 p1, p1, 0x7c

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result p0

    int-to-short v6, p0

    filled-new-array/range {v1 .. v6}, [I

    move-result-object p0

    .line 103
    return-object p0
.end method

.method private static opaque(Landroid/graphics/Bitmap;)Z
    .locals 12

    .line 281
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    new-array v9, v8, [I

    const/4 v10, 0x0

    move v11, v10

    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-ge v11, v0, :cond_2

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v9

    move v3, v8

    move v5, v11

    move v6, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move v0, v10

    :goto_1
    if-ge v0, v8, :cond_1

    aget v1, v9, v0

    ushr-int/lit8 v1, v1, 0x18

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_2
    return v10
.end method

.method private static picture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Ljava/util/List;[FI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;",
            ">;[FI)",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 283
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    .line 284
    nop

    .line 285
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [F

    .line 286
    const v6, -0x800001

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    move v9, v7

    move v10, v9

    const/4 v11, 0x0

    move v7, v6

    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    const/4 v15, 0x2

    const/16 v16, 0x1

    if-ge v11, v12, :cond_1

    .line 287
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    array-length v14, v14

    mul-int/2addr v14, v15

    new-array v14, v14, [F

    .line 288
    const/4 v15, 0x0

    const/16 v17, 0x0

    :goto_1
    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    array-length v13, v13

    if-ge v15, v13, :cond_0

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    mul-int/lit8 v19, v15, 0x3

    aget v13, v13, v19

    iget-object v8, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    add-int/lit8 v21, v19, 0x1

    aget v8, v8, v21

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    add-int/lit8 v22, v19, 0x2

    aget v0, v0, v22

    invoke-static {v2, v13, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->project([FFFF)[F

    move-result-object v0

    mul-int/lit8 v8, v15, 0x2

    const/4 v13, 0x0

    aget v20, v0, v13

    aput v20, v14, v8

    add-int/lit8 v8, v8, 0x1

    aget v20, v0, v16

    aput v20, v14, v8

    aget v8, v0, v13

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v9

    aget v8, v0, v16

    invoke-static {v10, v8}, Ljava/lang/Math;->min(FF)F

    move-result v10

    aget v8, v0, v13

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    aget v0, v0, v16

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const/4 v0, 0x6

    aget v0, v2, v0

    iget-object v8, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    aget v8, v8, v19

    mul-float/2addr v0, v8

    const/4 v8, 0x7

    aget v8, v2, v8

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    aget v13, v13, v21

    mul-float/2addr v8, v13

    add-float/2addr v0, v8

    const/16 v8, 0x8

    aget v13, v2, v8

    iget-object v8, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    aget v8, v8, v22

    mul-float/2addr v13, v8

    add-float/2addr v0, v13

    add-float v17, v17, v0

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    goto :goto_1

    .line 289
    :cond_0
    invoke-interface {v3, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    array-length v0, v0

    int-to-float v0, v0

    div-float v17, v17, v0

    aput v17, v5, v11

    .line 286
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 291
    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$$ExternalSyntheticLambda0;

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$$ExternalSyntheticLambda0;-><init>([F)V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 292
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;-><init>()V

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->x:F

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->y:F

    add-int/lit8 v2, p3, -0x30

    int-to-float v2, v2

    sub-float/2addr v6, v9

    sub-float/2addr v7, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v2, v5

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    .line 293
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    mul-float/2addr v6, v2

    const/high16 v2, 0x42400000    # 48.0f

    add-float/2addr v6, v2

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    mul-float/2addr v7, v6

    add-float/2addr v7, v2

    float-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v2, v6

    mul-int v6, v5, v2

    new-array v6, v6, [I

    .line 294
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    const/4 v13, 0x0

    :goto_3
    array-length v11, v7

    if-ge v13, v11, :cond_2

    aget v11, v7, v13

    sub-float/2addr v11, v9

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    mul-float/2addr v11, v12

    const/high16 v12, 0x41c00000    # 24.0f

    add-float/2addr v11, v12

    aput v11, v7, v13

    add-int/lit8 v11, v13, 0x1

    aget v14, v7, v11

    sub-float/2addr v14, v10

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    mul-float/2addr v14, v15

    add-float/2addr v14, v12

    aput v14, v7, v11

    add-int/lit8 v13, v13, 0x2

    const/4 v15, 0x2

    goto :goto_3

    .line 295
    :cond_2
    const/4 v11, 0x2

    aget v12, v7, v11

    const/4 v13, 0x0

    aget v14, v7, v13

    sub-float/2addr v12, v14

    const/4 v14, 0x5

    aget v14, v7, v14

    aget v15, v7, v16

    sub-float/2addr v14, v15

    mul-float/2addr v12, v14

    const/4 v14, 0x4

    aget v15, v7, v14

    aget v19, v7, v13

    sub-float v15, v15, v19

    const/16 v19, 0x3

    aget v19, v7, v19

    aget v20, v7, v16

    sub-float v19, v19, v20

    mul-float v15, v15, v19

    sub-float/2addr v12, v15

    const/4 v15, 0x0

    cmpg-float v12, v12, v15

    if-gez v12, :cond_3

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    const/16 v17, 0x8

    and-int/lit8 v12, v12, 0x8

    if-nez v12, :cond_4

    move v15, v11

    goto :goto_2

    :cond_3
    const/16 v17, 0x8

    .line 296
    :cond_4
    move-object/from16 v12, p0

    iget-object v11, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->textures:Ljava/util/Map;

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v11, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    const/16 v18, 0x10

    mul-int/lit8 v13, v13, 0x10

    if-eqz v11, :cond_8

    if-ltz v13, :cond_8

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    and-int/lit16 v15, v15, 0x80

    if-eqz v15, :cond_5

    const/16 v18, 0x100

    :cond_5
    add-int v15, v13, v18

    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    array-length v14, v14

    if-le v15, v14, :cond_6

    goto :goto_4

    .line 297
    :cond_6
    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    const/16 v30, 0x1

    const/16 v31, 0x2

    const/16 v29, 0x0

    move-object/from16 v21, v6

    move/from16 v22, v5

    move/from16 v23, v2

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move-object/from16 v26, v11

    move-object/from16 v27, v14

    move/from16 v28, v13

    invoke-static/range {v21 .. v31}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->triangle([III[FLcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;[SIIII)V

    iget-object v14, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    array-length v14, v14

    const/4 v15, 0x4

    if-ne v14, v15, :cond_7

    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->palette:[S

    const/16 v30, 0x2

    const/16 v31, 0x3

    const/16 v29, 0x1

    move-object/from16 v21, v6

    move/from16 v22, v5

    move/from16 v23, v2

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move-object/from16 v26, v11

    move-object/from16 v27, v14

    move/from16 v28, v13

    invoke-static/range {v21 .. v31}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->triangle([III[FLcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;[SIIII)V

    .line 298
    :cond_7
    const/4 v15, 0x2

    goto/16 :goto_2

    .line 296
    :cond_8
    :goto_4
    const/4 v15, 0x2

    goto/16 :goto_2

    .line 299
    :cond_9
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v5, v2, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    return-object v0

    .line 283
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Empty native scene"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static polygons(Ljava/io/InputStream;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    const v0, 0xc350

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 170
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_4

    .line 171
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;)V

    const/4 v5, 0x4

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->count(Ljava/io/InputStream;I)I

    move-result v6

    const/4 v7, 0x3

    if-eq v6, v7, :cond_1

    if-ne v6, v5, :cond_0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid polygon"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 172
    :cond_1
    :goto_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result v5

    iput v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result v5

    iput v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->palette:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result v5

    iput v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    mul-int/lit8 v5, v6, 0x3

    new-array v5, v5, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    new-array v5, v6, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    new-array v5, v6, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    new-array v5, v6, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    new-array v5, v6, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    new-array v5, v6, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    .line 173
    move v5, v2

    :goto_2
    if-ge v5, v6, :cond_3

    move v8, v2

    :goto_3
    if-ge v8, v7, :cond_2

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->xyz:[F

    mul-int/lit8 v10, v5, 0x3

    add-int/2addr v10, v8

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->integer(Ljava/io/InputStream;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    aput v11, v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_2
    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v9

    int-to-float v9, v9

    aput v9, v8, v5

    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v9

    int-to-float v9, v9

    aput v9, v8, v5

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->byteValue(Ljava/io/InputStream;)I

    move-result v9

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    and-int/lit8 v10, v8, 0x1f

    mul-int/lit8 v10, v10, 0x8

    int-to-float v10, v10

    aput v10, v9, v5

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    shr-int/lit8 v10, v8, 0x5

    and-int/lit8 v10, v10, 0x1f

    mul-int/lit8 v10, v10, 0x8

    int-to-float v10, v10

    aput v10, v9, v5

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    shr-int/lit8 v8, v8, 0xa

    and-int/lit8 v8, v8, 0x1f

    mul-int/lit8 v8, v8, 0x8

    int-to-float v8, v8

    aput v8, v9, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 174
    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 176
    :cond_4
    return-object v1
.end method

.method public static project(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 156
    :try_start_0
    const-string v0, "X"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v0

    const-string v1, "Y"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    const-string v2, "Z"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p1

    invoke-static {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->coordinates(Ljava/lang/Object;FFF)[F

    move-result-object p0

    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    const/4 v0, 0x0

    aget v0, p0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x1

    aget p0, p0, v1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 157
    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static project([FFFF)[F
    .locals 5

    .line 159
    const/4 v0, 0x0

    aget v1, p0, v0

    mul-float/2addr v1, p1

    const/4 v2, 0x1

    aget v3, p0, v2

    mul-float/2addr v3, p2

    add-float/2addr v1, v3

    const/4 v3, 0x2

    aget v4, p0, v3

    mul-float/2addr v4, p3

    add-float/2addr v1, v4

    const/4 v4, 0x3

    aget v4, p0, v4

    mul-float/2addr v4, p1

    const/4 p1, 0x4

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v4, p1

    const/4 p1, 0x5

    aget p0, p0, p1

    mul-float/2addr p0, p3

    add-float/2addr v4, p0

    new-array p0, v3, [F

    aput v1, p0, v0

    aput v4, p0, v2

    return-object p0
.end method

.method public static render(Landroid/content/Context;Ljava/lang/Object;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;
    .locals 34
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    move-object/from16 v0, p1

    const-string v1, "AreaKey"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    move-object/from16 v1, p0

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->mesh(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 244
    const-string v4, "Descriptor"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 245
    if-ltz v4, :cond_0

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->linked:[[I

    array-length v5, v5

    if-ge v4, v5, :cond_0

    invoke-static {v1, v4, v2, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->collect(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;ILjava/util/List;Ljava/util/List;)V

    goto :goto_1

    .line 246
    :cond_0
    const-string v5, "LayerOrder"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-ltz v6, :cond_1

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    array-length v7, v7

    if-ge v6, v7, :cond_1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v15, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    aget-object v6, v7, v6

    invoke-interface {v2, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 247
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v14, 0x0

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    and-int/lit8 v6, v6, 0x10

    if-nez v6, :cond_3

    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    move v5, v14

    .line 250
    :goto_2
    if-nez v5, :cond_5

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->scenes:[Ljava/util/List;

    array-length v5, v5

    if-lez v5, :cond_5

    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-interface {v15}, Ljava/util/List;->clear()V

    invoke-static {v1, v14, v2, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->collect(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;ILjava/util/List;Ljava/util/List;)V

    .line 251
    :cond_5
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    invoke-direct {v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;-><init>()V

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->matrix([B)[F

    move-result-object v5

    iput-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const/16 v6, 0x578

    if-eqz v5, :cond_6

    const/4 v5, 0x0

    goto :goto_3

    :cond_6
    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-static {v1, v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->picture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Ljava/util/List;[FI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    move-result-object v5

    :goto_3
    iput-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    .line 252
    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    if-eqz v5, :cond_7

    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->opaque(Landroid/graphics/Bitmap;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 253
    :cond_7
    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-interface {v15}, Ljava/util/List;->clear()V

    .line 254
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->scenes:[Ljava/util/List;

    array-length v5, v5

    if-lez v5, :cond_8

    invoke-static {v1, v14, v2, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->collect(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;ILjava/util/List;Ljava/util/List;)V

    goto :goto_5

    .line 255
    :cond_8
    move v5, v14

    :goto_4
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    array-length v7, v7

    if-ge v5, v7, :cond_9

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v15, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->floors:[Ljava/util/List;

    aget-object v7, v7, v5

    invoke-interface {v2, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 256
    :cond_9
    :goto_5
    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-static {v1, v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->picture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Ljava/util/List;[FI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    move-result-object v2

    iput-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    .line 258
    :cond_a
    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$702(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    .line 259
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->props:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 260
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->containerKinds:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 261
    const/16 v7, 0x280

    if-nez v6, :cond_b

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->props:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    iget-object v9, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-static {v1, v5, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->picture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Ljava/util/List;[FI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    move-result-object v5

    invoke-interface {v6, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 262
    :cond_b
    move v8, v14

    :goto_7
    const/4 v9, 0x4

    if-ge v8, v9, :cond_e

    .line 263
    mul-int/lit16 v9, v8, 0x400

    const/16 v20, 0x1000

    const/16 v21, 0x1000

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1000

    move/from16 v17, v9

    filled-new-array/range {v16 .. v21}, [I

    move-result-object v9

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v10, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerKey(I[I)Ljava/lang/String;

    move-result-object v10

    .line 264
    invoke-static {v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Map;

    move-result-object v11

    invoke-interface {v11, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    .line 265
    if-nez v11, :cond_c

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    iget-object v12, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->matrix:[F

    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->objectMatrix([F[I)[F

    move-result-object v9

    invoke-static {v1, v11, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->picture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;Ljava/util/List;[FI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    move-result-object v11

    invoke-static {v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    :cond_c
    if-nez v8, :cond_d

    iget-object v9, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->props:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    :cond_d
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 268
    :cond_e
    goto/16 :goto_6

    .line 269
    :cond_f
    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->containerKinds:Ljava/util/Map;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;->containerKinds:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 270
    const-string v1, "com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVMapAsset"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 271
    const-class v16, Ljava/lang/String;

    const-class v17, Ljava/lang/String;

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v19, Ljava/lang/String;

    const-class v20, Ljava/lang/String;

    sget-object v21, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v22, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v23, Ljava/lang/String;

    sget-object v24, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v25, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v26, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v27, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v28, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v29, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v30, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-class v31, Ljava/util/List;

    sget-object v32, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v16 .. v32}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const-string v2, "Key"

    .line 272
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "Name"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Path"

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    iget-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "native-camera:"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p2 .. p2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->x:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    iget-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    iget-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    const/high16 v0, 0x41c00000    # 24.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    move-object/from16 v33, v13

    move-object v13, v0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    move/from16 v17, v14

    move-object/from16 v14, v16

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    move-object/from16 v19, v15

    move-object/from16 v15, v16

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v18

    move-object/from16 v17, v19

    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    move-result-object v0

    .line 271
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v33

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->asset:Ljava/lang/Object;

    .line 273
    const-class v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v2

    :try_start_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->assets:Ljava/util/Map;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->asset:Ljava/lang/Object;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static declared-synchronized resolve(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;)[Ljava/lang/Object;
    .locals 5

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->camera:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eqz v1, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 75
    :cond_0
    :try_start_1
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "RuntimeDependent"

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return-object v2

    .line 76
    :cond_1
    :try_start_2
    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->key(Ljava/lang/Object;[B)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->views:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    .line 77
    if-eqz v4, :cond_2

    invoke-static {v4, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->access$002(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;Landroid/view/View;)Landroid/view/View;

    iget-object p0, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->asset:Ljava/lang/Object;

    iget-object p1, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    .line 78
    :cond_2
    :try_start_3
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->failed:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 79
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;

    invoke-direct {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$1;)V

    iput-object p0, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->context:Landroid/content/Context;

    iput-object p1, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->asset:Ljava/lang/Object;

    iput-object p2, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->target:Landroid/view/View;

    iput-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->matrix:[B

    iput-object v3, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;->key:Ljava/lang/String;

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Request;

    .line 80
    sget-boolean p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->running:Z

    if-nez p0, :cond_3

    const/4 p0, 0x1

    sput-boolean p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->running:Z

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 82
    :cond_3
    const-string p0, "Key"

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 83
    sget-object p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->views:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object p2, v2

    :cond_4
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->asset:Ljava/lang/Object;

    const-string v4, "Key"

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object p2, v1

    goto :goto_0

    .line 84
    :cond_5
    if-nez p2, :cond_6

    :goto_1
    goto :goto_2

    :cond_6
    iget-object p0, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->asset:Ljava/lang/Object;

    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :goto_2
    monitor-exit v0

    return-object v2

    .line 85
    :catch_0
    move-exception p0

    monitor-exit v0

    return-object v2

    .line 73
    :cond_7
    :goto_3
    monitor-exit v0

    return-object v2

    .line 72
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static triangle([III[FLcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;[SIIII)V
    .locals 20

    .line 303
    move-object/from16 v0, p4

    move-object/from16 v1, p5

    mul-int/lit8 v2, p8, 0x2

    aget v3, p3, v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    aget v2, p3, v2

    mul-int/lit8 v5, p9, 0x2

    aget v6, p3, v5

    add-int/2addr v5, v4

    aget v5, p3, v5

    mul-int/lit8 v7, p10, 0x2

    aget v8, p3, v7

    add-int/2addr v7, v4

    aget v7, p3, v7

    .line 304
    sub-float v9, v6, v3

    sub-float v10, v7, v2

    mul-float v11, v9, v10

    sub-float v12, v8, v3

    sub-float v13, v5, v2

    mul-float v14, v12, v13

    sub-float/2addr v11, v14

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v14

    const v15, 0x3a83126f    # 0.001f

    cmpg-float v14, v14, v15

    if-gez v14, :cond_0

    return-void

    .line 305
    :cond_0
    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-static {v3, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v14, v14

    const/4 v15, 0x0

    invoke-static {v15, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    add-int/lit8 v4, p1, -0x1

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    float-to-double v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 306
    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    move/from16 p3, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x1

    add-int/lit8 v4, p2, -0x1

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 307
    div-float/2addr v10, v11

    neg-float v4, v12

    div-float/2addr v4, v11

    neg-float v5, v13

    div-float/2addr v5, v11

    div-float/2addr v9, v11

    .line 308
    nop

    :goto_0
    if-gt v0, v1, :cond_9

    .line 309
    int-to-float v6, v14

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    sub-float/2addr v6, v3

    mul-float v8, v6, v10

    int-to-float v11, v0

    add-float/2addr v11, v7

    sub-float/2addr v11, v2

    mul-float v7, v11, v4

    add-float/2addr v8, v7

    mul-float/2addr v6, v5

    mul-float/2addr v11, v9

    add-float/2addr v6, v11

    .line 310
    move v7, v14

    :goto_1
    move/from16 v11, p3

    if-gt v7, v11, :cond_8

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v8

    sub-float/2addr v12, v6

    const v13, -0x48d83a54    # -1.0E-5f

    cmpg-float v15, v12, v13

    if-ltz v15, :cond_7

    cmpg-float v15, v8, v13

    if-ltz v15, :cond_7

    cmpg-float v13, v6, v13

    if-gez v13, :cond_1

    move/from16 p2, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 p3, v4

    move/from16 v18, v9

    move/from16 v19, v11

    goto/16 :goto_3

    .line 311
    :cond_1
    move-object/from16 v13, p4

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    aget v15, v15, p8

    mul-float/2addr v15, v12

    move/from16 p2, v1

    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    aget v1, v1, p9

    mul-float/2addr v1, v8

    add-float/2addr v15, v1

    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->u:[F

    aget v1, v1, p10

    mul-float/2addr v1, v6

    add-float/2addr v15, v1

    move/from16 v16, v2

    float-to-double v1, v15

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    and-int/lit16 v1, v1, 0xff

    move-object/from16 v2, p5

    iget v15, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    rem-int/2addr v1, v15

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    aget v15, v15, p8

    mul-float/2addr v15, v12

    move/from16 v17, v3

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    aget v3, v3, p9

    mul-float/2addr v3, v8

    add-float/2addr v15, v3

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->v:[F

    aget v3, v3, p10

    mul-float/2addr v3, v6

    add-float/2addr v15, v3

    move/from16 p3, v4

    float-to-double v3, v15

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    and-int/lit16 v3, v3, 0xff

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->height:I

    rem-int/2addr v3, v4

    .line 312
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->pixels:[B

    iget v15, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Texture;->width:I

    mul-int/2addr v3, v15

    add-int/2addr v3, v1

    aget-byte v1, v4, v3

    and-int/lit16 v1, v1, 0xff

    add-int v1, p7, v1

    aget-short v1, p6, v1

    const v3, 0xffff

    and-int/2addr v1, v3

    if-nez v1, :cond_2

    move/from16 v18, v9

    move/from16 v19, v11

    goto/16 :goto_3

    .line 313
    :cond_2
    and-int/lit8 v3, v1, 0x1f

    int-to-float v3, v3

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    aget v4, v4, p8

    mul-float/2addr v4, v12

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    aget v15, v15, p9

    mul-float/2addr v15, v8

    add-float/2addr v4, v15

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->r:[F

    aget v15, v15, p10

    mul-float/2addr v15, v6

    add-float/2addr v4, v15

    mul-float/2addr v3, v4

    const v4, 0x3d839ce7

    mul-float/2addr v3, v4

    shr-int/lit8 v15, v1, 0x5

    and-int/lit8 v15, v15, 0x1f

    int-to-float v15, v15

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    aget v4, v4, p8

    mul-float/2addr v4, v12

    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    aget v2, v2, p9

    mul-float/2addr v2, v8

    add-float/2addr v4, v2

    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->g:[F

    aget v2, v2, p10

    mul-float/2addr v2, v6

    add-float/2addr v4, v2

    mul-float/2addr v15, v4

    const v2, 0x3d839ce7

    mul-float/2addr v15, v2

    shr-int/lit8 v2, v1, 0xa

    and-int/lit8 v2, v2, 0x1f

    int-to-float v2, v2

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    aget v4, v4, p8

    mul-float/2addr v12, v4

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    aget v4, v4, p9

    mul-float/2addr v4, v8

    add-float/2addr v12, v4

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->b:[F

    aget v4, v4, p10

    mul-float/2addr v4, v6

    add-float/2addr v12, v4

    mul-float/2addr v2, v12

    const v4, 0x3d839ce7

    mul-float/2addr v2, v4

    .line 314
    mul-int v4, v0, p1

    add-int/2addr v4, v7

    iget v12, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    and-int/lit8 v12, v12, 0x10

    if-eqz v12, :cond_6

    const v12, 0x8000

    and-int/2addr v1, v12

    if-eqz v1, :cond_6

    aget v1, p0, v4

    iget v12, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Polygon;->flags:I

    shr-int/lit8 v12, v12, 0x5

    and-int/lit8 v12, v12, 0x3

    move/from16 v18, v9

    shr-int/lit8 v9, v1, 0x10

    and-int/lit16 v9, v9, 0xff

    int-to-float v9, v9

    move/from16 v19, v11

    shr-int/lit8 v11, v1, 0x8

    and-int/lit16 v11, v11, 0xff

    int-to-float v11, v11

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    if-nez v12, :cond_3

    add-float/2addr v9, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v9, v3

    add-float/2addr v11, v15

    div-float v15, v11, v3

    add-float/2addr v1, v2

    div-float v2, v1, v3

    move v3, v9

    goto :goto_2

    :cond_3
    const/4 v13, 0x1

    if-ne v12, v13, :cond_4

    add-float/2addr v3, v9

    add-float/2addr v15, v11

    add-float/2addr v2, v1

    goto :goto_2

    :cond_4
    const/4 v13, 0x2

    if-ne v12, v13, :cond_5

    sub-float v3, v9, v3

    sub-float v15, v11, v15

    sub-float v2, v1, v2

    goto :goto_2

    :cond_5
    const/high16 v12, 0x40800000    # 4.0f

    div-float/2addr v3, v12

    add-float/2addr v3, v9

    div-float/2addr v15, v12

    add-float/2addr v15, v11

    div-float/2addr v2, v12

    add-float/2addr v2, v1

    goto :goto_2

    :cond_6
    move/from16 v18, v9

    move/from16 v19, v11

    .line 315
    :goto_2
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->clamp(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    const/high16 v3, -0x1000000

    or-int/2addr v1, v3

    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->clamp(F)I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->clamp(F)I

    move-result v2

    or-int/2addr v1, v2

    aput v1, p0, v4

    goto :goto_3

    .line 310
    :cond_7
    move/from16 p2, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 p3, v4

    move/from16 v18, v9

    move/from16 v19, v11

    :goto_3
    add-int/lit8 v7, v7, 0x1

    add-float/2addr v8, v10

    add-float/2addr v6, v5

    move/from16 v1, p2

    move/from16 v4, p3

    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v9, v18

    move/from16 p3, v19

    goto/16 :goto_1

    .line 308
    :cond_8
    move/from16 p2, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 p3, v4

    move/from16 v18, v9

    move/from16 v19, v11

    add-int/lit8 v0, v0, 0x1

    move/from16 p3, v19

    goto/16 :goto_0

    .line 318
    :cond_9
    return-void
.end method

.method public static update([B)V
    .locals 8

    .line 60
    if-eqz p0, :cond_4

    array-length v0, p0

    const/16 v1, 0x12

    if-eq v0, v1, :cond_0

    goto :goto_2

    .line 61
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->matrix([B)[F

    move-result-object v0

    .line 62
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_3

    const/4 v4, 0x0

    move v5, v1

    :goto_1
    if-ge v5, v3, :cond_1

    mul-int/lit8 v6, v2, 0x3

    add-int/2addr v6, v5

    aget v7, v0, v6

    aget v6, v0, v6

    mul-float/2addr v7, v6

    add-float/2addr v4, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3cf5c28f    # 0.03f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2

    return-void

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 63
    :cond_3
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->camera:[B

    .line 64
    return-void

    .line 60
    :cond_4
    :goto_2
    return-void
.end method

.method private static word([BI)I
    .locals 1

    .line 141
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method
