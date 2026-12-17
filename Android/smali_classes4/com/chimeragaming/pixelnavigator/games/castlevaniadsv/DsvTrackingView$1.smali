.class Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "DsvTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;FFF)V

    .line 69
    const/4 p1, 0x1

    return p1
.end method
