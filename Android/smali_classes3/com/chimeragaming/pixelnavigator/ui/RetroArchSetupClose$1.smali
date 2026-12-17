.class Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;
.super Ljava/lang/Object;
.source "RetroArchSetupClose.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose;->attach(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$close:Landroid/widget/TextView;

.field final synthetic val$parent:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 9
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;->val$close:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;->val$parent:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 9
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .line 9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;->val$close:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;->val$parent:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;->val$parent:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupClose$1;->val$close:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_0
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method
