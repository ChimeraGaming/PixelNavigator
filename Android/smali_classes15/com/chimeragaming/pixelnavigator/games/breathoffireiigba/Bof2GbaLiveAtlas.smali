.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;
.super Ljava/lang/Object;
.source "Bof2GbaLiveAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Position;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;
    }
.end annotation


# static fields
.field private static final PAGE:I = 0x100


# instance fields
.field private final areas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;",
            ">;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->areas:Ljava/util/Map;

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->paint:Landroid/graphics/Paint;

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method

.method private static half([BI)I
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

.method private static key(II)J
    .locals 4

    .line 49
    int-to-long v0, p0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    int-to-long p0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private paint(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;Landroid/graphics/Bitmap;II)V
    .locals 9

    .line 52
    const/16 v0, 0x100

    invoke-static {p3, v0}, Ljava/lang/Math;->floorDiv(II)I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/2addr v2, p3

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->floorDiv(II)I

    move-result v2

    .line 53
    invoke-static {p4, v0}, Ljava/lang/Math;->floorDiv(II)I

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    add-int/2addr v4, p4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v4, v0}, Ljava/lang/Math;->floorDiv(II)I

    move-result v0

    .line 54
    nop

    :goto_0
    if-gt v3, v0, :cond_2

    move v4, v1

    :goto_1
    if-gt v4, v2, :cond_1

    .line 55
    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->key(II)J

    move-result-wide v5

    .line 56
    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->pages:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;

    .line 57
    if-nez v7, :cond_0

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;

    invoke-direct {v7, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;-><init>(II)V

    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->pages:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v8, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :cond_0
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;->canvas:Landroid/graphics/Canvas;

    mul-int/lit16 v6, v4, 0x100

    sub-int v6, p3, v6

    int-to-float v6, v6

    mul-int/lit16 v7, v3, 0x100

    sub-int v7, p4, v7

    int-to-float v7, v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, p2, v6, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 54
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 60
    :cond_2
    return-void
.end method

.method private static unwrap(IIII)I
    .locals 0

    .line 45
    add-int/2addr p0, p1

    .line 46
    sub-int/2addr p2, p0

    int-to-float p1, p2

    int-to-float p2, p3

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/2addr p1, p3

    add-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method capture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;Landroid/graphics/Bitmap;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Position;
    .locals 11

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->areas:Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;

    .line 19
    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$1;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->areas:Ljava/util/Map;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->monochrome:Ljava/lang/Boolean;

    .line 21
    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 22
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->paletteKnown:Z

    if-eqz v3, :cond_1

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->grayscale:Z

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eq v3, v4, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->pages:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 23
    :cond_1
    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->paletteKnown:Z

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->grayscale:Z

    .line 25
    :cond_2
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->half([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x1ff

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    const/16 v5, 0x12

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->half([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x1ff

    .line 26
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->half([BI)I

    move-result v5

    .line 27
    and-int/lit16 v7, v5, 0x4000

    const/16 v8, 0x200

    const/16 v9, 0x100

    if-eqz v7, :cond_3

    move v7, v8

    goto :goto_0

    :cond_3
    move v7, v9

    .line 28
    :goto_0
    const v10, 0x8000

    and-int/2addr v5, v10

    if-eqz v5, :cond_4

    goto :goto_1

    :cond_4
    move v8, v9

    .line 29
    :goto_1
    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v9, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootX:I

    sub-int/2addr v5, v9

    .line 30
    iget v9, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget v10, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootY:I

    sub-int/2addr v9, v10

    .line 31
    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->calibrated:Z

    if-nez v10, :cond_5

    .line 32
    sub-int v10, v5, v3

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->baseX:I

    sub-int v10, v9, v4

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->baseY:I

    .line 33
    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->calibrated:Z

    .line 35
    :cond_5
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->baseX:I

    invoke-static {v2, v3, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->unwrap(IIII)I

    move-result v2

    .line 36
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->baseY:I

    invoke-static {v3, v4, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->unwrap(IIII)I

    move-result v3

    .line 38
    sub-int v4, v2, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/16 v7, 0x18

    if-le v4, v7, :cond_6

    goto :goto_2

    :cond_6
    move v5, v2

    .line 39
    :goto_2
    sub-int v2, v3, v9

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v7, :cond_7

    goto :goto_3

    :cond_7
    move v9, v3

    .line 40
    :goto_3
    if-eqz v1, :cond_8

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerOamSlot:I

    if-ge p1, v6, :cond_8

    invoke-direct {p0, v0, p2, v5, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->paint(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;Landroid/graphics/Bitmap;II)V

    .line 41
    :cond_8
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Position;

    invoke-direct {p1, v5, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Position;-><init>(II)V

    return-object p1
.end method

.method draw(Landroid/graphics/Canvas;IFFFFF)V
    .locals 6

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->areas:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;

    .line 64
    if-nez p2, :cond_0

    return-void

    .line 65
    :cond_0
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->pages:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;

    .line 66
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;->x:I

    mul-int/lit16 v1, v1, 0x100

    int-to-float v1, v1

    sub-float/2addr v1, p3

    mul-float/2addr v1, p5

    add-float/2addr v1, p6

    .line 67
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;->y:I

    mul-int/lit16 v2, v2, 0x100

    int-to-float v2, v2

    sub-float/2addr v2, p4

    mul-float/2addr v2, p5

    add-float/2addr v2, p7

    .line 68
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;->bitmap:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v4, 0x43800000    # 256.0f

    mul-float/2addr v4, p5

    add-float v5, v1, v4

    add-float/2addr v4, v2

    invoke-direct {v3, v1, v2, v5, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 69
    goto :goto_0

    .line 70
    :cond_1
    return-void
.end method
