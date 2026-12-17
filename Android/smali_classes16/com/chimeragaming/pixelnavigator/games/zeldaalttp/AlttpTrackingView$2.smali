.class Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "AlttpTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 52
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$602(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 48
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;FF)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;FF)Z

    :cond_0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 50
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$224(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$324(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    const/high16 v3, 0x42280000    # 42.0f

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F

    move-result v2

    sub-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 55
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    cmpg-float v0, v0, v1

    const/4 v1, 0x1

    if-gez v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V

    goto :goto_0

    .line 56
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    div-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$1000(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)I

    move-result v0

    add-int/2addr v0, v1

    rem-int/lit8 v0, v0, 0x4

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;I)I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    goto :goto_0

    .line 57
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$602(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$1108(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    .line 58
    :goto_0
    return v1

    .line 60
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;FF)Z

    move-result p1

    return p1
.end method
