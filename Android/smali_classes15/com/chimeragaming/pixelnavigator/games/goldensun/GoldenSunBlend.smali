.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;
.super Ljava/lang/Object;
.source "GoldenSunBlend.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static argb(I)I
    .locals 3

    .line 26
    and-int/lit8 v0, p0, 0x1f

    shr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x1f

    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    .line 27
    shl-int/lit8 v2, v0, 0x3

    shr-int/lit8 v0, v0, 0x2

    or-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    shl-int/lit8 v2, v1, 0x3

    shr-int/lit8 v1, v1, 0x2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    shl-int/lit8 v1, p0, 0x3

    shr-int/lit8 p0, p0, 0x2

    or-int/2addr p0, v1

    or-int/2addr p0, v0

    return p0
.end method

.method public static color(IIIIZIII)I
    .locals 4

    .line 7
    shr-int/lit8 v0, p5, 0x6

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 8
    const/4 v2, 0x1

    shl-int p2, v2, p2

    and-int/2addr p2, p5

    const/4 v3, 0x0

    if-eqz p2, :cond_0

    move p2, v2

    goto :goto_0

    :cond_0
    move p2, v3

    .line 9
    :goto_0
    add-int/lit8 p3, p3, 0x8

    shl-int p3, v2, p3

    and-int/2addr p3, p5

    if-eqz p3, :cond_1

    move v3, v2

    .line 10
    :cond_1
    const/16 p3, 0x10

    const/16 p5, 0x1f

    if-eqz v3, :cond_3

    if-nez p4, :cond_2

    if-ne v0, v2, :cond_3

    if-eqz p2, :cond_3

    .line 11
    :cond_2
    and-int/lit8 p2, p6, 0x1f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    shr-int/lit8 p4, p6, 0x8

    and-int/2addr p4, p5

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 12
    and-int/lit8 p4, p0, 0x1f

    mul-int/2addr p4, p2

    and-int/lit8 p6, p1, 0x1f

    mul-int/2addr p6, p3

    add-int/2addr p4, p6

    shr-int/lit8 p4, p4, 0x4

    invoke-static {p5, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 13
    shr-int/lit8 p6, p0, 0x5

    and-int/2addr p6, p5

    mul-int/2addr p6, p2

    shr-int/lit8 p7, p1, 0x5

    and-int/2addr p7, p5

    mul-int/2addr p7, p3

    add-int/2addr p6, p7

    shr-int/lit8 p6, p6, 0x4

    invoke-static {p5, p6}, Ljava/lang/Math;->min(II)I

    move-result p6

    .line 14
    shr-int/lit8 p0, p0, 0xa

    and-int/2addr p0, p5

    mul-int/2addr p0, p2

    shr-int/lit8 p1, p1, 0xa

    and-int/2addr p1, p5

    mul-int/2addr p1, p3

    add-int/2addr p0, p1

    shr-int/lit8 p0, p0, 0x4

    invoke-static {p5, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 15
    shl-int/lit8 p1, p6, 0x5

    or-int/2addr p1, p4

    shl-int/lit8 p0, p0, 0xa

    or-int/2addr p0, p1

    return p0

    .line 17
    :cond_3
    if-eqz p2, :cond_6

    const/4 p1, 0x2

    if-eq v0, p1, :cond_4

    if-ne v0, v1, :cond_6

    .line 18
    :cond_4
    and-int/lit8 p2, p7, 0x1f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    and-int/lit8 p3, p0, 0x1f

    shr-int/lit8 p4, p0, 0x5

    and-int/2addr p4, p5

    shr-int/lit8 p0, p0, 0xa

    and-int/2addr p0, p5

    .line 19
    if-ne v0, p1, :cond_5

    rsub-int/lit8 p1, p3, 0x1f

    mul-int/2addr p1, p2

    shr-int/lit8 p1, p1, 0x4

    add-int/2addr p3, p1

    rsub-int/lit8 p1, p4, 0x1f

    mul-int/2addr p1, p2

    shr-int/lit8 p1, p1, 0x4

    add-int/2addr p4, p1

    rsub-int/lit8 p1, p0, 0x1f

    mul-int/2addr p1, p2

    shr-int/lit8 p1, p1, 0x4

    add-int/2addr p0, p1

    goto :goto_1

    .line 20
    :cond_5
    mul-int p1, p3, p2

    shr-int/lit8 p1, p1, 0x4

    sub-int/2addr p3, p1

    mul-int p1, p4, p2

    shr-int/lit8 p1, p1, 0x4

    sub-int/2addr p4, p1

    mul-int/2addr p2, p0

    shr-int/lit8 p1, p2, 0x4

    sub-int/2addr p0, p1

    .line 21
    :goto_1
    shl-int/lit8 p1, p4, 0x5

    or-int/2addr p1, p3

    shl-int/lit8 p0, p0, 0xa

    or-int/2addr p0, p1

    return p0

    .line 23
    :cond_6
    return p0
.end method

.method public static nativeColor(I)I
    .locals 2

    .line 29
    shr-int/lit8 v0, p0, 0x13

    and-int/lit8 v0, v0, 0x1f

    shr-int/lit8 v1, p0, 0xb

    and-int/lit8 v1, v1, 0x1f

    shl-int/lit8 v1, v1, 0x5

    or-int/2addr v0, v1

    shr-int/lit8 p0, p0, 0x3

    and-int/lit8 p0, p0, 0x1f

    shl-int/lit8 p0, p0, 0xa

    or-int/2addr p0, v0

    return p0
.end method
