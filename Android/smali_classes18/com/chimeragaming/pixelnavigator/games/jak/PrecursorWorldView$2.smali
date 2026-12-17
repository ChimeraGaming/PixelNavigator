.class Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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

.field final synthetic val$listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->val$listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 170
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->resetCamera()V

    .line 171
    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 142
    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->val$listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;->inspect(FF)V

    .line 176
    :cond_0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 146
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    .line 147
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Z)Z

    .line 148
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$524(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 149
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$724(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F

    .line 150
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V

    .line 151
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V

    .line 153
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F

    move-result v0

    const/high16 v2, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 159
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 160
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    invoke-virtual {v4, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 161
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->performClick()Z

    .line 162
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->focusScene(Ljava/lang/String;)V

    .line 163
    return v1

    .line 165
    :cond_1
    goto :goto_0

    .line 166
    :cond_2
    return v1

    .line 157
    :cond_3
    :goto_1
    return v1
.end method
