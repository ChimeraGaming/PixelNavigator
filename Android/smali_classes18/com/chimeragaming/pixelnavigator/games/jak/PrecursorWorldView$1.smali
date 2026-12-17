.class Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "PrecursorWorldView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 7

    .line 126
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 127
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v1

    div-float v1, v0, v1

    .line 128
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    .line 129
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sub-float v4, v2, v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 130
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float v4, p1, v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$702(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 131
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$202(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 132
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$302(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 133
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$402(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 134
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V

    .line 135
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V

    .line 136
    const/4 p1, 0x1

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$002(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Z)Z

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Z)Z

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$202(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 121
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$302(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 122
    return v1
.end method
