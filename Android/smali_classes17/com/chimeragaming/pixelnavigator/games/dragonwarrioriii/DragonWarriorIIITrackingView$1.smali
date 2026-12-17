.class Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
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

    .line 31
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->scale()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Update;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    const v1, 0x3cf5c28f    # 0.03f

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->zoom:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->scale()F

    move-result v1

    div-float/2addr v1, v0

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panX:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panY:F

    sub-float/2addr p1, v3

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->panY:F

    .line 35
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
