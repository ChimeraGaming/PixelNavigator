.class Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MegaManBn1TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;)F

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

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$002(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->invalidate()V

    return v0
.end method
