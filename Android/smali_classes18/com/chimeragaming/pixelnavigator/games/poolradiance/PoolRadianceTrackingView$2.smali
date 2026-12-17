.class Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "PoolRadianceTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->panY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
