.class Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SwordsSerpentsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 20
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 20
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->hold(FF)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 20
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
