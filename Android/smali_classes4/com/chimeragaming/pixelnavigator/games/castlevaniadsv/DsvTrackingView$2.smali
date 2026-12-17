.class Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DsvTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 78
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$600(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F

    move-result v1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$002(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 73
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    .line 79
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$324(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$424(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    .line 76
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 81
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$902(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    return v1

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1000(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1100(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)I

    move-result v0

    add-int/2addr v0, v1

    rem-int/lit8 v0, v0, 0x3

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;I)I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    return v1

    .line 83
    :cond_1
    nop

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41e00000    # 28.0f

    mul-float/2addr v0, v2

    .line 85
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1400(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    .line 86
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_0

    .line 87
    :cond_2
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F

    move-result v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F

    move-result v7

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F

    move-result v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    .line 88
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    sub-float/2addr v5, v7

    float-to-double v7, v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sub-float/2addr v6, v5

    float-to-double v5, v6

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    .line 89
    cmpg-float v6, v5, v0

    if-gez v6, :cond_3

    move-object v3, v4

    move v0, v5

    .line 90
    :cond_3
    goto :goto_0

    .line 91
    :cond_4
    if-eqz v3, :cond_8

    .line 92
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 93
    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hardMode:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (Hard mode)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 94
    :cond_5
    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->allSouls:Z

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (Requires all souls)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 95
    :cond_6
    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditional:Z

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (Conditional spawn)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 96
    :cond_7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 97
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->performClick()Z

    .line 99
    :cond_8
    return v1
.end method
