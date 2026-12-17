.class Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MarioDeluxeTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 5

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v0

    .line 46
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    .line 47
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v2

    const-string v3, "mario_deluxe.world_zoom"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 48
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3eb33333    # 0.35f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    .line 49
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v2

    const-string v3, "mario_deluxe.level_zoom"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v1

    div-float/2addr v1, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    .line 51
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$600(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F

    move-result v3

    sub-float/2addr p1, v3

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$602(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    .line 52
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)V

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Z)Z

    .line 53
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
