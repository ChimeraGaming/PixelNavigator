.class Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ClassicMetroidTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 30
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->fit()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 28
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 29
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    sub-float/2addr p2, p3

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    sub-float/2addr p2, p4

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
