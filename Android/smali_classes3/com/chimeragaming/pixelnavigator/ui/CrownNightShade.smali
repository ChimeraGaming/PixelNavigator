.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;
.super Ljava/lang/Object;
.source "CrownNightShade.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;
    }
.end annotation


# static fields
.field private static final PALETTES:Ljava/lang/String; = "games/pokemon_crown/catalog/map_palettes.json"

.field private static baselines:[[B

.field private static lastRead:J

.field private static layouts:Lorg/json/JSONObject;

.field private static final prepared:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/graphics/Bitmap;",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;",
            ">;"
        }
    .end annotation
.end field

.field private static revision:I

.field private static volatile snapshot:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 26
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/4 v3, 0x4

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->prepared:Ljava/util/Map;

    .line 31
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;)Landroid/graphics/Bitmap;
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->recolor(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/Map;
    .locals 1

    .line 24
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->prepared:Ljava/util/Map;

    return-object v0
.end method

.method public static bitmap(Landroid/view/View;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    .line 166
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->snapshot:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    .line 167
    if-eqz v0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 168
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->prepared:Ljava/util/Map;

    monitor-enter v1

    .line 169
    :try_start_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->prepared:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

    .line 170
    if-eqz v2, :cond_3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->revision:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->revision:I

    if-ne v3, v4, :cond_3

    .line 171
    iget-object p0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->image:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_1

    iget-object p1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->image:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 172
    :cond_1
    iget-object p0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->previous:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_2

    iget-object p1, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->previous:Landroid/graphics/Bitmap;

    :cond_2
    :goto_0
    monitor-exit v1

    .line 171
    return-object p1

    .line 174
    :cond_3
    if-eqz v2, :cond_4

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->image:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_4

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->image:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_4
    move-object v2, p1

    .line 175
    :goto_1
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->revision:I

    invoke-direct {v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;-><init>(ILandroid/graphics/Bitmap;)V

    .line 176
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->prepared:Ljava/util/Map;

    invoke-interface {v4, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;

    invoke-direct {v5, p1, v0, v3, p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;-><init>(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;Landroid/view/View;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 195
    monitor-exit v1

    return-object v2

    .line 196
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 167
    :cond_5
    :goto_2
    return-object p1
.end method

.method public static draw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 228
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->snapshot:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    .line 229
    if-eqz v0, :cond_0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 230
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 232
    :cond_0
    return-void
.end method

.method private static expand(I)I
    .locals 1

    .line 220
    shl-int/lit8 v0, p0, 0x3

    shr-int/lit8 p0, p0, 0x2

    or-int/2addr p0, v0

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 259
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 260
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 261
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static fillGaps([I)V
    .locals 7

    .line 137
    const/4 v0, 0x1

    move v1, v0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v2, :cond_4

    .line 138
    aget v3, p0, v1

    if-ltz v3, :cond_0

    goto :goto_3

    .line 139
    :cond_0
    add-int/lit8 v3, v1, -0x1

    add-int/lit8 v4, v1, 0x1

    .line 140
    :goto_1
    if-ge v4, v2, :cond_1

    aget v5, p0, v4

    if-gez v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 141
    :cond_1
    if-ge v4, v2, :cond_2

    .line 142
    aget v2, p0, v3

    int-to-float v2, v2

    aget v5, p0, v4

    aget v6, p0, v3

    sub-int/2addr v5, v6

    sub-int v6, v1, v3

    mul-int/2addr v5, v6

    int-to-float v5, v5

    sub-int/2addr v4, v3

    int-to-float v3, v4

    div-float/2addr v5, v3

    add-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aput v2, p0, v1

    goto :goto_3

    .line 145
    :cond_2
    if-nez v3, :cond_3

    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    aget v2, p0, v3

    mul-int/2addr v2, v1

    int-to-float v2, v2

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 146
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 145
    const/16 v3, 0x1f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_2
    aput v2, p0, v1

    .line 137
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 149
    :cond_4
    nop

    :goto_4
    if-ge v0, v2, :cond_5

    .line 150
    add-int/lit8 v1, v0, -0x1

    aget v1, p0, v1

    aget v3, p0, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, p0, v0

    .line 149
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 152
    :cond_5
    return-void
.end method

.method private static filterChannel(I)I
    .locals 1

    .line 155
    int-to-float p0, p0

    const/high16 v0, 0x3fc00000    # 1.5f

    add-float/2addr p0, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x41f80000    # 31.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static load(Landroid/content/res/AssetManager;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 236
    const-string v0, "games/pokemon_crown/catalog/map_palettes.json"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 237
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 238
    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    .line 239
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    invoke-virtual {v0, v1, v4, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 240
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 242
    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 243
    const-string v0, "palettes"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 244
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v2, v1, [[B

    .line 245
    move v3, v4

    :goto_1
    if-ge v3, v1, :cond_4

    .line 246
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 247
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x340

    if-ne v6, v7, :cond_3

    .line 248
    const/16 v6, 0x1a0

    new-array v7, v6, [B

    .line 249
    move v8, v4

    :goto_2
    if-ge v8, v6, :cond_2

    .line 250
    mul-int/lit8 v9, v8, 0x2

    add-int/lit8 v10, v9, 0x2

    invoke-virtual {v5, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, v7, v8

    .line 249
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 252
    :cond_2
    aput-object v7, v2, v3

    .line 245
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 247
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Incomplete Crown palette"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 254
    :cond_4
    const-string v0, "layouts"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->layouts:Lorg/json/JSONObject;

    .line 255
    sput-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->baselines:[[B

    .line 256
    return-void

    .line 236
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_5

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_4
    throw v0
.end method

.method private static makeSnapshot([B[B)Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;
    .locals 17

    .line 91
    const/4 v0, 0x3

    new-array v1, v0, [I

    const/4 v2, 0x2

    const/16 v3, 0x20

    aput v3, v1, v2

    const/4 v4, 0x1

    aput v3, v1, v4

    const/4 v5, 0x0

    aput v0, v1, v5

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[I

    .line 92
    nop

    .line 95
    move v6, v3

    move v7, v5

    :goto_0
    const/16 v8, 0xd0

    const/16 v9, 0x1f

    if-ge v6, v8, :cond_3

    .line 96
    rem-int/lit8 v8, v6, 0x10

    if-nez v8, :cond_0

    goto :goto_2

    .line 97
    :cond_0
    mul-int/lit8 v8, v6, 0x2

    .line 98
    aget-byte v10, p0, v8

    and-int/lit16 v10, v10, 0xff

    add-int/lit8 v11, v8, 0x1

    aget-byte v12, p0, v11

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v10, v12

    .line 99
    aget-byte v8, p1, v8

    and-int/lit16 v8, v8, 0xff

    aget-byte v11, p1, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v8, v11

    .line 100
    if-nez v10, :cond_1

    if-nez v8, :cond_1

    goto :goto_2

    .line 101
    :cond_1
    move v11, v5

    :goto_1
    if-ge v11, v0, :cond_2

    .line 102
    aget-object v12, v1, v11

    mul-int/lit8 v13, v11, 0x5

    shr-int v14, v10, v13

    and-int/2addr v14, v9

    aget-object v12, v12, v14

    shr-int v13, v8, v13

    and-int/2addr v13, v9

    aget v14, v12, v13

    add-int/2addr v14, v4

    aput v14, v12, v13

    .line 101
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 105
    :cond_2
    add-int/lit8 v7, v7, 0x1

    .line 95
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 107
    :cond_3
    const/16 v6, 0x1e

    const/4 v8, 0x0

    if-ge v7, v6, :cond_4

    return-object v8

    .line 108
    :cond_4
    new-array v6, v2, [I

    aput v3, v6, v4

    aput v0, v6, v5

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    .line 109
    nop

    .line 110
    move v10, v5

    move v11, v10

    :goto_3
    if-ge v10, v0, :cond_9

    .line 111
    aget-object v12, v6, v10

    const/4 v13, -0x1

    invoke-static {v12, v13}, Ljava/util/Arrays;->fill([II)V

    .line 112
    aget-object v12, v6, v10

    aput v5, v12, v5

    .line 113
    move v12, v4

    :goto_4
    if-ge v12, v3, :cond_8

    .line 114
    nop

    .line 115
    move v13, v5

    move v14, v13

    move v15, v14

    :goto_5
    if-ge v13, v3, :cond_6

    .line 116
    aget-object v16, v1, v10

    aget-object v16, v16, v12

    aget v3, v16, v13

    .line 117
    if-le v3, v14, :cond_5

    .line 118
    nop

    .line 119
    move v14, v3

    move v15, v13

    .line 115
    :cond_5
    add-int/lit8 v13, v13, 0x1

    const/16 v3, 0x20

    goto :goto_5

    .line 122
    :cond_6
    if-lez v14, :cond_7

    .line 123
    aget-object v3, v6, v10

    aput v15, v3, v12

    .line 124
    add-int/2addr v11, v14

    .line 113
    :cond_7
    add-int/lit8 v12, v12, 0x1

    const/16 v3, 0x20

    goto :goto_4

    .line 127
    :cond_8
    aget-object v3, v6, v10

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->fillGaps([I)V

    .line 110
    add-int/lit8 v10, v10, 0x1

    const/16 v3, 0x20

    goto :goto_3

    .line 129
    :cond_9
    int-to-float v1, v11

    mul-int/2addr v7, v0

    int-to-float v0, v7

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v3

    cmpg-float v0, v1, v0

    if-gez v0, :cond_a

    return-object v8

    .line 130
    :cond_a
    aget-object v0, v6, v5

    aget v0, v0, v9

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->filterChannel(I)I

    move-result v0

    .line 131
    aget-object v1, v6, v4

    aget v1, v1, v9

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->filterChannel(I)I

    move-result v1

    .line 132
    aget-object v2, v6, v2

    aget v2, v2, v9

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->filterChannel(I)I

    move-result v2

    .line 133
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-direct {v3, v6, v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;-><init>([[III)V

    return-object v3
.end method

.method public static declared-synchronized poll(Ljava/lang/Object;)V
    .locals 8

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;

    monitor-enter v0

    .line 60
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 61
    sget-wide v3, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->lastRead:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1f4

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    monitor-exit v0

    return-void

    .line 62
    :cond_0
    :try_start_1
    sput-wide v1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->lastRead:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    :try_start_2
    move-object v1, p0

    check-cast v1, Landroid/view/View;

    .line 65
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->layouts:Lorg/json/JSONObject;

    if-nez v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->load(Landroid/content/res/AssetManager;)V

    .line 66
    :cond_1
    const-string v2, "location"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    if-nez v2, :cond_2

    monitor-exit v0

    return-void

    .line 68
    :cond_2
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getAssetKey"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 69
    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 70
    const/4 v4, 0x1

    if-ge v3, v4, :cond_3

    monitor-exit v0

    return-void

    .line 71
    :cond_3
    :try_start_4
    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->layouts:Lorg/json/JSONObject;

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 72
    if-ltz v2, :cond_9

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->baselines:[[B

    array-length v3, v3

    if-lt v2, v3, :cond_4

    goto :goto_1

    .line 73
    :cond_4
    const-string v3, "client"

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 74
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "read"

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 75
    const-wide/32 v5, 0x5000000

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v6, 0x1a0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 76
    if-eqz p0, :cond_8

    array-length v3, p0

    if-ge v3, v6, :cond_5

    goto :goto_0

    .line 77
    :cond_5
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->baselines:[[B

    aget-object v2, v3, v2

    invoke-static {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->makeSnapshot([B[B)Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    move-result-object p0

    .line 78
    if-eqz p0, :cond_7

    .line 79
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->snapshot:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    .line 80
    if-eqz v2, :cond_6

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    if-ne v3, v5, :cond_6

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->sameColors([[I[[I)Z

    move-result v2

    if-nez v2, :cond_7

    .line 81
    :cond_6
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->revision:I

    add-int/2addr v5, v4

    sput v5, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->revision:I

    invoke-direct {v2, v3, p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;-><init>([[III)V

    sput-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->snapshot:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    .line 82
    invoke-virtual {v1}, Landroid/view/View;->postInvalidate()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 87
    :cond_7
    goto :goto_2

    .line 76
    :cond_8
    :goto_0
    monitor-exit v0

    return-void

    .line 72
    :cond_9
    :goto_1
    monitor-exit v0

    return-void

    .line 85
    :catch_0
    move-exception p0

    .line 86
    :try_start_5
    const-string v1, "CrownNightShade"

    const-string v2, "Live palette unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 88
    :goto_2
    monitor-exit v0

    return-void

    .line 59
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static recolor(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;)Landroid/graphics/Bitmap;
    .locals 13

    .line 200
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 201
    mul-int v10, v8, v9

    new-array v11, v10, [I

    .line 202
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 203
    iget p0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result p0

    .line 204
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    .line 205
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    .line 206
    move v3, v2

    :goto_0
    if-ge v3, v10, :cond_1

    .line 207
    aget v4, v11, v3

    .line 208
    ushr-int/lit8 v5, v4, 0x18

    if-nez v5, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    aget-object v5, v5, v2

    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v6

    shr-int/lit8 v6, v6, 0x3

    aget v5, v5, v6

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->expand(I)I

    move-result v5

    invoke-static {v5, p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->restore(II)I

    move-result v5

    .line 210
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    const/4 v7, 0x1

    aget-object v6, v6, v7

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v7

    shr-int/lit8 v7, v7, 0x3

    aget v6, v6, v7

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->expand(I)I

    move-result v6

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->restore(II)I

    move-result v6

    .line 211
    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    const/4 v12, 0x2

    aget-object v7, v7, v12

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    shr-int/lit8 v12, v12, 0x3

    aget v7, v7, v12

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->expand(I)I

    move-result v7

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->restore(II)I

    move-result v7

    .line 212
    const/high16 v12, -0x1000000

    and-int/2addr v4, v12

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    shl-int/lit8 v5, v6, 0x8

    or-int/2addr v4, v5

    or-int/2addr v4, v7

    aput v4, v11, v3

    .line 206
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 214
    :cond_1
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 215
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 216
    return-object p0
.end method

.method private static restore(II)I
    .locals 2

    .line 224
    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    mul-int/2addr p0, v0

    div-int/lit8 v1, p1, 0x2

    add-int/2addr p0, v1

    div-int/2addr p0, p1

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static sameColors([[I[[I)Z
    .locals 4

    .line 159
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    .line 160
    aget-object v2, p0, v1

    aget-object v3, p1, v1

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    .line 159
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 162
    :cond_1
    const/4 p0, 0x1

    return p0
.end method
