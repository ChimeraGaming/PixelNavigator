.class Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragonWarriorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 49
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->center()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    :cond_1
    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 45
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->select(FFZ)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 47
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->select(FFZ)V

    const/4 p1, 0x1

    return p1
.end method
