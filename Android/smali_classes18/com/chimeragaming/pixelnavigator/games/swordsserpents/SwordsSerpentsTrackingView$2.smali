.class Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "SwordsSerpentsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
