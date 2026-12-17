.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects;
.super Ljava/lang/Object;
.source "DsvObjects.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static gate(IIFFZLcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;FF)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;
    .locals 4

    .line 19
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p5, :cond_0

    iget v2, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->x:F

    const/high16 v3, 0x42000000    # 32.0f

    sub-float v3, p6, v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    iget v2, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->x:F

    const/high16 v3, 0x43880000    # 272.0f

    add-float/2addr p6, v3

    cmpg-float p6, v2, p6

    if-gtz p6, :cond_0

    iget p6, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    const/high16 v2, 0x42e00000    # 112.0f

    sub-float v2, p7, v2

    cmpl-float p6, p6, v2

    if-ltz p6, :cond_0

    iget p6, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    add-float/2addr p7, v3

    cmpg-float p6, p6, p7

    if-gtz p6, :cond_0

    move p6, v0

    goto :goto_0

    :cond_0
    move p6, v1

    .line 21
    :goto_0
    const/4 p7, 0x0

    if-eqz p6, :cond_1

    iget-boolean v2, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->hidden:Z

    if-eqz v2, :cond_1

    return-object p7

    .line 22
    :cond_1
    if-eqz p6, :cond_2

    iget p1, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->spriteFrame:I

    .line 23
    :cond_2
    const/16 v2, 0xa

    if-ne p0, v2, :cond_5

    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;

    if-eqz p6, :cond_3

    iget p3, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    goto :goto_2

    :cond_3
    if-eqz p4, :cond_4

    const/16 p4, 0x60

    goto :goto_1

    :cond_4
    move p4, v1

    :goto_1
    int-to-float p4, p4

    sub-float/2addr p3, p4

    :goto_2
    invoke-direct {p0, p2, p3, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;-><init>(FFIZ)V

    return-object p0

    .line 24
    :cond_5
    const/16 p0, 0x30

    if-eqz p6, :cond_6

    iget p4, p5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->motion:I

    invoke-static {p0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_3

    :cond_6
    if-eqz p4, :cond_7

    move v1, p0

    .line 25
    :cond_7
    :goto_3
    if-ne v1, p0, :cond_8

    return-object p7

    .line 26
    :cond_8
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;

    int-to-float p4, v1

    sub-float/2addr p3, p4

    invoke-direct {p0, p2, p3, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;-><init>(FFIZ)V

    return-object p0
.end method

.method public static unloadedAffine(IZ)[F
    .locals 8

    .line 8
    const/4 v0, 0x0

    const/16 v1, 0x27

    if-eqz p1, :cond_1

    if-ne p0, v1, :cond_0

    const p1, 0xc000

    goto :goto_0

    :cond_0
    const/16 p1, 0x2000

    goto :goto_0

    :cond_1
    move p1, v0

    .line 9
    :goto_0
    int-to-double v2, p1

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x40f0000000000000L    # 65536.0

    div-double/2addr v2, v4

    .line 10
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x4070000000000000L    # 256.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-float p1, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-float v2, v2

    .line 11
    mul-float v3, p1, p1

    mul-float v4, v2, v2

    add-float/2addr v3, v4

    .line 12
    const/high16 v4, 0x43800000    # 256.0f

    mul-float/2addr p1, v4

    div-float/2addr p1, v3

    mul-float/2addr v2, v4

    div-float/2addr v2, v3

    .line 13
    if-ne p0, v1, :cond_2

    const/high16 v3, 0x43400000    # 192.0f

    goto :goto_1

    :cond_2
    const/high16 v3, 0x42d00000    # 104.0f

    :goto_1
    const/4 v4, 0x0

    if-ne p0, v1, :cond_3

    const/high16 v5, 0x43000000    # 128.0f

    goto :goto_2

    :cond_3
    move v5, v4

    .line 14
    :goto_2
    if-ne p0, v1, :cond_4

    const/high16 v6, 0x44b40000    # 1440.0f

    goto :goto_3

    :cond_4
    const/high16 v6, 0x44000000    # 512.0f

    :goto_3
    if-ne p0, v1, :cond_5

    const/high16 p0, 0x43100000    # 144.0f

    goto :goto_4

    :cond_5
    const/high16 p0, 0x42800000    # 64.0f

    .line 15
    :goto_4
    mul-float v1, p1, v3

    sub-float/2addr v6, v1

    mul-float v1, v2, v5

    sub-float/2addr v6, v1

    neg-float v1, v2

    mul-float/2addr v3, v2

    add-float/2addr p0, v3

    mul-float/2addr v5, p1

    sub-float/2addr p0, v5

    const/16 v3, 0x9

    new-array v3, v3, [F

    aput p1, v3, v0

    const/4 v0, 0x1

    aput v2, v3, v0

    const/4 v0, 0x2

    aput v6, v3, v0

    const/4 v0, 0x3

    aput v1, v3, v0

    const/4 v0, 0x4

    aput p1, v3, v0

    const/4 p1, 0x5

    aput p0, v3, p1

    const/4 p0, 0x6

    aput v4, v3, p0

    const/4 p0, 0x7

    aput v4, v3, p0

    const/high16 p0, 0x3f800000    # 1.0f

    const/16 p1, 0x8

    aput p0, v3, p1

    return-object v3
.end method
