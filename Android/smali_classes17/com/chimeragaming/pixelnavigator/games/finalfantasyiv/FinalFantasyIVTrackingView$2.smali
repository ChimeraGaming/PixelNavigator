.class Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "FinalFantasyIVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 44
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$Update;

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->world:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v0

    :goto_1
    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->overview:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->center()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->invalidate()V

    :cond_2
    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 39
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->select(FFZ)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->select(FFZ)V

    const/4 p1, 0x1

    return p1
.end method
