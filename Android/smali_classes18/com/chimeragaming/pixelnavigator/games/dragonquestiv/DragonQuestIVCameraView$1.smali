.class Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "DragonQuestIVCameraView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 8

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    div-float/2addr v1, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->lastProjection:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;

    .line 28
    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginX:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v1

    sub-float/2addr v2, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginY:F

    sub-float/2addr v5, v3

    mul-float/2addr v5, v1

    sub-float/2addr v4, v5

    .line 29
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v6

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originX:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    sub-float/2addr v5, v2

    iput v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originY:F

    sub-float/2addr p1, v0

    mul-float/2addr p1, v1

    sub-float/2addr v3, p1

    sub-float/2addr v3, v4

    iput v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    .line 30
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->requestRender()V

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 32
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->rememberWorldZoom()V

    return-void
.end method
