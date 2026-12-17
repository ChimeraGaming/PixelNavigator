.class Lcom/chimeragaming/pixelnavigator/ui/DebugLog$1;
.super Ljava/lang/Object;
.source "DebugLog.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->initialize(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 58
    if-nez p2, :cond_0

    const-string p2, "created"

    goto :goto_0

    :cond_0
    const-string p2, "recreated"

    :goto_0
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 59
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 65
    const-string v0, "destroyed"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 62
    const-string v0, "paused"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 61
    const-string v0, "resumed"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 64
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 60
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 63
    return-void
.end method
