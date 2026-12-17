.class Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "DragonWarsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;)V
    .locals 0

    .line 7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0x12

    if-le p1, v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->wideZoom:F

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panY:F

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
