.class Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "Bof2GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 7

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v0

    .line 60
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    move-result-object v1

    if-nez v1, :cond_0

    const v1, 0x3ca3d70a    # 0.02f

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)I

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v5

    div-float v5, v0, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->minimumZoom(IIIF)F

    move-result v1

    .line 61
    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    .line 62
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z

    .line 63
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v4

    const v5, 0x38d1b717    # 1.0E-4f

    add-float/2addr v1, v5

    cmpg-float v1, v4, v1

    if-gtz v1, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$602(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z

    .line 64
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v2, v4

    .line 66
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    sub-float/2addr v4, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v6

    sub-float/2addr v4, v6

    mul-float/2addr v4, v1

    sub-float/2addr v2, v4

    .line 65
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$702(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    sub-float/2addr v2, v4

    .line 68
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    sub-float/2addr p1, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v4

    sub-float/2addr p1, v4

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    .line 67
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    .line 69
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    return v3
.end method
