.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;
.super Landroid/view/View;
.source "DragonQuestVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Markers"
.end annotation


# instance fields
.field final density:F

.field final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Landroid/content/Context;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 83
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    .line 84
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->density:F

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->setImportantForAccessibility(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 85
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->presented:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->lastProjection:[F

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 86
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide/high16 v4, 0x406e000000000000L    # 240.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    add-double/2addr v2, v4

    double-to-float v2, v2

    .line 87
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->pickups:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;

    .line 88
    const/4 v5, 0x0

    aget v5, v1, v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->x:F

    mul-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v1, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->y:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    const/16 v6, 0x8

    aget v6, v1, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->z:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    const/16 v6, 0xc

    aget v6, v1, v6

    add-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v5, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v5, v7

    .line 89
    const/4 v8, 0x1

    aget v8, v1, v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->x:F

    mul-float/2addr v8, v9

    sub-float/2addr v6, v8

    const/4 v8, 0x5

    aget v8, v1, v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->y:F

    mul-float/2addr v8, v9

    sub-float/2addr v6, v8

    const/16 v8, 0x9

    aget v8, v1, v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->z:F

    mul-float/2addr v8, v9

    sub-float/2addr v6, v8

    const/16 v8, 0xd

    aget v8, v1, v8

    sub-float/2addr v6, v8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v6, v8

    div-float/2addr v6, v7

    .line 90
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x40800000    # 4.0f

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->density:F

    mul-float/2addr v10, v9

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    const/high16 v9, -0x1000000

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    const/16 v9, 0xd2

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, v2

    const/high16 v9, 0x40e00000    # 7.0f

    add-float/2addr v8, v9

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->density:F

    mul-float/2addr v9, v8

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 91
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->density:F

    mul-float/2addr v10, v7

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->color:I

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    const/16 v9, 0xdc

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->density:F

    mul-float/2addr v8, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v8, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->density:F

    mul-float/2addr v4, v7

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v4, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 92
    goto/16 :goto_0

    .line 93
    :cond_1
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->pickups:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->postInvalidateOnAnimation()V

    .line 94
    :cond_2
    return-void

    .line 85
    :cond_3
    :goto_1
    return-void
.end method
