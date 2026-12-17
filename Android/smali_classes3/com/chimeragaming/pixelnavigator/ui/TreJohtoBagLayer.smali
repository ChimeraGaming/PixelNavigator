.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;
.super Ljava/lang/Object;
.source "TreJohtoBagLayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;
    }
.end annotation


# static fields
.field private static final INK:I = -0x9d9d9e


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static contextHit(FF[Ljava/lang/String;)I
    .locals 6

    .line 72
    const/4 v0, -0x1

    if-eqz p2, :cond_8

    array-length v1, p2

    if-nez v1, :cond_0

    goto :goto_4

    .line 73
    :cond_0
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->isGrid([Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/high16 v3, 0x436d0000    # 237.0f

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    .line 75
    const/high16 p2, 0x42f00000    # 120.0f

    cmpg-float p2, p0, p2

    if-ltz p2, :cond_4

    cmpl-float p2, p0, v3

    if-gez p2, :cond_4

    const/high16 p2, 0x42ec0000    # 118.0f

    cmpg-float p2, p1, p2

    if-ltz p2, :cond_4

    const/high16 p2, 0x43190000    # 153.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_1

    goto :goto_2

    .line 76
    :cond_1
    const/high16 p2, 0x43090000    # 137.0f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_2

    const/4 p1, 0x2

    goto :goto_0

    :cond_2
    move p1, v4

    :goto_0
    const/high16 p2, 0x43310000    # 177.0f

    cmpl-float p0, p0, p2

    if-ltz p0, :cond_3

    goto :goto_1

    :cond_3
    move v2, v4

    :goto_1
    add-int/2addr p1, v2

    return p1

    .line 75
    :cond_4
    :goto_2
    return v0

    .line 78
    :cond_5
    array-length v1, p2

    mul-int/lit8 v1, v1, 0x12

    add-int/lit8 v1, v1, 0x8

    rsub-int v1, v1, 0xa0

    .line 79
    const/high16 v5, 0x42f80000    # 124.0f

    cmpg-float v5, p0, v5

    if-ltz v5, :cond_7

    cmpl-float p0, p0, v3

    if-gez p0, :cond_7

    int-to-float p0, v1

    cmpg-float p0, p1, p0

    if-ltz p0, :cond_7

    const/high16 p0, 0x43200000    # 160.0f

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_6

    goto :goto_3

    .line 80
    :cond_6
    float-to-int p0, p1

    sub-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x4

    div-int/lit8 p0, p0, 0x12

    .line 81
    array-length p1, p2

    sub-int/2addr p1, v2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 79
    :cond_7
    :goto_3
    return v0

    .line 72
    :cond_8
    :goto_4
    return v0
.end method

.method static drawBackArrow(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Z)V
    .locals 4

    .line 41
    if-eqz p3, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    const/4 p3, -0x1

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    new-instance p3, Landroid/graphics/Rect;

    const/16 v0, 0x24

    const/16 v1, 0x62

    const/4 v2, 0x4

    const/16 v3, 0x46

    invoke-direct {p3, v2, v3, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, p3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 44
    return-void

    .line 41
    :cond_1
    :goto_0
    return-void
.end method

.method static drawBackpack(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V
    .locals 3

    .line 34
    const/4 v0, 0x7

    if-ne p4, v0, :cond_0

    if-eqz p3, :cond_0

    move-object p2, p3

    .line 35
    :cond_0
    if-nez p2, :cond_1

    return-void

    .line 36
    :cond_1
    const/4 p3, -0x1

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 37
    new-instance p3, Landroid/graphics/Rect;

    const/16 p4, 0x5b

    const/16 v0, 0x62

    const/16 v1, 0x2b

    const/16 v2, 0x22

    invoke-direct {p3, v1, v2, p4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 p4, 0x0

    invoke-virtual {p0, p2, p4, p3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 38
    return-void
.end method

.method static drawContext(Landroid/graphics/Canvas;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;)V
    .locals 12

    .line 53
    if-eqz p1, :cond_8

    array-length v0, p1

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 54
    :cond_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->isGrid([Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 55
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->drawGridFrame(Landroid/graphics/Canvas;)V

    .line 56
    nop

    :goto_0
    const/4 v0, 0x4

    if-ge v1, v0, :cond_4

    .line 57
    and-int/lit8 v0, v1, 0x1

    shr-int/lit8 v2, v1, 0x1

    .line 58
    if-nez v0, :cond_1

    const/16 v0, 0x80

    goto :goto_1

    :cond_1
    const/16 v0, 0xb8

    .line 59
    :goto_1
    if-nez v2, :cond_2

    const/16 v2, 0x85

    goto :goto_2

    :cond_2
    const/16 v2, 0x95

    .line 60
    :goto_2
    if-ne v1, p2, :cond_3

    add-int/lit8 v3, v0, -0x7

    int-to-float v7, v3

    int-to-float v8, v2

    const v9, -0x9d9d9e

    const/16 v10, 0xa

    const-string v6, ">"

    move-object v4, p3

    move-object v5, p0

    invoke-interface/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 61
    :cond_3
    aget-object v3, p1, v1

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    int-to-float v8, v0

    int-to-float v9, v2

    const v10, -0x9d9d9e

    const/16 v11, 0xa

    move-object v5, p3

    move-object v6, p0

    invoke-interface/range {v5 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 56
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 63
    :cond_4
    return-void

    .line 65
    :cond_5
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x12

    add-int/lit8 v7, v0, 0x8

    rsub-int v0, v7, 0xa0

    .line 66
    const/16 v4, 0x7c

    const/16 v6, 0x71

    move-object v2, p3

    move-object v3, p0

    move v5, v0

    invoke-interface/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;->box(Landroid/graphics/Canvas;IIII)V

    .line 67
    nop

    :goto_3
    array-length v2, p1

    if-ge v1, v2, :cond_7

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-ne p2, v1, :cond_6

    const-string v3, "> "

    goto :goto_4

    :cond_6
    const-string v3, "  "

    :goto_4
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v2, v0, 0x10

    mul-int/lit8 v3, v1, 0x12

    add-int/2addr v2, v3

    int-to-float v7, v2

    const v8, -0x9d9d9e

    const/16 v9, 0xa

    const/high16 v6, 0x43040000    # 132.0f

    move-object v3, p3

    move-object v4, p0

    invoke-interface/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 67
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 69
    :cond_7
    return-void

    .line 53
    :cond_8
    :goto_5
    return-void
.end method

.method private static drawGridFrame(Landroid/graphics/Canvas;)V
    .locals 8

    .line 100
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 101
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 102
    const/16 v5, 0xee

    const/16 v6, 0x9f

    const v2, -0xd6cecf

    const/16 v3, 0x72

    const/16 v4, 0x71

    move-object v0, p0

    move-object v1, v7

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 103
    const/16 v5, 0xef

    const/16 v6, 0x9e

    const/16 v3, 0x71

    const/16 v4, 0x72

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 104
    const/16 v5, 0xee

    const v2, -0xb5b596

    const/16 v3, 0x72

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 105
    const/16 v5, 0xed

    const/16 v6, 0x9d

    const v2, -0x8c957d

    const/16 v3, 0x73

    const/16 v4, 0x73

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 106
    const/16 v5, 0xea

    const/16 v6, 0x9b

    const v2, -0x212a22

    const/16 v3, 0x76

    const/16 v4, 0x75

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 107
    const/16 v5, 0xeb

    const/16 v6, 0x9a

    const/16 v3, 0x75

    const/16 v4, 0x76

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 108
    const/16 v5, 0xea

    const/4 v2, -0x1

    const/16 v3, 0x76

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 109
    const/16 v5, 0xec

    const/16 v6, 0x73

    const v2, -0x747433

    const/16 v3, 0x74

    const/16 v4, 0x72

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 110
    const/16 v5, 0x74

    const v2, -0x8c8c54

    const/16 v3, 0x73

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 111
    const/16 v5, 0xed

    const/16 v3, 0xec

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 112
    const/16 v5, 0x73

    const/16 v6, 0x74

    const v2, -0x9d9d6c

    const/16 v3, 0x72

    const/16 v4, 0x73

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 113
    const/16 v5, 0xee

    const/16 v3, 0xed

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 114
    const/16 v5, 0x77

    const/16 v6, 0x76

    const v2, -0x534254

    const/16 v3, 0x76

    const/16 v4, 0x75

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 115
    const/16 v5, 0xea

    const/16 v3, 0xe9

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 116
    const/16 v5, 0x76

    const/16 v6, 0x77

    const/16 v3, 0x75

    const/16 v4, 0x76

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 117
    const/16 v5, 0xeb

    const/16 v3, 0xea

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 118
    const/16 v5, 0x76

    const/16 v6, 0x9a

    const/16 v3, 0x75

    const/16 v4, 0x99

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 119
    const/16 v5, 0xeb

    const/16 v3, 0xea

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 120
    const/16 v5, 0x77

    const/16 v6, 0x9b

    const/16 v3, 0x76

    const/16 v4, 0x9a

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 121
    const/16 v5, 0xea

    const/16 v3, 0xe9

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 122
    const/16 v5, 0x74

    const/16 v6, 0x9c

    const v2, -0x9d9d6c

    const/16 v3, 0x73

    const/16 v4, 0x9b

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 123
    const/16 v5, 0xed

    const/16 v3, 0xec

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 124
    const/16 v5, 0x74

    const/16 v6, 0x9d

    const v2, -0x8c8c54

    const/16 v3, 0x73

    const/16 v4, 0x9c

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 125
    const/16 v5, 0xed

    const/16 v3, 0xec

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 126
    const/16 v5, 0x75

    const v2, -0x9d9d6c

    const/16 v3, 0x74

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 127
    const/16 v5, 0xec

    const/16 v3, 0xeb

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 128
    const/16 v5, 0xed

    const/16 v6, 0x9e

    const v2, -0xb5b596

    const/16 v3, 0x73

    const/16 v4, 0x9d

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 129
    const/16 v5, 0xee

    const/16 v6, 0x9f

    const v2, -0xd6cecf

    const/16 v3, 0x72

    const/16 v4, 0x9e

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V

    .line 130
    return-void
.end method

.method private static fill(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIII)V
    .locals 6

    .line 133
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 134
    int-to-float v1, p3

    int-to-float v2, p4

    int-to-float v3, p5

    int-to-float v4, p6

    move-object v0, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 135
    return-void
.end method

.method static isGrid([Ljava/lang/String;)Z
    .locals 6

    .line 47
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    array-length v1, p0

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    goto :goto_2

    .line 48
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x7

    if-gt v4, v5, :cond_2

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    .line 49
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 47
    :cond_4
    :goto_2
    return v0
.end method

.method static nextContext(II[Ljava/lang/String;)I
    .locals 3

    .line 85
    const/4 v0, 0x0

    if-eqz p2, :cond_8

    array-length v1, p2

    if-nez v1, :cond_0

    goto :goto_2

    .line 86
    :cond_0
    array-length v1, p2

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 87
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->isGrid([Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x80

    const/16 v2, 0x40

    if-eqz v0, :cond_5

    .line 88
    if-eq p1, v2, :cond_4

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 89
    :cond_1
    const/16 p2, 0x10

    if-eq p1, p2, :cond_3

    const/16 p2, 0x20

    if-ne p1, p2, :cond_2

    goto :goto_0

    .line 90
    :cond_2
    return p0

    .line 89
    :cond_3
    :goto_0
    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 88
    :cond_4
    :goto_1
    xor-int/lit8 p0, p0, 0x2

    return p0

    .line 92
    :cond_5
    if-ne p1, v2, :cond_6

    array-length p1, p2

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    array-length p1, p2

    rem-int/2addr p0, p1

    return p0

    .line 93
    :cond_6
    if-ne p1, v1, :cond_7

    add-int/lit8 p0, p0, 0x1

    array-length p1, p2

    rem-int/2addr p0, p1

    return p0

    .line 94
    :cond_7
    return p0

    .line 85
    :cond_8
    :goto_2
    return v0
.end method

.method static selectedDescription(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-string p0, "Item"

    :cond_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " is selected."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static title(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 24
    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const-string p0, "BATTLE ITEM"

    return-object p0

    .line 25
    :cond_0
    const/4 v0, 0x6

    if-ne p0, v0, :cond_1

    const-string p0, "TMs & HMs"

    return-object p0

    .line 26
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const-string p1, "ITEMS"

    :cond_3
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
