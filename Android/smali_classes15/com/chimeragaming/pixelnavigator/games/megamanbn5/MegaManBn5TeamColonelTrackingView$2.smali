.class Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MegaManBn5TeamColonelTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 39
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 37
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 38
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->access$524(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->access$624(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->access$202(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->access$102(Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
