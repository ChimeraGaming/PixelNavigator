.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "BuuFuryTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J*\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\nH\u0016J\u0010\u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1",
        "Landroid/view/GestureDetector$SimpleOnGestureListener;",
        "onDown",
        "",
        "event",
        "Landroid/view/MotionEvent;",
        "onScroll",
        "first",
        "current",
        "distanceX",
        "",
        "distanceY",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    .line 128
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V

    .line 142
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V

    .line 143
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V

    .line 144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->invalidate()V

    .line 145
    const/4 v0, 0x1

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2
    .param p1, "first"    # Landroid/view/MotionEvent;
    .param p2, "current"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    const-string v0, "current"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)F

    move-result v1

    sub-float/2addr v1, p3

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V

    .line 134
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)F

    move-result v1

    sub-float/2addr v1, p4

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->access$clampPan(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    .line 136
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->invalidate()V

    .line 137
    const/4 v0, 0x1

    return v0
.end method
