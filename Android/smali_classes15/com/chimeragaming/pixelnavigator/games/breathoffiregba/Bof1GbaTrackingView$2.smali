.class Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "Bof1GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 64
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$600(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 60
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 62
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$224(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$324(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
