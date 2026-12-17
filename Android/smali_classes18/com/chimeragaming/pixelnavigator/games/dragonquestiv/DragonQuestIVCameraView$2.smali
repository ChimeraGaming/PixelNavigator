.class Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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

    .line 34
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 40
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->rememberWorldZoom()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->requestRender()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 35
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    .line 37
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_1

    .line 38
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->lastProjection:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-boolean p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originX:F

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginX:F

    sub-float/2addr v0, v1

    iput v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->originY:F

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->fitOriginY:F

    sub-float/2addr v0, p1

    iput v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    .line 39
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->requestRender()V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->details(FF)Z

    move-result p1

    return p1
.end method
