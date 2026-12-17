.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;
.super Ljava/lang/Object;
.source "Bof2GbaOffscreenActors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/breath_of_fire_ii_gba/actors/"

.field private static final PAGE_BYTES:I = 0x300

.field private static final POOL_RECORDS:I = 0xc

.field private static final POOL_RECORD_BYTES:I = 0x6c

.field private static final SIZES:[[I

.field private static final SLOTS:[I

.field private static final SPECIAL_RECORDS:I = 0x10

.field private static final SPECIAL_RECORD_BYTES:I = 0x7c

.field private static final SPECIAL_SLOT:I = 0x1a0


# instance fields
.field private final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private final pageTileIndex:[[I

.field private final pages:[B

.field private final paint:Landroid/graphics/Paint;

.field private final poses:[B

.field private final tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 23
    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    .line 24
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    new-array v2, v0, [I

    fill-array-data v2, :array_2

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    filled-new-array {v1, v2, v0}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    return-void

    nop

    :array_0
    .array-data 4
        0xb0
        0xc8
        0x140
        0x158
        0x170
        0x188
        0x110
        0x128
        0xe0
        0xf8
    .end array-data

    :array_1
    .array-data 4
        0x8
        0x8
        0x10
        0x10
        0x20
        0x20
        0x40
        0x40
    .end array-data

    :array_2
    .array-data 4
        0x10
        0x8
        0x20
        0x8
        0x20
        0x10
        0x40
        0x20
    .end array-data

    :array_3
    .array-data 4
        0x8
        0x10
        0x8
        0x20
        0x10
        0x20
        0x20
        0x40
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 9

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paint:Landroid/graphics/Paint;

    .line 32
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    array-length v0, v0

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    const/16 v4, 0x400

    aput v4, v2, v3

    const/4 v5, 0x0

    aput v0, v2, v5

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pageTileIndex:[[I

    .line 33
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$1;

    const/16 v2, 0x80

    const/high16 v6, 0x3f400000    # 0.75f

    invoke-direct {v0, p0, v2, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

    .line 41
    nop

    .line 43
    const/4 v0, 0x0

    :try_start_0
    const-string v2, "games/breath_of_fire_ii_gba/actors/pages.4bpp"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    .line 44
    const-string v3, "games/breath_of_fire_ii_gba/actors/poses.bin"

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v3

    .line 45
    array-length v6, v2

    const v7, 0x18000

    if-ne v6, v7, :cond_0

    array-length v6, v3

    const/high16 v7, 0x20000

    if-ne v6, v7, :cond_0

    .line 47
    goto :goto_0

    .line 46
    :cond_0
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Unexpected BOF2 actor assets"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    :catch_0
    move-exception v2

    move-object v2, v0

    move-object v3, v2

    .line 48
    :goto_0
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pages:[B

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    .line 49
    nop

    .line 50
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v2, "games/breath_of_fire_ii_gba/actors/tent_turtle.png"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 51
    :try_start_2
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 52
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/16 v6, 0x19

    if-ne v3, v6, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/16 v6, 0x11

    if-ne v3, v6, :cond_1

    .line 56
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    const/4 v6, -0x5

    const/16 v7, -0x1c

    invoke-direct {v3, v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;-><init>(Landroid/graphics/Bitmap;II)V

    move-object v0, v3

    goto :goto_1

    .line 57
    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 58
    :cond_2
    :goto_1
    if-eqz p1, :cond_4

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    .line 50
    :catchall_0
    move-exception v2

    if-eqz p1, :cond_3

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 58
    :catch_1
    move-exception p1

    .line 59
    :cond_4
    :goto_3
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    .line 60
    move p1, v5

    :goto_4
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    array-length v0, v0

    if-ge p1, v0, :cond_a

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pageTileIndex:[[I

    aget-object v0, v0, p1

    const/4 v2, -0x1

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 62
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    aget v0, v0, p1

    mul-int/2addr v0, v1

    and-int/lit8 v2, p1, 0x1

    const/16 v3, 0x8

    if-eqz v2, :cond_5

    move v6, v3

    goto :goto_5

    :cond_5
    move v6, v5

    :goto_5
    sub-int/2addr v0, v6

    .line 63
    const/16 v6, 0x10

    if-eqz v2, :cond_6

    goto :goto_6

    :cond_6
    move v3, v6

    .line 64
    :goto_6
    move v2, v5

    :goto_7
    const/16 v7, 0x18

    if-ge v2, v7, :cond_9

    .line 65
    add-int v7, v0, v2

    if-lt v2, v3, :cond_7

    move v8, v6

    goto :goto_8

    :cond_7
    move v8, v5

    :goto_8
    add-int/2addr v7, v8

    .line 66
    if-ltz v7, :cond_8

    if-ge v7, v4, :cond_8

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pageTileIndex:[[I

    aget-object v8, v8, p1

    aput v2, v8, v7

    .line 64
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 60
    :cond_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 69
    :cond_a
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 70
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 71
    return-void
.end method

.method private static adjustedPose([BI)I
    .locals 1

    .line 107
    add-int/lit8 v0, p1, 0x28

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2e

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    .line 108
    and-int/lit16 p1, p0, 0x80

    if-eqz p1, :cond_0

    const/high16 p1, 0x10000

    add-int/2addr v0, p1

    .line 109
    :cond_0
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_1

    const p0, 0x8000

    add-int/2addr v0, p0

    .line 110
    :cond_1
    return v0
.end method

.method private static color([BII)I
    .locals 0

    .line 89
    mul-int/lit8 p1, p1, 0x10

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x2

    add-int/lit16 p1, p1, 0x200

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result p0

    .line 90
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

.method private drawSpecial(Landroid/graphics/Canvas;[BI[B[BFFFFFFFZ)V
    .locals 26

    .line 269
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    if-eqz p13, :cond_0

    const/16 v0, 0xa

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    .line 270
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->available()Z

    move-result v1

    if-eqz v1, :cond_f

    if-eqz v8, :cond_f

    array-length v1, v8

    mul-int/lit8 v2, v0, 0x7c

    if-lt v1, v2, :cond_f

    if-eqz v9, :cond_f

    array-length v1, v9

    const/16 v2, 0x400

    if-lt v1, v2, :cond_f

    if-eqz v10, :cond_f

    array-length v1, v10

    const v2, 0x18000

    if-lt v1, v2, :cond_f

    const/4 v11, 0x0

    cmpg-float v1, p10, v11

    if-gtz v1, :cond_1

    goto/16 :goto_5

    .line 273
    :cond_1
    new-instance v12, Landroid/graphics/RectF;

    sub-float v1, p6, p8

    mul-float v1, v1, p10

    add-float v1, p11, v1

    sub-float v2, p7, p9

    mul-float v2, v2, p10

    add-float v2, p12, v2

    const/high16 v3, 0x43700000    # 240.0f

    add-float v3, p6, v3

    sub-float v3, v3, p8

    mul-float v3, v3, p10

    add-float v3, p11, v3

    const/high16 v4, 0x43200000    # 160.0f

    add-float v4, p7, v4

    sub-float v4, v4, p9

    mul-float v4, v4, p10

    add-float v4, p12, v4

    invoke-direct {v12, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 278
    const/4 v13, 0x1

    sub-int/2addr v0, v13

    move v14, v0

    :goto_1
    if-ltz v14, :cond_e

    .line 279
    mul-int/lit8 v15, v14, 0x7c

    aget-byte v0, v8, v15

    and-int/lit16 v0, v0, 0xff

    .line 280
    add-int/lit8 v1, v15, 0x1e

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v5

    .line 281
    and-int/2addr v0, v13

    if-eqz v0, :cond_d

    const/16 v4, 0x1a0

    if-eq v5, v4, :cond_2

    const/16 v0, 0x1c0

    if-eq v5, v0, :cond_2

    move-object v4, v7

    move/from16 p7, v14

    goto/16 :goto_4

    .line 282
    :cond_2
    if-eqz p13, :cond_3

    add-int/lit8 v0, v15, 0x2

    aget-byte v0, v8, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    move-object v4, v7

    move/from16 p7, v14

    goto/16 :goto_4

    .line 283
    :cond_3
    add-int/lit8 v0, v15, 0x2e

    aget-byte v0, v8, v0

    and-int/lit8 v3, v0, 0x3f

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->adjustedPose([BI)I

    move-result v19

    .line 284
    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->shape([BI)I

    move-result v2

    .line 285
    if-lt v3, v13, :cond_c

    const/16 v0, 0x20

    if-gt v3, v0, :cond_c

    if-ltz v19, :cond_c

    mul-int/lit8 v0, v3, 0x4

    add-int v0, v19, v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    array-length v1, v1

    if-gt v0, v1, :cond_c

    add-int/lit8 v0, v15, 0x30

    .line 286
    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x2300

    if-nez v0, :cond_b

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    array-length v0, v0

    if-lt v2, v0, :cond_4

    move-object v4, v7

    move/from16 p7, v14

    goto/16 :goto_4

    .line 287
    :cond_4
    add-int/lit8 v0, v15, 0x4

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u32([BI)J

    move-result-wide v0

    const-wide/32 v16, 0xffffff

    and-long v0, v0, v16

    long-to-float v0, v0

    const/high16 v1, 0x43800000    # 256.0f

    div-float v25, v0, v1

    .line 288
    add-int/lit8 v0, v15, 0x8

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u32([BI)J

    move-result-wide v20

    move/from16 p7, v14

    and-long v13, v20, v16

    long-to-float v0, v13

    div-float v13, v0, v1

    .line 289
    cmpg-float v0, v25, v11

    if-ltz v0, :cond_a

    cmpg-float v0, v13, v11

    if-ltz v0, :cond_a

    const/high16 v0, 0x45800000    # 4096.0f

    cmpl-float v1, v25, v0

    if-gtz v1, :cond_a

    cmpl-float v0, v13, v0

    if-lez v0, :cond_5

    move-object v4, v7

    goto/16 :goto_4

    .line 290
    :cond_5
    move/from16 v14, p3

    invoke-direct {v6, v8, v15, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paletteBank([BII)I

    move-result v1

    .line 291
    move-object/from16 v0, p0

    move v11, v1

    move-object/from16 v1, p5

    move/from16 v21, v2

    move/from16 v2, v19

    move/from16 v20, v3

    move v14, v4

    move v4, v5

    move v7, v5

    move/from16 v5, v21

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->graphicsHash([BIIII)I

    move-result v24

    .line 292
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;

    add-int/lit8 v15, v15, 0x2

    aget-byte v1, v8, v15

    and-int/lit16 v1, v1, 0xff

    if-ne v7, v14, :cond_6

    const/4 v2, -0x1

    goto :goto_2

    :cond_6
    const/4 v2, -0x2

    :goto_2
    move/from16 v18, v2

    .line 294
    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paletteHash([BI)I

    move-result v23

    move-object/from16 v16, v0

    move/from16 v17, v1

    move/from16 v22, v11

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;-><init>(IIIIIIII)V

    .line 295
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    .line 296
    if-nez v1, :cond_8

    .line 297
    invoke-direct {v6, v0, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->makeSprite(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    move-result-object v1

    .line 298
    if-nez v1, :cond_7

    move-object/from16 v4, p1

    goto :goto_4

    .line 299
    :cond_7
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    :cond_8
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minX:I

    int-to-float v0, v0

    add-float v25, v25, v0

    sub-float v25, v25, p8

    mul-float v25, v25, p10

    add-float v0, p11, v25

    .line 302
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minY:I

    int-to-float v2, v2

    add-float/2addr v13, v2

    sub-float v13, v13, p9

    mul-float v13, v13, p10

    add-float v2, p12, v13

    .line 303
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 304
    if-nez p13, :cond_9

    move-object/from16 v4, p1

    invoke-virtual {v4, v12}, Landroid/graphics/Canvas;->clipOutRect(Landroid/graphics/RectF;)Z

    goto :goto_3

    :cond_9
    move-object/from16 v4, p1

    .line 305
    :goto_3
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v7, Landroid/graphics/RectF;

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    .line 306
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, p10

    add-float/2addr v11, v0

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    .line 307
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p10

    add-float/2addr v1, v2

    invoke-direct {v7, v0, v2, v11, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paint:Landroid/graphics/Paint;

    .line 305
    const/4 v1, 0x0

    invoke-virtual {v4, v5, v1, v7, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 308
    invoke-virtual {v4, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_4

    .line 289
    :cond_a
    move-object v4, v7

    goto :goto_4

    .line 286
    :cond_b
    move-object v4, v7

    move/from16 p7, v14

    goto :goto_4

    .line 285
    :cond_c
    move-object v4, v7

    move/from16 p7, v14

    goto :goto_4

    .line 281
    :cond_d
    move-object v4, v7

    move/from16 p7, v14

    .line 278
    :goto_4
    add-int/lit8 v14, p7, -0x1

    move-object v7, v4

    const/4 v11, 0x0

    const/4 v13, 0x1

    goto/16 :goto_1

    .line 310
    :cond_e
    return-void

    .line 272
    :cond_f
    :goto_5
    return-void
.end method

.method private graphicsHash([BIIII)I
    .locals 14

    .line 335
    move-object v0, p0

    move/from16 v1, p4

    .line 336
    const v2, -0x7ee3623b

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    move/from16 v5, p3

    if-ge v4, v5, :cond_6

    .line 337
    mul-int/lit8 v6, v4, 0x4

    add-int v6, p2, v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    add-int/lit8 v6, v6, 0x2

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v7

    add-int/2addr v7, v1

    const v8, 0xffff

    and-int/2addr v7, v8

    .line 338
    and-int/lit16 v7, v7, 0x200

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    move v7, v8

    goto :goto_1

    :cond_0
    move v7, v3

    .line 339
    :goto_1
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    aget-object v9, v9, p5

    mul-int/lit8 v7, v7, 0x2

    aget v9, v9, v7

    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    aget-object v10, v10, p5

    add-int/2addr v7, v8

    aget v7, v10, v7

    .line 340
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v6

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tileIndex(II)I

    move-result v6

    .line 341
    move v8, v3

    :goto_2
    if-ge v8, v7, :cond_5

    move v10, v3

    :goto_3
    if-ge v10, v9, :cond_4

    .line 342
    shr-int/lit8 v11, v8, 0x3

    mul-int/lit8 v11, v11, 0x20

    add-int/2addr v11, v6

    shr-int/lit8 v12, v10, 0x3

    add-int/2addr v11, v12

    .line 343
    if-ltz v11, :cond_3

    const/16 v12, 0x400

    if-lt v11, v12, :cond_1

    goto :goto_5

    .line 344
    :cond_1
    mul-int/lit8 v11, v11, 0x20

    const/high16 v12, 0x10000

    add-int/2addr v11, v12

    .line 345
    move v12, v11

    :goto_4
    add-int/lit8 v13, v11, 0x20

    if-ge v12, v13, :cond_2

    aget-byte v13, p1, v12

    and-int/lit16 v13, v13, 0xff

    xor-int/2addr v2, v13

    const v13, 0x1000193

    mul-int/2addr v2, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 341
    :cond_2
    add-int/lit8 v10, v10, 0x8

    goto :goto_3

    .line 343
    :cond_3
    :goto_5
    return v3

    .line 341
    :cond_4
    add-int/lit8 v8, v8, 0x8

    goto :goto_2

    .line 336
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 348
    :cond_6
    return v2
.end method

.method private makeSprite(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;
    .locals 28

    .line 352
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->count:I

    new-array v3, v2, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;

    .line 353
    nop

    .line 354
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    const/4 v5, -0x2

    if-ne v4, v5, :cond_0

    const/16 v4, 0x1c0

    goto :goto_0

    :cond_0
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    if-gez v4, :cond_1

    const/16 v4, 0x1a0

    goto :goto_0

    :cond_1
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    aget v4, v4, v5

    .line 355
    :goto_0
    const v6, 0x7fffffff

    const/high16 v7, -0x80000000

    move v8, v7

    move v9, v8

    const/4 v10, 0x0

    move v7, v6

    :goto_1
    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->count:I

    if-ge v10, v11, :cond_c

    .line 356
    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->pose:I

    mul-int/lit8 v15, v10, 0x4

    add-int/2addr v11, v15

    .line 357
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    aget-byte v15, v15, v11

    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->signed(B)I

    move-result v15

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    add-int/lit8 v16, v11, 0x1

    aget-byte v5, v5, v16

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->signed(B)I

    move-result v5

    .line 358
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    add-int/lit8 v11, v11, 0x2

    invoke-static {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v12

    add-int/2addr v12, v4

    const v17, 0xffff

    and-int v12, v12, v17

    .line 359
    and-int/lit16 v13, v12, 0x200

    if-eqz v13, :cond_2

    const/4 v13, 0x1

    goto :goto_2

    :cond_2
    const/4 v13, 0x0

    .line 360
    :goto_2
    sget-object v18, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->shape:I

    aget-object v14, v18, v14

    mul-int/lit8 v13, v13, 0x2

    aget v14, v14, v13

    sget-object v18, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    move/from16 v24, v2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->shape:I

    aget-object v2, v18, v2

    const/16 v18, 0x1

    add-int/lit8 v13, v13, 0x1

    aget v2, v2, v13

    .line 361
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v11

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tileIndex(II)I

    move-result v21

    .line 362
    const/16 v11, 0x40

    if-gt v14, v11, :cond_b

    if-le v2, v11, :cond_3

    goto/16 :goto_8

    .line 363
    :cond_3
    const/4 v11, 0x0

    :goto_3
    if-ge v11, v2, :cond_8

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v14, :cond_7

    .line 364
    shr-int/lit8 v18, v11, 0x3

    mul-int/lit8 v18, v18, 0x20

    add-int v18, v21, v18

    shr-int/lit8 v20, v13, 0x3

    move/from16 v25, v4

    add-int v4, v18, v20

    .line 365
    if-ltz v4, :cond_6

    move/from16 v26, v9

    const/16 v9, 0x400

    if-ge v4, v9, :cond_6

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    if-ltz v9, :cond_4

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    move/from16 v27, v8

    const/16 v8, 0x80

    if-ge v9, v8, :cond_5

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pageTileIndex:[[I

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    aget-object v8, v8, v9

    aget v4, v8, v4

    if-gez v4, :cond_5

    goto :goto_5

    :cond_4
    move/from16 v27, v8

    .line 363
    :cond_5
    add-int/lit8 v13, v13, 0x8

    move/from16 v4, v25

    move/from16 v9, v26

    move/from16 v8, v27

    goto :goto_4

    .line 366
    :cond_6
    :goto_5
    const/4 v1, 0x0

    return-object v1

    .line 363
    :cond_7
    move/from16 v25, v4

    move/from16 v27, v8

    move/from16 v26, v9

    add-int/lit8 v11, v11, 0x8

    goto :goto_3

    .line 368
    :cond_8
    move/from16 v25, v4

    move/from16 v27, v8

    move/from16 v26, v9

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;

    and-int/lit16 v8, v12, 0x4000

    if-eqz v8, :cond_9

    const/16 v22, 0x1

    goto :goto_6

    :cond_9
    const/16 v22, 0x0

    :goto_6
    const v8, 0x8000

    and-int/2addr v8, v12

    if-eqz v8, :cond_a

    const/16 v23, 0x1

    goto :goto_7

    :cond_a
    const/16 v23, 0x0

    :goto_7
    move-object/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v15

    move/from16 v19, v14

    move/from16 v20, v2

    invoke-direct/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;-><init>(IIIIIZZ)V

    aput-object v4, v3, v10

    .line 369
    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v7, v15}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 370
    add-int/2addr v5, v14

    move/from16 v4, v27

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/2addr v15, v2

    move/from16 v2, v26

    invoke-static {v2, v15}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 355
    add-int/lit8 v10, v10, 0x1

    move/from16 v2, v24

    move/from16 v4, v25

    goto/16 :goto_1

    .line 362
    :cond_b
    :goto_8
    const/4 v1, 0x0

    return-object v1

    .line 372
    :cond_c
    move/from16 v24, v2

    move v4, v8

    move v2, v9

    sub-int v8, v4, v6

    sub-int v9, v2, v7

    .line 373
    const/4 v2, 0x1

    if-lt v8, v2, :cond_19

    if-lt v9, v2, :cond_19

    const/16 v4, 0x80

    if-gt v8, v4, :cond_19

    if-le v9, v4, :cond_d

    goto/16 :goto_13

    .line 374
    :cond_d
    mul-int v4, v8, v9

    new-array v4, v4, [I

    .line 376
    add-int/lit8 v5, v24, -0x1

    const/4 v2, 0x0

    :goto_9
    if-ltz v5, :cond_17

    .line 377
    aget-object v10, v3, v5

    .line 378
    const/4 v11, 0x0

    :goto_a
    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->height:I

    if-ge v11, v12, :cond_16

    const/4 v12, 0x0

    :goto_b
    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->width:I

    if-ge v12, v13, :cond_15

    .line 379
    iget-boolean v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->flipX:Z

    if-eqz v13, :cond_e

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->width:I

    const/4 v14, 0x1

    sub-int/2addr v13, v14

    sub-int/2addr v13, v12

    goto :goto_c

    :cond_e
    const/4 v14, 0x1

    move v13, v12

    .line 380
    :goto_c
    iget-boolean v15, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->flipY:Z

    if-eqz v15, :cond_f

    iget v15, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->height:I

    sub-int/2addr v15, v14

    sub-int/2addr v15, v11

    goto :goto_d

    :cond_f
    move v15, v11

    .line 381
    :goto_d
    iget v14, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->tile:I

    shr-int/lit8 v18, v15, 0x3

    mul-int/lit8 v18, v18, 0x20

    add-int v14, v14, v18

    shr-int/lit8 v18, v13, 0x3

    add-int v14, v14, v18

    .line 382
    move/from16 v18, v2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    if-ltz v2, :cond_11

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    move-object/from16 v20, v3

    const/16 v3, 0x80

    if-lt v2, v3, :cond_10

    move/from16 v21, v9

    goto :goto_e

    .line 385
    :cond_10
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    mul-int/lit16 v2, v2, 0x300

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pageTileIndex:[[I

    move/from16 v21, v9

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    aget-object v3, v3, v9

    aget v3, v3, v14

    mul-int/lit8 v3, v3, 0x20

    add-int/2addr v2, v3

    and-int/lit8 v3, v15, 0x7

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    and-int/lit8 v3, v13, 0x7

    const/4 v9, 0x1

    shr-int/2addr v3, v9

    add-int/2addr v2, v3

    const/4 v3, 0x1

    goto :goto_f

    .line 382
    :cond_11
    move-object/from16 v20, v3

    move/from16 v21, v9

    .line 383
    :goto_e
    mul-int/lit8 v14, v14, 0x20

    const/high16 v2, 0x10000

    add-int/2addr v14, v2

    and-int/lit8 v2, v15, 0x7

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v14, v2

    and-int/lit8 v2, v13, 0x7

    const/4 v3, 0x1

    shr-int/2addr v2, v3

    add-int/2addr v2, v14

    .line 386
    :goto_f
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    if-ltz v9, :cond_13

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    const/16 v14, 0x80

    if-lt v9, v14, :cond_12

    goto :goto_10

    :cond_12
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pages:[B

    goto :goto_11

    :cond_13
    const/16 v14, 0x80

    :goto_10
    move-object/from16 v9, p3

    :goto_11
    aget-byte v2, v9, v2

    and-int/lit8 v9, v13, 0x1

    mul-int/lit8 v9, v9, 0x4

    shr-int/2addr v2, v9

    and-int/lit8 v2, v2, 0xf

    .line 387
    if-nez v2, :cond_14

    move-object/from16 v15, p2

    move/from16 v2, v18

    goto :goto_12

    .line 388
    :cond_14
    iget v9, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->x:I

    sub-int/2addr v9, v6

    add-int/2addr v9, v12

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Piece;->y:I

    sub-int/2addr v13, v7

    add-int/2addr v13, v11

    .line 389
    mul-int/2addr v13, v8

    add-int/2addr v13, v9

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteBank:I

    move-object/from16 v15, p2

    invoke-static {v15, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->color([BII)I

    move-result v2

    aput v2, v4, v13

    .line 390
    move v2, v3

    .line 378
    :goto_12
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v3, v20

    move/from16 v9, v21

    goto/16 :goto_b

    :cond_15
    move-object/from16 v15, p2

    move/from16 v18, v2

    move-object/from16 v20, v3

    move/from16 v21, v9

    const/4 v3, 0x1

    const/16 v14, 0x80

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, v20

    goto/16 :goto_a

    .line 376
    :cond_16
    move-object/from16 v15, p2

    move-object/from16 v20, v3

    move/from16 v21, v9

    const/4 v3, 0x1

    const/16 v14, 0x80

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v3, v20

    goto/16 :goto_9

    .line 393
    :cond_17
    move/from16 v21, v9

    if-nez v2, :cond_18

    const/4 v1, 0x0

    return-object v1

    .line 394
    :cond_18
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v9, v21

    invoke-static {v4, v8, v9, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v1, v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;-><init>(Landroid/graphics/Bitmap;II)V

    return-object v1

    .line 373
    :cond_19
    :goto_13
    const/4 v1, 0x0

    return-object v1
.end method

.method private nativeOamContainsActor([BFFIIII)Z
    .locals 16

    .line 315
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, 0x0

    :goto_0
    move/from16 v4, p6

    if-ge v3, v4, :cond_a

    .line 316
    mul-int/lit8 v5, v3, 0x4

    add-int v5, p5, v5

    .line 317
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    aget-byte v6, v6, v5

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->signed(B)I

    move-result v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    add-int/lit8 v8, v5, 0x1

    aget-byte v7, v7, v8

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->signed(B)I

    move-result v7

    .line 318
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    const/4 v9, 0x2

    add-int/2addr v5, v9

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v5

    move/from16 v8, p4

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tileIndex(II)I

    move-result v5

    .line 319
    int-to-float v7, v7

    add-float v7, p2, v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    int-to-float v6, v6

    add-float v6, p3, v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 320
    const/16 v10, -0x40

    if-lt v7, v10, :cond_9

    const/16 v11, 0xf0

    if-ge v7, v11, :cond_9

    if-lt v6, v10, :cond_9

    const/16 v10, 0xa0

    if-lt v6, v10, :cond_0

    move/from16 v12, p7

    goto :goto_3

    .line 321
    :cond_0
    const/4 v11, 0x0

    :goto_1
    const/16 v12, 0x80

    if-ge v11, v12, :cond_8

    .line 322
    mul-int/lit8 v12, v11, 0x8

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v13

    add-int/lit8 v14, v12, 0x2

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v14

    add-int/lit8 v12, v12, 0x4

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v12

    .line 323
    and-int/lit16 v15, v13, 0x300

    const/16 v2, 0x200

    if-eq v15, v2, :cond_6

    const/16 v2, 0x300

    if-ne v15, v2, :cond_1

    move/from16 v12, p7

    goto :goto_2

    .line 324
    :cond_1
    and-int/lit16 v2, v12, 0x3ff

    if-ne v2, v5, :cond_5

    shr-int/lit8 v2, v12, 0xc

    move/from16 v12, p7

    if-eq v2, v12, :cond_2

    goto :goto_2

    .line 325
    :cond_2
    and-int/lit16 v2, v14, 0x1ff

    and-int/lit16 v13, v13, 0xff

    .line 326
    const/16 v14, 0x100

    if-lt v2, v14, :cond_3

    add-int/lit16 v2, v2, -0x200

    .line 327
    :cond_3
    if-lt v13, v10, :cond_4

    add-int/lit16 v13, v13, -0x100

    .line 328
    :cond_4
    sub-int/2addr v2, v7

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v9, :cond_7

    sub-int/2addr v13, v6

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v9, :cond_7

    const/4 v1, 0x1

    return v1

    .line 324
    :cond_5
    move/from16 v12, p7

    goto :goto_2

    .line 323
    :cond_6
    move/from16 v12, p7

    .line 321
    :cond_7
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_8
    move/from16 v12, p7

    goto :goto_3

    .line 320
    :cond_9
    move/from16 v12, p7

    .line 315
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 331
    :cond_a
    const/4 v1, 0x0

    return v1
.end method

.method private paletteBank([BII)I
    .locals 0

    .line 113
    add-int/lit8 p2, p2, 0x37

    aget-byte p1, p1, p2

    and-int/lit8 p1, p1, 0xe

    and-int/lit16 p2, p3, 0xff

    add-int/2addr p1, p2

    and-int/lit8 p1, p1, 0xf

    .line 114
    shr-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private static paletteHash([BI)I
    .locals 3

    .line 93
    nop

    .line 94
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

    .line 95
    :cond_0
    return v1
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 79
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 80
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    .line 81
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 82
    :cond_1
    return-object v0

    .line 78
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

.method private static shape([BI)I
    .locals 0

    .line 105
    add-int/lit8 p1, p1, 0x30

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result p0

    shr-int/lit8 p0, p0, 0xe

    and-int/lit8 p0, p0, 0x3

    return p0
.end method

.method private static signed(B)I
    .locals 0

    .line 87
    return p0
.end method

.method private static slotIndex(I)I
    .locals 2

    .line 98
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    aget v1, v1, v0

    if-ne v1, p0, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 99
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static tileIndex(II)I
    .locals 0

    .line 102
    add-int/2addr p0, p1

    const p1, 0xffff

    and-int/2addr p0, p1

    .line 103
    and-int/lit8 p1, p0, 0xf

    and-int/lit16 p0, p0, 0x1f0

    shl-int/lit8 p0, p0, 0x1

    or-int/2addr p0, p1

    return p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 85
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

    .line 86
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

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->pages:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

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

    .line 397
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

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

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 398
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    return-void
.end method

.method draw(Landroid/graphics/Canvas;[B[BI[B[B[BFFFFFFF)V
    .locals 34

    .line 122
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->available()Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz v10, :cond_17

    array-length v0, v10

    const/16 v1, 0x510

    if-lt v0, v1, :cond_17

    if-eqz v11, :cond_17

    array-length v0, v11

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SLOTS:[I

    array-length v1, v1

    if-lt v0, v1, :cond_17

    if-eqz v12, :cond_17

    array-length v0, v12

    const/16 v1, 0x400

    if-lt v0, v1, :cond_17

    if-eqz v14, :cond_17

    array-length v0, v14

    if-lt v0, v1, :cond_17

    if-eqz v13, :cond_17

    array-length v0, v13

    const v1, 0x18000

    if-lt v0, v1, :cond_17

    const/4 v15, 0x0

    cmpg-float v0, p12, v15

    if-gtz v0, :cond_0

    goto/16 :goto_a

    .line 127
    :cond_0
    new-instance v7, Ljava/util/ArrayList;

    const/16 v6, 0xc

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 128
    const/16 v16, 0x0

    move/from16 v5, v16

    :goto_0
    const/high16 v17, 0x43200000    # 160.0f

    const/high16 v18, 0x43700000    # 240.0f

    const/4 v4, 0x1

    if-ge v5, v6, :cond_13

    .line 129
    mul-int/lit8 v3, v5, 0x6c

    aget-byte v0, v10, v3

    and-int/lit16 v2, v0, 0xff

    .line 130
    and-int/lit8 v0, v2, 0x1

    if-nez v0, :cond_1

    move/from16 v33, v5

    move/from16 v19, v6

    move-object v10, v7

    goto/16 :goto_6

    .line 131
    :cond_1
    add-int/lit8 v0, v3, 0x2

    aget-byte v0, v10, v0

    and-int/lit16 v1, v0, 0xff

    .line 132
    add-int/lit8 v0, v3, 0x1e

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v0

    .line 133
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->slotIndex(I)I

    move-result v21

    .line 134
    if-gez v21, :cond_2

    move/from16 v33, v5

    move/from16 v19, v6

    move-object v10, v7

    goto/16 :goto_6

    .line 137
    :cond_2
    const/16 v6, 0x80

    if-lt v1, v6, :cond_3

    aget-byte v6, v11, v21

    and-int/lit16 v6, v6, 0xff

    if-eq v6, v1, :cond_3

    move/from16 v33, v5

    move-object v10, v7

    const/16 v19, 0xc

    goto/16 :goto_6

    .line 138
    :cond_3
    add-int/lit8 v6, v3, 0x2e

    aget-byte v6, v10, v6

    and-int/lit8 v6, v6, 0x3f

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->adjustedPose([BI)I

    move-result v28

    .line 139
    if-lt v6, v4, :cond_12

    const/16 v4, 0x20

    if-gt v6, v4, :cond_12

    if-ltz v28, :cond_12

    mul-int/lit8 v4, v6, 0x4

    add-int v4, v28, v4

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    array-length v15, v15

    if-le v4, v15, :cond_4

    move/from16 v33, v5

    move-object v10, v7

    const/16 v19, 0xc

    goto/16 :goto_6

    .line 140
    :cond_4
    add-int/lit8 v4, v3, 0x30

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v4

    .line 141
    and-int/lit16 v4, v4, 0x2300

    if-nez v4, :cond_11

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->shape([BI)I

    move-result v4

    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    array-length v15, v15

    if-lt v4, v15, :cond_5

    move/from16 v33, v5

    move-object v10, v7

    const/16 v19, 0xc

    goto/16 :goto_6

    .line 142
    :cond_5
    add-int/lit8 v4, v3, 0x4

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u32([BI)J

    move-result-wide v22

    const-wide/32 v24, 0xffffff

    move v15, v5

    and-long v4, v22, v24

    long-to-float v4, v4

    const/high16 v5, 0x43800000    # 256.0f

    div-float v29, v4, v5

    .line 143
    add-int/lit8 v4, v3, 0x8

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u32([BI)J

    move-result-wide v22

    move/from16 v26, v15

    and-long v14, v22, v24

    long-to-float v4, v14

    div-float v14, v4, v5

    .line 144
    const/4 v15, 0x0

    cmpg-float v4, v29, v15

    if-ltz v4, :cond_10

    cmpg-float v4, v14, v15

    if-ltz v4, :cond_10

    const/high16 v4, 0x45800000    # 4096.0f

    cmpl-float v5, v29, v4

    if-gtz v5, :cond_10

    cmpl-float v4, v14, v4

    if-lez v4, :cond_6

    move-object v10, v7

    move/from16 v33, v26

    const/16 v19, 0xc

    goto/16 :goto_6

    .line 145
    :cond_6
    move/from16 v5, p4

    invoke-direct {v8, v10, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paletteBank([BII)I

    move-result v4

    .line 149
    const/16 v15, 0xf9

    if-ne v1, v15, :cond_7

    const/16 v15, 0x170

    if-ne v0, v15, :cond_7

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    if-eqz v15, :cond_7

    const/4 v15, 0x1

    goto :goto_1

    :cond_7
    move/from16 v15, v16

    .line 151
    :goto_1
    if-eqz v15, :cond_8

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    move/from16 v30, v0

    move-object v15, v1

    move v11, v2

    move v9, v4

    move-object/from16 v31, v7

    move/from16 v33, v26

    const/16 v32, 0x1

    goto/16 :goto_3

    .line 153
    :cond_8
    const/16 v15, 0x80

    if-lt v1, v15, :cond_9

    .line 154
    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->shape([BI)I

    move-result v15

    .line 153
    move/from16 v30, v0

    move-object/from16 v0, p0

    move/from16 v22, v1

    move-object/from16 v1, p6

    move v11, v2

    move/from16 v2, v28

    move-object/from16 v31, v7

    move v7, v3

    move v3, v6

    move v9, v4

    const/16 v32, 0x1

    move/from16 v4, v30

    move/from16 v33, v26

    move v5, v15

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->graphicsHash([BIIII)I

    move-result v0

    move/from16 v27, v0

    goto :goto_2

    .line 154
    :cond_9
    move/from16 v30, v0

    move/from16 v22, v1

    move v11, v2

    move v9, v4

    move-object/from16 v31, v7

    move/from16 v33, v26

    const/16 v32, 0x1

    move v7, v3

    move/from16 v27, v16

    .line 155
    :goto_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->shape([BI)I

    move-result v24

    .line 156
    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paletteHash([BI)I

    move-result v26

    move-object/from16 v19, v0

    move/from16 v20, v22

    move/from16 v22, v28

    move/from16 v23, v6

    move/from16 v25, v9

    invoke-direct/range {v19 .. v27}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;-><init>(IIIIIIII)V

    .line 157
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    .line 158
    if-nez v1, :cond_b

    .line 159
    invoke-direct {v8, v0, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->makeSprite(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    move-result-object v1

    .line 160
    if-nez v1, :cond_a

    move-object/from16 v10, v31

    const/16 v19, 0xc

    goto/16 :goto_6

    .line 161
    :cond_a
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v15, v1

    goto :goto_3

    .line 158
    :cond_b
    move-object v15, v1

    .line 164
    :goto_3
    sub-float v2, v29, p8

    sub-float v3, v14, p9

    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move/from16 v4, v30

    move/from16 v5, v28

    const/16 v19, 0xc

    move-object/from16 v10, v31

    move v7, v9

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->nativeOamContainsActor([BFFIIII)Z

    move-result v5

    .line 167
    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minX:I

    int-to-float v0, v0

    add-float v0, v29, v0

    cmpg-float v0, v0, p8

    if-ltz v0, :cond_d

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minY:I

    int-to-float v0, v0

    add-float/2addr v0, v14

    cmpg-float v0, v0, p9

    if-ltz v0, :cond_d

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minX:I

    int-to-float v0, v0

    add-float v0, v29, v0

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    .line 169
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    add-float v1, p8, v18

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_d

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minY:I

    int-to-float v0, v0

    add-float/2addr v0, v14

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    .line 170
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    add-float v1, p9, v17

    cmpl-float v0, v0, v1

    if-lez v0, :cond_c

    goto :goto_4

    :cond_c
    move/from16 v4, v16

    goto :goto_5

    :cond_d
    :goto_4
    move/from16 v4, v32

    .line 173
    :goto_5
    and-int/lit16 v0, v11, 0x80

    if-eqz v0, :cond_e

    if-nez v4, :cond_e

    goto :goto_6

    .line 174
    :cond_e
    if-eqz v5, :cond_f

    if-nez v4, :cond_f

    goto :goto_6

    .line 175
    :cond_f
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;

    move-object v0, v6

    move/from16 v1, v33

    move/from16 v2, v29

    move v3, v14

    move-object v4, v15

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;-><init>(IFFLcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;Z)V

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 144
    :cond_10
    move-object v10, v7

    move/from16 v33, v26

    const/16 v19, 0xc

    goto :goto_6

    .line 141
    :cond_11
    move/from16 v33, v5

    move-object v10, v7

    const/16 v19, 0xc

    goto :goto_6

    .line 139
    :cond_12
    move/from16 v33, v5

    move-object v10, v7

    const/16 v19, 0xc

    .line 128
    :goto_6
    add-int/lit8 v5, v33, 0x1

    move-object/from16 v9, p1

    move-object/from16 v11, p3

    move-object/from16 v14, p7

    move-object v7, v10

    move/from16 v6, v19

    const/4 v15, 0x0

    move-object/from16 v10, p2

    goto/16 :goto_0

    .line 178
    :cond_13
    move/from16 v32, v4

    move-object v10, v7

    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, p8, p10

    mul-float v1, v1, p12

    add-float v1, p13, v1

    sub-float v2, p9, p11

    mul-float v2, v2, p12

    add-float v2, p14, v2

    add-float v3, p8, v18

    sub-float v3, v3, p10

    mul-float v3, v3, p12

    add-float v3, p13, v3

    add-float v4, p9, v17

    sub-float v4, v4, p11

    mul-float v4, v4, p12

    add-float v4, p14, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 183
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_7
    if-ltz v1, :cond_16

    .line 184
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;

    .line 185
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->sprite:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    .line 186
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->worldX:F

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minX:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    sub-float v4, v4, p10

    mul-float v4, v4, p12

    add-float v4, p13, v4

    .line 187
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->worldY:F

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->minY:I

    int-to-float v6, v6

    add-float/2addr v5, v6

    sub-float v5, v5, p11

    mul-float v5, v5, p12

    add-float v5, p14, v5

    .line 188
    new-instance v6, Landroid/graphics/RectF;

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, p12

    add-float/2addr v7, v4

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    .line 189
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float v9, v9, p12

    add-float/2addr v9, v5

    invoke-direct {v6, v4, v5, v7, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 190
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 195
    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->nativeVisible:Z

    if-nez v2, :cond_15

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tentTurtle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    if-ne v3, v2, :cond_14

    goto :goto_8

    :cond_14
    move-object/from16 v2, p1

    goto :goto_9

    :cond_15
    :goto_8
    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->clipOutRect(Landroid/graphics/RectF;)Z

    .line 196
    :goto_9
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 197
    invoke-virtual {v2, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 183
    add-int/lit8 v1, v1, -0x1

    goto :goto_7

    .line 199
    :cond_16
    return-void

    .line 126
    :cond_17
    :goto_a
    return-void
.end method

.method drawDoors(Landroid/graphics/Canvas;[BI[B[BFFFFFFF)V
    .locals 14

    .line 218
    const/4 v13, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->drawSpecial(Landroid/graphics/Canvas;[BI[B[BFFFFFFFZ)V

    .line 221
    return-void
.end method

.method drawSpecial(Landroid/graphics/Canvas;[BI[B[BFFFFFFF)V
    .locals 14

    .line 207
    const/4 v13, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->drawSpecial(Landroid/graphics/Canvas;[BI[B[BFFFFFFFZ)V

    .line 210
    return-void
.end method

.method poseTable()[B
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    return-object v0
.end method

.method suppressNativeDoors(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[BI[BFF)V
    .locals 22

    .line 226
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->available()Z

    move-result v4

    if-eqz v4, :cond_f

    if-eqz v1, :cond_f

    if-eqz v2, :cond_f

    array-length v4, v2

    const/16 v5, 0x4d8

    if-lt v4, v5, :cond_f

    if-eqz v3, :cond_f

    array-length v4, v3

    const/16 v5, 0x400

    if-ge v4, v5, :cond_0

    goto/16 :goto_7

    .line 228
    :cond_0
    const/16 v4, 0x80

    new-array v5, v4, [Z

    .line 229
    const/4 v7, 0x0

    :goto_0
    const/16 v8, 0xa

    if-ge v7, v8, :cond_c

    .line 230
    mul-int/lit8 v8, v7, 0x7c

    .line 231
    aget-byte v9, v2, v8

    const/4 v10, 0x1

    and-int/2addr v9, v10

    if-eqz v9, :cond_a

    add-int/lit8 v9, v8, 0x2

    aget-byte v9, v2, v9

    and-int/lit16 v9, v9, 0xff

    const/4 v11, 0x2

    if-ne v9, v11, :cond_a

    add-int/lit8 v9, v8, 0x1e

    .line 232
    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v9

    const/16 v11, 0x1a0

    if-eq v9, v11, :cond_1

    move-object/from16 v20, v5

    goto/16 :goto_4

    .line 233
    :cond_1
    add-int/lit8 v9, v8, 0x2e

    aget-byte v9, v2, v9

    and-int/lit8 v9, v9, 0x3f

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->adjustedPose([BI)I

    move-result v12

    .line 234
    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->shape([BI)I

    move-result v13

    .line 235
    if-lt v9, v10, :cond_9

    const/16 v14, 0x20

    if-gt v9, v14, :cond_9

    if-ltz v12, :cond_9

    mul-int/lit8 v14, v9, 0x4

    add-int/2addr v14, v12

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    array-length v15, v15

    if-gt v14, v15, :cond_9

    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->SIZES:[[I

    array-length v14, v14

    if-lt v13, v14, :cond_2

    .line 236
    move-object/from16 v20, v5

    goto/16 :goto_4

    .line 237
    :cond_2
    add-int/lit8 v14, v8, 0x4

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u32([BI)J

    move-result-wide v14

    const-wide/32 v16, 0xffffff

    and-long v14, v14, v16

    long-to-float v14, v14

    const/high16 v15, 0x43800000    # 256.0f

    div-float/2addr v14, v15

    .line 238
    add-int/lit8 v6, v8, 0x8

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u32([BI)J

    move-result-wide v18

    move-object/from16 v20, v5

    and-long v4, v18, v16

    long-to-float v4, v4

    div-float/2addr v4, v15

    .line 239
    move/from16 v5, p3

    invoke-direct {v0, v2, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->paletteBank([BII)I

    move-result v8

    .line 240
    const/4 v15, 0x0

    :goto_1
    if-ge v15, v9, :cond_b

    .line 241
    mul-int/lit8 v16, v15, 0x4

    add-int v16, v12, v16

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    add-int/lit8 v10, v16, 0x2

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v6

    .line 242
    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->tileIndex(II)I

    move-result v6

    .line 243
    sub-float v10, v14, p5

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    add-int/lit8 v21, v16, 0x1

    aget-byte v11, v11, v21

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->signed(B)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 244
    sub-float v11, v4, p6

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poses:[B

    aget-byte v2, v2, v16

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->signed(B)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 245
    const/4 v11, 0x0

    :goto_2
    const/16 v0, 0x80

    if-ge v11, v0, :cond_8

    .line 246
    mul-int/lit8 v0, v11, 0x8

    move/from16 v16, v4

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v4

    add-int/lit8 v5, v0, 0x2

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v5

    add-int/lit8 v0, v0, 0x4

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->u16([BI)I

    move-result v0

    .line 247
    and-int/lit16 v3, v4, 0x300

    if-nez v3, :cond_7

    and-int/lit16 v3, v0, 0x3ff

    if-ne v3, v6, :cond_7

    shr-int/lit8 v0, v0, 0xc

    if-ne v0, v8, :cond_7

    shr-int/lit8 v0, v4, 0xe

    and-int/lit8 v0, v0, 0x3

    if-eq v0, v13, :cond_3

    .line 248
    const/4 v0, 0x1

    goto :goto_3

    .line 249
    :cond_3
    and-int/lit16 v0, v5, 0x1ff

    and-int/lit16 v3, v4, 0xff

    .line 250
    const/16 v4, 0x100

    if-lt v0, v4, :cond_4

    add-int/lit16 v0, v0, -0x200

    .line 251
    :cond_4
    const/16 v4, 0xa0

    if-lt v3, v4, :cond_5

    add-int/lit16 v3, v3, -0x100

    .line 252
    :cond_5
    sub-int/2addr v0, v10

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v4, 0x8

    if-gt v0, v4, :cond_6

    sub-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v4, :cond_6

    .line 253
    const/4 v0, 0x1

    aput-boolean v0, v20, v11

    goto :goto_3

    .line 252
    :cond_6
    const/4 v0, 0x1

    goto :goto_3

    .line 247
    :cond_7
    const/4 v0, 0x1

    .line 245
    :goto_3
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v5, p3

    move-object/from16 v3, p4

    move/from16 v4, v16

    goto :goto_2

    .line 240
    :cond_8
    move/from16 v16, v4

    const/4 v0, 0x1

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, p2

    move/from16 v5, p3

    move-object/from16 v3, p4

    move v10, v0

    const/16 v11, 0x1a0

    move-object/from16 v0, p0

    goto/16 :goto_1

    .line 235
    :cond_9
    move-object/from16 v20, v5

    goto :goto_4

    .line 231
    :cond_a
    move-object/from16 v20, v5

    .line 229
    :cond_b
    :goto_4
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v5, v20

    const/16 v4, 0x80

    goto/16 :goto_0

    .line 257
    :cond_c
    move-object/from16 v20, v5

    const/4 v0, 0x0

    :goto_5
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    array-length v2, v2

    if-ge v0, v2, :cond_e

    .line 258
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objSlots:[I

    aget v2, v2, v0

    .line 259
    if-ltz v2, :cond_d

    aget-boolean v2, v20, v2

    if-eqz v2, :cond_d

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    const/4 v3, 0x0

    aput v3, v2, v0

    goto :goto_6

    :cond_d
    const/4 v3, 0x0

    .line 257
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 261
    :cond_e
    return-void

    .line 227
    :cond_f
    :goto_7
    return-void
.end method
