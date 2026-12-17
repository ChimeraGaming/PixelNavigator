.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "CloverTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;-><init>(Landroid/content/Context;)V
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
        "com/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    .line 104
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$getBattleOpponents$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$minimumMapZoom(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)F

    move-result v0

    .line 108
    .local v0, "minimumZoom":F
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v2, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;F)V

    .line 109
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    add-float/2addr v2, v0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    .line 110
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;F)V

    .line 111
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;F)V

    .line 113
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->invalidate()V

    .line 114
    const/4 v1, 0x1

    return v1

    .line 106
    .end local v0    # "minimumZoom":F
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method
