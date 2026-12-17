.class public final Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;
.super Ljava/lang/Object;
.source "CompanionStatusRow.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bounds(Landroid/graphics/RectF;FZZ)[Landroid/graphics/RectF;
    .locals 9

    .line 14
    const/high16 v0, 0x41600000    # 14.0f

    mul-float/2addr v0, p1

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v1

    .line 15
    iget v2, p0, Landroid/graphics/RectF;->left:F

    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->left:F

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    iget v4, p0, Landroid/graphics/RectF;->left:F

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v5

    add-float/2addr v4, v1

    .line 16
    new-instance v1, Landroid/graphics/RectF;

    iget v5, p0, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v0

    iget v6, p0, Landroid/graphics/RectF;->top:F

    sub-float v7, v2, p1

    iget v8, p0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v1, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v5, Landroid/graphics/RectF;

    add-float/2addr v2, p1

    iget v6, p0, Landroid/graphics/RectF;->top:F

    .line 18
    if-eqz p2, :cond_0

    sub-float p2, v3, p1

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    sub-float p2, v4, p1

    goto :goto_0

    :cond_1
    iget p2, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr p2, v0

    :goto_0
    iget v7, p0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v5, v2, v6, p2, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance p2, Landroid/graphics/RectF;

    add-float/2addr v3, p1

    iget v2, p0, Landroid/graphics/RectF;->top:F

    .line 19
    if-eqz p3, :cond_2

    sub-float p3, v4, p1

    goto :goto_1

    :cond_2
    iget p3, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr p3, v0

    :goto_1
    iget v6, p0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p2, v3, v2, p3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance p3, Landroid/graphics/RectF;

    add-float/2addr v4, p1

    iget p1, p0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v0

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p3, v4, p1, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    filled-new-array {v1, v5, p2, p3}, [Landroid/graphics/RectF;

    move-result-object p0

    .line 16
    return-object p0
.end method

.method public static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZF)V
    .locals 12

    .line 50
    move-object v6, p2

    move/from16 v7, p8

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_8

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto/16 :goto_7

    .line 51
    :cond_0
    const/4 v0, 0x0

    const/4 v8, 0x1

    if-eqz p5, :cond_1

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    move v1, v8

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-eqz p6, :cond_2

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    move v2, v8

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    move-object v3, p1

    invoke-static {p1, v7, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->bounds(Landroid/graphics/RectF;FZZ)[Landroid/graphics/RectF;

    move-result-object v9

    .line 52
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    aget-object v2, v9, v0

    if-eqz p7, :cond_3

    const/16 v0, 0x17

    goto :goto_2

    :cond_3
    const/16 v0, 0x14

    :goto_2
    int-to-float v0, v0

    mul-float v4, v0, v7

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;Ljava/lang/String;FLandroid/graphics/Paint$Align;)V

    .line 54
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const-string v0, "Live"

    move-object/from16 v3, p4

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0xcd

    const/16 v1, 0x6c

    const/16 v2, 0x4f

    goto :goto_3

    :cond_4
    const/16 v0, 0xab

    const/16 v1, 0x2d

    const/16 v2, 0xf0

    :goto_3
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 55
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v7

    .line 56
    aget-object v1, v9, v8

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v0

    aget-object v2, v9, v8

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    move-object v10, p0

    invoke-virtual {p0, v1, v2, v0, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 57
    new-instance v2, Landroid/graphics/RectF;

    aget-object v0, v9, v8

    invoke-direct {v2, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iget v0, v2, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v7

    add-float/2addr v0, v1

    iput v0, v2, Landroid/graphics/RectF;->left:F

    .line 58
    const/16 v8, 0x12

    const/16 v11, 0x10

    if-eqz p7, :cond_5

    move v0, v8

    goto :goto_4

    :cond_5
    move v0, v11

    :goto_4
    int-to-float v0, v0

    mul-float v4, v0, v7

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p2

    move-object/from16 v3, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;Ljava/lang/String;FLandroid/graphics/Paint$Align;)V

    .line 59
    const/16 v0, 0xcc

    invoke-static {v0, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 60
    const/4 v0, 0x2

    aget-object v2, v9, v0

    if-eqz p7, :cond_6

    move v0, v8

    goto :goto_5

    :cond_6
    move v0, v11

    :goto_5
    int-to-float v0, v0

    mul-float v4, v0, v7

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p2

    move-object/from16 v3, p5

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;Ljava/lang/String;FLandroid/graphics/Paint$Align;)V

    .line 61
    const/4 v0, 0x3

    aget-object v2, v9, v0

    if-eqz p7, :cond_7

    goto :goto_6

    :cond_7
    move v8, v11

    :goto_6
    int-to-float v0, v8

    mul-float v4, v0, v7

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p2

    move-object/from16 v3, p6

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;Ljava/lang/String;FLandroid/graphics/Paint$Align;)V

    .line 62
    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 63
    return-void

    .line 50
    :cond_8
    :goto_7
    return-void
.end method

.method public static fit(Landroid/graphics/Paint;Ljava/lang/String;FF)Ljava/lang/String;
    .locals 4

    .line 25
    const-string v0, ""

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x0

    cmpg-float v2, p2, v1

    if-gtz v2, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 27
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 28
    cmpg-float v3, v2, p2

    if-gtz v3, :cond_1

    return-object p1

    .line 29
    :cond_1
    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v3, p3

    mul-float/2addr p3, p2

    div-float/2addr p3, v2

    invoke-static {v3, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 30
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p3

    cmpg-float p3, p3, p2

    if-gtz p3, :cond_2

    return-object p1

    .line 31
    :cond_2
    const-string p3, "..."

    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float/2addr p2, v2

    .line 32
    cmpg-float v1, p2, v1

    if-gtz v1, :cond_3

    return-object v0

    .line 33
    :cond_3
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1, p2, v0}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result p0

    .line 34
    if-lez p0, :cond_4

    add-int/lit8 p2, p0, -0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result p2

    if-eqz p2, :cond_4

    add-int/lit8 p0, p0, -0x1

    .line 35
    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 25
    :cond_5
    :goto_0
    return-object v0
.end method

.method private static text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;Ljava/lang/String;FLandroid/graphics/Paint$Align;)V
    .locals 2

    .line 39
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 40
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-static {p1, p3, v0, p4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->fit(Landroid/graphics/Paint;Ljava/lang/String;FF)Ljava/lang/String;

    move-result-object p3

    .line 41
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p4

    if-nez p4, :cond_0

    return-void

    .line 42
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p4

    .line 43
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v1, p4, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p4, p4, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr v1, p4

    sub-float/2addr v0, v1

    .line 44
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result p4

    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 45
    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    if-ne p5, v1, :cond_1

    iget p2, p2, Landroid/graphics/RectF;->left:F

    goto :goto_0

    :cond_1
    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    if-ne p5, v1, :cond_2

    iget p2, p2, Landroid/graphics/RectF;->right:F

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    :goto_0
    invoke-virtual {p0, p3, p2, v0, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 46
    invoke-virtual {p0, p4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 47
    return-void
.end method
