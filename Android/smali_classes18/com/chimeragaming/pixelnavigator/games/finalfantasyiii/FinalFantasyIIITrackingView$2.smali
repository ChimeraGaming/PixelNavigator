.class Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "FinalFantasyIIITrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 51
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    xor-int/2addr v1, v0

    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->overview:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->center()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    :cond_0
    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 49
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    .line 53
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->select(FFZ)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 50
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->select(FFZ)V

    const/4 p1, 0x1

    return p1
.end method
