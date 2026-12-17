.class Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "CastlevaniaCotmTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v0

    .line 57
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x42000000    # 32.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F

    .line 58
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V

    goto :goto_0

    .line 60
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    sub-float/2addr v3, p1

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F

    .line 64
    :goto_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
