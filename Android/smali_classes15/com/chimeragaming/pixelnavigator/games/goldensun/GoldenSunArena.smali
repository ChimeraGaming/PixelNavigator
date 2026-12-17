.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunArena;
.super Ljava/lang/Object;
.source "GoldenSunArena.java"


# static fields
.field public static final HEIGHT:I = 0x70

.field public static final WIDTH:I = 0xf0


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static pixels([B[B)[I
    .locals 6

    .line 8
    if-eqz p0, :cond_4

    array-length v0, p0

    const v1, 0x8000

    if-lt v0, v1, :cond_4

    if-eqz p1, :cond_4

    array-length v0, p1

    const/16 v1, 0x200

    if-ge v0, v1, :cond_0

    goto :goto_3

    .line 9
    :cond_0
    const/16 v0, 0x100

    new-array v1, v0, [I

    const/16 v2, 0x6900

    new-array v2, v2, [I

    .line 10
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_1

    mul-int/lit8 v5, v4, 0x2

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->argb(I)I

    move-result v5

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 11
    :cond_1
    move p1, v3

    :goto_1
    const/16 v0, 0x70

    if-ge p1, v0, :cond_3

    move v0, v3

    :goto_2
    const/16 v4, 0xf0

    if-ge v0, v4, :cond_2

    .line 12
    shr-int/lit8 v4, p1, 0x3

    mul-int/lit8 v4, v4, 0x20

    shr-int/lit8 v5, v0, 0x3

    add-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x40

    and-int/lit8 v5, p1, 0x7

    shl-int/lit8 v5, v5, 0x3

    add-int/2addr v4, v5

    and-int/lit8 v5, v0, 0x7

    add-int/2addr v4, v5

    .line 13
    mul-int/lit16 v5, p1, 0xf0

    add-int/2addr v5, v0

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    aget v4, v1, v4

    aput v4, v2, v5

    .line 11
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 15
    :cond_3
    return-object v2

    .line 8
    :cond_4
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method
