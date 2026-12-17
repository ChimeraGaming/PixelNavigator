.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;
.super Ljava/lang/Object;
.source "TreJohtoStartMenuPixels.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;
    }
.end annotation


# static fields
.field private static final ARROW:[I

.field private static final BAG:[I

.field private static final HEIGHT:I = 0xa0

.field private static final POK:[I

.field private static final WIDTH:I = 0xf0


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 8
    const/16 v0, 0x9

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->POK:[I

    .line 11
    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->BAG:[I

    .line 14
    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->ARROW:[I

    return-void

    :array_0
    .array-data 4
        0x3c722
        0x228a4
        0x228a8
        0x228b0
        0x228b0
        0x3c8b0
        0x208a8
        0x208a4
        0x20722
    .end array-data

    :array_1
    .array-data 4
        0x3c71c
        0x228a2
        0x228a0
        0x228a0
        0x3c8a0
        0x22fa6
        0x228a2
        0x228a2
        0x3c89c
    .end array-data

    :array_2
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x5
        0x4
        0x3
        0x2
        0x1
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cursor([III)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;
    .locals 13

    .line 88
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    const v1, 0x7fffffff

    const/4 v2, -0x1

    invoke-direct {v0, p1, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;-><init>(III)V

    .line 89
    if-ltz p1, :cond_9

    add-int/lit8 v1, p1, 0x4

    const/16 v3, 0xf0

    if-lt v1, v3, :cond_0

    goto :goto_6

    .line 90
    :cond_0
    const/4 v1, -0x7

    :goto_0
    const/4 v4, 0x7

    if-gt v1, v4, :cond_8

    .line 91
    move v4, v2

    :goto_1
    const/4 v5, 0x1

    if-gt v4, v5, :cond_7

    .line 92
    mul-int/lit8 v6, v1, 0x10

    add-int/2addr v6, p2

    add-int/2addr v6, v4

    .line 93
    if-ltz v6, :cond_6

    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->ARROW:[I

    array-length v7, v7

    add-int/2addr v7, v6

    const/16 v8, 0xa0

    if-le v7, v8, :cond_1

    goto :goto_5

    .line 94
    :cond_1
    nop

    .line 95
    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    :goto_2
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->ARROW:[I

    array-length v10, v10

    if-ge v8, v10, :cond_5

    .line 96
    move v10, v7

    :goto_3
    const/4 v11, 0x5

    if-ge v10, v11, :cond_4

    .line 97
    sget-object v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->ARROW:[I

    aget v11, v11, v8

    if-ge v10, v11, :cond_2

    move v11, v5

    goto :goto_4

    :cond_2
    move v11, v7

    .line 98
    :goto_4
    add-int v12, v6, v8

    mul-int/2addr v12, v3

    add-int/2addr v12, p1

    add-int/2addr v12, v10

    aget v12, p0, v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->dark(I)Z

    move-result v12

    if-eq v12, v11, :cond_3

    .line 99
    add-int/lit8 v9, v9, 0x1

    .line 96
    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 95
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 102
    :cond_5
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->errors:I

    if-ge v9, v5, :cond_6

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    invoke-direct {v0, p1, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;-><init>(III)V

    .line 91
    :cond_6
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 90
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 105
    :cond_8
    return-object v0

    .line 89
    :cond_9
    :goto_6
    return-object v0
.end method

.method private static dark(I)Z
    .locals 2

    .line 109
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x96

    if-ge v0, v1, :cond_0

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    if-ge v0, v1, :cond_0

    and-int/lit16 p0, p0, 0xff

    if-ge p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static detect([I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;
    .locals 6

    .line 51
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    array-length v1, p0

    const v2, 0x9600

    if-ge v1, v2, :cond_0

    goto :goto_2

    .line 52
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->POK:[I

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->word([I[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    move-result-object v1

    .line 53
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->BAG:[I

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->word([I[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    move-result-object v2

    .line 54
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->errors:I

    const/4 v4, 0x5

    if-gt v3, v4, :cond_4

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->errors:I

    if-gt v3, v4, :cond_4

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->x:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->x:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_4

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->y:I

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->y:I

    sub-int/2addr v3, v5

    add-int/lit8 v3, v3, -0x10

    .line 55
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v4, :cond_1

    goto :goto_1

    .line 56
    :cond_1
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->x:I

    add-int/lit8 v3, v3, -0x7

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->y:I

    invoke-static {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->cursor([III)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    move-result-object p0

    .line 57
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->errors:I

    const/4 v4, 0x4

    if-le v3, v4, :cond_2

    return-object v0

    .line 58
    :cond_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->y:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->y:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->y:I

    invoke-direct {v3, v1, v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;-><init>(III)V

    .line 59
    const/4 p0, 0x0

    invoke-virtual {v3, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->stepsTo(Z)I

    move-result p0

    const/high16 v1, -0x80000000

    if-ne p0, v1, :cond_3

    goto :goto_0

    :cond_3
    move-object v0, v3

    :goto_0
    return-object v0

    .line 55
    :cond_4
    :goto_1
    return-object v0

    .line 51
    :cond_5
    :goto_2
    return-object v0
.end method

.method private static light(I)Z
    .locals 2

    .line 114
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xe1

    if-le v0, v1, :cond_0

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    if-le v0, v1, :cond_0

    and-int/lit16 p0, p0, 0xff

    if-le p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static panelSuspected([I)Z
    .locals 3

    .line 63
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    array-length v1, p0

    const v2, 0x9600

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    const/16 v1, 0x5e6e

    aget v1, p0, v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->light(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x5ea6

    aget v1, p0, v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->light(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x5eae

    aget p0, p0, v1

    .line 65
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->dark(I)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 64
    :goto_0
    return v0

    .line 63
    :cond_2
    :goto_1
    return v0
.end method

.method private static word([I[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;
    .locals 10

    .line 69
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    const/4 v1, -0x1

    const v2, 0x7fffffff

    invoke-direct {v0, v1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;-><init>(III)V

    .line 70
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x84

    if-ge v2, v3, :cond_6

    .line 71
    const/16 v3, 0xaa

    :goto_1
    const/16 v4, 0xc8

    if-gt v3, v4, :cond_5

    .line 72
    nop

    .line 73
    move v4, v1

    move v5, v4

    :goto_2
    array-length v6, p1

    if-ge v4, v6, :cond_3

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->errors:I

    if-ge v5, v6, :cond_3

    .line 74
    aget v6, p1, v4

    .line 75
    move v7, v1

    :goto_3
    const/16 v8, 0x12

    if-ge v7, v8, :cond_2

    .line 76
    rsub-int/lit8 v8, v7, 0x11

    const/4 v9, 0x1

    shl-int v8, v9, v8

    and-int/2addr v8, v6

    if-eqz v8, :cond_0

    goto :goto_4

    :cond_0
    move v9, v1

    .line 77
    :goto_4
    add-int v8, v2, v4

    mul-int/lit16 v8, v8, 0xf0

    add-int/2addr v8, v3

    add-int/2addr v8, v7

    aget v8, p0, v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->dark(I)Z

    move-result v8

    if-eq v8, v9, :cond_1

    .line 78
    add-int/lit8 v5, v5, 0x1

    .line 75
    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 73
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 81
    :cond_3
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;->errors:I

    if-ge v5, v4, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;

    invoke-direct {v0, v3, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$Match;-><init>(III)V

    .line 71
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 70
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 84
    :cond_6
    return-object v0
.end method
