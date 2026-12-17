.class public final Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;
.super Ljava/lang/Object;
.source "CastlevaniaHud.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static coverFooter(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 18

    .line 73
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const-string v8, "artTop"

    :try_start_0
    const-string v1, "layout"

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 74
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getHub"

    const/4 v10, 0x0

    new-array v3, v10, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v9, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    .line 75
    const-string v2, "artScale"

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v11

    .line 76
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x41000000    # 8.0f

    sub-float/2addr v1, v12

    mul-float/2addr v1, v11

    add-float v3, v2, v1

    .line 77
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13}, Landroid/graphics/Paint;-><init>()V

    .line 78
    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v4, 0x2

    invoke-static {v4, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v13, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 79
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/4 v2, 0x0

    move-object/from16 v1, p0

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 81
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getStatus"

    new-array v3, v10, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v9, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    .line 82
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getContent"

    new-array v4, v10, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v10, [Ljava/lang/Object;

    invoke-virtual {v2, v9, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 83
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getWide"

    new-array v5, v10, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v10, [Ljava/lang/Object;

    invoke-virtual {v3, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 84
    if-eqz v3, :cond_0

    const-string v4, "topFrame"

    goto :goto_0

    :cond_0
    const-string v4, "bottomFrame"

    :goto_0
    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, Landroid/graphics/Bitmap;

    .line 85
    new-instance v15, Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget v5, v2, Landroid/graphics/RectF;->left:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v16, 0x40a00000    # 5.0f

    sub-float v4, v4, v16

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v5, v1, Landroid/graphics/RectF;->top:F

    sub-float v5, v5, v16

    .line 86
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget v6, v2, Landroid/graphics/RectF;->right:F

    invoke-static {v1, v6}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float v1, v1, v16

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v6, 0x40e00000    # 7.0f

    add-float/2addr v2, v6

    .line 87
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {v15, v4, v5, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 88
    const-string v1, "artLeft"

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v17

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v8

    .line 89
    new-instance v6, Landroid/graphics/RectF;

    iget v1, v15, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v1, v17, v1

    iget v2, v15, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float/2addr v2, v8

    iget v4, v15, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float v4, v17, v4

    .line 90
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v12, v11

    sub-float/2addr v5, v12

    invoke-direct {v6, v1, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 91
    if-eqz v3, :cond_1

    .line 92
    iget v4, v6, Landroid/graphics/RectF;->left:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p0

    move-object v12, v6

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 93
    nop

    .line 94
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getNav"

    new-array v3, v10, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v9, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 95
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->navigationBounds(Landroid/view/View;)Ljava/util/List;

    move-result-object v2

    .line 96
    nop

    :goto_1
    const/4 v3, 0x3

    if-ge v10, v3, :cond_2

    .line 97
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    .line 98
    new-instance v5, Landroid/graphics/Rect;

    iget v6, v3, Landroid/graphics/RectF;->left:F

    sub-float v6, v6, v16

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v7, v3, Landroid/graphics/RectF;->top:F

    sub-float v7, v7, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v9, v3, Landroid/graphics/RectF;->right:F

    add-float v9, v9, v16

    .line 99
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    add-float v3, v3, v16

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v5, v6, v7, v9, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 100
    new-instance v3, Landroid/graphics/RectF;

    iget v6, v4, Landroid/graphics/RectF;->left:F

    sub-float v6, v6, v16

    mul-float/2addr v6, v11

    add-float v6, v17, v6

    iget v7, v4, Landroid/graphics/RectF;->top:F

    sub-float v7, v7, v16

    mul-float/2addr v7, v11

    add-float/2addr v7, v8

    iget v9, v4, Landroid/graphics/RectF;->right:F

    add-float v9, v9, v16

    mul-float/2addr v9, v11

    add-float v9, v17, v9

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    add-float v4, v4, v16

    mul-float/2addr v4, v11

    add-float/2addr v4, v8

    invoke-direct {v3, v6, v7, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 103
    invoke-static {v0, v14, v5, v3, v11}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->drawPanel(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;F)V

    .line 96
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 91
    :cond_1
    move-object v12, v6

    .line 106
    :cond_2
    invoke-static {v0, v14, v15, v12, v11}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->drawPanel(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;F)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    nop

    .line 110
    return-void

    .line 107
    :catch_0
    move-exception v0

    .line 108
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Castlevania HUD artwork unavailable"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static drawHubIcon(Landroid/graphics/Canvas;FFF)V
    .locals 5

    .line 169
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 170
    const/16 v1, 0xd4

    const/16 v2, 0xb3

    const/16 v3, 0xdf

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 172
    const/high16 v1, 0x41100000    # 9.0f

    div-float v1, p3, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 173
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 174
    sub-float v2, p1, p3

    invoke-virtual {v1, v2, p2}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v2, p2, p3

    invoke-virtual {v1, p1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 175
    add-float v2, p1, p3

    invoke-virtual {v1, v2, p2}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, p3

    sub-float v3, p1, v2

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, p3

    sub-float v4, p2, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 176
    add-float/2addr p2, p3

    invoke-virtual {v1, v3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr p1, v2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 177
    invoke-virtual {v1, p1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 178
    invoke-virtual {p0, v1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 179
    return-void
.end method

.method private static drawPanel(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;F)V
    .locals 16

    .line 112
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    .line 113
    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, v0, Landroid/graphics/Rect;->left:I

    const/16 v4, 0x18

    add-int/2addr v3, v4

    iget v5, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, v4

    iget v6, v0, Landroid/graphics/Rect;->right:I

    filled-new-array {v2, v3, v5, v6}, [I

    move-result-object v2

    .line 114
    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v5, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v4

    iget v6, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v6, v4

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    filled-new-array {v3, v5, v6, v0}, [I

    move-result-object v0

    .line 115
    int-to-float v3, v4

    mul-float v3, v3, p4

    .line 116
    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget v5, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v3

    iget v6, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v3

    iget v7, v1, Landroid/graphics/RectF;->right:F

    const/4 v8, 0x4

    new-array v9, v8, [F

    const/4 v10, 0x0

    aput v4, v9, v10

    const/4 v4, 0x1

    aput v5, v9, v4

    const/4 v5, 0x2

    aput v6, v9, v5

    const/4 v6, 0x3

    aput v7, v9, v6

    .line 117
    iget v7, v1, Landroid/graphics/RectF;->top:F

    iget v11, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v11, v3

    iget v12, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v12, v3

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    new-array v3, v8, [F

    aput v7, v3, v10

    aput v11, v3, v4

    aput v12, v3, v5

    aput v1, v3, v6

    .line 118
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 119
    move v4, v10

    :goto_0
    if-ge v4, v6, :cond_1

    move v5, v10

    :goto_1
    if-ge v5, v6, :cond_0

    .line 120
    new-instance v7, Landroid/graphics/Rect;

    aget v8, v2, v5

    aget v11, v0, v4

    add-int/lit8 v12, v5, 0x1

    aget v13, v2, v12

    add-int/lit8 v14, v4, 0x1

    aget v15, v0, v14

    invoke-direct {v7, v8, v11, v13, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v8, Landroid/graphics/RectF;

    aget v5, v9, v5

    aget v11, v3, v4

    aget v13, v9, v12

    aget v14, v3, v14

    invoke-direct {v8, v5, v11, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v5, p0

    move-object/from16 v11, p1

    invoke-virtual {v5, v11, v7, v8, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 119
    move v5, v12

    goto :goto_1

    :cond_0
    move-object/from16 v5, p0

    move-object/from16 v11, p1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 122
    :cond_1
    return-void
.end method

.method public static drawStatus(Landroid/graphics/Canvas;Landroid/view/View;Ljava/lang/Object;)V
    .locals 17

    .line 134
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "getStatus"

    :try_start_0
    const-string v4, "layout"

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 135
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v5, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    .line 136
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "getWide"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 137
    const-string v6, "artScale"

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 138
    const-string v7, "artLeft"

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    const-string v8, "artTop"

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    .line 139
    new-instance v9, Landroid/graphics/RectF;

    iget v10, v5, Landroid/graphics/RectF;->left:F

    mul-float/2addr v10, v6

    add-float/2addr v10, v7

    iget v11, v5, Landroid/graphics/RectF;->top:F

    mul-float/2addr v11, v6

    add-float/2addr v11, v8

    iget v12, v5, Landroid/graphics/RectF;->right:F

    mul-float/2addr v12, v6

    add-float/2addr v7, v12

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v5, v6

    add-float/2addr v8, v5

    invoke-direct {v9, v10, v11, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 141
    iget v5, v9, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x41600000    # 14.0f

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    iget v8, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v7

    .line 142
    new-instance v10, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v10, v11}, Landroid/graphics/Paint;-><init>(I)V

    .line 143
    if-eqz v4, :cond_0

    const/16 v13, 0x12

    goto :goto_0

    :cond_0
    const/16 v13, 0x10

    :goto_0
    int-to-float v13, v13

    mul-float/2addr v13, v6

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 144
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v13

    invoke-virtual {v10}, Landroid/graphics/Paint;->descent()F

    move-result v14

    add-float/2addr v13, v14

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v13, v14

    sub-float/2addr v9, v13

    .line 145
    const-string v13, "getItemSummary"

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 146
    const v14, -0x333334

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v15, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 147
    invoke-virtual {v0, v13, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 148
    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v13

    sub-float v13, v8, v13

    sub-float/2addr v13, v7

    .line 149
    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 150
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 151
    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v15

    add-float/2addr v15, v7

    sub-float/2addr v8, v5

    const v16, 0x3e6147ae    # 0.22f

    mul-float v11, v8, v16

    invoke-static {v15, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 152
    const v15, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v8, v15

    .line 153
    add-float v15, v5, v8

    add-float/2addr v15, v7

    .line 154
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    if-eqz v4, :cond_1

    const/16 v12, 0x17

    goto :goto_1

    :cond_1
    const/16 v12, 0x14

    :goto_1
    int-to-float v12, v12

    mul-float/2addr v12, v6

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 155
    const/4 v12, -0x1

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 156
    const-string v12, "game"

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v12, "getDisplayName"

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8, v10}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->fit(Ljava/lang/String;FLandroid/graphics/Paint;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v5, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 157
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    if-eqz v4, :cond_2

    const/16 v1, 0x12

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    int-to-float v1, v1

    mul-float/2addr v1, v6

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 158
    const-string v1, "Live"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0xcd

    const/16 v4, 0x6c

    const/16 v5, 0x4f

    invoke-static {v5, v1, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    goto :goto_3

    :cond_3
    const/16 v1, 0xab

    const/16 v4, 0x2d

    const/16 v5, 0xf0

    invoke-static {v5, v1, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_3
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 159
    invoke-static {v3, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->fit(Ljava/lang/String;FLandroid/graphics/Paint;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v15, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 160
    add-float/2addr v15, v11

    add-float/2addr v15, v7

    .line 161
    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    const-string v1, "getLocation"

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    sub-float/2addr v13, v15

    invoke-static {v2, v13}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->fit(Ljava/lang/String;FLandroid/graphics/Paint;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v15, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    nop

    .line 167
    return-void

    .line 164
    :catch_0
    move-exception v0

    .line 165
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Castlevania HUD status unavailable"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static expand(Landroid/view/View;I)V
    .locals 4

    .line 29
    :try_start_0
    const-string v0, "artScale"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 30
    const-string v1, "contentRect"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 31
    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 32
    iget v3, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v2

    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 33
    iget v3, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v2

    iput v3, v1, Landroid/graphics/Rect;->right:I

    .line 34
    iget v2, v1, Landroid/graphics/Rect;->top:I

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v1, Landroid/graphics/Rect;->bottom:I

    .line 35
    const-string p1, "hubRect"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 36
    const-string p1, "hubHit"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 37
    const-string p1, "content"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 38
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 39
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 40
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v0, v1

    .line 41
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud$1;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud$1;-><init>(F)V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 46
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipToOutline(Z)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    nop

    .line 50
    return-void

    .line 47
    :catch_0
    move-exception p0

    .line 48
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Castlevania HUD geometry unavailable"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 24
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 25
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static fit(Ljava/lang/String;FLandroid/graphics/Paint;)Ljava/lang/String;
    .locals 2

    .line 127
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_0

    return-object p0

    .line 128
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "..."

    if-lez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    .line 129
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 130
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p0, ""

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public static navigationBounds(Landroid/view/View;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    .line 53
    :try_start_0
    const-string v0, "layout"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    nop

    .line 55
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getNav"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 56
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getWide"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    .line 57
    :cond_0
    const-string v0, "artScale"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const-string v2, "artTop"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 58
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    int-to-float p0, p0

    sub-float/2addr p0, v2

    div-float/2addr p0, v0

    const/high16 v0, 0x41500000    # 13.0f

    sub-float/2addr p0, v0

    .line 59
    const/high16 v0, 0x41200000    # 10.0f

    sub-float/2addr p0, v0

    const/high16 v2, 0x41c00000    # 24.0f

    sub-float/2addr p0, v2

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr p0, v2

    .line 60
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 61
    nop

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_1

    .line 62
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    .line 63
    int-to-float v5, v3

    const/high16 v6, 0x41400000    # 12.0f

    add-float/2addr v6, p0

    mul-float/2addr v5, v6

    add-float/2addr v5, v0

    .line 64
    new-instance v6, Landroid/graphics/RectF;

    iget v7, v4, Landroid/graphics/RectF;->left:F

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float v8, v5, p0

    invoke-direct {v6, v7, v5, v4, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 66
    :cond_1
    return-object v2

    .line 67
    :catch_0
    move-exception p0

    .line 68
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Castlevania HUD navigation unavailable"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
