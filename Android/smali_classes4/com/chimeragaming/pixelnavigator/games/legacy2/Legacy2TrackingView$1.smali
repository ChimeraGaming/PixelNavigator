.class Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "Legacy2TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F

    move-result v0

    .line 57
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F

    .line 58
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F

    move-result v3

    sub-float/2addr p1, v3

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F

    .line 61
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
