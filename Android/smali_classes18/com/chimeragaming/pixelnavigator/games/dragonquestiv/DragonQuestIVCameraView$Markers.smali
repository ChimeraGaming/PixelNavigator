.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;
.super Landroid/view/View;
.source "DragonQuestIVCameraView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Markers"
.end annotation


# instance fields
.field final density:F

.field final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Landroid/content/Context;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 99
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    .line 100
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->setImportantForAccessibility(I)V

    return-void
.end method


# virtual methods
.method details(FF)Z
    .locals 11

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasPickups:Z

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 120
    :cond_0
    const/high16 v2, 0x41c00000    # 24.0f

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    mul-float/2addr v3, v2

    .line 121
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->pickups:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    move-object v5, v4

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->flag:I

    invoke-virtual {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->isClaimed(I)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->point(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;)[F

    move-result-object v8

    if-nez v8, :cond_3

    goto :goto_0

    :cond_3
    aget v9, v8, v1

    sub-float/2addr v9, p1

    float-to-double v9, v9

    aget v7, v8, v7

    sub-float/2addr v7, p2

    float-to-double v7, v7

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v7, v7

    cmpg-float v8, v7, v3

    if-gez v8, :cond_1

    move-object v5, v6

    move v3, v7

    goto :goto_0

    .line 122
    :cond_4
    if-nez v5, :cond_5

    return v1

    .line 123
    :cond_5
    iget p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->type:I

    const/16 p2, 0xa

    if-ne p1, p2, :cond_6

    const-string p1, "pot"

    goto :goto_1

    :cond_6
    iget p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->type:I

    const/16 p2, 0xb

    if-ne p1, p2, :cond_7

    const-string p1, "barrel"

    goto :goto_1

    :cond_7
    iget p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->type:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_8

    const-string p1, "chest"

    goto :goto_1

    :cond_8
    iget p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->type:I

    const/4 p2, 0x5

    if-ne p1, p2, :cond_9

    const-string p1, "spot"

    goto :goto_1

    :cond_9
    const-string p1, "container"

    .line 124
    :goto_1
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->label()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Uncollected. Search this "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " in the game."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    invoke-virtual {p1, p2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    return v7

    .line 119
    :cond_a
    :goto_2
    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 107
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z

    if-nez v1, :cond_5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasPickups:Z

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasFlags()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 108
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide/high16 v3, 0x406e000000000000L    # 240.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    add-double/2addr v1, v3

    double-to-float v1, v1

    .line 109
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->pickups:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;

    .line 110
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->flag:I

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->isClaimed(I)Z

    move-result v6

    if-eqz v6, :cond_1

    :goto_1
    goto :goto_0

    :cond_1
    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->point(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;)[F

    move-result-object v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 111
    :cond_2
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->color(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;)I

    move-result v4

    .line 112
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40800000    # 4.0f

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    mul-float/2addr v8, v7

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    const/high16 v7, -0x1000000

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    const/16 v7, 0xd2

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    aget v5, v6, v3

    const/4 v8, 0x1

    aget v9, v6, v8

    const/high16 v10, 0x40400000    # 3.0f

    mul-float/2addr v10, v1

    const/high16 v11, 0x40e00000    # 7.0f

    add-float/2addr v10, v11

    iget v11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    mul-float/2addr v11, v10

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v9, v11, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 113
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v9, v11

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x42340000    # 45.0f

    mul-float/2addr v5, v1

    float-to-int v5, v5

    add-int/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    aget v4, v6, v3

    aget v5, v6, v8

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    mul-float/2addr v10, v7

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v10, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 114
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    aget v4, v6, v3

    aget v5, v6, v8

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    mul-float/2addr v6, v11

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 115
    move v4, v8

    goto/16 :goto_0

    .line 116
    :cond_3
    if-eqz v4, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->postInvalidateOnAnimation()V

    .line 117
    :cond_4
    return-void

    .line 107
    :cond_5
    :goto_2
    return-void
.end method

.method point(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;)[F
    .locals 9

    .line 102
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->lastProjection:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 103
    :cond_0
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->x:I

    int-to-float v1, v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->y:I

    int-to-float v2, v2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->z:I

    int-to-float p1, p1

    .line 104
    const/4 v3, 0x0

    aget v4, v0, v3

    mul-float/2addr v4, v1

    const/4 v5, 0x4

    aget v5, v0, v5

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    const/16 v5, 0x8

    aget v5, v0, v5

    mul-float/2addr v5, p1

    add-float/2addr v4, v5

    const/16 v5, 0xc

    aget v5, v0, v5

    add-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v4, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    const/4 v7, 0x1

    aget v8, v0, v7

    mul-float/2addr v8, v1

    sub-float/2addr v5, v8

    const/4 v1, 0x5

    aget v1, v0, v1

    mul-float/2addr v1, v2

    sub-float/2addr v5, v1

    const/16 v1, 0x9

    aget v1, v0, v1

    mul-float/2addr v1, p1

    sub-float/2addr v5, v1

    const/16 p1, 0xd

    aget p1, v0, p1

    sub-float/2addr v5, p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr v5, p1

    div-float/2addr v5, v6

    const/high16 p1, 0x41400000    # 12.0f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->density:F

    mul-float/2addr v0, p1

    sub-float/2addr v5, v0

    const/4 p1, 0x2

    new-array p1, p1, [F

    aput v4, p1, v3

    aput v5, p1, v7

    return-object p1
.end method
