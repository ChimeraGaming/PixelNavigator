.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MetroidFusionTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1",
        "Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;",
        "onScale",
        "",
        "detector",
        "Landroid/view/ScaleGestureDetector;",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    .line 32
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 8
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F

    move-result v0

    .line 35
    .local v0, "old":F
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)V

    .line 36
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    .line 37
    .local v1, "factor":F
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 38
    .local v2, "cx":F
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    .line 39
    .local v4, "cy":F
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v5

    sub-float/2addr v5, v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v6

    sub-float/2addr v6, v2

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F

    move-result v7

    sub-float/2addr v6, v7

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)V

    .line 40
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v5

    sub-float/2addr v5, v4

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v6

    sub-float/2addr v6, v4

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F

    move-result v7

    sub-float/2addr v6, v7

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)V

    .line 41
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->invalidate()V

    .line 42
    const/4 v3, 0x1

    return v3
.end method
