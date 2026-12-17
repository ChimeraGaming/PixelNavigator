.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;
.super Ljava/lang/Object;
.source "TreJohtoTouchMapper.java"


# static fields
.field public static final A:I = 0x1

.field public static final B:I = 0x2

.field public static final DOWN:I = 0x80

.field private static final HEIGHT:I = 0xa0

.field public static final LEFT:I = 0x20

.field private static final NONE:[I

.field public static final RIGHT:I = 0x10

.field public static final UP:I = 0x40

.field private static final WIDTH:I = 0xf0


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static backArrow([I)Z
    .locals 2

    .line 188
    const/16 v0, 0x12

    const/16 v1, 0x50

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v0

    const v1, -0x323222

    if-ne v0, v1, :cond_0

    const/16 v0, 0x1c

    const/16 v1, 0x58

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result p0

    const v0, -0x7c7c64

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static bag([IFF)[I
    .locals 5

    .line 147
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->plainBag([I)Z

    move-result v0

    .line 148
    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v1, p1, v1

    const/4 v2, 0x2

    if-ltz v1, :cond_0

    const/high16 v1, 0x42100000    # 36.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_0

    const/high16 v1, 0x428c0000    # 70.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_0

    const/high16 v1, 0x42c40000    # 98.0f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->backArrow([I)Z

    move-result v1

    if-eqz v1, :cond_0

    filled-new-array {v2}, [I

    move-result-object p0

    return-object p0

    .line 149
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->fourChoiceBagPopup([I)Z

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    .line 150
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {v0, p0, p1, p2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupTargetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I

    move-result p1

    .line 152
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {p2, p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p0

    .line 153
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupButtonToward(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II)I

    move-result p0

    .line 154
    if-eq p0, v3, :cond_2

    if-ne p0, v2, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    goto :goto_1

    :cond_2
    :goto_0
    new-array p1, v3, [I

    aput p0, p1, v4

    move-object p0, p1

    :goto_1
    return-object p0

    .line 157
    :cond_3
    if-nez v0, :cond_4

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0

    .line 158
    :cond_4
    const/high16 v0, 0x41e80000    # 29.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_5

    const/high16 v1, 0x41000000    # 8.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_5

    const/high16 v1, 0x42000000    # 32.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_5

    const/16 p0, 0x20

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 159
    :cond_5
    if-gez v0, :cond_6

    const/high16 v0, 0x42b80000    # 92.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_6

    const/high16 v0, 0x42d80000    # 108.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_6

    const/16 p0, 0x10

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 160
    :cond_6
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {v0, p0, p1, p2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->targetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I

    move-result p1

    .line 161
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {p2, p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p0

    .line 162
    if-ltz p1, :cond_9

    if-gez p0, :cond_7

    goto :goto_3

    .line 163
    :cond_7
    if-ne p0, p1, :cond_8

    new-array p0, v3, [I

    aput v3, p0, v4

    goto :goto_2

    :cond_8
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    :goto_2
    return-object p0

    .line 162
    :cond_9
    :goto_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0
.end method

.method static bagCursor([I)I
    .locals 12

    .line 193
    const/4 v0, -0x1

    if-eqz p0, :cond_8

    array-length v1, p0

    const v2, 0x9600

    if-ge v1, v2, :cond_0

    goto :goto_4

    .line 194
    :cond_0
    nop

    .line 195
    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    :goto_0
    const/4 v4, 0x7

    if-ge v2, v4, :cond_7

    .line 196
    mul-int/lit8 v4, v2, 0x10

    add-int/lit8 v4, v4, 0x14

    .line 197
    move v5, v1

    move v6, v5

    :goto_1
    const/16 v7, 0x9

    if-ge v5, v7, :cond_4

    .line 198
    rsub-int/lit8 v7, v5, 0x4

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/4 v8, 0x5

    rsub-int/lit8 v7, v7, 0x5

    .line 199
    move v9, v1

    :goto_2
    if-ge v9, v8, :cond_3

    .line 200
    add-int/lit8 v10, v9, 0x71

    add-int v11, v4, v5

    invoke-static {p0, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v10

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->dark(I)Z

    move-result v10

    if-ge v9, v7, :cond_1

    const/4 v11, 0x1

    goto :goto_3

    :cond_1
    move v11, v1

    :goto_3
    if-eq v10, v11, :cond_2

    add-int/lit8 v6, v6, 0x1

    .line 199
    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 197
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 202
    :cond_4
    const/4 v4, 0x2

    if-gt v6, v4, :cond_6

    .line 203
    if-eq v3, v0, :cond_5

    return v0

    .line 204
    :cond_5
    move v3, v2

    .line 195
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 207
    :cond_7
    return v3

    .line 193
    :cond_8
    :goto_4
    return v0
.end method

.method public static buttons(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)[I
    .locals 2

    .line 13
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    array-length v0, p1

    const v1, 0x9600

    if-lt v0, v1, :cond_1

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->validPoint(FF)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 15
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper$1;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$TreJohtoNativeMenuDetector$Kind:[I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    .line 19
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0

    .line 18
    :pswitch_0
    invoke-static {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->summary([IFF)[I

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_1
    invoke-static {p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->party([IFFI)[I

    move-result-object p0

    return-object p0

    .line 16
    :pswitch_2
    invoke-static {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->bag([IFF)[I

    move-result-object p0

    return-object p0

    .line 14
    :cond_1
    :goto_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I
    .locals 3

    .line 44
    const/4 v0, -0x1

    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    array-length v1, p1

    const v2, 0x9600

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 45
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, v1, :cond_2

    .line 46
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->plainBag([I)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->bagCursor([I)I

    move-result v0

    :cond_1
    return v0

    .line 47
    :cond_2
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, v1, :cond_4

    .line 48
    const/4 p0, 0x1

    if-lt p2, p0, :cond_3

    const/4 p0, 0x6

    if-gt p2, p0, :cond_3

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->partyPopup([I)Z

    move-result p0

    if-nez p0, :cond_3

    .line 49
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->partyCursor([II)I

    move-result v0

    goto :goto_0

    :cond_3
    nop

    .line 48
    :goto_0
    return v0

    .line 50
    :cond_4
    return v0

    .line 44
    :cond_5
    :goto_1
    return v0
.end method

.method private static dark(I)Z
    .locals 2

    .line 295
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x50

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

.method private static darkText([IIIII)I
    .locals 3

    .line 175
    nop

    .line 176
    const/4 v0, 0x0

    :goto_0
    if-ge p2, p4, :cond_2

    move v1, p1

    :goto_1
    if-ge v1, p3, :cond_1

    .line 177
    invoke-static {p0, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->grayInk(I)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 176
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 178
    :cond_2
    return v0
.end method

.method private static fourChoiceBagPopup([I)Z
    .locals 5

    .line 167
    const/16 v0, 0x73

    invoke-static {p0, v0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v0

    const v1, -0x8c957d

    if-ne v0, v1, :cond_0

    .line 168
    const/16 v0, 0x9b

    const/16 v1, 0x78

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 169
    const/16 v0, 0xdc

    const/16 v2, 0x87

    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v2

    if-ne v2, v1, :cond_0

    .line 170
    const/16 v1, 0xb5

    const/16 v2, 0x7b

    const/16 v3, 0x84

    invoke-static {p0, v1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->darkText([IIIII)I

    move-result v0

    const/16 v2, 0x14

    if-le v0, v2, :cond_0

    .line 171
    const/16 v0, 0x8b

    const/16 v3, 0xe1

    const/16 v4, 0x94

    invoke-static {p0, v1, v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->darkText([IIIII)I

    move-result p0

    if-le p0, v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 167
    :goto_0
    return p0
.end method

.method private static grayInk(I)Z
    .locals 2

    .line 296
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

.method private static grayTriangle([III)Z
    .locals 9

    .line 137
    nop

    .line 138
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/16 v3, 0x9

    const/4 v4, 0x1

    if-ge v1, v3, :cond_3

    .line 139
    rsub-int/lit8 v3, v1, 0x4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/4 v5, 0x5

    rsub-int/lit8 v3, v3, 0x5

    .line 140
    move v6, v0

    :goto_1
    if-ge v6, v5, :cond_2

    .line 141
    add-int v7, p1, v6

    add-int v8, p2, v1

    invoke-static {p0, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->grayInk(I)Z

    move-result v7

    if-ge v6, v3, :cond_0

    move v8, v4

    goto :goto_2

    :cond_0
    move v8, v0

    :goto_2
    if-eq v7, v8, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 140
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 138
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 143
    :cond_3
    const/4 p0, 0x2

    if-gt v2, p0, :cond_4

    move v0, v4

    :cond_4
    return v0
.end method

.method private static hasBagText([II)Z
    .locals 5

    .line 211
    mul-int/lit8 p1, p1, 0x10

    add-int/lit8 p1, p1, 0x14

    .line 212
    const/4 v0, 0x0

    move v1, p1

    move v2, v0

    :goto_0
    add-int/lit8 v3, p1, 0x9

    if-ge v1, v3, :cond_2

    const/16 v3, 0x78

    :goto_1
    const/16 v4, 0xc3

    if-ge v3, v4, :cond_1

    .line 213
    invoke-static {p0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->dark(I)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 212
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 214
    :cond_2
    const/4 p0, 0x5

    if-lt v2, p0, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static orange(I)Z
    .locals 3

    .line 298
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 299
    const/16 v2, 0xaa

    if-le v0, v2, :cond_0

    const/16 v2, 0x32

    if-le v1, v2, :cond_0

    const/16 v2, 0xbe

    if-ge v1, v2, :cond_0

    const/16 v2, 0x8c

    if-ge p0, v2, :cond_0

    add-int/lit8 v1, v1, 0x23

    if-le v0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static pageCurrentIndex([I)I
    .locals 7

    .line 63
    const/4 v0, -0x1

    if-eqz p0, :cond_5

    array-length v1, p0

    const v2, 0x9600

    if-ge v1, v2, :cond_0

    goto :goto_2

    .line 64
    :cond_0
    nop

    .line 65
    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    :goto_0
    const/4 v4, 0x4

    if-ge v2, v4, :cond_4

    .line 66
    mul-int/lit8 v4, v2, 0x10

    add-int/lit8 v4, v4, 0x5e

    const/4 v5, 0x7

    invoke-static {p0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v4

    .line 67
    shr-int/lit8 v5, v4, 0x10

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xeb

    if-lt v5, v6, :cond_1

    shr-int/lit8 v5, v4, 0x8

    and-int/lit16 v5, v5, 0xff

    if-lt v5, v6, :cond_1

    and-int/lit16 v4, v4, 0xff

    if-lt v4, v6, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    .line 69
    :goto_1
    if-eqz v4, :cond_3

    .line 70
    if-eq v3, v0, :cond_2

    return v0

    .line 71
    :cond_2
    move v3, v2

    .line 65
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 74
    :cond_4
    return v3

    .line 63
    :cond_5
    :goto_2
    return v0
.end method

.method public static pageTargetIndex([IFF)I
    .locals 2

    .line 55
    if-eqz p0, :cond_1

    array-length v0, p0

    const v1, 0x9600

    if-lt v0, v1, :cond_1

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->validPoint(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 56
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageCurrentIndex([I)I

    move-result p0

    if-ltz p0, :cond_1

    const/high16 p0, 0x42b00000    # 88.0f

    cmpg-float p0, p1, p0

    if-ltz p0, :cond_1

    const/high16 p0, 0x43180000    # 152.0f

    cmpl-float p0, p1, p0

    if-gez p0, :cond_1

    const/4 p0, 0x0

    cmpg-float p0, p2, p0

    if-ltz p0, :cond_1

    const/high16 p0, 0x41800000    # 16.0f

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    float-to-int p0, p1

    add-int/lit8 p0, p0, -0x58

    div-int/lit8 p0, p0, 0x10

    return p0

    .line 57
    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method private static party([IFFI)[I
    .locals 4

    .line 218
    const/4 v0, 0x1

    if-lt p3, v0, :cond_9

    const/4 v1, 0x6

    if-le p3, v1, :cond_0

    goto :goto_4

    .line 219
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->partyPopup([I)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v1, :cond_4

    .line 220
    if-ne p3, v0, :cond_3

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->threeChoicePartyPopup([I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 221
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {v1, p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupTargetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I

    move-result p1

    .line 223
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {p2, p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p0

    .line 225
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupButtonToward(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II)I

    move-result p0

    .line 227
    if-eq p0, v0, :cond_2

    if-ne p0, v3, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    goto :goto_1

    :cond_2
    :goto_0
    new-array p1, v0, [I

    aput p0, p1, v2

    move-object p0, p1

    :goto_1
    return-object p0

    .line 229
    :cond_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0

    .line 231
    :cond_4
    const/high16 v1, 0x43370000    # 183.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_5

    const/high16 v1, 0x43070000    # 135.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_5

    filled-new-array {v3}, [I

    move-result-object p0

    return-object p0

    .line 232
    :cond_5
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {v1, p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->targetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I

    move-result p1

    .line 234
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {p2, p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p0

    .line 235
    if-ltz p1, :cond_8

    if-gez p0, :cond_6

    goto :goto_3

    .line 236
    :cond_6
    if-ne p0, p1, :cond_7

    new-array p0, v0, [I

    aput v0, p0, v2

    goto :goto_2

    :cond_7
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    :goto_2
    return-object p0

    .line 235
    :cond_8
    :goto_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0

    .line 218
    :cond_9
    :goto_4
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0
.end method

.method static partyCursor([II)I
    .locals 12

    .line 267
    const/4 v0, -0x1

    if-eqz p0, :cond_b

    array-length v1, p0

    const v2, 0x9600

    if-lt v1, v2, :cond_b

    const/4 v1, 0x1

    if-lt p1, v1, :cond_b

    const/4 v1, 0x6

    if-le p1, v1, :cond_0

    goto/16 :goto_8

    .line 268
    :cond_0
    nop

    .line 269
    const/4 v1, 0x0

    const/16 v2, 0x1e

    move v3, v1

    :goto_0
    if-ge v3, p1, :cond_a

    .line 270
    if-nez v3, :cond_1

    const/16 v4, 0x8

    goto :goto_1

    :cond_1
    const/16 v4, 0x61

    :goto_1
    if-nez v3, :cond_2

    const/16 v5, 0x1a

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v3, -0x1

    mul-int/lit8 v5, v5, 0x19

    add-int/lit8 v5, v5, 0x9

    .line 271
    :goto_2
    if-nez v3, :cond_3

    const/16 v6, 0x56

    goto :goto_3

    :cond_3
    const/16 v6, 0xee

    :goto_3
    if-nez v3, :cond_4

    const/16 v7, 0x4b

    goto :goto_4

    :cond_4
    add-int/lit8 v7, v5, 0x17

    .line 272
    :goto_4
    nop

    .line 273
    move v9, v1

    move v8, v5

    :goto_5
    if-ge v8, v7, :cond_8

    move v10, v4

    :goto_6
    if-ge v10, v6, :cond_7

    .line 274
    add-int/lit8 v11, v4, 0x2

    if-lt v10, v11, :cond_5

    add-int/lit8 v11, v6, -0x2

    if-ge v10, v11, :cond_5

    add-int/lit8 v11, v5, 0x2

    if-lt v8, v11, :cond_5

    add-int/lit8 v11, v7, -0x2

    if-ge v8, v11, :cond_5

    goto :goto_7

    .line 275
    :cond_5
    invoke-static {p0, v10, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v11

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->orange(I)Z

    move-result v11

    if-eqz v11, :cond_6

    add-int/lit8 v9, v9, 0x1

    .line 273
    :cond_6
    :goto_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 277
    :cond_8
    if-le v9, v2, :cond_9

    move v0, v3

    move v2, v9

    .line 269
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 279
    :cond_a
    return v0

    .line 267
    :cond_b
    :goto_8
    return v0
.end method

.method private static partyPopup([I)Z
    .locals 8

    .line 248
    nop

    .line 249
    const/4 v0, 0x0

    const/16 v1, 0x68

    move v2, v0

    move v3, v2

    :goto_0
    const/16 v4, 0x82

    if-ge v1, v4, :cond_2

    const/16 v4, 0x98

    :goto_1
    const/16 v5, 0xe9

    if-ge v4, v5, :cond_1

    .line 250
    invoke-static {p0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v5

    .line 251
    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0xeb

    if-lt v6, v7, :cond_0

    shr-int/lit8 v6, v5, 0x8

    and-int/lit16 v6, v6, 0xff

    if-lt v6, v7, :cond_0

    and-int/lit16 v5, v5, 0xff

    if-lt v5, v7, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 252
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 249
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 254
    :cond_2
    mul-int/lit8 v2, v2, 0x5

    mul-int/lit8 v3, v3, 0x3

    if-le v2, v3, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static partySlot(FF)I
    .locals 2

    .line 258
    const/high16 v0, 0x41000000    # 8.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_0

    const/high16 v0, 0x42ac0000    # 86.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    const/high16 v0, 0x41c80000    # 25.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/high16 v0, 0x42980000    # 76.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 259
    :cond_0
    const/high16 v0, 0x42c20000    # 97.0f

    cmpg-float v0, p0, v0

    const/4 v1, -0x1

    if-ltz v0, :cond_4

    const/high16 v0, 0x436e0000    # 238.0f

    cmpl-float p0, p0, v0

    if-gez p0, :cond_4

    const/high16 p0, 0x41100000    # 9.0f

    cmpg-float p0, p1, p0

    if-gez p0, :cond_1

    goto :goto_1

    .line 260
    :cond_1
    float-to-int p0, p1

    add-int/lit8 p0, p0, -0x9

    div-int/lit8 p0, p0, 0x19

    add-int/lit8 p0, p0, 0x1

    .line 261
    const/4 v0, 0x5

    if-gt p0, v0, :cond_3

    add-int/lit8 v0, p0, -0x1

    mul-int/lit8 v0, v0, 0x19

    add-int/lit8 v0, v0, 0x9

    add-int/lit8 v0, v0, 0x17

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_2

    goto :goto_0

    .line 262
    :cond_2
    return p0

    .line 261
    :cond_3
    :goto_0
    return v1

    .line 259
    :cond_4
    :goto_1
    return v1
.end method

.method private static pixel([III)I
    .locals 0

    .line 291
    mul-int/lit16 p2, p2, 0xf0

    add-int/2addr p2, p1

    aget p0, p0, p2

    return p0
.end method

.method private static plainBag([I)Z
    .locals 3

    .line 182
    const/16 v0, 0x70

    const/16 v1, 0x74

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v0

    const/16 v1, -0x33

    if-ne v0, v1, :cond_0

    .line 183
    const/16 v0, 0xc8

    const/16 v2, 0x84

    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v2

    if-ne v2, v1, :cond_0

    .line 184
    const/16 v1, 0x91

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result p0

    const/16 v0, -0x1975

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 182
    :goto_0
    return p0
.end method

.method public static popupButtonToward(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II)I
    .locals 6

    .line 112
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    const/16 v1, 0x80

    const/16 v2, 0x40

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ne p0, v0, :cond_7

    .line 113
    if-ltz p1, :cond_6

    const/4 p0, 0x3

    if-gt p1, p0, :cond_6

    if-ltz p2, :cond_6

    if-le p2, p0, :cond_0

    goto :goto_2

    .line 114
    :cond_0
    if-ne p2, p0, :cond_1

    return v5

    .line 115
    :cond_1
    if-ne p1, p2, :cond_2

    return v4

    .line 116
    :cond_2
    and-int/lit8 p0, p1, 0x1

    and-int/lit8 v0, p2, 0x1

    if-eq p0, v0, :cond_4

    if-ne v0, v4, :cond_3

    const/16 p0, 0x10

    goto :goto_0

    :cond_3
    const/16 p0, 0x20

    :goto_0
    return p0

    .line 117
    :cond_4
    if-le p2, p1, :cond_5

    goto :goto_1

    :cond_5
    move v1, v2

    :goto_1
    return v1

    .line 113
    :cond_6
    :goto_2
    return v3

    .line 119
    :cond_7
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, v0, :cond_d

    .line 120
    if-ltz p1, :cond_c

    if-gt p1, v5, :cond_c

    if-ltz p2, :cond_c

    if-le p2, v5, :cond_8

    goto :goto_4

    .line 121
    :cond_8
    if-ne p2, v5, :cond_9

    return v5

    .line 122
    :cond_9
    if-ne p1, p2, :cond_a

    move v1, v4

    goto :goto_3

    :cond_a
    if-le p2, p1, :cond_b

    goto :goto_3

    :cond_b
    move v1, v2

    :goto_3
    return v1

    .line 120
    :cond_c
    :goto_4
    return v3

    .line 124
    :cond_d
    return v3
.end method

.method public static popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I
    .locals 4

    .line 97
    const/4 v0, -0x1

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    array-length v1, p1

    const v2, 0x9600

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    const/16 v2, 0x8b

    const/16 v3, 0x7b

    if-ne p0, v1, :cond_1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->fourChoiceBagPopup([I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 99
    const/16 p0, 0x79

    const/16 p2, 0xb1

    filled-new-array {p0, p2, p0, p2}, [I

    move-result-object p0

    filled-new-array {v3, v3, v2, v2}, [I

    move-result-object p2

    .line 100
    invoke-static {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->uniqueTriangle([I[I[I)I

    move-result p0

    return p0

    .line 102
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, v1, :cond_2

    const/4 p0, 0x1

    if-ne p2, p0, :cond_2

    .line 103
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->threeChoicePartyPopup([I)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 104
    const/16 p0, 0x99

    filled-new-array {p0, p0, p0}, [I

    move-result-object p0

    const/16 p2, 0x6b

    filled-new-array {p2, v3, v2}, [I

    move-result-object p2

    invoke-static {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->uniqueTriangle([I[I[I)I

    move-result p0

    return p0

    .line 106
    :cond_2
    return v0

    .line 97
    :cond_3
    :goto_0
    return v0
.end method

.method public static popupTargetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I
    .locals 4

    .line 80
    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->validPoint(FF)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_e

    invoke-static {p0, p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p1

    if-gez p1, :cond_0

    goto/16 :goto_5

    .line 81
    :cond_0
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    const/4 p4, 0x2

    const/high16 v0, 0x43080000    # 136.0f

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p0, p1, :cond_7

    .line 82
    const/high16 p0, 0x42fc0000    # 126.0f

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_1

    const/high16 p0, 0x43300000    # 176.0f

    cmpg-float p0, p2, p0

    if-gez p0, :cond_1

    move p0, v3

    goto :goto_0

    :cond_1
    const/high16 p0, 0x43350000    # 181.0f

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_2

    const/high16 p0, 0x436d0000    # 237.0f

    cmpg-float p0, p2, p0

    if-gez p0, :cond_2

    move p0, v2

    goto :goto_0

    :cond_2
    move p0, v1

    .line 83
    :goto_0
    const/high16 p1, 0x42ec0000    # 118.0f

    cmpl-float p1, p3, p1

    if-ltz p1, :cond_3

    cmpg-float p1, p3, v0

    if-gez p1, :cond_3

    move v2, v3

    goto :goto_1

    :cond_3
    const/high16 p1, 0x43090000    # 137.0f

    cmpl-float p1, p3, p1

    if-ltz p1, :cond_4

    const/high16 p1, 0x43190000    # 153.0f

    cmpg-float p1, p3, p1

    if-gez p1, :cond_4

    goto :goto_1

    :cond_4
    move v2, v1

    .line 84
    :goto_1
    if-ltz p0, :cond_6

    if-gez v2, :cond_5

    goto :goto_2

    :cond_5
    mul-int/2addr v2, p4

    add-int v1, v2, p0

    :cond_6
    :goto_2
    return v1

    .line 86
    :cond_7
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, p1, :cond_d

    .line 87
    const/high16 p0, 0x431e0000    # 158.0f

    cmpg-float p0, p2, p0

    if-ltz p0, :cond_c

    const/high16 p0, 0x436e0000    # 238.0f

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_8

    goto :goto_4

    .line 88
    :cond_8
    const/high16 p0, 0x42cc0000    # 102.0f

    cmpl-float p0, p3, p0

    if-ltz p0, :cond_9

    const/high16 p0, 0x42ee0000    # 119.0f

    cmpg-float p0, p3, p0

    if-gez p0, :cond_9

    move v1, v3

    goto :goto_3

    :cond_9
    const/high16 p0, 0x42f00000    # 120.0f

    cmpl-float p0, p3, p0

    if-ltz p0, :cond_a

    cmpg-float p0, p3, v0

    if-gez p0, :cond_a

    move v1, v2

    goto :goto_3

    .line 89
    :cond_a
    cmpl-float p0, p3, v0

    if-ltz p0, :cond_b

    const/high16 p0, 0x431a0000    # 154.0f

    cmpg-float p0, p3, p0

    if-gez p0, :cond_b

    move v1, p4

    .line 88
    :cond_b
    :goto_3
    return v1

    .line 87
    :cond_c
    :goto_4
    return v1

    .line 91
    :cond_d
    return v1

    .line 80
    :cond_e
    :goto_5
    return v1
.end method

.method private static summary([IFF)[I
    .locals 1

    .line 283
    const/high16 v0, 0x434a0000    # 202.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/high16 v0, 0x41800000    # 16.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_0

    const/4 p0, 0x2

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 284
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageTargetIndex([IFF)I

    move-result p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageCurrentIndex([I)I

    move-result p0

    .line 285
    if-ltz p1, :cond_4

    if-gez p0, :cond_1

    goto :goto_0

    .line 286
    :cond_1
    add-int/lit8 p2, p0, 0x1

    if-ne p1, p2, :cond_2

    const/16 p0, 0x10

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 287
    :cond_2
    add-int/lit8 p0, p0, -0x1

    if-ne p1, p0, :cond_3

    const/16 p0, 0x20

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 288
    :cond_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0

    .line 285
    :cond_4
    :goto_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->NONE:[I

    return-object p0
.end method

.method public static targetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I
    .locals 3

    .line 26
    const/4 v0, -0x1

    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    array-length v1, p1

    const v2, 0x9600

    if-lt v1, v2, :cond_9

    .line 27
    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->validPoint(FF)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 28
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, v1, :cond_4

    .line 29
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->plainBag([I)Z

    move-result p0

    if-eqz p0, :cond_3

    const/high16 p0, 0x42dc0000    # 110.0f

    cmpg-float p0, p2, p0

    if-ltz p0, :cond_3

    const/high16 p0, 0x436e0000    # 238.0f

    cmpl-float p0, p2, p0

    if-gez p0, :cond_3

    const/high16 p0, 0x41800000    # 16.0f

    cmpg-float p0, p3, p0

    if-ltz p0, :cond_3

    const/high16 p0, 0x43000000    # 128.0f

    cmpl-float p0, p3, p0

    if-ltz p0, :cond_1

    goto :goto_0

    .line 30
    :cond_1
    float-to-int p0, p3

    add-int/lit8 p0, p0, -0x10

    div-int/lit8 p0, p0, 0x10

    .line 31
    if-ltz p0, :cond_2

    const/4 p2, 0x7

    if-ge p0, p2, :cond_2

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->hasBagText([II)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->bagCursor([I)I

    move-result p1

    if-ltz p1, :cond_2

    move v0, p0

    :cond_2
    return v0

    .line 29
    :cond_3
    :goto_0
    return v0

    .line 33
    :cond_4
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p0, v1, :cond_8

    .line 34
    const/4 p0, 0x1

    if-lt p4, p0, :cond_7

    const/4 p0, 0x6

    if-gt p4, p0, :cond_7

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->partyPopup([I)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    .line 35
    :cond_5
    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->partySlot(FF)I

    move-result p0

    .line 36
    if-ltz p0, :cond_6

    if-ge p0, p4, :cond_6

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->partyCursor([II)I

    move-result p1

    if-ltz p1, :cond_6

    move v0, p0

    :cond_6
    return v0

    .line 34
    :cond_7
    :goto_1
    return v0

    .line 38
    :cond_8
    return v0

    .line 27
    :cond_9
    :goto_2
    return v0
.end method

.method private static threeChoicePartyPopup([I)Z
    .locals 5

    .line 240
    const/16 v0, 0x93

    const/16 v1, 0x63

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v0

    const v1, -0x8c957d

    if-ne v0, v1, :cond_0

    .line 241
    const/16 v0, 0xc8

    const/16 v1, 0x78

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pixel([III)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 242
    const/16 v0, 0xa1

    const/16 v1, 0x6b

    const/16 v2, 0xd1

    const/16 v3, 0x74

    invoke-static {p0, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->darkText([IIIII)I

    move-result v1

    const/16 v3, 0x14

    if-le v1, v3, :cond_0

    .line 243
    const/16 v1, 0x7b

    const/16 v4, 0x84

    invoke-static {p0, v0, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->darkText([IIIII)I

    move-result v1

    if-le v1, v3, :cond_0

    .line 244
    const/16 v1, 0x8b

    const/16 v4, 0x94

    invoke-static {p0, v0, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->darkText([IIIII)I

    move-result p0

    if-le p0, v3, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 240
    :goto_0
    return p0
.end method

.method private static uniqueTriangle([I[I[I)I
    .locals 5

    .line 128
    nop

    .line 129
    const/4 v0, -0x1

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    array-length v3, p1

    if-ge v1, v3, :cond_2

    aget v3, p1, v1

    aget v4, p2, v1

    invoke-static {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->grayTriangle([III)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 130
    if-eq v2, v0, :cond_0

    return v0

    .line 131
    :cond_0
    move v2, v1

    .line 129
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 133
    :cond_2
    return v2
.end method

.method private static validPoint(FF)Z
    .locals 2

    .line 293
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_0

    const/high16 v1, 0x43700000    # 240.0f

    cmpg-float p0, p0, v1

    if-gez p0, :cond_0

    cmpl-float p0, p1, v0

    if-ltz p0, :cond_0

    const/high16 p0, 0x43200000    # 160.0f

    cmpg-float p0, p1, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
