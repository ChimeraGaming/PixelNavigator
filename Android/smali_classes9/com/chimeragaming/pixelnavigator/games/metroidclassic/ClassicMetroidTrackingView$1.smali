.class Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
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

    .line 23
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3ccccccd    # 0.025f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->zoom:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v1

    div-float/2addr v1, v0

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    sub-float/2addr p1, v3

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
