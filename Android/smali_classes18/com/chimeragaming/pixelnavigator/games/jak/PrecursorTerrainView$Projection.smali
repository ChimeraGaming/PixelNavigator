.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Projection"
.end annotation


# instance fields
.field private final followedPlayer:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

.field final heading:F

.field private final height:I

.field private final m:[F

.field private final width:I


# direct methods
.method constructor <init>([FIILcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;F)V
    .locals 0

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->heading:F

    .line 256
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->height:I

    .line 257
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->followedPlayer:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    .line 258
    return-void
.end method


# virtual methods
.method player(FFF[F)Z
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->followedPlayer:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    .line 262
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->x:F

    iget p2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    iget p3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->z:F

    :goto_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result p1

    return p1
.end method

.method point(FFF[F)Z
    .locals 6

    .line 266
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    mul-float/2addr v0, p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/4 v2, 0x7

    aget v1, v1, v2

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/16 v2, 0xb

    aget v1, v1, v2

    mul-float/2addr v1, p3

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/16 v2, 0xf

    aget v1, v1, v2

    add-float/2addr v0, v1

    .line 267
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_0

    return v2

    .line 268
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    aget v1, v1, v2

    mul-float/2addr v1, p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/4 v4, 0x4

    aget v3, v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v1, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/16 v4, 0x8

    aget v3, v3, v4

    mul-float/2addr v3, p3

    add-float/2addr v1, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/16 v4, 0xc

    aget v3, v3, v4

    add-float/2addr v1, v3

    div-float/2addr v1, v0

    .line 269
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    mul-float/2addr v3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/4 v5, 0x5

    aget p1, p1, v5

    mul-float/2addr p1, p2

    add-float/2addr v3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/16 p2, 0x9

    aget p1, p1, p2

    mul-float/2addr p1, p3

    add-float/2addr v3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->m:[F

    const/16 p2, 0xd

    aget p1, p1, p2

    add-float/2addr v3, p1

    div-float/2addr v3, v0

    .line 270
    const/high16 p1, 0x3f800000    # 1.0f

    add-float/2addr v1, p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->width:I

    int-to-float p2, p2

    mul-float/2addr v1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr v1, p2

    aput v1, p4, v2

    .line 271
    sub-float/2addr p1, v3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->height:I

    int-to-float p3, p3

    mul-float/2addr p1, p3

    mul-float/2addr p1, p2

    aput p1, p4, v4

    .line 272
    return v4
.end method
