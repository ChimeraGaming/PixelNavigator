.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "FireRedTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;)V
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
        "com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 422
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 424
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 425
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$minimumMapZoom(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)F

    move-result v0

    .line 426
    .local v0, "minimumZoom":F
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v2, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;F)V

    .line 427
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    add-float/2addr v2, v0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    .line 428
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;F)V

    .line 429
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;F)V

    .line 431
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->invalidate()V

    .line 432
    const/4 v1, 0x1

    return v1
.end method
