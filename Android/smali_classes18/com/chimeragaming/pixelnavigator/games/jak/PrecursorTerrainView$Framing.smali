.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Framing"
.end annotation


# instance fields
.field final aspect:F

.field final farPlane:F

.field final fullDistance:F

.field final overviewDistance:F

.field final span:F

.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>([FF)V
    .locals 13

    .line 648
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 649
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->aspect:F

    .line 650
    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x3

    aget v3, p1, v2

    add-float/2addr v1, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->x:F

    .line 651
    const/4 v1, 0x1

    aget v4, p1, v1

    const/4 v5, 0x4

    aget v6, p1, v5

    aget v1, p1, v1

    sub-float/2addr v6, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v1

    add-float/2addr v4, v6

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->y:F

    .line 652
    const/4 v1, 0x2

    aget v4, p1, v1

    const/4 v6, 0x5

    aget v7, p1, v6

    add-float/2addr v4, v7

    mul-float/2addr v4, v3

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->z:F

    .line 653
    aget v3, p1, v2

    aget v0, p1, v0

    sub-float/2addr v3, v0

    aget v0, p1, v6

    aget v1, p1, v1

    sub-float/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->span:F

    .line 654
    const-wide v0, 0x4031800000000000L    # 17.5

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->tan(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3f75c28f    # 0.96f

    mul-float/2addr v0, v1

    .line 655
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->x:F

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->y:F

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->z:F

    move-object v7, p1

    move v11, v0

    move v12, p2

    invoke-static/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2300([FFFFFF)F

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->overviewDistance:F

    .line 657
    aget v1, p1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->x:F

    sub-float/2addr v1, v2

    float-to-double v1, v1

    aget v3, p1, v6

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->z:F

    sub-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 658
    float-to-double v1, v1

    aget p1, p1, v5

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->y:F

    sub-float/2addr p1, v3

    float-to-double v3, p1

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float p1, v1

    .line 659
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr v0, p2

    .line 660
    div-float/2addr v1, v0

    float-to-double v0, v1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p2, v0

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->fullDistance:F

    .line 661
    const/high16 p2, 0x41000000    # 8.0f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->span:F

    mul-float/2addr v0, p2

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->fullDistance:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    add-float/2addr p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->farPlane:F

    .line 662
    return-void
.end method


# virtual methods
.method distance(F)F
    .locals 3

    .line 665
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->overviewDistance:F

    div-float/2addr v0, p1

    return v0

    .line 666
    :cond_0
    sub-float/2addr v0, p1

    const p1, 0x3f073eca

    div-float/2addr v0, p1

    .line 667
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->overviewDistance:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->fullDistance:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->overviewDistance:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    add-float/2addr p1, v1

    return p1
.end method
