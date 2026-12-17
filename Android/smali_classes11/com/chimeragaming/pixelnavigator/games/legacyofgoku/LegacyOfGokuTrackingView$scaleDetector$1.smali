.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "LegacyOfGokuTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;-><init>(Landroid/content/Context;)V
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
        "com/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    .line 57
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 6
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

    move-result v0

    .line 60
    .local v0, "oldZoom":F
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)V

    .line 61
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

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

    .line 62
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

    move-result v5

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

    move-result v5

    mul-float/2addr v4, v5

    div-float/2addr v4, v0

    sub-float/2addr v3, v4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)V

    .line 63
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

    move-result v5

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F

    move-result v5

    mul-float/2addr v4, v5

    div-float/2addr v4, v0

    sub-float/2addr v3, v4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)V

    .line 64
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->access$clampPan(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)V

    .line 65
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->invalidate()V

    .line 67
    :cond_1
    return v2
.end method
