.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;
.super Ljava/lang/Object;
.source "Bof2GbaOffscreenActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Key"
.end annotation


# instance fields
.field final count:I

.field final graphicsHash:I

.field final paletteBank:I

.field final paletteHash:I

.field final pose:I

.field final resource:I

.field final shape:I

.field final slot:I


# direct methods
.method constructor <init>(IIIIIIII)V
    .locals 0

    .line 422
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 423
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->pose:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->count:I

    .line 424
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->shape:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteBank:I

    .line 425
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteHash:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->graphicsHash:I

    .line 426
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 434
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 435
    :cond_0
    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;

    .line 436
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->pose:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->pose:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->count:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->count:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->shape:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->shape:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteBank:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteBank:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteHash:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteHash:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->graphicsHash:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->graphicsHash:I

    if-ne v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 428
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->resource:I

    .line 429
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->slot:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->pose:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->count:I

    add-int/2addr v0, v1

    .line 430
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->shape:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteBank:I

    add-int/2addr v0, v1

    .line 431
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->paletteHash:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;->graphicsHash:I

    add-int/2addr v0, v1

    return v0
.end method
