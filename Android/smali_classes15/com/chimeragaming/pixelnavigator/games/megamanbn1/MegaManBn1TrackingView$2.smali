.class Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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

    .line 32
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 35
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 33
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 34
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$524(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$624(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
