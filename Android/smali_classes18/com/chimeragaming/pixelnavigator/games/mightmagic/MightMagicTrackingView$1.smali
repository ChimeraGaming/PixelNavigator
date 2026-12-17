.class Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MightMagicTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 19
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 19
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->holdMarker(FF)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 19
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 19
    const/4 p1, 0x1

    return p1
.end method
