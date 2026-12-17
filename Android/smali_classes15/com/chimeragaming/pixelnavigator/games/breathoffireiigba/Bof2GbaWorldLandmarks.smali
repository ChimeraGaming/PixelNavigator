.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;
.super Ljava/lang/Object;
.source "Bof2GbaWorldLandmarks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;
    }
.end annotation


# static fields
.field private static final ASSET:Ljava/lang/String; = "games/breath_of_fire_ii_gba/actors/world_icons.4bpp"

.field private static final RECORDS:I = 0xa

.field private static final RECORD_BYTES:I = 0x7c

.field private static final TILE_COUNT:I = 0x10

.field private static final TILE_FIRST:I = 0x340

.field private static final WORLD_POSE_BANK:I = 0x10000


# instance fields
.field private final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private final icons:[B

.field private final paint:Landroid/graphics/Paint;

.field private final poses:[B


# direct methods
.method constructor <init>(Landroid/content/Context;[B)V
    .locals 6

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->paint:Landroid/graphics/Paint;

    .line 24
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->cache:Ljava/util/LinkedHashMap;

    .line 33
    nop

    .line 34
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v2, "games/breath_of_fire_ii_gba/actors/world_icons.4bpp"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 36
    const/16 v3, 0x800

    :try_start_2
    new-array v3, v3, [B

    .line 37
    :goto_0
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    invoke-virtual {v2, v3, v0, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 39
    array-length v4, v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v5, 0x200

    if-eq v4, v5, :cond_1

    move-object v3, v1

    .line 40
    :cond_1
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_3

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 34
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    if-eqz p1, :cond_2

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 40
    :catch_0
    move-exception p1

    move-object v3, v1

    .line 41
    :cond_3
    :goto_3
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->icons:[B

    .line 42
    if-eqz p2, :cond_4

    array-length p1, p2

    const/high16 v2, 0x20000

    if-lt p1, v2, :cond_4

    goto :goto_4

    :cond_4
    move-object p2, v1

    :goto_4
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->poses:[B

    .line 43
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 44
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 45
    return-void
.end method

.method private bankMatchesVram([B)Z
    .locals 5

    .line 64
    nop

    .line 65
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    array-length v1, p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->icons:[B

    array-length v2, v2

    const v3, 0x16800

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 66
    :cond_0
    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->icons:[B

    array-length v2, v2

    if-ge v1, v2, :cond_2

    add-int v2, v3, v1

    aget-byte v2, p1, v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->icons:[B

    aget-byte v4, v4, v1

    if-eq v2, v4, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 67
    :cond_2
    const/4 p1, 0x1

    return p1

    .line 65
    :cond_3
    :goto_1
    return v0
.end method

.method private static color([BII)I
    .locals 0

    .line 55
    mul-int/lit8 p1, p1, 0x10

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x2

    add-int/lit16 p1, p1, 0x200

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u16([BI)I

    move-result p0

    .line 56
    and-int/lit8 p1, p0, 0x1f

    mul-int/lit16 p1, p1, 0xff

    div-int/lit8 p1, p1, 0x1f

    shl-int/lit8 p1, p1, 0x10

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    shr-int/lit8 p2, p0, 0x5

    and-int/lit8 p2, p2, 0x1f

    mul-int/lit16 p2, p2, 0xff

    div-int/lit8 p2, p2, 0x1f

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    mul-int/lit16 p0, p0, 0xff

    div-int/lit8 p0, p0, 0x1f

    or-int/2addr p0, p1

    return p0
.end method

.method private makeSprite(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;
    .locals 22

    .line 114
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 115
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->count:I

    new-array v3, v2, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;

    .line 116
    const v4, 0x7fffffff

    const/high16 v5, -0x80000000

    move v7, v5

    move v8, v7

    const/4 v9, 0x0

    move v5, v4

    :goto_0
    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->count:I

    const/4 v11, 0x0

    const/16 v12, 0x8

    if-ge v9, v10, :cond_4

    .line 117
    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->pose:I

    mul-int/lit8 v14, v9, 0x4

    add-int/2addr v10, v14

    .line 118
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->poses:[B

    add-int/lit8 v15, v10, 0x1

    aget-byte v14, v14, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->poses:[B

    aget-byte v15, v15, v10

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->poses:[B

    add-int/lit8 v10, v10, 0x2

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u16([BI)I

    move-result v6

    .line 119
    add-int/lit16 v10, v6, 0x1a0

    const v16, 0xffff

    and-int v10, v10, v16

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->nativeTile(I)I

    move-result v6

    .line 120
    and-int/lit16 v13, v10, 0x200

    if-nez v13, :cond_3

    const/16 v13, 0x340

    if-lt v6, v13, :cond_3

    const/16 v13, 0x350

    if-lt v6, v13, :cond_0

    goto :goto_3

    .line 121
    :cond_0
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;

    add-int/lit16 v6, v6, -0x340

    and-int/lit16 v13, v10, 0x4000

    if-eqz v13, :cond_1

    const/16 v20, 0x1

    goto :goto_1

    :cond_1
    const/16 v20, 0x0

    :goto_1
    const v13, 0x8000

    and-int/2addr v10, v13

    if-eqz v10, :cond_2

    const/16 v21, 0x1

    goto :goto_2

    :cond_2
    const/16 v21, 0x0

    :goto_2
    move-object/from16 v16, v11

    move/from16 v17, v14

    move/from16 v18, v15

    move/from16 v19, v6

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;-><init>(IIIZZ)V

    aput-object v11, v3, v9

    .line 122
    invoke-static {v4, v14}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v15}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 123
    add-int/2addr v14, v12

    invoke-static {v7, v14}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/2addr v15, v12

    invoke-static {v8, v15}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 116
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 120
    :cond_3
    :goto_3
    return-object v11

    .line 125
    :cond_4
    sub-int/2addr v7, v4

    sub-int/2addr v8, v5

    .line 126
    const/4 v6, 0x1

    if-lt v7, v6, :cond_d

    if-lt v8, v6, :cond_d

    const/16 v6, 0x80

    if-gt v7, v6, :cond_d

    if-le v8, v6, :cond_5

    goto/16 :goto_a

    .line 127
    :cond_5
    mul-int v6, v7, v8

    new-array v6, v6, [I

    .line 128
    const/4 v9, 0x1

    sub-int/2addr v2, v9

    const/4 v9, 0x0

    :goto_4
    if-ltz v2, :cond_b

    .line 129
    aget-object v10, v3, v2

    .line 130
    const/4 v13, 0x0

    :goto_5
    if-ge v13, v12, :cond_a

    const/4 v14, 0x0

    :goto_6
    if-ge v14, v12, :cond_9

    .line 131
    iget-boolean v15, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->flipX:Z

    if-eqz v15, :cond_6

    rsub-int/lit8 v15, v14, 0x7

    goto :goto_7

    :cond_6
    move v15, v14

    :goto_7
    iget-boolean v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->flipY:Z

    if-eqz v12, :cond_7

    rsub-int/lit8 v12, v13, 0x7

    goto :goto_8

    :cond_7
    move v12, v13

    .line 132
    :goto_8
    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->tile:I

    mul-int/lit8 v11, v11, 0x20

    mul-int/lit8 v12, v12, 0x4

    add-int/2addr v11, v12

    shr-int/lit8 v12, v15, 0x1

    add-int/2addr v11, v12

    .line 133
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->icons:[B

    aget-byte v11, v12, v11

    const/4 v12, 0x1

    and-int/2addr v15, v12

    mul-int/lit8 v15, v15, 0x4

    shr-int/2addr v11, v15

    and-int/lit8 v11, v11, 0xf

    .line 134
    if-nez v11, :cond_8

    move-object/from16 v12, p2

    goto :goto_9

    .line 135
    :cond_8
    iget v9, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->y:I

    sub-int/2addr v9, v5

    add-int/2addr v9, v13

    mul-int/2addr v9, v7

    iget v15, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->x:I

    add-int/2addr v9, v15

    sub-int/2addr v9, v4

    add-int/2addr v9, v14

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->bank:I

    .line 136
    move-object/from16 v12, p2

    invoke-static {v12, v15, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->color([BII)I

    move-result v11

    aput v11, v6, v9

    .line 137
    const/4 v9, 0x1

    .line 130
    :goto_9
    add-int/lit8 v14, v14, 0x1

    const/4 v11, 0x0

    const/16 v12, 0x8

    goto :goto_6

    :cond_9
    move-object/from16 v12, p2

    add-int/lit8 v13, v13, 0x1

    const/4 v11, 0x0

    const/16 v12, 0x8

    goto :goto_5

    .line 128
    :cond_a
    move-object/from16 v12, p2

    add-int/lit8 v2, v2, -0x1

    const/4 v11, 0x0

    const/16 v12, 0x8

    goto :goto_4

    .line 140
    :cond_b
    if-nez v9, :cond_c

    const/4 v1, 0x0

    return-object v1

    .line 141
    :cond_c
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v8, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;-><init>(Landroid/graphics/Bitmap;II)V

    return-object v1

    .line 126
    :cond_d
    :goto_a
    const/4 v1, 0x0

    return-object v1
.end method

.method private static nativeTile(I)I
    .locals 1

    .line 51
    add-int/lit16 p0, p0, 0x1a0

    const v0, 0xffff

    and-int/2addr p0, v0

    .line 52
    and-int/lit8 v0, p0, 0xf

    and-int/lit16 p0, p0, 0x1f0

    shl-int/lit8 p0, p0, 0x1

    or-int/2addr p0, v0

    return p0
.end method

.method private static paletteHash([BI)I
    .locals 3

    .line 59
    nop

    .line 60
    mul-int/lit8 p1, p1, 0x20

    add-int/lit16 v0, p1, 0x200

    const v1, -0x7ee3623b

    :goto_0
    add-int/lit16 v2, p1, 0x220

    if-ge v0, v2, :cond_0

    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    xor-int/2addr v1, v2

    const v2, 0x1000193

    mul-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 61
    :cond_0
    return v1
.end method

.method private static u16([BI)I
    .locals 1

    .line 48
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .locals 7

    .line 49
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method available()Z
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->icons:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->poses:[B

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method close()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method draw(Landroid/graphics/Canvas;[BI[B[BFFFFFFF)V
    .locals 17

    .line 75
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->available()Z

    move-result v4

    if-eqz v4, :cond_e

    if-eqz v2, :cond_e

    array-length v4, v2

    const/16 v5, 0x4d8

    if-lt v4, v5, :cond_e

    if-eqz v3, :cond_e

    array-length v4, v3

    const/16 v5, 0x400

    if-lt v4, v5, :cond_e

    const/4 v4, 0x0

    cmpg-float v5, p10, v4

    if-lez v5, :cond_e

    .line 76
    move-object/from16 v5, p5

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->bankMatchesVram([B)Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_2

    .line 77
    :cond_0
    sub-float v5, p6, p8

    mul-float v5, v5, p10

    add-float v5, p11, v5

    .line 78
    sub-float v6, p7, p9

    mul-float v6, v6, p10

    add-float v6, p12, v6

    .line 79
    new-instance v7, Landroid/graphics/RectF;

    const/high16 v8, 0x43700000    # 240.0f

    mul-float v8, v8, p10

    add-float/2addr v8, v5

    const/high16 v9, 0x43200000    # 160.0f

    mul-float v9, v9, p10

    add-float/2addr v9, v6

    invoke-direct {v7, v5, v6, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 80
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 81
    sget-object v6, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {v1, v7, v6}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z

    .line 82
    const/16 v6, 0x9

    :goto_0
    if-ltz v6, :cond_d

    .line 83
    mul-int/lit8 v7, v6, 0x7c

    aget-byte v8, v2, v7

    and-int/lit16 v8, v8, 0xff

    .line 84
    const/4 v9, 0x1

    and-int/2addr v8, v9

    if-eqz v8, :cond_c

    add-int/lit8 v8, v7, 0x1e

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u16([BI)I

    move-result v8

    const/16 v10, 0x1a0

    if-eq v8, v10, :cond_1

    move/from16 v12, p3

    goto/16 :goto_1

    .line 85
    :cond_1
    add-int/lit8 v8, v7, 0x30

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u16([BI)I

    move-result v8

    and-int/lit16 v8, v8, 0x2300

    if-eqz v8, :cond_2

    move/from16 v12, p3

    goto/16 :goto_1

    .line 86
    :cond_2
    add-int/lit8 v8, v7, 0x2

    aget-byte v8, v2, v8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v10, v7, 0x28

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u16([BI)I

    move-result v10

    .line 88
    const/16 v11, 0x2a00

    if-nez v8, :cond_3

    const/16 v8, 0x2980

    if-eq v10, v8, :cond_4

    if-eq v10, v11, :cond_4

    move/from16 v12, p3

    goto/16 :goto_1

    .line 89
    :cond_3
    const/4 v12, 0x6

    if-ne v8, v12, :cond_b

    const/16 v8, 0x299c

    if-lt v10, v8, :cond_b

    if-lt v10, v11, :cond_4

    move/from16 v12, p3

    goto/16 :goto_1

    .line 91
    :cond_4
    add-int/lit8 v8, v7, 0x2e

    aget-byte v8, v2, v8

    and-int/lit8 v8, v8, 0x3f

    .line 92
    const/high16 v11, 0x10000

    add-int/2addr v10, v11

    .line 93
    if-lt v8, v9, :cond_a

    const/16 v11, 0x10

    if-gt v8, v11, :cond_a

    mul-int/lit8 v11, v8, 0x4

    add-int/2addr v11, v10

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->poses:[B

    array-length v12, v12

    if-le v11, v12, :cond_5

    move/from16 v12, p3

    goto/16 :goto_1

    .line 94
    :cond_5
    add-int/lit8 v11, v7, 0x4

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u32([BI)J

    move-result-wide v11

    const-wide/32 v13, 0xffffff

    and-long/2addr v11, v13

    long-to-float v11, v11

    const/high16 v12, 0x43800000    # 256.0f

    div-float/2addr v11, v12

    .line 95
    add-int/lit8 v15, v7, 0x8

    invoke-static {v2, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->u32([BI)J

    move-result-wide v15

    and-long/2addr v13, v15

    long-to-float v13, v13

    div-float/2addr v13, v12

    .line 96
    cmpg-float v12, v11, v4

    if-ltz v12, :cond_9

    cmpg-float v12, v13, v4

    if-ltz v12, :cond_9

    const/high16 v12, 0x45800000    # 4096.0f

    cmpl-float v14, v11, v12

    if-gtz v14, :cond_9

    cmpl-float v12, v13, v12

    if-lez v12, :cond_6

    move/from16 v12, p3

    goto/16 :goto_1

    .line 97
    :cond_6
    add-int/lit8 v7, v7, 0x37

    aget-byte v7, v2, v7

    and-int/lit8 v7, v7, 0xe

    move/from16 v12, p3

    and-int/lit16 v14, v12, 0xff

    add-int/2addr v7, v14

    and-int/lit8 v7, v7, 0xf

    shr-int/2addr v7, v9

    .line 98
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->paletteHash([BI)I

    move-result v14

    invoke-direct {v9, v10, v8, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;-><init>(IIII)V

    .line 99
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;

    .line 100
    if-nez v7, :cond_8

    .line 101
    invoke-direct {v0, v9, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->makeSprite(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;

    move-result-object v7

    .line 102
    if-nez v7, :cond_7

    goto :goto_1

    .line 103
    :cond_7
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v8, v9, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    :cond_8
    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->minX:I

    int-to-float v8, v8

    add-float/2addr v11, v8

    sub-float v11, v11, p8

    mul-float v11, v11, p10

    add-float v8, p11, v11

    .line 106
    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->minY:I

    int-to-float v9, v9

    add-float/2addr v13, v9

    sub-float v13, v13, p9

    mul-float v13, v13, p10

    add-float v9, p12, v13

    .line 107
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v11, Landroid/graphics/RectF;

    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->image:Landroid/graphics/Bitmap;

    .line 108
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    int-to-float v13, v13

    mul-float v13, v13, p10

    add-float/2addr v13, v8

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, p10

    add-float/2addr v7, v9

    invoke-direct {v11, v8, v9, v13, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->paint:Landroid/graphics/Paint;

    .line 107
    const/4 v8, 0x0

    invoke-virtual {v1, v10, v8, v11, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_1

    .line 96
    :cond_9
    move/from16 v12, p3

    goto :goto_1

    .line 93
    :cond_a
    move/from16 v12, p3

    goto :goto_1

    .line 89
    :cond_b
    move/from16 v12, p3

    goto :goto_1

    .line 84
    :cond_c
    move/from16 v12, p3

    .line 82
    :goto_1
    add-int/lit8 v6, v6, -0x1

    goto/16 :goto_0

    .line 110
    :cond_d
    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 111
    return-void

    .line 76
    :cond_e
    :goto_2
    return-void
.end method
