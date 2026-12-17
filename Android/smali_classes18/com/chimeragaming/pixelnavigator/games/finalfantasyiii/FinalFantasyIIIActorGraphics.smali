.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;
.super Ljava/lang/Object;
.source "FinalFantasyIIIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;
    }
.end annotation


# instance fields
.field final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field final characters:[B

.field final layouts:[B

.field final npcAnimation:[B

.field final npcGraphics:[B

.field final npcHalf:[B

.field final npcQuarter:[B

.field final vehicles:[B


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x80

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->cache:Ljava/util/LinkedHashMap;

    .line 22
    new-instance v0, Ljava/io/DataInputStream;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "games/final_fantasy_iii_nes/actors/actor-data.bin"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 23
    const/16 p1, 0x8

    :try_start_0
    new-array v1, p1, [B

    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 24
    new-array p1, p1, [B

    fill-array-data p1, :array_0

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    const/4 v1, 0x7

    if-ne p1, v1, :cond_1

    .line 25
    const/16 p1, 0x4000

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->characters:[B

    const/16 p1, 0xc00

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcHalf:[B

    const/16 p1, 0x1000

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcQuarter:[B

    .line 26
    const/16 p1, 0x200

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcGraphics:[B

    const/16 p1, 0x100

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcAnimation:[B

    const/16 p1, 0xee

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->layouts:[B

    const/16 p1, 0x2000

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->section(Ljava/io/DataInputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    .line 27
    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 28
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 29
    return-void

    .line 27
    :cond_0
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid sprite package length"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 24
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid sprite package"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1

    :array_0
    .array-data 1
        0x50t
        0x4et
        0x46t
        0x46t
        0x33t
        0x41t
        0x31t
        0x0t
    .end array-data
.end method

.method static section(Ljava/io/DataInputStream;I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, p1, :cond_0

    new-array p1, p1, [B

    invoke-virtual {p0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    return-object p1

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid sprite section"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static u([BI)I
    .locals 0

    .line 33
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method add(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;IILcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;",
            "II",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;",
            ")V"
        }
    .end annotation

    .line 69
    if-nez p2, :cond_0

    return-void

    .line 70
    :cond_0
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->image:Landroid/graphics/Bitmap;

    .line 71
    iget-boolean v1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->mask:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->world:Z

    if-nez v1, :cond_3

    .line 72
    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->pixels:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 73
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const/16 v5, 0x100

    if-ge v3, v5, :cond_2

    iget-object v5, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->behind:[Z

    aget-boolean v5, v5, v3

    if-eqz v5, :cond_1

    and-int/lit8 v5, v3, 0xf

    add-int/2addr v5, p3

    shr-int/lit8 v6, v3, 0x4

    add-int/2addr v6, p4

    invoke-virtual {p5, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->opaque(II)Z

    move-result v5

    if-eqz v5, :cond_1

    aput v2, v1, v3

    const/4 v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 74
    :cond_2
    if-eqz v4, :cond_3

    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 p5, 0x10

    invoke-static {v1, p5, p5, p2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 76
    :cond_3
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;

    invoke-direct {p2, v0, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;-><init>(Landroid/graphics/Bitmap;II)V

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    return-void
.end method

.method character(I)[B
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->characters:[B

    const/16 v1, 0x100

    mul-int/2addr p1, v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->slice([BII)[B

    move-result-object p1

    return-object p1
.end method

.method colors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)[I
    .locals 5

    .line 48
    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->palette:[B

    add-int/lit8 v4, v2, 0x10

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->color(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;",
            ">;"
        }
    .end annotation

    .line 79
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    if-eqz v8, :cond_16

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->field:Z

    if-nez v0, :cond_0

    goto/16 :goto_c

    .line 80
    :cond_0
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->world(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 81
    :cond_1
    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->colors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)[I

    move-result-object v9

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 84
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->actors:Ljava/util/List;

    .line 85
    const/4 v13, 0x0

    :goto_0
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x4

    const/16 v3, 0x40

    const/16 v14, 0x8

    const/4 v4, 0x1

    if-ge v13, v0, :cond_11

    .line 86
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->frame:I

    and-int/2addr v0, v4

    if-nez v0, :cond_2

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v4

    sub-int/2addr v0, v13

    goto :goto_1

    :cond_2
    move v0, v13

    .line 87
    :goto_1
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->movement:I

    const/16 v5, 0xf0

    and-int/lit16 v6, v0, 0xf0

    .line 88
    if-nez v6, :cond_3

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->subX:I

    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->subY:I

    or-int/2addr v0, v3

    shl-int/2addr v0, v4

    and-int/2addr v0, v14

    const/4 v3, 0x0

    goto :goto_4

    .line 89
    :cond_3
    const/16 v0, 0xc0

    if-eq v6, v0, :cond_8

    const/16 v0, 0xe0

    if-ne v6, v0, :cond_4

    goto :goto_3

    .line 90
    :cond_4
    and-int/lit16 v0, v6, 0xc0

    if-ne v0, v3, :cond_5

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->frame:I

    and-int/lit8 v3, v0, 0x8

    move/from16 v16, v3

    move v3, v0

    move/from16 v0, v16

    goto :goto_4

    .line 91
    :cond_5
    const/16 v0, 0xd0

    if-eq v6, v0, :cond_7

    if-ne v6, v5, :cond_6

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    const/4 v3, 0x0

    goto :goto_4

    :cond_7
    :goto_2
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->frame:I

    shl-int/2addr v0, v4

    and-int/lit8 v3, v0, 0x8

    move/from16 v16, v3

    move v3, v0

    move/from16 v0, v16

    goto :goto_4

    .line 89
    :cond_8
    :goto_3
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->frame:I

    shr-int/2addr v0, v4

    and-int/lit8 v3, v0, 0x8

    move/from16 v16, v3

    move v3, v0

    move/from16 v0, v16

    .line 92
    :goto_4
    iget v5, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->animation:I

    add-int/2addr v5, v0

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->palette:I

    add-int/2addr v5, v12

    .line 93
    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->movement:I

    const/16 v1, 0x50

    and-int/2addr v12, v1

    if-ne v12, v1, :cond_9

    and-int/lit8 v1, v3, 0x10

    if-eqz v1, :cond_9

    const/4 v1, -0x8

    goto :goto_5

    .line 94
    :cond_9
    const/4 v1, 0x0

    :goto_5
    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->interaction:I

    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_d

    .line 95
    const v0, 0xb41a

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->palette:I

    add-int/2addr v1, v0

    .line 96
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->direction:I

    if-ne v0, v4, :cond_a

    add-int/lit8 v1, v1, 0x10

    move v5, v1

    goto :goto_6

    .line 97
    :cond_a
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->direction:I

    if-ne v0, v2, :cond_b

    add-int/lit8 v1, v1, 0x30

    move v5, v1

    goto :goto_6

    .line 98
    :cond_b
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->direction:I

    if-ne v0, v14, :cond_c

    add-int/lit8 v1, v1, 0x20

    :cond_c
    move v5, v1

    .line 99
    :goto_6
    const/4 v4, 0x0

    const/4 v12, 0x0

    goto :goto_7

    .line 94
    :cond_d
    move v12, v0

    move v4, v1

    .line 101
    :goto_7
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcGraphics:[B

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_e

    const/16 v1, 0x100

    goto :goto_8

    :cond_e
    const/4 v1, 0x0

    :goto_8
    iget v2, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->graphicsId:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v0

    .line 102
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    iget v2, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->index:I

    mul-int/lit8 v2, v2, 0x10

    add-int/lit16 v2, v2, 0x1101

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v14

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npc(I)[B

    move-result-object v2

    invoke-virtual {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcLayout(I)[B

    move-result-object v3

    move-object/from16 v0, p0

    move v5, v14

    move v14, v6

    move-object v6, v9

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->sprite(Ljava/lang/String;[B[BII[I)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    move-result-object v2

    .line 106
    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->x:I

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->y:I

    add-int/lit8 v1, v1, -0x3

    .line 107
    if-eqz v12, :cond_10

    if-nez v14, :cond_10

    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->subY:I

    if-eqz v3, :cond_f

    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    :cond_f
    add-int/lit8 v1, v1, -0x1

    :goto_9
    move v3, v0

    move v4, v1

    goto :goto_a

    .line 108
    :cond_10
    move v3, v0

    move v4, v1

    :goto_a
    move-object/from16 v0, p0

    move-object v1, v10

    move-object/from16 v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->add(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;IILcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)V

    .line 85
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_0

    .line 110
    :cond_11
    move-object/from16 v11, p1

    invoke-virtual {v7, v10, v11, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->guest(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;[I)V

    .line 111
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->playerVisible:Z

    if-eqz v0, :cond_15

    .line 112
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v1, 0x35

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v12, 0x36

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v1

    or-int/2addr v0, v1

    and-int/lit8 v13, v0, 0x8

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->direction:I

    invoke-virtual {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->direction(I)I

    move-result v0

    add-int/2addr v0, v13

    .line 113
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v5, 0x2f

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v1

    and-int/2addr v1, v3

    if-eqz v1, :cond_12

    const/4 v0, 0x2

    filled-new-array {v4, v2, v0, v14}, [I

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->frame:I

    shr-int/lit8 v1, v1, 0x3

    and-int/lit8 v1, v1, 0x3

    aget v0, v0, v1

    invoke-virtual {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->direction(I)I

    move-result v0

    .line 114
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "p"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->job()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->job()I

    move-result v2

    invoke-virtual {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->character(I)[B

    move-result-object v2

    const v3, 0xdc2a

    add-int/2addr v0, v3

    invoke-virtual {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->layout(I)[B

    move-result-object v3

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v4, 0x43

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v5

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object v6, v9

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->sprite(Ljava/lang/String;[B[BII[I)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    move-result-object v2

    .line 115
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->x:I

    sub-int/2addr v0, v14

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->y:I

    add-int/lit8 v1, v1, -0xb

    .line 116
    if-eqz v13, :cond_14

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v3

    if-eqz v3, :cond_13

    add-int/lit8 v0, v0, -0x1

    goto :goto_b

    :cond_13
    add-int/lit8 v1, v1, -0x1

    :cond_14
    :goto_b
    move v3, v0

    move v4, v1

    .line 117
    move-object/from16 v0, p0

    move-object v1, v10

    move-object/from16 v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->add(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;IILcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)V

    .line 119
    :cond_15
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 79
    :cond_16
    :goto_c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method direction(I)I
    .locals 1

    .line 44
    if-ltz p1, :cond_0

    const/16 v0, 0x10

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->layouts:[B

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method guest(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;[I)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;",
            "[I)V"
        }
    .end annotation

    .line 122
    move-object v7, p0

    move-object/from16 v8, p3

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v1, 0xb

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v0

    if-eqz v0, :cond_b

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v2, 0x7e

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0xc0

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 123
    :cond_0
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v2, 0x102

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v1

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v3, 0x142

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v2

    and-int/2addr v1, v2

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v3, 0x182

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v2

    and-int/2addr v1, v2

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v3, 0x1c2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v2

    and-int/2addr v1, v2

    .line 124
    const/16 v2, 0x8

    const/4 v9, 0x4

    if-eq v0, v9, :cond_1

    and-int/lit8 v3, v1, 0x20

    if-eqz v3, :cond_1

    const/16 v1, 0x16

    goto :goto_0

    .line 125
    :cond_1
    if-eq v0, v9, :cond_2

    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    const/16 v1, 0x17

    goto :goto_0

    .line 127
    :cond_2
    add-int/lit8 v1, v0, -0x1

    const/4 v3, 0x3

    if-lt v1, v3, :cond_3

    add-int/lit8 v1, v1, -0x1

    :cond_3
    if-ltz v1, :cond_a

    if-lt v1, v2, :cond_4

    goto/16 :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x18

    .line 129
    :goto_0
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v10, 0x13

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v3

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v11, 0x14

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v12, v3, 0x8

    .line 130
    if-ne v0, v9, :cond_5

    const/16 v2, 0x30

    goto :goto_1

    :cond_5
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v3, 0xa7

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->direction(I)I

    move-result v2

    add-int/2addr v2, v12

    .line 131
    :goto_1
    if-ne v0, v9, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->shadow()[B

    move-result-object v3

    goto :goto_2

    :cond_6
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->character(I)[B

    move-result-object v3

    .line 132
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "g"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-ne v0, v9, :cond_7

    const-string v0, "shadow"

    goto :goto_3

    :cond_7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_3
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v0, 0xdc6a

    add-int/2addr v2, v0

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->layout(I)[B

    move-result-object v4

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v2, 0xa8

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v5

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, v3

    move-object v3, v4

    move v4, v6

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->sprite(Ljava/lang/String;[B[BII[I)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    move-result-object v2

    .line 133
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v1, 0xac

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v3, 0xad

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v3

    add-int/2addr v1, v3

    sub-int/2addr v1, v9

    .line 134
    if-eqz v12, :cond_9

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v3

    if-eqz v3, :cond_8

    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    :cond_8
    add-int/lit8 v0, v0, -0x1

    :cond_9
    :goto_4
    move v3, v0

    move v4, v1

    .line 135
    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->add(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;IILcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)V

    .line 136
    return-void

    .line 127
    :cond_a
    :goto_5
    return-void

    .line 122
    :cond_b
    :goto_6
    return-void
.end method

.method layout(I)[B
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->layouts:[B

    const v1, 0xdc1a

    sub-int/2addr p1, v1

    const/16 v1, 0x8

    invoke-virtual {p0, v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->slice([BII)[B

    move-result-object p1

    return-object p1
.end method

.method npc(I)[B
    .locals 5

    .line 37
    const/16 v0, 0x40

    if-ge p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->character(I)[B

    move-result-object p1

    return-object p1

    .line 39
    :cond_0
    const/16 v1, 0x58

    if-ge p1, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcHalf:[B

    sub-int/2addr p1, v0

    const/16 v0, 0x80

    mul-int/2addr p1, v0

    goto :goto_0

    .line 40
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcQuarter:[B

    sub-int/2addr p1, v1

    mul-int/2addr p1, v0

    move-object v1, v2

    .line 41
    :goto_0
    invoke-virtual {p0, v1, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->slice([BII)[B

    move-result-object p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 42
    :cond_2
    const/16 v1, 0x100

    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_3

    rem-int v4, v3, v0

    aget-byte v4, p1, v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v2
.end method

.method npcLayout(I)[B
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcAnimation:[B

    const v1, 0xb41a

    sub-int/2addr p1, v1

    const/16 v1, 0x8

    invoke-virtual {p0, v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->slice([BII)[B

    move-result-object p1

    return-object p1
.end method

.method shadow()[B
    .locals 4

    .line 140
    const/16 v0, 0x100

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->npcQuarter:[B

    const/16 v2, 0x780

    const/16 v3, 0x20

    invoke-virtual {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->slice([BII)[B

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v3, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-object v0
.end method

.method slice([BII)[B
    .locals 1

    .line 34
    if-ltz p2, :cond_1

    add-int/2addr p3, p2

    array-length v0, p1

    if-le p3, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method sprite(Ljava/lang/String;[B[BII[I)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;
    .locals 23

    .line 51
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    if-eqz v1, :cond_d

    if-nez v2, :cond_0

    goto/16 :goto_7

    .line 52
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, p1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->hashCode([B)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static/range {p6 .. p6}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    if-eqz v6, :cond_1

    return-object v6

    .line 53
    :cond_1
    const/16 v6, 0x100

    new-array v7, v6, [I

    new-array v6, v6, [Z

    .line 54
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    const/4 v11, 0x4

    const/16 v12, 0x10

    if-ge v9, v11, :cond_c

    .line 55
    mul-int/lit8 v13, v9, 0x2

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v14

    add-int/2addr v14, v3

    and-int/lit8 v14, v14, 0xf

    const/4 v15, 0x1

    add-int/2addr v13, v15

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v13

    .line 56
    and-int/lit8 v16, v9, 0x1

    if-eqz v16, :cond_2

    move/from16 v17, v15

    goto :goto_1

    :cond_2
    const/16 v17, 0x0

    .line 57
    :goto_1
    if-eqz v17, :cond_3

    and-int/lit8 v18, v4, 0x24

    if-nez v18, :cond_4

    :cond_3
    if-nez v17, :cond_5

    and-int/lit8 v17, v4, 0x14

    if-eqz v17, :cond_5

    :cond_4
    xor-int/lit8 v13, v13, 0x20

    .line 58
    :cond_5
    shr-int/lit8 v17, v9, 0x1

    const/16 v8, 0x8

    mul-int/lit8 v17, v17, 0x8

    mul-int/lit8 v16, v16, 0x8

    .line 59
    const/4 v11, 0x0

    :goto_2
    if-ge v11, v8, :cond_b

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v8, :cond_a

    .line 60
    and-int/lit8 v20, v13, 0x40

    if-eqz v20, :cond_6

    rsub-int/lit8 v20, v15, 0x7

    goto :goto_4

    :cond_6
    move/from16 v20, v15

    :goto_4
    and-int/lit16 v8, v13, 0x80

    if-eqz v8, :cond_7

    rsub-int/lit8 v8, v11, 0x7

    goto :goto_5

    :cond_7
    move v8, v11

    :goto_5
    mul-int/lit8 v22, v14, 0x10

    add-int v8, v22, v8

    .line 61
    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v22

    rsub-int/lit8 v20, v20, 0x7

    shr-int v22, v22, v20

    const/16 v19, 0x1

    and-int/lit8 v22, v22, 0x1

    const/16 v21, 0x8

    add-int/lit8 v8, v8, 0x8

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v8

    shr-int v8, v8, v20

    and-int/lit8 v8, v8, 0x1

    shl-int/lit8 v8, v8, 0x1

    or-int v8, v22, v8

    .line 62
    if-nez v8, :cond_8

    const/4 v8, 0x1

    const/16 v18, 0x4

    goto :goto_6

    :cond_8
    add-int v20, v16, v11

    mul-int/lit8 v20, v20, 0x10

    add-int v20, v20, v17

    add-int v20, v20, v15

    and-int/lit8 v22, v13, 0x3

    const/16 v18, 0x4

    mul-int/lit8 v22, v22, 0x4

    add-int v22, v22, v8

    aget v8, p6, v22

    aput v8, v7, v20

    .line 63
    and-int/lit8 v8, v13, 0x20

    if-eqz v8, :cond_9

    const/4 v8, 0x1

    aput-boolean v8, v6, v20

    move v10, v8

    goto :goto_6

    :cond_9
    const/4 v8, 0x1

    .line 59
    :goto_6
    add-int/lit8 v15, v15, 0x1

    move/from16 v8, v21

    goto :goto_3

    :cond_a
    move/from16 v21, v8

    const/4 v8, 0x1

    const/16 v18, 0x4

    add-int/lit8 v11, v11, 0x1

    move v15, v8

    move/from16 v8, v21

    goto :goto_2

    .line 54
    :cond_b
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 66
    :cond_c
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v12, v12, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v1, v2, v7, v6, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;-><init>(Landroid/graphics/Bitmap;[I[ZZ)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v5, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 51
    :cond_d
    :goto_7
    const/4 v1, 0x0

    return-object v1
.end method

.method world(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;",
            ">;"
        }
    .end annotation

    .line 143
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->colors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)[I

    move-result-object v2

    const/16 v3, 0x1000

    new-array v3, v3, [B

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->job()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->character(I)[B

    move-result-object v4

    .line 144
    const/16 v5, 0x100

    const/4 v6, 0x0

    if-eqz v4, :cond_0

    invoke-static {v4, v6, v3, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 145
    :cond_0
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v7, 0xb

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v4

    add-int/lit8 v7, v4, -0x1

    const/4 v8, 0x3

    if-lt v7, v8, :cond_1

    add-int/lit8 v7, v7, -0x1

    .line 146
    :cond_1
    const/4 v9, 0x4

    if-ne v4, v9, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->shadow()[B

    move-result-object v4

    goto :goto_0

    :cond_2
    if-ltz v7, :cond_3

    add-int/lit8 v7, v7, 0x18

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->character(I)[B

    move-result-object v4

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    .line 147
    :goto_0
    if-eqz v4, :cond_4

    invoke-static {v4, v6, v3, v5, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 148
    :cond_4
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v7, 0x600

    const/16 v10, 0x800

    const/16 v11, 0x200

    invoke-static {v4, v10, v3, v11, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 150
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v7, 0x20

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v4

    const/16 v12, 0x40

    and-int/2addr v4, v12

    const/16 v13, 0x180

    const/16 v14, 0x680

    if-eqz v4, :cond_5

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v15, 0xe00

    invoke-static {v4, v15, v3, v14, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 151
    :cond_5
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v4

    const/4 v15, 0x1

    and-int/2addr v4, v15

    if-eqz v4, :cond_6

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v6, 0xf80

    invoke-static {v4, v6, v3, v14, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 152
    :cond_6
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v6, 0x700

    invoke-static {v4, v6, v3, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 153
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v6, 0x1e80

    const/16 v10, 0x900

    const/16 v13, 0x80

    invoke-static {v4, v6, v3, v10, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 154
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v6, 0x1900

    const/16 v10, 0x980

    invoke-static {v4, v6, v3, v10, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 155
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v6, 0xc00

    const/16 v10, 0x400

    const/16 v13, 0x1a80

    invoke-static {v4, v13, v3, v6, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 156
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/16 v6, 0xa00

    const/4 v10, 0x2

    if-lt v4, v10, :cond_7

    .line 157
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v7, 0x1980

    invoke-static {v4, v7, v3, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    const/16 v6, 0x1f00

    const/16 v7, 0xb00

    invoke-static {v4, v6, v3, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    .line 159
    :cond_7
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0xc

    if-nez v4, :cond_8

    const/16 v4, 0x1500

    goto :goto_1

    :cond_8
    const/16 v4, 0x1700

    :goto_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->vehicles:[B

    invoke-static {v5, v4, v3, v6, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 161
    :goto_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 162
    const/16 v5, 0x3f

    :goto_3
    if-ltz v5, :cond_16

    .line 163
    mul-int/lit8 v6, v5, 0x4

    add-int/2addr v6, v11

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v7

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    add-int/lit8 v13, v6, 0x1

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v10

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    add-int/lit8 v14, v6, 0x2

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v13

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    add-int/2addr v6, v8

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v6

    .line 164
    const/16 v14, 0xef

    if-lt v7, v14, :cond_9

    move-object/from16 v11, p1

    move/from16 v16, v9

    const/4 v13, 0x0

    goto/16 :goto_d

    .line 165
    :cond_9
    mul-int/lit8 v14, v10, 0x10

    const/16 v8, 0x10

    invoke-virtual {v0, v3, v14, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->slice([BII)[B

    move-result-object v8

    if-nez v8, :cond_a

    move-object/from16 v11, p1

    move/from16 v16, v9

    const/4 v13, 0x0

    goto/16 :goto_d

    .line 166
    :cond_a
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "w"

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {v8}, Ljava/util/Arrays;->hashCode([B)I

    move-result v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 167
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v11, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    .line 168
    const/16 v14, 0x8

    if-nez v11, :cond_10

    .line 169
    new-array v11, v12, [I

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v14, :cond_f

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v14, :cond_e

    .line 170
    and-int/lit8 v17, v13, 0x40

    if-eqz v17, :cond_b

    rsub-int/lit8 v17, v9, 0x7

    goto :goto_6

    :cond_b
    move/from16 v17, v9

    :goto_6
    and-int/lit16 v14, v13, 0x80

    if-eqz v14, :cond_c

    rsub-int/lit8 v14, v12, 0x7

    goto :goto_7

    :cond_c
    move v14, v12

    .line 171
    :goto_7
    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v19

    rsub-int/lit8 v17, v17, 0x7

    shr-int v19, v19, v17

    and-int/lit8 v19, v19, 0x1

    const/16 v18, 0x8

    add-int/lit8 v14, v14, 0x8

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->u([BI)I

    move-result v14

    shr-int v14, v14, v17

    and-int/2addr v14, v15

    shl-int/2addr v14, v15

    or-int v14, v19, v14

    .line 172
    if-eqz v14, :cond_d

    mul-int/lit8 v17, v12, 0x8

    add-int v17, v17, v9

    and-int/lit8 v19, v13, 0x3

    const/16 v16, 0x4

    mul-int/lit8 v19, v19, 0x4

    add-int v19, v19, v14

    aget v14, v2, v19

    aput v14, v11, v17

    goto :goto_8

    :cond_d
    const/16 v16, 0x4

    .line 169
    :goto_8
    add-int/lit8 v9, v9, 0x1

    const/16 v14, 0x8

    goto :goto_5

    :cond_e
    const/16 v16, 0x4

    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v16

    const/16 v14, 0x8

    goto :goto_4

    .line 174
    :cond_f
    move/from16 v16, v9

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v12, 0x8

    invoke-static {v11, v12, v12, v9}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    const/16 v12, 0x40

    new-array v14, v12, [Z

    const/4 v12, 0x0

    invoke-direct {v8, v9, v11, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;-><init>(Landroid/graphics/Bitmap;[I[ZZ)V

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v9, v10, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v11, v8

    goto :goto_9

    .line 168
    :cond_10
    move/from16 v16, v9

    .line 176
    :goto_9
    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->cameraX:I

    add-int/2addr v8, v6

    and-int/lit16 v6, v8, 0xfff

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->cameraY:I

    add-int/2addr v8, v7

    add-int/2addr v8, v15

    and-int/lit16 v7, v8, 0xfff

    .line 177
    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->image:Landroid/graphics/Bitmap;

    .line 178
    and-int/lit8 v9, v13, 0x20

    if-eqz v9, :cond_14

    .line 179
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->pixels:[I

    invoke-virtual {v9}, [I->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    .line 180
    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_a
    const/16 v11, 0x40

    if-ge v12, v11, :cond_13

    aget v13, v9, v12

    if-eqz v13, :cond_11

    and-int/lit8 v13, v12, 0x7

    add-int/2addr v13, v6

    shr-int/lit8 v14, v12, 0x3

    add-int/2addr v14, v7

    move-object/from16 v11, p1

    invoke-virtual {v11, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->opaque(II)Z

    move-result v13

    if-eqz v13, :cond_12

    const/4 v13, 0x0

    aput v13, v9, v12

    move v10, v15

    goto :goto_b

    :cond_11
    move-object/from16 v11, p1

    :cond_12
    const/4 v13, 0x0

    :goto_b
    add-int/lit8 v12, v12, 0x1

    goto :goto_a

    .line 181
    :cond_13
    move-object/from16 v11, p1

    const/4 v13, 0x0

    if-eqz v10, :cond_15

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v10, 0x8

    invoke-static {v9, v10, v10, v8}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    goto :goto_c

    .line 178
    :cond_14
    move-object/from16 v11, p1

    const/4 v13, 0x0

    .line 183
    :cond_15
    :goto_c
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;

    invoke-direct {v9, v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;-><init>(Landroid/graphics/Bitmap;II)V

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :goto_d
    add-int/lit8 v5, v5, -0x1

    move/from16 v9, v16

    const/4 v8, 0x3

    const/16 v11, 0x200

    const/16 v12, 0x40

    goto/16 :goto_3

    .line 185
    :cond_16
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
