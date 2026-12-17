.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MinishCapTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1",
        "Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;",
        "onScale",
        "",
        "detector",
        "Landroid/view/ScaleGestureDetector;",
        "onScaleEnd",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    .line 67
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 7
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v0

    .line 70
    .local v0, "oldZoom":F
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;F)V

    .line 71
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v1

    cmpg-float v1, v1, v0

    const/4 v2, 0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    .line 72
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    sub-float/2addr v4, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v6

    sub-float/2addr v4, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v6

    mul-float/2addr v4, v6

    div-float/2addr v4, v0

    sub-float/2addr v3, v4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;F)V

    .line 73
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    sub-float/2addr v4, v6

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v5

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v5

    mul-float/2addr v4, v5

    div-float/2addr v4, v0

    sub-float/2addr v3, v4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;F)V

    .line 74
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$clampPan(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V

    .line 75
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->invalidate()V

    .line 77
    :cond_1
    return v2
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 3
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->access$setRecenterOnPlayer$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Z)V

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->invalidate()V

    .line 85
    return-void
.end method
