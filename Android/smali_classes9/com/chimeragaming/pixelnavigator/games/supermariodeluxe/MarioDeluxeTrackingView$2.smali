.class Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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

    .line 56
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 64
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Z

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "mario_deluxe.world_zoom"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 65
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$402(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "mario_deluxe.level_zoom"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 66
    :goto_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    .line 67
    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 57
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    return p2

    .line 60
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$524(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$624(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Z)Z

    .line 61
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    return p2
.end method
