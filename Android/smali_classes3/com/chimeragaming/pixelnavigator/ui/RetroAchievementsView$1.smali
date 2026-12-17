.class Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;
.super Ljava/lang/Object;
.source "RetroAchievementsView.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->show(Landroid/app/Activity;Ljava/lang/Object;Z)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$closed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$load:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;->val$closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;->val$load:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 91
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 91
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;->val$closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->linked(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;->val$load:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
