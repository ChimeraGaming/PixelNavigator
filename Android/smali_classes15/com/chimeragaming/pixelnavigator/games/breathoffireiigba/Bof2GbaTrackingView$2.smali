.class Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "Bof2GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 78
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$400(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->hasArea(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)I

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$1100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->fitZoom(IIIF)F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 78
    :goto_0
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$302(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    .line 80
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$502(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z

    .line 81
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$802(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    move-result v1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$702(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$1202(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$1302(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z

    .line 82
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    return v1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 73
    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$1000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$724(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$824(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
