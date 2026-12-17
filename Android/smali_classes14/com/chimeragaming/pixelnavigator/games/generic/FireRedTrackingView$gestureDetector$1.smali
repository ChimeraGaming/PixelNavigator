.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1",
        "Landroid/view/GestureDetector$SimpleOnGestureListener;",
        "onDown",
        "",
        "event",
        "Landroid/view/MotionEvent;",
        "onDoubleTap",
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

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 435
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getBattleOpponents$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 440
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$resetMapViewport(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    .line 441
    const/4 v0, 0x1

    return v0

    .line 439
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 436
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getBattleOpponents$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
