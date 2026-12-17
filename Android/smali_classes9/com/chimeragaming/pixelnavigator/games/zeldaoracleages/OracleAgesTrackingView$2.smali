.class Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 74
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$902(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    .line 75
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 65
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;FF)Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 71
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1400(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$624(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$724(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$902(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    .line 72
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    :cond_0
    return p2
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;FF)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
