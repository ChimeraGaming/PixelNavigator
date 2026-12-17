.class final Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;
.super Ljava/lang/Object;
.source "MonomythMapLayers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MapData"
.end annotation


# instance fields
.field final border:[I

.field final cells:[B

.field final colors:[I

.field final height:I

.field final ink:[Z

.field final key:Ljava/lang/String;

.field final mask:Landroid/graphics/Paint;

.field final paint:Landroid/graphics/Paint;

.field final resource:[B

.field final tiles:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final width:I


# direct methods
.method constructor <init>(Ljava/lang/String;II[B[B[I)V
    .locals 6

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    const/16 v0, 0x100

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->colors:[I

    .line 92
    const/16 v1, 0xc00

    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->ink:[Z

    .line 93
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->mask:Landroid/graphics/Paint;

    .line 94
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData$1;

    const/16 v2, 0x60

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x1

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;IFZ)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->tiles:Ljava/util/LinkedHashMap;

    .line 96
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->key:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->height:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->resource:[B

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->cells:[B

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->border:[I

    .line 97
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->mask:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->mask:Landroid/graphics/Paint;

    new-instance p3, Landroid/graphics/PorterDuffXfermode;

    sget-object p5, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p3, p5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 98
    move p1, p2

    :goto_0
    if-ge p1, v0, :cond_0

    mul-int/lit8 p3, p1, 0x2

    const p5, 0x8000

    add-int/2addr p3, p5

    invoke-static {p4, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->access$000([BI)I

    move-result p3

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->colors:[I

    and-int/lit8 p6, p3, 0x1f

    mul-int/lit16 p6, p6, 0xff

    div-int/lit8 p6, p6, 0x1f

    shl-int/lit8 p6, p6, 0x10

    const/high16 v1, -0x1000000

    or-int/2addr p6, v1

    ushr-int/lit8 v1, p3, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0x1fe

    div-int/lit8 v1, v1, 0x3f

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p6, v1

    ushr-int/lit8 p3, p3, 0xa

    and-int/lit8 p3, p3, 0x1f

    mul-int/lit16 p3, p3, 0xff

    div-int/lit8 p3, p3, 0x1f

    or-int/2addr p3, p6

    aput p3, p5, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 99
    :cond_0
    move p1, p2

    :goto_1
    const/16 p3, 0x400

    if-ge p1, p3, :cond_5

    move p3, v4

    :goto_2
    const/4 p5, 0x3

    if-ge p3, p5, :cond_4

    .line 100
    mul-int/lit8 p5, p1, 0x18

    const p6, 0x8200

    add-int/2addr p5, p6

    mul-int/lit8 p6, p3, 0x8

    add-int/2addr p5, p6

    .line 101
    move p6, p2

    :goto_3
    const/4 v0, 0x4

    if-ge p6, v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->ink:[Z

    mul-int/lit16 v1, p3, 0x400

    add-int/2addr v1, p1

    aget-boolean v0, v0, v1

    if-nez v0, :cond_3

    .line 102
    mul-int/lit8 v0, p6, 0x2

    add-int/2addr v0, p5

    invoke-static {p4, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->access$000([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x3ff

    const/16 v2, 0x20

    mul-int/2addr v0, v2

    .line 103
    move v3, p2

    :goto_4
    if-ge v3, v2, :cond_2

    add-int v5, v0, v3

    aget-byte v5, p4, v5

    if-eqz v5, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->ink:[Z

    aput-boolean v4, v0, v1

    goto :goto_5

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 101
    :cond_2
    :goto_5
    add-int/lit8 p6, p6, 0x1

    goto :goto_3

    .line 99
    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 106
    :cond_5
    return-void
.end method


# virtual methods
.method cell(II)I
    .locals 2

    .line 108
    if-ltz p1, :cond_2

    if-ltz p2, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->width:I

    if-ge p1, v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->height:I

    if-lt p2, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->cells:[B

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->width:I

    mul-int/2addr v1, p2

    add-int/2addr v1, p1

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->access$000([BI)I

    move-result v0

    const/16 v1, 0x3ff

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->border:[I

    and-int/lit8 p2, p2, 0x1

    mul-int/lit8 p2, p2, 0x2

    and-int/lit8 p1, p1, 0x1

    add-int/2addr p2, p1

    aget v0, v0, p2

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method hasInk(II)Z
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->ink:[Z

    mul-int/lit16 p2, p2, 0x400

    add-int/2addr p1, p2

    aget-boolean p1, v0, p1

    return p1
.end method

.method layer(II)Landroid/graphics/Bitmap;
    .locals 17

    .line 110
    move-object/from16 v0, p0

    move/from16 v1, p2

    mul-int/lit16 v2, v1, 0x400

    add-int v2, p1, v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->tiles:Ljava/util/LinkedHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    return-object v3

    .line 111
    :cond_0
    const/16 v3, 0x100

    new-array v3, v3, [I

    mul-int/lit8 v4, p1, 0x18

    const v5, 0x8200

    add-int/2addr v4, v5

    const/16 v5, 0x8

    mul-int/2addr v1, v5

    add-int/2addr v4, v1

    .line 112
    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x4

    const/16 v8, 0x10

    if-ge v6, v7, :cond_6

    .line 113
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->resource:[B

    mul-int/lit8 v10, v6, 0x2

    add-int/2addr v10, v4

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->access$000([BI)I

    move-result v9

    and-int/lit16 v10, v9, 0x3ff

    mul-int/lit8 v10, v10, 0x20

    ushr-int/lit8 v11, v9, 0xc

    mul-int/2addr v11, v8

    .line 114
    const/4 v12, 0x0

    :goto_1
    if-ge v12, v5, :cond_5

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v5, :cond_4

    .line 115
    and-int/lit16 v14, v9, 0x400

    if-nez v14, :cond_1

    move v14, v13

    goto :goto_3

    :cond_1
    rsub-int/lit8 v14, v13, 0x7

    :goto_3
    and-int/lit16 v15, v9, 0x800

    if-nez v15, :cond_2

    move v15, v12

    goto :goto_4

    :cond_2
    rsub-int/lit8 v15, v12, 0x7

    .line 116
    :goto_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->resource:[B

    mul-int/2addr v15, v7

    add-int/2addr v15, v10

    div-int/lit8 v16, v14, 0x2

    add-int v15, v15, v16

    aget-byte v1, v1, v15

    and-int/lit16 v1, v1, 0xff

    and-int/lit8 v14, v14, 0x1

    mul-int/2addr v14, v7

    shr-int/2addr v1, v14

    and-int/lit8 v1, v1, 0xf

    .line 117
    if-eqz v1, :cond_3

    div-int/lit8 v14, v6, 0x2

    mul-int/2addr v14, v5

    add-int/2addr v14, v12

    mul-int/2addr v14, v8

    rem-int/lit8 v15, v6, 0x2

    mul-int/2addr v15, v5

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->colors:[I

    add-int/2addr v1, v11

    aget v1, v15, v1

    aput v1, v3, v14

    .line 114
    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 112
    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 120
    :cond_6
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v8, v8, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Bitmap;->setDensity(I)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers$MapData;->tiles:Ljava/util/LinkedHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method
