.class Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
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

    .line 29
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->isSmallRoom()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v2, p1

    const/high16 p1, 0x41800000    # 16.0f

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    const/4 v2, 0x0

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragY:F

    iput v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->requestRender()V

    return v1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 31
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->saveZoom()V

    return-void
.end method
