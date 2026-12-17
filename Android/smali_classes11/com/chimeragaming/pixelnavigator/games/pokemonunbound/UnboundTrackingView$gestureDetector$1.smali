.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "UnboundTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;-><init>(Landroid/content/Context;)V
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
        "com/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .line 111
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->access$getLocation(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->access$getBattleOpponents(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->access$resetMapViewport(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V

    .line 117
    const/4 v0, 0x1

    return v0

    .line 115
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

    .line 112
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->access$getLocation(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->access$getBattleOpponents(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)Ljava/util/List;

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
