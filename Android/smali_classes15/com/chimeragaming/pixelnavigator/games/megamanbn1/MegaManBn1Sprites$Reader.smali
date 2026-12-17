.class final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;
.super Ljava/lang/Object;
.source "MegaManBn1Sprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reader"
.end annotation


# instance fields
.field actors:[B

.field attacks:[B

.field bn5CubeImage:Landroid/graphics/Bitmap;

.field camera:[B

.field cubeImage:Landroid/graphics/Bitmap;

.field cubePositions:[B

.field effects:[B

.field hero:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

.field final images:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

.field mapId:I

.field npcs:[B

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field projectedX:I

.field projectedY:I

.field final ram:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field final ramPages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final rom:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->pair:Ljava/lang/reflect/Constructor;

    .line 279
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader$1;

    const/16 v1, 0x40

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->rom:Ljava/util/Map;

    .line 283
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    .line 285
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader$2;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->images:Ljava/util/Map;

    .line 291
    return-void
.end method

.method private addScreenGroup(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 564
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 565
    :cond_0
    nop

    .line 566
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0xf0

    const/16 v6, 0xa0

    move v7, v4

    move v8, v7

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    .line 567
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 568
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v10, v11

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v10, v9

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 569
    goto :goto_0

    .line 570
    :cond_1
    if-le v7, v5, :cond_4

    if-le v8, v6, :cond_4

    sub-int/2addr v7, v5

    const/16 v3, 0x80

    if-gt v7, v3, :cond_4

    sub-int v9, v8, v6

    if-le v9, v3, :cond_2

    goto :goto_2

    .line 571
    :cond_2
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 572
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    :goto_1
    if-ltz v7, :cond_3

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v3, v9, v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$500(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v7, v7, -0x1

    goto :goto_1

    .line 573
    :cond_3
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    add-int/lit8 v11, v1, 0x64

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    add-int/2addr v1, v5

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v12, v1, v4

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    add-int/2addr v1, v8

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v13, v1, v0

    sub-int v15, v6, v8

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v14, 0x0

    move-object v10, v7

    move-object/from16 v16, v3

    invoke-direct/range {v10 .. v18}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    move-object/from16 v0, p4

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 575
    return-void

    .line 570
    :cond_4
    :goto_2
    return-void
.end method

.method private attached(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;IIII)Z
    .locals 4

    .line 580
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    const/4 v3, 0x0

    if-eq v0, v2, :cond_0

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    add-int/2addr p2, v1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    if-ne p2, v0, :cond_1

    .line 581
    :cond_0
    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    if-ne p2, p3, :cond_1

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    if-lt p2, p4, :cond_1

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    add-int/lit16 p4, p4, 0x80

    if-ge p2, p4, :cond_1

    invoke-direct {p0, p1, p5, p6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->near(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;II)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    .line 580
    :goto_0
    return v1
.end method

.method private bn5SpritePointer(J)Z
    .locals 2

    .line 442
    const-wide/32 v0, 0x2000000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x2040000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    :cond_0
    const-wide/32 v0, 0x8000000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_2

    const-wide/32 v0, 0x8800000

    cmp-long p1, p1, v0

    if-gez p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private claimScreenParts([BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;Ljava/util/Set;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 553
    mul-int v0, p2, p3

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 554
    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_5

    .line 555
    mul-int v1, v0, p3

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p1, v2

    const/16 v3, 0xf0

    and-int/2addr v2, v3

    .line 556
    aget-byte v4, p1, v1

    and-int/lit8 v4, v4, 0xb

    const/4 v5, 0x3

    if-ne v4, v5, :cond_4

    const/16 v4, 0x40

    if-lt v2, v4, :cond_4

    add-int/lit8 v4, v2, 0x30

    if-le v4, p3, :cond_1

    goto :goto_2

    .line 557
    :cond_1
    add-int/2addr v1, v2

    add-int/lit8 v2, v1, 0x30

    invoke-static {p1, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 558
    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v4

    int-to-short v4, v4

    const/16 v5, 0xf

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x14

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v1

    shr-int/2addr v1, v2

    .line 559
    if-ltz v4, :cond_4

    if-ge v4, v3, :cond_4

    const/16 v2, 0xa0

    if-lt v5, v2, :cond_2

    goto :goto_2

    .line 560
    :cond_2
    iget-object v2, p4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    if-ne v6, v1, :cond_3

    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->near(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;II)Z

    move-result v6

    if-eqz v6, :cond_3

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 554
    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 562
    :cond_5
    return-void
.end method

.method private extraKey(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)J
    .locals 6

    .line 549
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    int-to-float v0, v0

    const/high16 v1, 0x41000000    # 8.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v2, v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    int-to-float p1, p1

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v0, p1

    .line 550
    const/16 p1, 0x20

    shl-long/2addr v2, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    xor-long/2addr v0, v2

    return-wide v0
.end method

.method private near(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;II)Z
    .locals 2

    .line 577
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    add-int/lit8 v1, p2, -0x40

    if-lt v0, v1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    add-int/lit8 p2, p2, 0x40

    if-ge v0, p2, :cond_0

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    add-int/lit8 v0, p3, -0x50

    if-lt p2, v0, :cond_0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    add-int/lit8 p3, p3, 0x20

    if-ge p1, p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private securityCube(Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;",
            ">;)Z"
        }
    .end annotation

    .line 536
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 537
    :cond_0
    nop

    .line 538
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v1, 0x400

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    .line 539
    :cond_1
    const/16 v0, 0x17

    new-array v3, v0, [I

    .line 540
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    .line 541
    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    sub-int/2addr v4, v1

    .line 542
    if-ltz v4, :cond_3

    if-lt v4, v0, :cond_2

    goto :goto_2

    .line 543
    :cond_2
    aget v6, v3, v4

    add-int/2addr v6, v5

    aput v6, v3, v4

    .line 544
    goto :goto_1

    .line 542
    :cond_3
    :goto_2
    return v2

    .line 545
    :cond_4
    aget p1, v3, v2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    const/16 p1, 0x8

    aget p1, v3, p1

    if-ne p1, v0, :cond_5

    const/16 p1, 0xc

    aget p1, v3, p1

    if-ne p1, v0, :cond_5

    const/16 p1, 0x14

    aget p1, v3, p1

    if-ne p1, v0, :cond_5

    const/16 p1, 0x16

    aget p1, v3, p1

    if-ne p1, v0, :cond_5

    move v2, v5

    :cond_5
    return v2
.end method


# virtual methods
.method batch(Ljava/lang/Object;[J[I)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[J[I)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 293
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->pair:Ljava/lang/reflect/Constructor;

    aget-wide v3, p2, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aget v4, p3, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 294
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-class p3, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {p3, v1}, [Ljava/lang/Class;

    move-result-object p3

    const-string v1, "readBatch"

    invoke-virtual {p2, v1, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    const-wide/16 v1, 0xb4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    filled-new-array {v0, p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method bytes(Ljava/lang/Object;JI)[B
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 297
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    const-wide/32 v3, 0x2000000

    cmp-long v3, p2, v3

    const/4 v4, 0x1

    const-wide/16 v5, -0x1000

    const/4 v7, 0x0

    const/16 v8, 0x1000

    if-ltz v3, :cond_3

    int-to-long v9, v2

    add-long v9, p2, v9

    const-wide/32 v11, 0x2040000

    cmp-long v3, v9, v11

    if-gtz v3, :cond_3

    .line 298
    new-array v3, v2, [B

    .line 299
    move v9, v7

    :goto_0
    if-ge v9, v2, :cond_2

    .line 300
    int-to-long v10, v9

    add-long v10, p2, v10

    and-long v12, v10, v5

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    .line 301
    if-nez v14, :cond_1

    new-array v14, v4, [J

    aput-wide v12, v14, v7

    filled-new-array {v8}, [I

    move-result-object v15

    invoke-virtual {v0, v1, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v14

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v15

    if-eqz v15, :cond_0

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v15, v8, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Missing RAM sprite data"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 302
    :cond_1
    :goto_1
    sub-long/2addr v10, v12

    long-to-int v8, v10

    sub-int v10, v2, v9

    rsub-int v11, v8, 0x1000

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v14, v8, v3, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v10

    .line 303
    const/16 v8, 0x1000

    goto :goto_0

    :cond_2
    return-object v3

    .line 305
    :cond_3
    const-wide/32 v8, 0x8000000

    cmp-long v3, p2, v8

    if-ltz v3, :cond_7

    int-to-long v8, v2

    add-long v8, p2, v8

    const-wide/32 v10, 0x8800000

    cmp-long v3, v8, v10

    if-gtz v3, :cond_7

    .line 306
    new-array v3, v2, [B

    .line 307
    move v8, v7

    :goto_2
    if-ge v8, v2, :cond_6

    .line 308
    int-to-long v9, v8

    add-long v9, p2, v9

    and-long v11, v9, v5

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->rom:Ljava/util/Map;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    .line 309
    if-nez v13, :cond_5

    new-array v13, v4, [J

    aput-wide v11, v13, v7

    const/16 v14, 0x1000

    filled-new-array {v14}, [I

    move-result-object v15

    invoke-virtual {v0, v1, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v13

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v13, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v15

    if-eqz v15, :cond_4

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->rom:Ljava/util/Map;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v15, v4, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Missing sprite page"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    const/16 v14, 0x1000

    .line 310
    :goto_3
    sub-long/2addr v9, v11

    long-to-int v4, v9

    sub-int v9, v2, v8

    rsub-int v10, v4, 0x1000

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v13, v4, v3, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v8, v9

    .line 311
    const/4 v4, 0x1

    goto :goto_2

    :cond_6
    return-object v3

    .line 305
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid sprite pointer"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method capture(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 583
    const-wide/32 v0, 0x2006470

    invoke-virtual {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;J)V

    return-void
.end method

.method capture(Ljava/lang/Object;J)V
    .locals 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 585
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 586
    const/4 v2, 0x3

    new-array v3, v2, [J

    const/4 v4, 0x0

    aput-wide p2, v3, v4

    const/4 v5, 0x1

    const-wide/32 v6, 0x7000000

    aput-wide v6, v3, v5

    const/4 v8, 0x2

    const-wide/32 v9, 0x5000200

    aput-wide v9, v3, v8

    const/16 v11, 0x30

    const/16 v12, 0x400

    const/16 v13, 0x200

    filled-new-array {v11, v12, v13}, [I

    move-result-object v14

    invoke-virtual {v0, v1, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v3

    .line 587
    invoke-static/range {p2 .. p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 588
    invoke-static {v14, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v7

    if-eqz v7, :cond_22

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v7

    if-eqz v7, :cond_22

    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v7

    if-nez v7, :cond_0

    move-object v4, v0

    goto/16 :goto_12

    .line 589
    :cond_0
    const/16 v7, 0xc

    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v9

    int-to-short v9, v9

    const/16 v10, 0xf

    aget-byte v10, v14, v10

    const/16 v11, 0xff

    and-int/2addr v10, v11

    .line 590
    if-ltz v9, :cond_21

    const/16 v12, 0xf0

    if-ge v9, v12, :cond_21

    const/16 v13, 0xa0

    if-lt v10, v13, :cond_1

    move-object v4, v0

    goto/16 :goto_11

    .line 591
    :cond_1
    const/16 v15, 0x18

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v15

    const/16 v8, 0x1c

    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v18

    const/16 v8, 0x20

    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v12

    .line 592
    const-wide/16 v20, 0xc

    move-object/from16 v23, v3

    add-long v2, v18, v20

    const/4 v7, 0x4

    invoke-virtual {v0, v1, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v2

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v2

    add-long/2addr v15, v2

    .line 593
    invoke-virtual {v0, v1, v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v2

    aget-byte v2, v2, v4

    and-int/2addr v2, v11

    .line 594
    mul-int/2addr v2, v7

    int-to-long v2, v2

    add-long/2addr v2, v15

    invoke-virtual {v0, v1, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v2

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v2

    add-long/2addr v2, v15

    .line 595
    const/16 v12, 0xa5

    invoke-virtual {v0, v1, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v2

    .line 596
    const/16 v3, 0x28

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v12

    const/16 v3, 0x2c

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v4

    not-long v3, v4

    and-long/2addr v3, v12

    long-to-int v3, v3

    const/16 v4, 0x8

    invoke-static {v14, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v4

    const/16 v5, 0x14

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v5

    .line 597
    const/16 v12, 0x13

    aget-byte v13, v14, v12

    and-int/lit8 v13, v13, 0x10

    if-eqz v13, :cond_2

    const/4 v13, 0x1

    goto :goto_0

    :cond_2
    const/4 v13, 0x0

    :goto_0
    aget-byte v12, v14, v12

    and-int/2addr v12, v8

    if-eqz v12, :cond_3

    const/4 v12, 0x1

    goto :goto_1

    :cond_3
    const/4 v12, 0x0

    .line 598
    :goto_1
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 599
    const/4 v15, 0x0

    :goto_2
    const/16 v11, 0x80

    if-ge v15, v11, :cond_c

    .line 600
    mul-int/lit8 v11, v15, 0x8

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v8

    add-int/lit8 v0, v11, 0x2

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v0

    add-int/2addr v11, v7

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v11

    shr-int/lit8 v7, v8, 0xe

    shr-int/lit8 v24, v0, 0xe

    .line 601
    move-object/from16 v34, v6

    const/4 v6, 0x3

    if-ge v7, v6, :cond_a

    and-int/lit16 v6, v8, 0x300

    if-nez v6, :cond_a

    and-int/lit16 v6, v8, 0x2000

    if-nez v6, :cond_a

    and-int/lit16 v6, v11, 0x3ff

    if-nez v6, :cond_4

    move/from16 v35, v5

    goto :goto_5

    .line 602
    :cond_4
    and-int/lit16 v1, v0, 0x1ff

    and-int/lit16 v8, v8, 0xff

    move/from16 v35, v5

    const/16 v5, 0x100

    if-lt v1, v5, :cond_5

    add-int/lit16 v1, v1, -0x200

    :cond_5
    const/16 v5, 0xa0

    if-lt v8, v5, :cond_6

    add-int/lit16 v8, v8, -0x100

    .line 603
    :cond_6
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$300()[[I

    move-result-object v5

    aget-object v5, v5, v7

    aget v28, v5, v24

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$400()[[I

    move-result-object v5

    aget-object v5, v5, v7

    aget v29, v5, v24

    add-int v5, v1, v28

    if-lez v5, :cond_b

    const/16 v5, 0xf0

    if-ge v1, v5, :cond_b

    add-int v5, v8, v29

    if-lez v5, :cond_b

    const/16 v5, 0xa0

    if-lt v8, v5, :cond_7

    goto :goto_5

    .line 604
    :cond_7
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    shr-int/lit8 v31, v11, 0xc

    and-int/lit16 v7, v0, 0x1000

    if-eqz v7, :cond_8

    const/16 v32, 0x1

    goto :goto_3

    :cond_8
    const/16 v32, 0x0

    :goto_3
    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_9

    const/16 v33, 0x1

    goto :goto_4

    :cond_9
    const/16 v33, 0x0

    :goto_4
    move-object/from16 v24, v5

    move/from16 v25, v15

    move/from16 v26, v1

    move/from16 v27, v8

    move/from16 v30, v6

    invoke-direct/range {v24 .. v33}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;-><init>(IIIIIIIZZ)V

    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 601
    :cond_a
    move/from16 v35, v5

    .line 599
    :cond_b
    :goto_5
    add-int/lit8 v15, v15, 0x1

    const/4 v7, 0x4

    const/16 v8, 0x20

    const/16 v11, 0xff

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, v34

    move/from16 v5, v35

    goto/16 :goto_2

    .line 606
    :cond_c
    move/from16 v35, v5

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 607
    nop

    .line 608
    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_6
    const/16 v6, 0x20

    if-ge v1, v6, :cond_18

    mul-int/lit8 v6, v1, 0x5

    aget-byte v7, v2, v6

    const/16 v8, 0xff

    and-int/2addr v7, v8

    if-eq v7, v8, :cond_18

    .line 609
    aget-byte v7, v2, v6

    and-int/2addr v7, v8

    .line 610
    const/high16 v15, -0x80000000

    ushr-int/2addr v15, v1

    and-int/2addr v15, v3

    if-nez v15, :cond_d

    move-object/from16 v22, v2

    move/from16 v24, v3

    move/from16 v27, v4

    move/from16 v28, v12

    goto/16 :goto_b

    .line 611
    :cond_d
    add-int/lit8 v15, v6, 0x4

    aget-byte v15, v2, v15

    const/4 v8, 0x3

    and-int/2addr v15, v8

    add-int/lit8 v22, v6, 0x3

    aget-byte v24, v2, v22

    and-int/lit8 v24, v24, 0x3

    if-lt v15, v8, :cond_e

    move-object/from16 v22, v2

    move/from16 v24, v3

    move/from16 v27, v4

    move/from16 v28, v12

    goto/16 :goto_b

    .line 612
    :cond_e
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$300()[[I

    move-result-object v25

    aget-object v25, v25, v15

    aget v8, v25, v24

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$400()[[I

    move-result-object v25

    aget-object v15, v25, v15

    aget v15, v15, v24

    .line 613
    add-int/lit8 v24, v6, 0x1

    aget-byte v11, v2, v24

    add-int/lit8 v6, v6, 0x2

    aget-byte v6, v2, v6

    if-eqz v13, :cond_f

    neg-int v11, v11

    sub-int/2addr v11, v8

    :cond_f
    if-eqz v12, :cond_10

    neg-int v6, v6

    sub-int/2addr v6, v15

    .line 614
    :cond_10
    add-int/2addr v11, v9

    add-int v24, v11, v8

    if-lez v24, :cond_17

    move/from16 v24, v3

    const/16 v3, 0xf0

    if-ge v11, v3, :cond_16

    add-int/2addr v6, v10

    add-int v27, v6, v15

    if-lez v27, :cond_16

    const/16 v3, 0xa0

    if-lt v6, v3, :cond_11

    move-object/from16 v22, v2

    move/from16 v27, v4

    move/from16 v28, v12

    goto/16 :goto_b

    .line 615
    :cond_11
    add-int/lit8 v5, v5, 0x1

    .line 616
    add-int/2addr v7, v4

    move/from16 v27, v4

    move/from16 v3, v35

    and-int/lit16 v4, v3, 0x3ff

    or-int/2addr v4, v7

    move/from16 v18, v5

    const/16 v7, 0xc

    shr-int/lit8 v5, v3, 0xc

    .line 617
    aget-byte v28, v2, v22

    and-int/lit8 v28, v28, 0x40

    if-eqz v28, :cond_12

    const/16 v28, 0x1

    goto :goto_7

    :cond_12
    const/16 v28, 0x0

    :goto_7
    xor-int v7, v28, v13

    move/from16 v35, v3

    aget-byte v3, v2, v22

    move-object/from16 v22, v2

    const/16 v2, 0x80

    and-int/2addr v3, v2

    if-eqz v3, :cond_13

    const/4 v3, 0x1

    goto :goto_8

    :cond_13
    const/4 v3, 0x0

    :goto_8
    xor-int/2addr v3, v12

    .line 618
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :goto_9
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-eqz v28, :cond_15

    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    move-object/from16 v2, v28

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    move/from16 v28, v12

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    if-ne v12, v4, :cond_14

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    if-ne v12, v5, :cond_14

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    if-ne v12, v8, :cond_14

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    if-ne v12, v15, :cond_14

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    if-ne v12, v11, :cond_14

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    if-ne v12, v6, :cond_14

    iget-boolean v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->flipX:Z

    if-ne v12, v7, :cond_14

    iget-boolean v12, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->flipY:Z

    if-ne v12, v3, :cond_14

    .line 619
    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 618
    :cond_14
    move/from16 v12, v28

    const/16 v2, 0x80

    goto :goto_9

    :cond_15
    move/from16 v28, v12

    move/from16 v5, v18

    goto :goto_b

    .line 614
    :cond_16
    move-object/from16 v22, v2

    goto :goto_a

    :cond_17
    move-object/from16 v22, v2

    move/from16 v24, v3

    :goto_a
    move/from16 v27, v4

    move/from16 v28, v12

    .line 608
    :goto_b
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, v22

    move/from16 v3, v24

    move/from16 v4, v27

    move/from16 v12, v28

    const/16 v11, 0x80

    goto/16 :goto_6

    .line 621
    :cond_18
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_20

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-eq v1, v5, :cond_19

    move-object/from16 v4, p0

    goto/16 :goto_10

    .line 622
    :cond_19
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const v2, 0x8000

    const/4 v3, 0x0

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    const/16 v6, 0x20

    mul-int/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    mul-int/2addr v5, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    mul-int/2addr v7, v4

    const/4 v4, 0x2

    div-int/2addr v7, v4

    add-int/2addr v5, v7

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_c

    .line 623
    :cond_1a
    const v1, 0x8000

    if-gt v3, v1, :cond_1f

    if-gt v3, v2, :cond_1b

    move-object/from16 v4, p0

    goto/16 :goto_f

    .line 624
    :cond_1b
    sub-int/2addr v3, v2

    add-int/lit16 v1, v3, 0x3fff

    const/16 v4, 0x4000

    div-int/2addr v1, v4

    new-array v5, v1, [J

    new-array v6, v1, [I

    .line 625
    const/4 v7, 0x0

    :goto_d
    if-ge v7, v1, :cond_1c

    const-wide/32 v11, 0x6010000

    move-object v8, v5

    int-to-long v4, v2

    add-long/2addr v4, v11

    mul-int/lit16 v11, v7, 0x4000

    int-to-long v12, v11

    add-long/2addr v4, v12

    aput-wide v4, v8, v7

    sub-int v4, v3, v11

    const/16 v5, 0x4000

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aput v4, v6, v7

    add-int/lit8 v7, v7, 0x1

    move v4, v5

    move-object v5, v8

    goto :goto_d

    .line 626
    :cond_1c
    move-object v8, v5

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-virtual {v4, v5, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v5

    new-array v3, v3, [B

    .line 627
    const/4 v7, 0x0

    :goto_e
    if-ge v7, v1, :cond_1e

    aget-wide v11, v8, v7

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    aget v12, v6, v7

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v12

    if-nez v12, :cond_1d

    return-void

    :cond_1d
    mul-int/lit16 v12, v7, 0x4000

    array-length v13, v11

    const/4 v15, 0x0

    invoke-static {v11, v15, v3, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_e

    .line 628
    :cond_1e
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    move-object v15, v1

    move/from16 v16, v9

    move/from16 v17, v10

    move/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v23

    move-object/from16 v21, v14

    move-object/from16 v22, v0

    invoke-direct/range {v15 .. v22}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;-><init>(III[B[BLjava/util/List;Ljava/util/Set;)V

    iput-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 629
    return-void

    .line 623
    :cond_1f
    move-object/from16 v4, p0

    :goto_f
    return-void

    .line 621
    :cond_20
    move-object/from16 v4, p0

    :goto_10
    return-void

    .line 590
    :cond_21
    move-object v4, v0

    :goto_11
    return-void

    .line 588
    :cond_22
    move-object v4, v0

    :goto_12
    return-void
.end method

.method entities(Ljava/lang/Object;[BIIILjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 314
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZ)V

    .line 315
    return-void
.end method

.method entities(Ljava/lang/Object;[BIIILjava/util/List;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 317
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZ)V

    .line 318
    return-void
.end method

.method entities(Ljava/lang/Object;[BIIILjava/util/List;ZZ)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;ZZ)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 320
    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZ)V

    .line 321
    return-void
.end method

.method entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZ)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;ZZZ)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 323
    if-nez p5, :cond_0

    const/16 v0, 0x24

    goto :goto_0

    :cond_0
    const/16 v0, 0x28

    :goto_0
    move v10, v0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-virtual/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZI)V

    .line 324
    return-void
.end method

.method entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZI)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;ZZZI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 326
    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-virtual/range {v0 .. v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZIZ)V

    .line 327
    return-void
.end method

.method entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZIZ)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;ZZZIZ)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 329
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    const-string v7, ":"

    mul-int v0, v4, v5

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 330
    :cond_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    const/16 v8, 0x38

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v9

    long-to-int v9, v9

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    const/16 v10, 0x3c

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v10

    long-to-int v10, v10

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    const/16 v11, 0x40

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v12

    long-to-int v12, v12

    .line 331
    const/4 v14, 0x0

    :goto_0
    if-ge v14, v4, :cond_30

    .line 332
    mul-int v0, v14, v5

    aget-byte v15, v3, v0

    const/16 v8, 0xff

    and-int/2addr v15, v8

    add-int/lit8 v16, v0, 0x2

    aget-byte v13, v3, v16

    const/16 v8, 0xf0

    and-int/2addr v13, v8

    .line 333
    and-int/lit8 v8, v15, 0xb

    const/4 v11, 0x3

    if-ne v8, v11, :cond_2f

    const/16 v8, 0x40

    if-lt v13, v8, :cond_2e

    add-int/lit8 v8, v13, 0x30

    if-le v8, v5, :cond_1

    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move v2, v6

    move-object v1, v7

    move/from16 v38, v9

    move/from16 v27, v10

    move/from16 v51, v12

    move/from16 v23, v14

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 334
    :cond_1
    add-int/lit8 v8, v0, 0x1

    aget-byte v8, v3, v8

    const/16 v11, 0xff

    and-int/2addr v8, v11

    .line 336
    const/16 v11, 0x30

    if-ne v6, v11, :cond_2

    const/16 v11, 0x40

    if-ne v8, v11, :cond_2

    and-int/lit8 v11, v15, 0x2

    if-nez v11, :cond_2

    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move v2, v6

    move-object v1, v7

    move/from16 v38, v9

    move/from16 v27, v10

    move/from16 v51, v12

    move/from16 v23, v14

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 337
    :cond_2
    add-int/2addr v13, v0

    add-int/lit8 v11, v13, 0x30

    invoke-static {v3, v13, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    .line 338
    const/16 v13, 0x18

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v21

    const/16 v15, 0x1c

    move/from16 v23, v14

    invoke-static {v11, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v13

    const/16 v15, 0x20

    invoke-static {v11, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v4

    .line 339
    const-wide/16 v24, 0x0

    cmp-long v26, v21, v24

    if-eqz v26, :cond_2d

    cmp-long v26, v13, v24

    if-eqz v26, :cond_2d

    cmp-long v24, v4, v24

    if-nez v24, :cond_3

    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move v2, v6

    move-object v1, v7

    move/from16 v38, v9

    move/from16 v27, v10

    move/from16 v51, v12

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 340
    :cond_3
    add-int v15, v0, p10

    .line 341
    move-object/from16 v25, v7

    move/from16 v26, v8

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v7

    long-to-int v7, v7

    add-int/lit8 v8, v15, 0x4

    move-wide/from16 v27, v4

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v4

    long-to-int v4, v4

    const/16 v5, 0x8

    add-int/2addr v15, v5

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v5

    long-to-int v5, v5

    .line 342
    nop

    .line 343
    shr-int/lit8 v6, v7, 0xf

    shr-int/lit8 v7, v9, 0xf

    sub-int/2addr v6, v7

    shr-int/lit8 v4, v4, 0xf

    shr-int/lit8 v7, v10, 0xf

    sub-int/2addr v4, v7

    .line 344
    add-int v7, v6, v4

    const/4 v15, 0x1

    shr-int/2addr v7, v15

    add-int/lit8 v7, v7, 0x78

    sub-int/2addr v4, v6

    const/4 v6, 0x2

    shr-int/2addr v4, v6

    const/16 v8, 0x10

    shr-int/2addr v5, v8

    sub-int/2addr v4, v5

    shr-int/lit8 v5, v12, 0x10

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x52

    .line 345
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    const/4 v6, 0x4

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v5

    int-to-short v5, v5

    add-int/2addr v5, v7

    add-int/lit8 v31, v5, -0x78

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    const/4 v8, 0x6

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v5

    int-to-short v5, v5

    add-int/2addr v5, v4

    add-int/lit8 v32, v5, -0x50

    .line 347
    const/16 v5, 0x14

    :try_start_0
    invoke-virtual {v1, v2, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v5

    .line 348
    const/16 v8, 0xc

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v33
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1b
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1a

    add-long v33, v21, v33

    .line 349
    move/from16 v38, v9

    move-wide/from16 v8, v27

    :try_start_1
    invoke-virtual {v1, v2, v8, v9, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v27
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_19
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_18

    const/4 v15, 0x0

    :try_start_2
    aget-byte v6, v27, v15
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_17
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_16

    const/16 v15, 0xff

    and-int/2addr v6, v15

    .line 350
    const/4 v15, 0x4

    mul-int/2addr v6, v15

    move-wide/from16 v39, v8

    int-to-long v8, v6

    add-long v8, v33, v8

    :try_start_3
    invoke-virtual {v1, v2, v8, v9, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v6
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_19
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_18

    const/4 v8, 0x0

    :try_start_4
    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v41
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_15
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_14

    add-long v8, v33, v41

    .line 351
    const/16 v6, 0xa5

    :try_start_5
    invoke-virtual {v1, v2, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v6

    .line 352
    if-ltz v7, :cond_5

    const/16 v8, 0xf0

    if-ge v7, v8, :cond_5

    if-ltz v4, :cond_5

    const/16 v7, 0xa0

    if-lt v4, v7, :cond_4

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v4, 0x1

    .line 353
    :goto_2
    if-nez p8, :cond_8

    if-eqz p7, :cond_6

    goto :goto_3

    :cond_6
    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    const/16 v4, 0x28

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v8

    long-to-int v4, v8

    goto :goto_4

    :cond_8
    :goto_3
    const/4 v4, -0x1

    .line 354
    :goto_4
    if-nez p8, :cond_9

    if-nez p7, :cond_9

    .line 355
    const/16 v8, 0x2c

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v8

    long-to-int v8, v8

    not-int v8, v8

    and-int/2addr v4, v8

    .line 356
    const/4 v8, 0x4

    aget-byte v9, v11, v8

    const/16 v8, 0xc

    and-int/2addr v9, v8

    if-nez v9, :cond_9

    const v8, 0x7fffffff

    and-int/2addr v4, v8

    .line 358
    :cond_9
    if-nez v4, :cond_a

    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move/from16 v27, v10

    move/from16 v51, v12

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    move/from16 v2, p5

    goto/16 :goto_2a

    .line 359
    :cond_a
    const/16 v8, 0x13

    aget-byte v8, v11, v8

    const/16 v9, 0x10

    and-int/2addr v8, v9

    if-eqz v8, :cond_b

    const/4 v15, 0x1

    goto :goto_5

    :cond_b
    const/4 v15, 0x0

    :goto_5
    const/16 v8, 0x13

    aget-byte v8, v11, v8

    const/16 v9, 0x20

    and-int/2addr v8, v9

    if-eqz v8, :cond_c

    const/4 v8, 0x1

    goto :goto_6

    :cond_c
    const/4 v8, 0x0

    .line 360
    :goto_6
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_19
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_18

    .line 361
    const/16 v27, -0x80

    const/16 v33, -0x80

    move/from16 v51, v12

    move-wide/from16 v52, v13

    move/from16 v13, v33

    const/4 v7, 0x0

    const/16 v12, 0x80

    const/16 v14, 0x80

    move/from16 v57, v27

    move/from16 v27, v10

    move/from16 v10, v57

    :goto_7
    const/16 v3, 0x20

    if-ge v7, v3, :cond_15

    mul-int/lit8 v3, v7, 0x5

    move/from16 v33, v0

    :try_start_6
    aget-byte v0, v6, v3
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_13
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_12

    const/16 v1, 0xff

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_16

    .line 362
    const/high16 v0, -0x80000000

    ushr-int/2addr v0, v7

    and-int/2addr v0, v4

    if-eqz v0, :cond_14

    if-nez p8, :cond_d

    if-nez p7, :cond_d

    if-nez v7, :cond_d

    const/4 v0, 0x4

    :try_start_7
    aget-byte v1, v11, v0
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_7} :catch_0

    const/16 v0, 0xc

    and-int/2addr v1, v0

    if-nez v1, :cond_e

    move/from16 v54, v4

    move-object/from16 v56, v5

    move-object/from16 v37, v6

    move-object/from16 v55, v11

    const/16 v6, 0x80

    goto/16 :goto_b

    .line 387
    :catch_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    :goto_8
    move-object/from16 v4, p0

    move-object/from16 v3, p6

    move-object v5, v2

    goto/16 :goto_26

    .line 362
    :cond_d
    const/16 v0, 0xc

    .line 363
    :cond_e
    add-int/lit8 v1, v3, 0x4

    :try_start_8
    aget-byte v1, v6, v1

    const/4 v0, 0x3

    and-int/2addr v1, v0

    add-int/lit8 v37, v3, 0x3

    aget-byte v20, v6, v37

    and-int/lit8 v41, v20, 0x3

    if-lt v1, v0, :cond_f

    move/from16 v54, v4

    move-object/from16 v56, v5

    move-object/from16 v37, v6

    move-object/from16 v55, v11

    const/16 v6, 0x80

    goto/16 :goto_b

    .line 364
    :cond_f
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$300()[[I

    move-result-object v0

    aget-object v0, v0, v1

    aget v0, v0, v41

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$400()[[I

    move-result-object v42

    aget-object v1, v42, v1

    aget v1, v1, v41

    add-int/lit8 v41, v3, 0x1

    move/from16 v54, v4

    aget-byte v4, v6, v41

    add-int/lit8 v41, v3, 0x2

    move-object/from16 v55, v11

    aget-byte v11, v6, v41

    .line 365
    if-eqz v15, :cond_10

    neg-int v4, v4

    sub-int/2addr v4, v0

    :cond_10
    if-eqz v8, :cond_11

    neg-int v11, v11

    sub-int/2addr v11, v1

    .line 366
    :cond_11
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    aget-byte v3, v6, v3

    move-object/from16 v56, v5

    const/16 v5, 0xff

    and-int/2addr v3, v5

    aget-byte v5, v6, v37

    const/16 v19, 0x40

    and-int/lit8 v5, v5, 0x40

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    goto :goto_9

    :cond_12
    const/4 v5, 0x0

    :goto_9
    xor-int v49, v5, v15

    aget-byte v5, v6, v37

    move-object/from16 v37, v6

    const/16 v6, 0x80

    and-int/2addr v5, v6

    if-eqz v5, :cond_13

    const/4 v5, 0x1

    goto :goto_a

    :cond_13
    const/4 v5, 0x0

    :goto_a
    xor-int v50, v5, v8

    const/16 v48, 0x0

    move-object/from16 v41, v2

    move/from16 v42, v7

    move/from16 v43, v4

    move/from16 v44, v11

    move/from16 v45, v0

    move/from16 v46, v1

    move/from16 v47, v3

    invoke-direct/range {v41 .. v50}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;-><init>(IIIIIIIZZ)V

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v14, v11}, Ljava/lang/Math;->min(II)I

    move-result v14

    add-int/2addr v4, v0

    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v11, v1

    invoke-static {v13, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v10, v0

    move v13, v1

    goto :goto_b

    .line 362
    :cond_14
    move/from16 v54, v4

    move-object/from16 v56, v5

    move-object/from16 v37, v6

    move-object/from16 v55, v11

    const/16 v6, 0x80

    .line 361
    :goto_b
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v0, v33

    move-object/from16 v6, v37

    move/from16 v4, v54

    move-object/from16 v11, v55

    move-object/from16 v5, v56

    goto/16 :goto_7

    :cond_15
    move/from16 v33, v0

    :cond_16
    move/from16 v54, v4

    move-object/from16 v56, v5

    move-object/from16 v55, v11

    .line 369
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_13
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_8} :catch_12

    if-nez v0, :cond_2c

    sub-int/2addr v10, v12

    const/16 v0, 0x100

    if-gt v10, v0, :cond_2c

    sub-int/2addr v13, v14

    const/16 v0, 0x100

    if-le v13, v0, :cond_17

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 370
    :cond_17
    move-object/from16 v0, v56

    const/4 v1, 0x0

    :try_start_9
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v2
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_9} :catch_11
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_9} :catch_10

    add-long v2, v21, v2

    const/4 v6, 0x4

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    :try_start_a
    invoke-virtual {v4, v5, v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v7

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v6
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a} :catch_f
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a} :catch_e

    long-to-int v1, v6

    .line 371
    if-lez v1, :cond_2b

    const v6, 0x8000

    if-le v1, v6, :cond_18

    move/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 372
    :cond_18
    move/from16 v6, p5

    if-nez v6, :cond_19

    add-int/lit8 v7, v33, 0x3c

    move-object/from16 v11, p2

    :try_start_b
    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v7
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_b .. :try_end_b} :catch_2

    goto :goto_d

    .line 387
    :catch_2
    move-exception v0

    goto :goto_c

    :catch_3
    move-exception v0

    :goto_c
    move-object/from16 v3, p6

    move v2, v6

    goto/16 :goto_20

    .line 372
    :cond_19
    move-object/from16 v11, p2

    const/4 v7, -0x1

    .line 373
    :goto_d
    const/16 v18, 0x5

    if-eqz p11, :cond_1a

    const-wide/32 v33, 0x8000000

    cmp-long v33, v21, v33

    if-gez v33, :cond_1a

    :try_start_c
    aget-byte v11, v55, v18

    const/16 v6, 0xff

    and-int/2addr v11, v6

    const/16 v16, 0x6

    aget-byte v6, v55, v16

    move/from16 v33, v12

    const/16 v12, 0xff

    and-int/2addr v6, v12

    add-int/2addr v11, v6

    goto :goto_e

    .line 387
    :catch_4
    move-exception v0

    goto/16 :goto_1f

    :catch_5
    move-exception v0

    goto/16 :goto_1f

    .line 373
    :cond_1a
    move/from16 v33, v12

    if-eqz p7, :cond_1b

    const/4 v6, 0x1

    if-eq v7, v6, :cond_1c

    :cond_1b
    if-eqz p8, :cond_1d

    :cond_1c
    const/4 v6, 0x4

    aget-byte v11, v55, v6

    const/4 v6, 0x3

    and-int/2addr v11, v6

    goto :goto_e

    :cond_1d
    aget-byte v6, v55, v18

    const/16 v11, 0xff

    and-int/2addr v6, v11

    const/4 v12, 0x6

    aget-byte v12, v55, v12

    and-int/2addr v11, v12

    add-int/2addr v11, v6

    .line 374
    :goto_e
    const/16 v6, 0x200

    new-array v6, v6, [B

    const/4 v12, 0x4

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v34

    add-long v21, v21, v34

    const-wide/16 v34, 0x4

    add-long v21, v21, v34

    mul-int/lit8 v0, v11, 0x20

    move-object v12, v9

    move/from16 v16, v10

    int-to-long v9, v0

    add-long v9, v21, v9

    const/16 v0, 0x20

    invoke-virtual {v4, v5, v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v9
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_c} :catch_5
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_c} :catch_4

    const/4 v10, 0x0

    :try_start_d
    invoke-static {v9, v10, v6, v10, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 375
    const-wide/16 v17, 0x4

    add-long v2, v2, v17

    invoke-virtual {v4, v5, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v45

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v1, v52

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_d} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_d} :catch_c

    move-object/from16 v1, v25

    :try_start_e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v2, v39

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, v54

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v45 .. v45}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 377
    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->images:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 378
    if-nez v2, :cond_1f

    .line 379
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v3, v16

    invoke-static {v3, v13, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 380
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v48

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    move-object/from16 v41, v3

    move-object/from16 v46, v6

    move-object/from16 v47, v12

    invoke-direct/range {v41 .. v48}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;-><init>(III[B[BLjava/util/List;Ljava/util/Set;)V

    .line 382
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    move/from16 v12, v33

    invoke-static {v2, v8, v3, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$500(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    move/from16 v33, v12

    goto :goto_f

    .line 383
    :cond_1e
    move/from16 v12, v33

    iget-object v3, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->images:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_e} :catch_b
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_e} :catch_a

    move-object/from16 v35, v2

    goto :goto_10

    .line 378
    :cond_1f
    move/from16 v12, v33

    move-object/from16 v35, v2

    .line 385
    :goto_10
    if-eqz p11, :cond_21

    const/4 v0, 0x2

    if-eq v7, v0, :cond_20

    const/16 v0, 0x8

    if-ne v7, v0, :cond_22

    :cond_20
    :goto_11
    move/from16 v2, p5

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/16 v37, 0x1

    goto/16 :goto_16

    :cond_21
    if-eqz p9, :cond_23

    const/16 v0, 0x8

    if-ne v7, v0, :cond_22

    goto :goto_11

    :cond_22
    move/from16 v2, p5

    move/from16 v37, v10

    :goto_12
    const/16 v6, 0x38

    const/16 v7, 0x40

    goto :goto_16

    :cond_23
    if-eqz p7, :cond_24

    const/4 v0, 0x1

    if-ne v7, v0, :cond_22

    :goto_13
    move/from16 v2, p5

    move/from16 v37, v0

    goto :goto_12

    :cond_24
    const/4 v0, 0x1

    if-eqz p8, :cond_25

    const/16 v2, 0x18

    if-ne v7, v2, :cond_22

    goto :goto_13

    :cond_25
    const/16 v2, 0xe0

    if-eq v7, v2, :cond_2a

    const/16 v2, 0xe3

    if-eq v7, v2, :cond_2a

    const/16 v2, 0xe8

    if-eq v7, v2, :cond_2a

    move/from16 v2, p5

    const/16 v3, 0x10

    if-ne v2, v3, :cond_27

    move/from16 v3, v26

    const/16 v6, 0x38

    if-eq v3, v6, :cond_26

    goto :goto_14

    :cond_26
    const/16 v7, 0x40

    goto :goto_15

    :cond_27
    move/from16 v3, v26

    const/16 v6, 0x38

    :goto_14
    const/16 v7, 0x30

    if-ne v2, v7, :cond_28

    const/16 v7, 0x40

    if-ne v3, v7, :cond_29

    goto :goto_15

    :cond_28
    const/16 v7, 0x40

    :cond_29
    move/from16 v37, v10

    goto :goto_16

    :cond_2a
    move/from16 v2, p5

    const/16 v6, 0x38

    const/16 v7, 0x40

    :goto_15
    move/from16 v37, v0

    .line 386
    :goto_16
    :try_start_f
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    add-int v30, v2, v23

    const/16 v36, 0x0

    move-object/from16 v29, v0

    move/from16 v33, v12

    move/from16 v34, v14

    invoke-direct/range {v29 .. v37}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_f} :catch_9
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_f} :catch_8

    move-object/from16 v3, p6

    :try_start_10
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_10} :catch_7
    .catch Ljava/lang/IllegalStateException; {:try_start_10 .. :try_end_10} :catch_6

    goto/16 :goto_28

    .line 387
    :catch_6
    move-exception v0

    goto/16 :goto_28

    :catch_7
    move-exception v0

    goto/16 :goto_28

    :catch_8
    move-exception v0

    goto :goto_17

    :catch_9
    move-exception v0

    :goto_17
    move-object/from16 v3, p6

    goto/16 :goto_28

    :catch_a
    move-exception v0

    goto :goto_18

    :catch_b
    move-exception v0

    :goto_18
    move/from16 v2, p5

    move-object/from16 v3, p6

    goto :goto_1d

    :catch_c
    move-exception v0

    goto :goto_19

    :catch_d
    move-exception v0

    :goto_19
    move/from16 v2, p5

    move-object/from16 v3, p6

    goto :goto_1c

    .line 371
    :cond_2b
    move/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 387
    :catch_e
    move-exception v0

    goto :goto_1b

    :catch_f
    move-exception v0

    goto :goto_1b

    :catch_10
    move-exception v0

    goto :goto_1a

    :catch_11
    move-exception v0

    :goto_1a
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    :goto_1b
    move/from16 v2, p5

    move-object/from16 v3, p6

    move v10, v1

    :goto_1c
    move-object/from16 v1, v25

    :goto_1d
    const/16 v6, 0x38

    const/16 v7, 0x40

    goto/16 :goto_28

    .line 369
    :cond_2c
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto/16 :goto_2a

    .line 387
    :catch_12
    move-exception v0

    goto :goto_1e

    :catch_13
    move-exception v0

    :goto_1e
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    :goto_1f
    move/from16 v2, p5

    move-object/from16 v3, p6

    :goto_20
    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto :goto_28

    :catch_14
    move-exception v0

    goto :goto_21

    :catch_15
    move-exception v0

    :goto_21
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move/from16 v27, v10

    move/from16 v51, v12

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    move/from16 v2, p5

    move v10, v8

    goto :goto_28

    :catch_16
    move-exception v0

    goto :goto_22

    :catch_17
    move-exception v0

    :goto_22
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move/from16 v27, v10

    move/from16 v51, v12

    move v10, v15

    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    goto :goto_27

    :catch_18
    move-exception v0

    goto :goto_23

    :catch_19
    move-exception v0

    :goto_23
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    goto :goto_25

    :catch_1a
    move-exception v0

    goto :goto_24

    :catch_1b
    move-exception v0

    :goto_24
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move/from16 v38, v9

    :goto_25
    move/from16 v27, v10

    move/from16 v51, v12

    :goto_26
    move-object/from16 v1, v25

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    :goto_27
    move/from16 v2, p5

    :goto_28
    goto :goto_2a

    .line 339
    :cond_2d
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move v2, v6

    move-object v1, v7

    move/from16 v38, v9

    move/from16 v27, v10

    move/from16 v51, v12

    const/16 v6, 0x38

    const/16 v7, 0x40

    const/4 v10, 0x0

    goto :goto_2a

    .line 333
    :cond_2e
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move v2, v6

    move-object v1, v7

    move v7, v8

    move/from16 v38, v9

    move/from16 v27, v10

    move/from16 v51, v12

    move/from16 v23, v14

    const/16 v6, 0x38

    goto :goto_29

    :cond_2f
    move-object/from16 v3, p6

    move-object v4, v1

    move-object v5, v2

    move v2, v6

    move-object v1, v7

    move/from16 v38, v9

    move/from16 v27, v10

    move/from16 v51, v12

    move/from16 v23, v14

    const/16 v6, 0x38

    const/16 v7, 0x40

    :goto_29
    const/4 v10, 0x0

    .line 331
    :goto_2a
    add-int/lit8 v14, v23, 0x1

    move-object/from16 v3, p2

    move v8, v6

    move v11, v7

    move/from16 v10, v27

    move/from16 v9, v38

    move/from16 v12, v51

    move-object v7, v1

    move v6, v2

    move-object v1, v4

    move-object v2, v5

    move/from16 v4, p3

    move/from16 v5, p4

    goto/16 :goto_0

    .line 389
    :cond_30
    move-object v4, v1

    return-void
.end method

.method roomObjectsBn5(Ljava/lang/Object;[BLandroid/content/Context;Ljava/util/List;)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[B",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 391
    move-object/from16 v13, p0

    move-object/from16 v0, p2

    move-object/from16 v14, p4

    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5CubeImage:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 392
    invoke-virtual/range {p3 .. p3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "games/mega_man_battle_network_5_team_colonel/security_cube.png"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 393
    :try_start_0
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5CubeImage:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 394
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_1

    .line 392
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v2

    .line 396
    :cond_1
    :goto_1
    const/16 v1, 0x2f40

    new-array v3, v1, [B

    .line 397
    const/16 v15, 0x38

    new-array v12, v15, [Z

    .line 398
    const/16 v16, 0x0

    move/from16 v1, v16

    :goto_2
    const/16 v17, 0x1

    if-ge v1, v15, :cond_7

    .line 399
    mul-int/lit8 v2, v1, 0x78

    .line 400
    add-int/lit8 v4, v2, 0x4

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    .line 401
    aget-byte v5, v0, v2

    const/4 v6, 0x3

    and-int/2addr v5, v6

    if-eq v5, v6, :cond_2

    goto :goto_4

    .line 402
    :cond_2
    add-int/lit8 v5, v2, 0x58

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v7

    add-int/lit8 v5, v2, 0x5c

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v9

    add-int/lit8 v5, v2, 0x60

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v14

    .line 403
    invoke-direct {v13, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5SpritePointer(J)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-direct {v13, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5SpritePointer(J)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-direct {v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5SpritePointer(J)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_4

    .line 404
    :cond_3
    const/16 v5, 0xa

    const/16 v7, 0xc

    if-eq v4, v5, :cond_5

    if-ne v4, v7, :cond_4

    goto :goto_3

    :cond_4
    move/from16 v17, v16

    :cond_5
    :goto_3
    aput-boolean v17, v12, v1

    .line 405
    mul-int/lit16 v5, v1, 0xd8

    .line 406
    aput-byte v6, v3, v5

    .line 407
    add-int/lit8 v6, v5, 0x2

    const/16 v8, -0x60

    aput-byte v8, v3, v6

    .line 408
    add-int/lit8 v6, v2, 0xc

    add-int/lit8 v8, v5, 0x24

    invoke-static {v0, v6, v3, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 409
    add-int/lit8 v6, v5, 0x3c

    int-to-byte v4, v4

    aput-byte v4, v3, v6

    .line 410
    add-int/lit8 v2, v2, 0x40

    add-int/lit16 v5, v5, 0xa0

    const/16 v4, 0x30

    invoke-static {v0, v2, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 398
    :cond_6
    :goto_4
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v14, p4

    const/16 v15, 0x38

    goto :goto_2

    .line 412
    :cond_7
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 413
    const/16 v11, 0x24

    const/4 v15, 0x1

    const/16 v4, 0x38

    const/16 v5, 0xd8

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v7, v14

    move-object/from16 v18, v12

    move v12, v15

    invoke-virtual/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZIZ)V

    .line 414
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 415
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    move-object/from16 v4, p4

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 416
    :cond_8
    move-object/from16 v4, p4

    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5CubeImage:Landroid/graphics/Bitmap;

    if-nez v2, :cond_9

    return-void

    .line 417
    :cond_9
    move/from16 v2, v16

    :goto_6
    const/16 v3, 0x38

    if-ge v2, v3, :cond_c

    .line 418
    aget-boolean v5, v18, v2

    if-eqz v5, :cond_b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_7

    .line 419
    :cond_a
    mul-int/lit8 v5, v2, 0x78

    .line 420
    add-int/lit8 v6, v5, 0xc

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v6

    long-to-int v6, v6

    shr-int/lit8 v6, v6, 0xf

    add-int/lit8 v7, v5, 0x10

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v7

    long-to-int v7, v7

    shr-int/lit8 v7, v7, 0xf

    add-int/lit8 v5, v5, 0x14

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v8

    long-to-int v5, v8

    shr-int/lit8 v5, v5, 0x10

    .line 421
    add-int v8, v6, v7

    shr-int/lit8 v21, v8, 0x1

    sub-int/2addr v7, v6

    shr-int/lit8 v6, v7, 0x2

    sub-int/2addr v6, v5

    add-int/lit8 v22, v6, 0x2

    .line 422
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    add-int/lit8 v20, v2, 0x64

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5CubeImage:Landroid/graphics/Bitmap;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v23, -0x1f

    const/16 v24, -0x25

    move-object/from16 v19, v5

    move-object/from16 v25, v6

    invoke-direct/range {v19 .. v27}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 417
    :cond_b
    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 424
    :cond_c
    return-void
.end method

.method roomObjectsBn6(Ljava/lang/Object;[BLjava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 426
    move-object v12, p0

    move-object v0, p2

    const/16 v1, 0x2f40

    new-array v2, v1, [B

    .line 427
    const/4 v1, 0x0

    :goto_0
    const/16 v3, 0x38

    if-ge v1, v3, :cond_3

    .line 428
    mul-int/lit8 v3, v1, 0x78

    .line 429
    aget-byte v4, v0, v3

    const/4 v5, 0x3

    and-int/2addr v4, v5

    if-eq v4, v5, :cond_0

    goto :goto_1

    .line 430
    :cond_0
    add-int/lit8 v4, v3, 0x58

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v6

    add-int/lit8 v4, v3, 0x5c

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v8

    add-int/lit8 v4, v3, 0x60

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v10

    .line 431
    invoke-direct {p0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5SpritePointer(J)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5SpritePointer(J)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bn5SpritePointer(J)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 432
    :cond_1
    mul-int/lit16 v4, v1, 0xd8

    .line 433
    aput-byte v5, v2, v4

    .line 434
    add-int/lit8 v5, v4, 0x2

    const/16 v6, -0x60

    aput-byte v6, v2, v5

    .line 435
    add-int/lit8 v5, v3, 0xc

    add-int/lit8 v6, v4, 0x24

    const/16 v7, 0xc

    invoke-static {p2, v5, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 436
    add-int/lit8 v5, v4, 0x3c

    add-int/lit8 v6, v3, 0x4

    aget-byte v6, v0, v6

    aput-byte v6, v2, v5

    .line 437
    add-int/lit8 v3, v3, 0x40

    add-int/lit16 v4, v4, 0xa0

    const/16 v5, 0x30

    invoke-static {p2, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 427
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 439
    :cond_3
    const/16 v10, 0x24

    const/4 v11, 0x1

    const/16 v3, 0x38

    const/16 v4, 0xd8

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v6, p3

    invoke-virtual/range {v0 .. v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZIZ)V

    .line 440
    return-void
.end method

.method screenEffects([BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;)V
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 446
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 447
    mul-int v0, v9, v10

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v0

    if-eqz v0, :cond_13

    if-nez v12, :cond_0

    goto/16 :goto_8

    .line 448
    :cond_0
    const/4 v14, 0x0

    :goto_0
    if-ge v14, v9, :cond_12

    .line 449
    mul-int v0, v14, v10

    add-int/lit8 v1, v0, 0x2

    aget-byte v1, v8, v1

    const/16 v15, 0xf0

    and-int/2addr v1, v15

    .line 450
    aget-byte v2, v8, v0

    and-int/lit8 v2, v2, 0xb

    const/4 v3, 0x3

    if-ne v2, v3, :cond_11

    const/16 v2, 0x40

    if-lt v1, v2, :cond_11

    add-int/lit8 v2, v1, 0x30

    if-le v2, v10, :cond_1

    move-object/from16 v0, p5

    goto/16 :goto_7

    .line 451
    :cond_1
    add-int/2addr v0, v1

    add-int/lit8 v1, v0, 0x30

    invoke-static {v8, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 452
    const/16 v1, 0x18

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v1

    const/16 v3, 0x1c

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v3

    const/16 v5, 0x20

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v5

    .line 453
    const-wide/32 v16, 0x8000000

    cmp-long v18, v1, v16

    if-ltz v18, :cond_10

    const-wide/32 v18, 0x8800000

    cmp-long v1, v1, v18

    if-gez v1, :cond_10

    cmp-long v1, v3, v16

    if-ltz v1, :cond_10

    cmp-long v1, v3, v18

    if-gez v1, :cond_10

    cmp-long v1, v5, v16

    if-ltz v1, :cond_10

    cmp-long v1, v5, v18

    if-ltz v1, :cond_2

    .line 454
    move-object/from16 v0, p5

    goto/16 :goto_7

    .line 455
    :cond_2
    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v2

    int-to-short v6, v2

    const/16 v2, 0xf

    aget-byte v2, v0, v2

    and-int/lit16 v5, v2, 0xff

    .line 456
    if-ltz v6, :cond_f

    if-ge v6, v15, :cond_f

    const/16 v4, 0xa0

    if-lt v5, v4, :cond_3

    move-object/from16 v0, p5

    goto/16 :goto_7

    .line 457
    :cond_3
    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v3

    const/16 v2, 0x14

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v0

    shr-int/lit8 v2, v0, 0xc

    .line 458
    nop

    .line 459
    const/4 v0, 0x0

    :goto_1
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 460
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    .line 461
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    if-ne v4, v3, :cond_4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    if-ne v4, v2, :cond_4

    invoke-direct {v7, v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->near(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;II)Z

    move-result v1

    if-eqz v1, :cond_4

    move/from16 v17, v0

    goto :goto_2

    .line 459
    :cond_4
    add-int/lit8 v0, v0, 0x1

    const/16 v4, 0xa0

    goto :goto_1

    :cond_5
    const/4 v0, -0x1

    move/from16 v17, v0

    .line 463
    :goto_2
    if-gez v17, :cond_6

    move-object/from16 v0, p5

    goto/16 :goto_7

    .line 464
    :cond_6
    move/from16 v4, v17

    .line 465
    :goto_3
    if-lez v4, :cond_7

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    add-int/lit8 v1, v4, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    move-object/from16 v0, p0

    move/from16 v19, v2

    move-object/from16 v2, v18

    move/from16 v18, v3

    move/from16 v3, v19

    move v13, v4

    const/16 v16, 0xa0

    move/from16 v4, v18

    move/from16 v20, v5

    move v5, v6

    move/from16 v21, v6

    move/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->attached(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;IIII)Z

    move-result v0

    if-eqz v0, :cond_8

    add-int/lit8 v4, v13, -0x1

    move/from16 v3, v18

    move/from16 v2, v19

    move/from16 v5, v20

    move/from16 v6, v21

    goto :goto_3

    :cond_7
    move/from16 v19, v2

    move/from16 v18, v3

    move v13, v4

    move/from16 v20, v5

    move/from16 v21, v6

    const/16 v16, 0xa0

    .line 466
    :cond_8
    move/from16 v6, v17

    :goto_4
    add-int/lit8 v5, v6, 0x1

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_9

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    move-object/from16 v0, p0

    move/from16 v3, v19

    move/from16 v4, v18

    move/from16 v17, v5

    move/from16 v5, v21

    move v15, v6

    move/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->attached(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;IIII)Z

    move-result v0

    if-eqz v0, :cond_a

    move/from16 v6, v17

    const/16 v15, 0xf0

    goto :goto_4

    :cond_9
    move v15, v6

    .line 467
    :cond_a
    nop

    .line 468
    move v4, v13

    move/from16 v0, v16

    const/16 v1, 0xf0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-gt v4, v15, :cond_b

    .line 469
    iget-object v5, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    .line 470
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 471
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    move/from16 v16, v0

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v6, v0

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v0, v5

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 468
    add-int/lit8 v4, v4, 0x1

    move/from16 v0, v16

    goto :goto_5

    .line 473
    :cond_b
    if-le v2, v1, :cond_e

    if-le v3, v0, :cond_e

    sub-int/2addr v2, v1

    const/16 v4, 0x80

    if-gt v2, v4, :cond_e

    sub-int/2addr v3, v0

    if-le v3, v4, :cond_c

    move-object/from16 v0, p5

    goto :goto_7

    .line 474
    :cond_c
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 475
    move v6, v15

    :goto_6
    if-lt v6, v13, :cond_d

    iget-object v3, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v2, v3, v12, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$500(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_6

    .line 476
    :cond_d
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    add-int/lit8 v23, v14, 0x10

    iget v4, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    add-int v4, v4, v21

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v24, v4, v5

    iget v4, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    add-int v4, v4, v20

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v25, v4, v5

    sub-int v26, v1, v21

    sub-int v27, v0, v20

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v22, v3

    move-object/from16 v28, v2

    invoke-direct/range {v22 .. v30}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    move-object/from16 v0, p5

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 473
    :cond_e
    move-object/from16 v0, p5

    goto :goto_7

    .line 456
    :cond_f
    move-object/from16 v0, p5

    goto :goto_7

    .line 453
    :cond_10
    move-object/from16 v0, p5

    goto :goto_7

    .line 450
    :cond_11
    move-object/from16 v0, p5

    .line 448
    :goto_7
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_0

    .line 478
    :cond_12
    return-void

    .line 447
    :cond_13
    :goto_8
    return-void
.end method

.method screenExtras(Ljava/lang/Object;[BII[BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;Landroid/content/Context;)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[BII[BII",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 481
    move-object/from16 v7, p0

    move-object/from16 v0, p5

    move/from16 v8, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 482
    if-eqz v11, :cond_19

    mul-int v1, v8, p7

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$000([BI)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_a

    .line 483
    :cond_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubePositions:[B

    const/16 v12, 0x10

    const/16 v13, 0x8

    const/4 v14, 0x0

    if-nez v1, :cond_2

    .line 484
    const-wide/32 v1, 0x80baad0

    const/16 v3, 0xf0

    move-object/from16 v4, p1

    invoke-virtual {v7, v4, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->bytes(Ljava/lang/Object;JI)[B

    move-result-object v1

    .line 485
    nop

    .line 486
    nop

    .line 485
    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v2

    const/16 v3, 0xf6

    if-ne v2, v3, :cond_1

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v2

    const v3, 0xfeec

    if-ne v2, v3, :cond_1

    .line 486
    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v2

    const v3, 0xff9a

    if-ne v2, v3, :cond_1

    goto :goto_0

    :cond_1
    new-array v1, v14, [B

    :goto_0
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubePositions:[B

    .line 488
    :cond_2
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubeImage:Landroid/graphics/Bitmap;

    if-nez v1, :cond_4

    .line 489
    invoke-virtual/range {p10 .. p10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "games/mega_man_battle_network_2/security_cube.png"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 490
    :try_start_0
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubeImage:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_2

    .line 489
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_3

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v2

    .line 493
    :cond_4
    :goto_2
    new-instance v15, Ljava/util/HashSet;

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-direct {v15, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 494
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object v5, v11

    move-object v6, v15

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->claimScreenParts([BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;Ljava/util/Set;)V

    .line 495
    move-object/from16 v2, p5

    move/from16 v3, p6

    move/from16 v4, p7

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->claimScreenParts([BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;Ljava/util/Set;)V

    .line 496
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 497
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 498
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    .line 499
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v15, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    if-lt v6, v13, :cond_5

    goto :goto_3

    .line 500
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v16

    add-int/lit8 v13, v16, -0x1

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    add-int/2addr v13, v5

    if-ne v6, v13, :cond_6

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    .line 501
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    if-ne v5, v6, :cond_6

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/16 v6, 0x50

    if-gt v5, v6, :cond_6

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    .line 502
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    sub-int/2addr v5, v13

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-le v5, v6, :cond_8

    .line 503
    :cond_6
    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->securityCube(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-direct {v7, v11, v1, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->addScreenGroup(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;)V

    .line 504
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 506
    :cond_8
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 507
    const/16 v13, 0x8

    goto :goto_3

    .line 499
    :cond_9
    const/16 v13, 0x8

    goto :goto_3

    .line 508
    :cond_a
    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->securityCube(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-direct {v7, v11, v1, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->addScreenGroup(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;)V

    .line 509
    :cond_b
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 510
    move v3, v14

    :goto_4
    if-ge v3, v8, :cond_16

    .line 511
    mul-int v4, v3, p7

    .line 512
    add-int/lit8 v6, v4, 0x53

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v6

    const/16 v13, 0x9

    if-ne v6, v13, :cond_15

    add-int/lit8 v6, v4, 0x6c

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$100([BI)J

    move-result-wide v15

    const-wide/16 v17, 0x0

    cmp-long v6, v15, v17

    if-nez v6, :cond_c

    move v6, v12

    goto/16 :goto_8

    .line 513
    :cond_c
    add-int/lit8 v6, v4, 0x6

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v6

    int-to-short v6, v6

    add-int/lit8 v13, v4, 0xa

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v13

    int-to-short v13, v13

    add-int/lit8 v4, v4, 0xe

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v4

    int-to-short v4, v4

    .line 514
    nop

    .line 515
    move v15, v14

    :goto_5
    add-int/lit8 v5, v15, 0x8

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubePositions:[B

    array-length v14, v14

    if-gt v5, v14, :cond_e

    .line 516
    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubePositions:[B

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v14

    int-to-short v14, v14

    if-ne v14, v6, :cond_d

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubePositions:[B

    add-int/lit8 v12, v15, 0x2

    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v12

    int-to-short v12, v12

    if-ne v12, v13, :cond_d

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubePositions:[B

    add-int/lit8 v15, v15, 0x4

    .line 517
    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->access$200([BI)I

    move-result v12

    int-to-short v12, v12

    if-ne v12, v4, :cond_d

    const/4 v5, 0x1

    goto :goto_6

    .line 515
    :cond_d
    move v15, v5

    const/4 v5, 0x1

    const/16 v12, 0x10

    const/4 v14, 0x0

    goto :goto_5

    :cond_e
    const/4 v5, 0x0

    .line 519
    :goto_6
    if-nez v5, :cond_f

    const/16 v6, 0x10

    goto/16 :goto_8

    .line 520
    :cond_f
    add-int v5, v6, v13

    add-int/lit8 v20, v5, -0x18

    sub-int/2addr v13, v6

    div-int/lit8 v13, v13, 0x2

    sub-int/2addr v13, v4

    add-int/lit8 v21, v13, 0xd

    .line 521
    nop

    .line 522
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x20

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    .line 523
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    sub-int v13, v13, v20

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    sub-int v14, v14, v21

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    add-int/2addr v13, v14

    .line 524
    invoke-interface {v1, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_10

    if-ge v13, v6, :cond_10

    move-object v5, v12

    move v6, v13

    .line 525
    :cond_10
    goto :goto_7

    .line 526
    :cond_11
    if-eqz v5, :cond_12

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x10

    goto :goto_8

    .line 527
    :cond_12
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubeImage:Landroid/graphics/Bitmap;

    if-nez v4, :cond_13

    const/16 v6, 0x10

    goto :goto_8

    .line 528
    :cond_13
    iget v4, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    add-int v4, v20, v4

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    sub-int/2addr v4, v5

    add-int/lit8 v5, v21, -0x2d

    iget v6, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    add-int/2addr v5, v6

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    sub-int/2addr v5, v6

    .line 529
    const/16 v6, 0x10

    if-lt v4, v6, :cond_14

    if-lt v5, v6, :cond_14

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubeImage:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    add-int/2addr v4, v12

    const/16 v12, 0xe0

    if-gt v4, v12, :cond_14

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubeImage:Landroid/graphics/Bitmap;

    .line 530
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    add-int/2addr v5, v4

    const/16 v4, 0x90

    if-gt v5, v4, :cond_14

    goto :goto_8

    .line 531
    :cond_14
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    add-int/lit8 v19, v3, 0x64

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->cubeImage:Landroid/graphics/Bitmap;

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v22, 0x0

    const/16 v23, -0x2d

    move-object/from16 v18, v4

    move-object/from16 v24, v5

    invoke-direct/range {v18 .. v26}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 512
    :cond_15
    move v6, v12

    .line 510
    :goto_8
    add-int/lit8 v3, v3, 0x1

    move v12, v6

    const/4 v5, 0x1

    const/4 v14, 0x0

    goto/16 :goto_4

    .line 533
    :cond_16
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_17
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 534
    :cond_18
    return-void

    .line 482
    :cond_19
    :goto_a
    return-void
.end method
