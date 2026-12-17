.class Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "ZeroMissionTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3ccccccd    # 0.025f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F

    .line 32
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F

    move-result v3

    sub-float/2addr p1, v3

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
