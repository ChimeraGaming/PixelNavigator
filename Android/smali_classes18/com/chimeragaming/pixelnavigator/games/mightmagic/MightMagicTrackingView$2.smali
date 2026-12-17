.class Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MightMagicTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    div-float/2addr v1, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr p1, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    sub-float/2addr p1, v3

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
