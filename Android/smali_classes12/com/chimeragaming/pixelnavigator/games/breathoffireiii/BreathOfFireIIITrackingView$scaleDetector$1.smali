.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "BreathOfFireIIITrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1",
        "Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;",
        "onScale",
        "",
        "detector",
        "Landroid/view/ScaleGestureDetector;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    .line 85
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;F)V

    .line 88
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->invalidate()V

    .line 89
    const/4 v0, 0x1

    return v0
.end method
