.class Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragonQuestVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 36
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->saveZoom()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->requestRender()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 34
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 35
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->isSmallRoom()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->requestRender()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
