.class Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 6

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v0

    .line 48
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 49
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    .line 50
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v3

    sub-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 51
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x43f00000    # 480.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x43c00000    # 384.0f

    div-float/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    div-float v1, v0, v1

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F

    .line 53
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v4

    mul-float/2addr v3, v4

    const v4, 0x3d4ccccd    # 0.05f

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$400(FFF)F

    move-result v3

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F

    .line 54
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$500(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v3

    const-string v4, "oracle_ages.room_zoom"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 55
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v1

    .line 56
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    .line 57
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$600(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v5

    sub-float v5, v3, v5

    mul-float/2addr v5, v1

    div-float/2addr v5, v0

    sub-float/2addr v3, v5

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$602(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F

    .line 58
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F

    move-result v4

    sub-float v4, p1, v4

    mul-float/2addr v4, v1

    div-float/2addr v4, v0

    sub-float/2addr p1, v4

    invoke-static {v3, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$702(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F

    .line 59
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    .line 60
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$902(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z

    .line 61
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    return v0
.end method
