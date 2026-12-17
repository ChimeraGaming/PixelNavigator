.class public final Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;
.super Ljava/lang/Object;

.field private final position:Landroid/graphics/PointF;
.field private startX:F
.field private startY:F
.field private targetX:F
.field private targetY:F
.field private startMs:J

.method public constructor <init>(FF)V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct {v0, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->position:Landroid/graphics/PointF;
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startX:F
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startY:F
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetX:F
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetY:F
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startMs:J
    return-void
.end method

.method public final getPosition()Landroid/graphics/PointF;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->position:Landroid/graphics/PointF;
    return-object v0
.end method

.method private final interpolate(J)Z
    .locals 5
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startMs:J
    sub-long v0, p1, v0
    long-to-float v0, v0
    const/high16 v1, 0x428c0000    # 70.0f
    div-float/2addr v0, v1
    const/4 v1, 0x0
    cmpg-float v2, v0, v1
    if-gez v2, :eclat_fraction_nonnegative
    move v0, v1
    :eclat_fraction_nonnegative
    const/high16 v1, 0x3f800000    # 1.0f
    cmpl-float v2, v0, v1
    if-lez v2, :eclat_fraction_ready
    move v0, v1
    :eclat_fraction_ready
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->position:Landroid/graphics/PointF;
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startX:F
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetX:F
    sub-float/2addr v3, v2
    mul-float/2addr v3, v0
    add-float/2addr v2, v3
    iput v2, v1, Landroid/graphics/PointF;->x:F
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startY:F
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetY:F
    sub-float/2addr v3, v2
    mul-float/2addr v3, v0
    add-float/2addr v2, v3
    iput v2, v1, Landroid/graphics/PointF;->y:F
    const/high16 v1, 0x3f800000    # 1.0f
    cmpg-float v0, v0, v1
    if-ltz v0, :eclat_still_moving
    const/4 v0, 0x0
    return v0
    :eclat_still_moving
    const/4 v0, 0x1
    return v0
.end method

.method public final update(FF)Z
    .locals 7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetX:F
    cmpl-float v3, v2, p1
    if-nez v3, :eclat_new_target
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetY:F
    cmpl-float v3, v2, p2
    if-eqz v3, :eclat_target_ready
    :eclat_new_target
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->interpolate(J)Z
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->position:Landroid/graphics/PointF;
    iget v3, v2, Landroid/graphics/PointF;->x:F
    sub-float v4, p1, v3
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F
    move-result v4
    const/high16 v5, 0x40600000    # 3.5f
    cmpl-float v4, v4, v5
    if-gtz v4, :eclat_large_jump
    iget v4, v2, Landroid/graphics/PointF;->y:F
    sub-float v6, p2, v4
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F
    move-result v6
    cmpl-float v5, v6, v5
    if-gtz v5, :eclat_large_jump
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startX:F
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startY:F
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetX:F
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetY:F
    const-wide/16 v2, 0x8
    sub-long/2addr v0, v2
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startMs:J
    add-long/2addr v0, v2
    goto :eclat_target_ready
    :eclat_large_jump
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startX:F
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startY:F
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetX:F
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->targetY:F
    iput p1, v2, Landroid/graphics/PointF;->x:F
    iput p2, v2, Landroid/graphics/PointF;->y:F
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->startMs:J
    const/4 v0, 0x0
    return v0
    :eclat_target_ready
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;->interpolate(J)Z
    move-result v0
    return v0
.end method
