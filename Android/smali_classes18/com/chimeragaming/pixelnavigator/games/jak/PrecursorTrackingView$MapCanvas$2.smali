.class Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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

    .line 930
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->val$this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 945
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 946
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->resetCamera()V

    goto :goto_0

    .line 948
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 949
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1202(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    move-result v0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 950
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$902(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 952
    :goto_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    .line 953
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 954
    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 932
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 958
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;FF)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    move-result-object p1

    .line 959
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)V

    .line 960
    :cond_0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 936
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$1400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    .line 937
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1124(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 938
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1224(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F

    .line 939
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;->this$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 941
    :cond_0
    const/4 p1, 0x1

    return p1
.end method
