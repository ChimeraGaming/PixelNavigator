.class Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "GoldenSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 66
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    :goto_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 64
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 65
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$524(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$624(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
