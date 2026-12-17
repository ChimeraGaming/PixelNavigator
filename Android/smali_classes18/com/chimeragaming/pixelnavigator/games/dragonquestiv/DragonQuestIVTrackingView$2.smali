.class Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragonQuestIVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 48
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->center()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 46
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 47
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
