.class Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragonWarsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;)V
    .locals 0

    .line 7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 7
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v1, 0x12

    if-le p1, v1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->wideZoom:F

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 7
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->hold(FF)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 7
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
