.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoAtlasWindowPosition;
.super Ljava/lang/Object;
.source "TreJohtoAtlasWindowPosition.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static follow(IIII)I
    .locals 1

    .line 13
    if-lez p2, :cond_2

    if-ltz p3, :cond_2

    mul-int/lit8 v0, p3, 0x2

    if-ge v0, p2, :cond_2

    .line 16
    sub-int v0, p1, p0

    .line 17
    if-ge v0, p3, :cond_0

    sub-int/2addr p1, p3

    return p1

    .line 18
    :cond_0
    sub-int/2addr p2, p3

    add-int/lit8 p2, p2, -0x1

    .line 19
    if-le v0, p2, :cond_1

    sub-int/2addr p1, p2

    return p1

    .line 20
    :cond_1
    return p0

    .line 14
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid atlas window band"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
