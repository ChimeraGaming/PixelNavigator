.class final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;
.super Landroid/view/View;
.source "BardsTaleBattleDex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Panel"
.end annotation


# instance fields
.field allFits:Z

.field final art:[Landroid/graphics/Bitmap;

.field final attempted:[Z

.field final frame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

.field final paint:Landroid/graphics/Paint;

.field final pixels:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;Landroid/content/Context;)V
    .locals 1

    .line 11
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    const/16 p1, 0x57

    new-array v0, p1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->art:[Landroid/graphics/Bitmap;

    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->attempted:[Z

    .line 11
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    invoke-direct {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->frame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const-string p1, "Current enemies and live HP"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 2

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 14
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->frame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getHeight()I

    move-result v2

    const/4 v9, 0x0

    invoke-virtual {v0, v9, v9, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;->setBounds(IIII)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->frame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v10, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41d00000    # 26.0f

    mul-float/2addr v0, v10

    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const/high16 v0, 0x41600000    # 14.0f

    mul-float v12, v10, v0

    const/4 v13, 0x1

    iput-boolean v13, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->allFits:Z

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    const/high16 v14, 0x41900000    # 18.0f

    const/high16 v15, 0x40000000    # 2.0f

    if-eqz v0, :cond_d

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->groups:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->name()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v2, "Enemies"

    goto :goto_0

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v15

    const/high16 v0, 0x41c80000    # 25.0f

    mul-float/2addr v0, v10

    add-float v4, v11, v0

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float v5, v10, v0

    const v16, -0x1c1201

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v17, v6

    move/from16 v6, v16

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v9

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    array-length v1, v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_1

    :cond_4
    const/high16 v0, 0x42540000    # 53.0f

    mul-float/2addr v0, v10

    add-float v5, v11, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42280000    # 42.0f

    mul-float/2addr v1, v10

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v4, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v1, v11, v15

    sub-float/2addr v0, v1

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v13

    int-to-float v1, v1

    mul-float/2addr v1, v12

    sub-float/2addr v0, v1

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    div-float v16, v0, v1

    move v3, v9

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_c

    move-object/from16 v2, v17

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;

    new-instance v0, Landroid/graphics/RectF;

    int-to-float v15, v3

    add-float v18, v16, v12

    mul-float v15, v15, v18

    add-float/2addr v15, v11

    add-float v13, v15, v16

    invoke-direct {v0, v15, v5, v13, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->name()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, " x"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    array-length v15, v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    mul-float v15, v10, v14

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    const/high16 v19, 0x41400000    # 12.0f

    mul-float v19, v19, v10

    sub-float v20, v16, v19

    cmpl-float v14, v14, v20

    if-lez v14, :cond_5

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    div-float v20, v20, v14

    mul-float v15, v15, v20

    :cond_5
    const/high16 v14, 0x41200000    # 10.0f

    mul-float/2addr v14, v10

    cmpg-float v14, v15, v14

    if-gez v14, :cond_6

    iput-boolean v9, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->allFits:Z

    :cond_6
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    iget v9, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v9, v15

    const v21, -0x1c1201

    move-object/from16 v22, v0

    move-object/from16 v0, p0

    move-object/from16 v23, v1

    move-object/from16 v1, p1

    move-object/from16 v24, v2

    move-object v2, v13

    move v13, v3

    move v3, v14

    move v14, v4

    move v4, v9

    move v9, v5

    move v5, v15

    move/from16 v25, v6

    move/from16 v6, v21

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v21, v10, v0

    const/4 v0, 0x1

    add-int/lit8 v6, v25, 0x1

    div-int/lit8 v6, v6, 0x2

    int-to-float v0, v6

    mul-float v0, v0, v21

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float/2addr v1, v10

    add-float/2addr v0, v1

    new-instance v1, Landroid/graphics/RectF;

    move-object/from16 v6, v22

    iget v2, v6, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v22, v10, v3

    add-float v2, v2, v22

    iget v3, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v15

    add-float v3, v3, v19

    iget v4, v6, Landroid/graphics/RectF;->right:F

    sub-float v4, v4, v22

    iget v5, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v0

    sub-float v5, v5, v19

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v15, v23

    iget v2, v15, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->id:I

    invoke-virtual {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_8

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_7

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-float v3, v3

    :cond_7
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v19

    const/high16 v17, 0x40000000    # 2.0f

    div-float v4, v4, v17

    move/from16 v23, v9

    sub-float v9, v19, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v19

    div-float v5, v5, v17

    move/from16 v26, v11

    sub-float v11, v19, v5

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v19

    add-float v4, v19, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    add-float/2addr v1, v5

    invoke-direct {v3, v9, v11, v4, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v2, v4, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_8
    move/from16 v23, v9

    move/from16 v26, v11

    :goto_3
    iget v1, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, v0

    add-float v9, v1, v12

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/high16 v0, 0x41700000    # 15.0f

    mul-float v5, v10, v0

    const v11, -0x703701

    const-string v2, "HP"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v9

    move-object v8, v6

    move v6, v11

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x41b80000    # 23.0f

    mul-float/2addr v0, v10

    add-float/2addr v9, v0

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v0, 0x0

    :goto_4
    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    array-length v1, v1

    if-ge v0, v1, :cond_a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v11, v0, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v15, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v1, v8, Landroid/graphics/RectF;->left:F

    rem-int/lit8 v3, v0, 0x2

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v3, v1

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v5, v4

    sub-float v5, v5, v22

    cmpl-float v1, v1, v5

    if-lez v1, :cond_9

    const/4 v1, 0x0

    iput-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->allFits:Z

    :cond_9
    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float v0, v0, v21

    add-float v4, v9, v0

    const v6, -0x1c160d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v5, v12

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move v0, v11

    goto :goto_4

    :cond_a
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    array-length v0, v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float v0, v0, v21

    add-float/2addr v9, v0

    iget v0, v8, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x40000000    # 2.0f

    add-float/2addr v0, v2

    cmpl-float v0, v9, v0

    if-lez v0, :cond_b

    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->allFits:Z

    goto :goto_5

    :cond_b
    const/4 v0, 0x0

    :goto_5
    add-int/lit8 v3, v13, 0x1

    move-object/from16 v8, p1

    move v9, v0

    move v13, v1

    move v4, v14

    move/from16 v5, v23

    move-object/from16 v17, v24

    move/from16 v6, v25

    move/from16 v11, v26

    const/high16 v14, 0x41900000    # 18.0f

    const/high16 v15, 0x40000000    # 2.0f

    goto/16 :goto_2

    :cond_c
    return-void

    :cond_d
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v1

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v5, v10, v0

    const v6, -0x2b2116

    const-string v2, "Reading enemy data..."

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 15
    const/4 p1, 0x1

    return p1
.end method

.method sprite(I)Landroid/graphics/Bitmap;
    .locals 4

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->attempted:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->attempted:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "shared/bards_tale_nes/enemies/%03d.png"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->art:[Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-static {v0, v3, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v2, p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->art:[Landroid/graphics/Bitmap;

    aget-object p1, v0, p1

    return-object p1
.end method
