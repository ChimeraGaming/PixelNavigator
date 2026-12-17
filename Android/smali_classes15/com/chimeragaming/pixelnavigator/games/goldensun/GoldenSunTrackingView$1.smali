.class Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "GoldenSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 6

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F

    move-result v0

    .line 57
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/high16 v2, 0x43800000    # 256.0f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F

    move-result v4

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v5

    mul-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    goto :goto_0

    .line 58
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F

    move-result v4

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v5

    mul-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    .line 59
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Z)Z

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$600(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F

    move-result v4

    sub-float/2addr p1, v4

    mul-float/2addr p1, v1

    sub-float/2addr v3, p1

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$602(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
