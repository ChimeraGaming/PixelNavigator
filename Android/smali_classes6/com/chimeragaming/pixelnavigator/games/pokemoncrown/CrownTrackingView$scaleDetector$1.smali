.class public final Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "CrownTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;-><init>(Landroid/content/Context;)V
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
        "com/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    .line 114
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;F)V

    .line 118
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)F

    move-result v0

    const v1, 0x3f8147ae    # 1.01f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;F)V

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;F)V

    .line 122
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->invalidate()V

    .line 123
    const/4 v0, 0x1

    return v0
.end method
