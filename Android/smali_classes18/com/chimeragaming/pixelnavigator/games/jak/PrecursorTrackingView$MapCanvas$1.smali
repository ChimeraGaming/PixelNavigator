.class Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

.field final synthetic val$this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    .line 901
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->val$this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 8

    .line 909
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    .line 910
    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 911
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 912
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 913
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/PointF;

    move-result-object v4

    if-nez v4, :cond_2

    .line 914
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_1

    .line 915
    new-instance v5, Landroid/graphics/PointF;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    invoke-virtual {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->px(F)F

    move-result v6

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->pz(F)F

    move-result v0

    invoke-direct {v5, v6, v0}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_0

    .line 916
    :cond_1
    new-instance v5, Landroid/graphics/PointF;

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    int-to-float v0, v0

    mul-float/2addr v0, v3

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    int-to-float v6, v6

    mul-float/2addr v6, v3

    invoke-direct {v5, v0, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 914
    :goto_0
    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$902(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 918
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;F)F

    move-result v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v5

    invoke-static {v4, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;F)F

    move-result v1

    div-float/2addr v0, v1

    .line 919
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    .line 920
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    .line 921
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    sub-float v6, v3, v1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v7

    add-float/2addr v1, v7

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)F

    move-result v7

    sub-float/2addr v1, v7

    mul-float/2addr v1, v0

    add-float/2addr v6, v1

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 922
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    sub-float v5, p1, v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v6

    add-float/2addr v4, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)F

    move-result v6

    sub-float/2addr v4, v6

    mul-float/2addr v4, v0

    add-float/2addr v5, v4

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1202(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 923
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;F)F

    .line 924
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$602(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;F)F

    .line 925
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 926
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 927
    const/4 p1, 0x1

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 903
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;F)F

    .line 904
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$602(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;F)F

    .line 905
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
