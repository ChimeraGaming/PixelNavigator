.class Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragonWarriorIIITrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 41
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Update;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    const/4 v1, 0x0

    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->overview:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->center()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->invalidate()V

    :cond_0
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

    .line 43
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->select(FFZ)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 40
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->select(FFZ)V

    const/4 p1, 0x1

    return p1
.end method
