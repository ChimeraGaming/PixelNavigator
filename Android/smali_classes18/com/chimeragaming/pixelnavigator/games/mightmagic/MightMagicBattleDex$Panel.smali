.class final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;
.super Landroid/view/View;
.source "MightMagicBattleDex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Panel"
.end annotation


# instance fields
.field allFits:Z

.field final art:[Landroid/graphics/Bitmap;

.field final attempted:[Z

.field final close:Landroid/graphics/RectF;

.field downX:F

.field downY:F

.field final frame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

.field final mapArea:Landroid/graphics/RectF;

.field mapTouch:Z

.field final paint:Landroid/graphics/Paint;

.field final pixels:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;Landroid/content/Context;)V
    .locals 1

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->close:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->mapArea:Landroid/graphics/RectF;

    const/16 p1, 0xc4

    new-array v0, p1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->art:[Landroid/graphics/Bitmap;

    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->attempted:[Z

    .line 20
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    invoke-direct {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->frame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const-string p1, "Current battle enemies, HP and bribe rules."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method enemy(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;Landroid/graphics/RectF;FZ)V
    .locals 13

    .line 27
    move-object v7, p0

    move-object v8, p2

    move-object/from16 v9, p3

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    const/16 v10, 0x14

    if-eqz p5, :cond_0

    move v1, v10

    goto :goto_0

    :cond_0
    const/16 v1, 0xd

    :goto_0
    int-to-float v1, v1

    mul-float v1, v1, p4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    mul-float v2, v2, p4

    sub-float/2addr v1, v2

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget v0, v9, Landroid/graphics/RectF;->top:F

    add-float v4, v0, v12

    const v6, -0x1c1201

    move-object v0, p0

    move-object v1, p1

    move v5, v12

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x41100000    # 9.0f

    mul-float v0, v0, p4

    cmpg-float v0, v12, v0

    if-gez v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->allFits:Z

    .line 28
    :cond_1
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->id:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float v1, v1, p4

    add-float/2addr v12, v1

    if-eqz p5, :cond_2

    goto :goto_1

    :cond_2
    const/16 v10, 0xf

    :goto_1
    int-to-float v1, v10

    mul-float v1, v1, p4

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    sub-float/2addr v2, v12

    sub-float/2addr v2, v1

    .line 29
    if-eqz v0, :cond_4

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p4

    cmpl-float v1, v2, v1

    if-lez v1, :cond_4

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v3, 0x41600000    # 14.0f

    mul-float v3, v3, p4

    sub-float/2addr v1, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v2, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    cmpl-float v3, v1, v11

    if-ltz v3, :cond_3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-float v1, v3

    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    sub-float/2addr v5, v3

    iget v10, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v10, v12

    sub-float v11, v2, v4

    div-float/2addr v11, v6

    add-float/2addr v10, v11

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    add-float/2addr v11, v3

    iget v3, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v12

    add-float/2addr v2, v4

    div-float/2addr v2, v6

    add-float/2addr v3, v2

    invoke-direct {v1, v5, v10, v11, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v4, p1

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_4
    move-object v4, p1

    .line 30
    :goto_2
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->hp:I

    if-nez v0, :cond_5

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_5

    const-string v0, "Defeated"

    goto :goto_3

    :cond_5
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition()Ljava/lang/String;

    move-result-object v0

    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->hp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v0, ""

    goto :goto_4

    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget v0, v9, Landroid/graphics/RectF;->bottom:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v1, v1, p4

    sub-float v5, v0, v1

    if-eqz p5, :cond_7

    const/16 v0, 0x10

    goto :goto_5

    :cond_7
    const/16 v0, 0xc

    :goto_5
    int-to-float v0, v0

    mul-float v6, v0, p4

    const v8, -0x703701

    move-object v0, p0

    move-object v1, p1

    move v4, v5

    move v5, v6

    move v6, v8

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 31
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    .line 42
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->frame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getHeight()I

    move-result v2

    const/4 v9, 0x0

    invoke-virtual {v0, v9, v9, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->setBounds(IIII)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->frame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v10, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41d00000    # 26.0f

    mul-float/2addr v0, v10

    const/high16 v11, 0x42480000    # 50.0f

    invoke-static {v11, v0}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v0, 0x41600000    # 14.0f

    mul-float v13, v10, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v14, 0x40000000    # 2.0f

    mul-float v1, v12, v14

    sub-float v15, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42280000    # 42.0f

    mul-float/2addr v1, v10

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v16, v0, v1

    const/4 v6, 0x1

    iput-boolean v6, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->allFits:Z

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->close:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 43
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v0, :cond_b

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 44
    :cond_0
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->visibleEnemies()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, v6, :cond_1

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "Enemies"

    :goto_0
    move-object v2, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v14

    const/high16 v0, 0x41c80000    # 25.0f

    mul-float/2addr v0, v10

    add-float v17, v12, v0

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float v18, v10, v0

    const v19, -0x1c1201

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v14, v4

    move/from16 v4, v17

    move-object v11, v5

    move/from16 v5, v18

    move v9, v6

    move/from16 v6, v19

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x42380000    # 46.0f

    mul-float/2addr v0, v10

    add-float/2addr v0, v12

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v10

    sub-float v16, v16, v1

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v12

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v3, v10

    sub-float v3, v16, v3

    invoke-direct {v1, v12, v0, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-ne v14, v9, :cond_2

    const v0, 0x3e8f5c29    # 0.28f

    goto :goto_1

    :cond_2
    const v0, 0x3efae148    # 0.49f

    :goto_1
    mul-float/2addr v15, v0

    new-instance v6, Landroid/graphics/RectF;

    iget v0, v1, Landroid/graphics/RectF;->left:F

    iget v2, v1, Landroid/graphics/RectF;->top:F

    iget v3, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v15

    iget v4, v1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v6, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v12, Landroid/graphics/RectF;

    iget v0, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, v13

    iget v2, v1, Landroid/graphics/RectF;->top:F

    iget v3, v1, Landroid/graphics/RectF;->right:F

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v12, v0, v2, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 45
    const/high16 v15, 0x41200000    # 10.0f

    if-ne v14, v9, :cond_6

    invoke-virtual {v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    const/4 v0, 0x0

    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->id:I

    invoke-virtual {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v10

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x42480000    # 50.0f

    mul-float/2addr v3, v10

    sub-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_3

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    mul-float v4, v10, v15

    sub-float/2addr v1, v4

    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    const/high16 v17, 0x40000000    # 2.0f

    div-float v2, v2, v17

    sub-float/2addr v14, v2

    div-float v3, v3, v17

    sub-float v5, v1, v3

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v19

    add-float v2, v19, v2

    add-float/2addr v1, v3

    invoke-direct {v4, v14, v5, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->pixels:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v8, v0, v2, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v11, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->hp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v11, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, ""

    goto :goto_2

    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget v0, v6, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v13

    const/high16 v0, 0x41880000    # 17.0f

    mul-float v5, v10, v0

    const v6, -0x703701

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v13, 0x2

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_4

    .line 46
    :cond_6
    const/4 v13, 0x2

    add-int/lit8 v4, v14, 0x1

    div-int/2addr v4, v13

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v0

    int-to-float v1, v13

    div-float v17, v0, v1

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v0

    int-to-float v1, v4

    div-float v19, v0, v1

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v14, :cond_7

    invoke-interface {v11, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    new-instance v3, Landroid/graphics/RectF;

    iget v0, v6, Landroid/graphics/RectF;->left:F

    rem-int/lit8 v1, v5, 0x2

    int-to-float v4, v1

    mul-float v4, v4, v17

    add-float/2addr v0, v4

    iget v4, v6, Landroid/graphics/RectF;->top:F

    div-int/lit8 v13, v5, 0x2

    int-to-float v15, v13

    mul-float v15, v15, v19

    add-float/2addr v4, v15

    iget v15, v6, Landroid/graphics/RectF;->left:F

    add-int/2addr v1, v9

    int-to-float v1, v1

    mul-float v1, v1, v17

    add-float/2addr v15, v1

    iget v1, v6, Landroid/graphics/RectF;->top:F

    add-int/2addr v13, v9

    int-to-float v13, v13

    mul-float v13, v13, v19

    add-float/2addr v1, v13

    invoke-direct {v3, v0, v4, v15, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v13, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    move v15, v5

    move v5, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->enemy(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;Landroid/graphics/RectF;FZ)V

    add-int/lit8 v5, v15, 0x1

    const/4 v13, 0x2

    const/high16 v15, 0x41200000    # 10.0f

    goto :goto_3

    :cond_7
    const/high16 v0, 0x42100000    # 36.0f

    mul-float/2addr v0, v10

    cmpg-float v0, v19, v0

    if-gez v0, :cond_8

    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->allFits:Z

    .line 47
    :cond_8
    :goto_4
    const/high16 v0, 0x41700000    # 15.0f

    mul-float/2addr v0, v10

    move v6, v0

    :goto_5
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move v3, v6

    move v4, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->rows(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFZ)F

    move-result v0

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_9

    const/high16 v0, 0x41200000    # 10.0f

    mul-float v15, v10, v0

    cmpl-float v1, v6, v15

    if-lez v1, :cond_9

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v10

    sub-float/2addr v6, v1

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move v3, v6

    move v4, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->rows(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFZ)F

    move-result v0

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->allFits:Z

    .line 48
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "First character: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    const/16 v2, 0x21

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->resource(II)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gems, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    const/16 v2, 0x29

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->resource(II)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gold, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    const/16 v2, 0x2f

    invoke-virtual {v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->resource(II)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " food."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    const/high16 v0, 0x41500000    # 13.0f

    mul-float v5, v10, v0

    const v6, -0x514334

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 49
    return-void

    .line 43
    :cond_b
    :goto_6
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v0, :cond_c

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->battle:Z

    if-eqz v0, :cond_c

    const-string v0, "Reading enemy data..."

    goto :goto_7

    :cond_c
    const-string v0, "No active battle."

    :goto_7
    move-object v2, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v1

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v5, v10, v0

    const v6, -0x2b2116

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 50
    const/4 p1, 0x1

    return p1
.end method

.method outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .locals 2

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    const v1, -0xaf9883

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 51
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method rows(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFZ)F
    .locals 23

    .line 33
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move/from16 v9, p3

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->mode:I

    const/16 v2, 0x42

    if-ne v1, v2, :cond_0

    const-string v1, "Unavailable after combat starts."

    :goto_0
    move-object v10, v1

    goto :goto_1

    :cond_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->mode:I

    const/16 v2, 0x41

    if-ne v1, v2, :cond_1

    const-string v1, "This forced encounter skips Bribe."

    goto :goto_0

    :cond_1
    const-string v1, "Available before choosing Attack."

    goto :goto_0

    .line 34
    :goto_1
    const-string v1, "Gems"

    const-string v2, "Guaranteed if the first character has gems."

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "Gold"

    const-string v3, "Roll 1 or 2; succeeds on 1."

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Roll 1 to 100; succeeds below "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->foodThreshold:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Food"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "Success"

    const-string v4, "Uses ALL of that resource from EVERY party member."

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "Failure / Cancel"

    const-string v5, "Spends nothing."

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v2, v0, v3, v4}, [[Ljava/lang/String;

    move-result-object v11

    .line 35
    const v0, 0x3f99999a    # 1.2f

    mul-float v12, v9, v0

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v1, v1, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v13

    iget v0, v8, Landroid/graphics/RectF;->top:F

    add-float v14, v0, v9

    .line 36
    if-nez p5, :cond_2

    iget v3, v8, Landroid/graphics/RectF;->left:F

    const v6, -0x703701

    const-string v2, "BRIBE"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :cond_2
    add-float/2addr v14, v12

    .line 37
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {v7, v10, v0, v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->wrap(Ljava/lang/String;FF)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    if-nez p5, :cond_3

    iget v3, v8, Landroid/graphics/RectF;->left:F

    const v6, -0x514334

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :cond_3
    add-float/2addr v14, v12

    goto :goto_2

    :cond_4
    const/high16 v0, 0x40a00000    # 5.0f

    mul-float v10, p4, v0

    add-float/2addr v14, v10

    .line 38
    const/4 v15, 0x0

    move v6, v15

    :goto_3
    const/4 v0, 0x5

    if-ge v6, v0, :cond_8

    aget-object v0, v11, v6

    const/4 v1, 0x1

    aget-object v1, v0, v1

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    sub-float/2addr v2, v13

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v3, v3, p4

    sub-float/2addr v2, v3

    invoke-virtual {v7, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->wrap(Ljava/lang/String;FF)Ljava/util/ArrayList;

    move-result-object v16

    aget-object v1, v0, v15

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v2, v2, p4

    sub-float v3, v13, v2

    invoke-virtual {v7, v1, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->wrap(Ljava/lang/String;FF)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v12

    add-float v17, v1, v2

    if-nez p5, :cond_6

    new-instance v1, Landroid/graphics/RectF;

    iget v2, v8, Landroid/graphics/RectF;->left:F

    sub-float v4, v14, v9

    iget v5, v8, Landroid/graphics/RectF;->right:F

    add-float v15, v4, v17

    invoke-direct {v1, v2, v4, v5, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v15, p1

    invoke-virtual {v7, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    const/16 v18, 0x0

    aget-object v0, v0, v18

    invoke-virtual {v7, v0, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->wrap(Ljava/lang/String;FF)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v19

    move/from16 v0, v18

    :goto_4
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    iget v1, v8, Landroid/graphics/RectF;->left:F

    add-float v3, v1, v10

    add-int/lit8 v20, v0, 0x1

    int-to-float v0, v0

    mul-float/2addr v0, v12

    add-float v4, v14, v0

    const v21, -0x703701

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p3

    move/from16 v22, v6

    move/from16 v6, v21

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move/from16 v0, v20

    move/from16 v6, v22

    goto :goto_4

    :cond_5
    move/from16 v22, v6

    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move/from16 v0, v18

    :goto_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    iget v1, v8, Landroid/graphics/RectF;->left:F

    add-float v3, v1, v13

    add-int/lit8 v19, v0, 0x1

    int-to-float v0, v0

    mul-float/2addr v0, v12

    add-float v4, v14, v0

    const v6, -0x1c160d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move/from16 v0, v19

    goto :goto_5

    :cond_6
    move/from16 v22, v6

    move/from16 v18, v15

    move-object/from16 v15, p1

    :cond_7
    add-float v14, v14, v17

    add-int/lit8 v6, v22, 0x1

    move/from16 v15, v18

    goto/16 :goto_3

    .line 39
    :cond_8
    iget v0, v8, Landroid/graphics/RectF;->top:F

    sub-float/2addr v14, v0

    return v14
.end method

.method sprite(I)Landroid/graphics/Bitmap;
    .locals 4

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->attempted:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->attempted:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "shared/might_and_magic_nes/enemies/%03d.png"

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

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->art:[Landroid/graphics/Bitmap;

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
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->art:[Landroid/graphics/Bitmap;

    aget-object p1, v0, p1

    return-object p1
.end method

.method text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 2

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method wrap(Ljava/lang/String;FF)Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "FF)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const-string v2, ""

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v5, v4

    goto :goto_1

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v6, v6, p2

    if-lez v6, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v2, v4

    goto :goto_2

    :cond_1
    move-object v2, v5

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p3
.end method
