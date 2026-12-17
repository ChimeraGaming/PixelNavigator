.class Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MegaManBn2TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const/high16 p1, 0x41c00000    # 24.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;->access$002(Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView;->invalidate()V

    return v0
.end method
