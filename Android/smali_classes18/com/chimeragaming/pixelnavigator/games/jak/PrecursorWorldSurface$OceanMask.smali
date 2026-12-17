.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;
.super Ljava/lang/Object;
.source "PrecursorWorldSurface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OceanMask"
.end annotation


# instance fields
.field final color:I

.field final height:I

.field private pending:I

.field final pixels:[I

.field private spans:[I

.field final width:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;I)V
    .locals 8

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    .line 42
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    .line 43
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->color:I

    .line 44
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    mul-int/2addr p2, v0

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    .line 45
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    mul-int/lit8 p2, p2, 0x2

    const/16 v0, 0x10

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    .line 46
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 47
    return-void
.end method

.method private clearFrom(II)V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    mul-int/2addr v1, p2

    add-int/2addr v1, p1

    aget v0, v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->color:I

    if-eq v0, v1, :cond_0

    return-void

    .line 62
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearSpan(II)I

    .line 63
    :goto_0
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    if-lez p1, :cond_3

    .line 64
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    aget p1, p1, p2

    .line 65
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    aget p2, p2, v0

    .line 66
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    div-int v0, p2, v0

    .line 67
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    mul-int/2addr v1, v0

    sub-int/2addr p2, v1

    .line 68
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    mul-int/2addr v1, v0

    sub-int/2addr p1, v1

    .line 69
    if-lez v0, :cond_1

    add-int/lit8 v1, v0, -0x1

    invoke-direct {p0, p2, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->visitRow(III)V

    .line 70
    :cond_1
    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    if-ge v0, v1, :cond_2

    invoke-direct {p0, p2, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->visitRow(III)V

    .line 71
    :cond_2
    goto :goto_0

    .line 72
    :cond_3
    return-void
.end method

.method private clearSpan(II)I
    .locals 4

    .line 81
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    mul-int/2addr p2, v0

    .line 82
    move v0, p1

    .line 83
    :goto_0
    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    add-int v2, p2, v0

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->color:I

    if-ne v1, v2, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 84
    :cond_0
    :goto_1
    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    add-int v3, p2, p1

    add-int/lit8 v3, v3, 0x1

    aget v2, v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->color:I

    if-ne v2, v3, :cond_1

    move p1, v1

    goto :goto_1

    .line 85
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    add-int/2addr v0, p2

    add-int/2addr p2, p1

    add-int/lit8 v2, p2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Ljava/util/Arrays;->fill([IIII)V

    .line 86
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    add-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    array-length v2, v2

    if-le v1, v2, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    .line 87
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    aput v0, v1, v2

    .line 88
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->spans:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pending:I

    aput p2, v0, v1

    .line 89
    return p1
.end method

.method private visitRow(III)V
    .locals 2

    .line 75
    nop

    :goto_0
    if-gt p1, p2, :cond_1

    .line 76
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    mul-int/2addr v1, p3

    add-int/2addr v1, p1

    aget v0, v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->color:I

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearSpan(II)I

    move-result p1

    .line 75
    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 78
    :cond_1
    return-void
.end method


# virtual methods
.method clearBorder()V
    .locals 4

    .line 50
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    .line 51
    invoke-direct {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearFrom(II)V

    .line 52
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    sub-int/2addr v2, v3

    invoke-direct {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearFrom(II)V

    .line 50
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_0
    move v1, v3

    :goto_1
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_1

    .line 55
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearFrom(II)V

    .line 56
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    sub-int/2addr v2, v3

    invoke-direct {p0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearFrom(II)V

    .line 54
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 58
    :cond_1
    return-void
.end method

.method writeTo(Landroid/graphics/Bitmap;)V
    .locals 8

    .line 93
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->pixels:[I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->width:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->height:I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 94
    return-void
.end method
