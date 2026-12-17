.class Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "CastlevaniaCotmTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 74
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 68
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 70
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$600(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$424(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$524(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    .line 71
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    return v1

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$1000(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)I

    move-result v0

    add-int/2addr v0, v1

    rem-int/lit8 v0, v0, 0x3

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$1002(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;I)I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    return v1

    .line 80
    :cond_1
    nop

    .line 81
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$1100(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v0

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v2

    .line 82
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 83
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v6

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->x:F

    mul-float/2addr v7, v2

    add-float/2addr v6, v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    sub-float/2addr v6, v7

    float-to-double v6, v6

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F

    move-result v8

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->y:F

    mul-float/2addr v9, v2

    add-float/2addr v8, v9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 84
    cmpg-float v7, v6, v0

    if-gez v7, :cond_2

    move-object v4, v5

    move v0, v6

    .line 82
    :cond_2
    goto :goto_0

    .line 86
    :cond_3
    if-eqz v4, :cond_6

    .line 87
    iget-object p1, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->name:Ljava/lang/String;

    .line 88
    iget-boolean v0, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v0, :cond_4

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->hp:I

    if-ltz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "  HP "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->hp:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " / "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->maximum:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 89
    :cond_4
    iget-boolean v0, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (spawn location)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 90
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 91
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->performClick()Z

    .line 93
    :cond_6
    return v1
.end method
