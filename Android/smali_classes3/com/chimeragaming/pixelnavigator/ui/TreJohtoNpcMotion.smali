.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;
.super Ljava/lang/Object;
.source "TreJohtoNpcMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([BI)I
    .locals 0

    .line 4
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(II)[I
    .locals 0

    .line 4
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->dimensions(II)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(I)Z
    .locals 0

    .line 4
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->hidden(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(I)I
    .locals 0

    .line 4
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->screenX(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(I)I
    .locals 0

    .line 4
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->screenY(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(II)I
    .locals 0

    .line 4
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->wrappedDelta(II)I

    move-result p0

    return p0
.end method

.method private static dimensions(II)[I
    .locals 5

    .line 148
    ushr-int/lit8 p0, p0, 0xe

    and-int/lit8 p0, p0, 0x3

    .line 149
    ushr-int/lit8 p1, p1, 0xe

    and-int/lit8 p1, p1, 0x3

    .line 150
    const/16 v0, 0x8

    if-nez p0, :cond_0

    .line 151
    shl-int p0, v0, p1

    .line 152
    filled-new-array {p0, p0}, [I

    move-result-object p0

    return-object p0

    .line 154
    :cond_0
    const/4 v1, 0x1

    const/16 v2, 0x40

    const/16 v3, 0x10

    const/16 v4, 0x20

    if-ne p0, v1, :cond_1

    .line 155
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object p0

    .line 156
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object v0

    .line 157
    aget p0, p0, p1

    aget p1, v0, p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 159
    :cond_1
    const/4 v1, 0x2

    if-ne p0, v1, :cond_2

    .line 160
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object p0

    .line 161
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object v0

    .line 162
    aget p0, p0, p1

    aget p1, v0, p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 164
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 168
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static hidden(I)Z
    .locals 1

    .line 144
    and-int/lit16 v0, p0, 0x100

    if-nez v0, :cond_0

    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static position([BIIFFII)[F
    .locals 13

    .line 117
    move-object v0, p0

    move v1, p1

    move v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_9

    array-length v4, v0

    const/16 v5, 0x400

    if-lt v4, v5, :cond_9

    if-ltz v1, :cond_9

    const/16 v4, 0x80

    if-ge v1, v4, :cond_9

    if-ltz v2, :cond_9

    if-ge v2, v4, :cond_9

    if-ne v1, v2, :cond_0

    goto/16 :goto_4

    .line 119
    :cond_0
    mul-int/lit8 v1, v1, 0x8

    .line 120
    mul-int/lit8 v2, v2, 0x8

    .line 121
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result v4

    .line 122
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result v5

    .line 123
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->hidden(I)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->hidden(I)Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_3

    .line 124
    :cond_1
    const/4 v6, 0x2

    add-int/2addr v1, v6

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result v7

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->dimensions(II)[I

    move-result-object v7

    .line 125
    add-int/2addr v2, v6

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result v8

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->dimensions(II)[I

    move-result-object v8

    .line 126
    if-eqz v7, :cond_7

    if-eqz v8, :cond_7

    const/4 v9, 0x0

    aget v10, v7, v9

    const/16 v11, 0x10

    if-lt v10, v11, :cond_7

    const/4 v10, 0x1

    aget v12, v7, v10

    if-ge v12, v11, :cond_2

    goto/16 :goto_2

    .line 128
    :cond_2
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x1ff

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->screenX(I)I

    move-result v1

    .line 129
    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->screenY(I)I

    move-result v4

    .line 130
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->half([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x1ff

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->screenX(I)I

    move-result v0

    .line 131
    and-int/lit16 v2, v5, 0xff

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->screenY(I)I

    move-result v2

    .line 132
    int-to-float v1, v1

    aget v5, v7, v9

    int-to-float v5, v5

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v5, v11

    add-float/2addr v1, v5

    int-to-float v0, v0

    sub-float/2addr v1, v0

    aget v0, v8, v9

    int-to-float v0, v0

    mul-float/2addr v0, v11

    sub-float/2addr v1, v0

    .line 134
    aget v0, v7, v10

    add-int/2addr v4, v0

    sub-int/2addr v4, v2

    aget v0, v8, v10

    sub-int/2addr v4, v0

    int-to-float v0, v4

    .line 135
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x43700000    # 240.0f

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x43200000    # 160.0f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_3

    goto :goto_1

    .line 136
    :cond_3
    const/high16 v2, 0x41800000    # 16.0f

    div-float/2addr v1, v2

    add-float v1, p3, v1

    .line 137
    div-float/2addr v0, v2

    add-float v0, p4, v0

    .line 138
    move/from16 v2, p5

    int-to-float v2, v2

    sub-float v2, v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x3fa00000    # 1.25f

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_5

    move/from16 v2, p6

    int-to-float v2, v2

    sub-float v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    goto :goto_0

    .line 140
    :cond_4
    new-array v2, v6, [F

    aput v1, v2, v9

    aput v0, v2, v10

    return-object v2

    .line 139
    :cond_5
    :goto_0
    return-object v3

    .line 135
    :cond_6
    :goto_1
    return-object v3

    .line 127
    :cond_7
    :goto_2
    return-object v3

    .line 123
    :cond_8
    :goto_3
    return-object v3

    .line 118
    :cond_9
    :goto_4
    return-object v3
.end method

.method private static screenX(I)I
    .locals 1

    .line 175
    const/16 v0, 0x100

    if-le p0, v0, :cond_0

    add-int/lit16 p0, p0, -0x200

    :cond_0
    return p0
.end method

.method private static screenY(I)I
    .locals 1

    .line 176
    const/16 v0, 0xa0

    if-le p0, v0, :cond_0

    add-int/lit16 p0, p0, -0x100

    :cond_0
    return p0
.end method

.method private static wrappedDelta(II)I
    .locals 0

    .line 172
    sub-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x100

    and-int/lit16 p0, p0, 0x1ff

    add-int/lit16 p0, p0, -0x100

    return p0
.end method
