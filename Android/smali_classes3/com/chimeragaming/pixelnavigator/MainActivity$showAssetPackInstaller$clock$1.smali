.class public final Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/MainActivity;->showAssetPackInstaller(Lcom/chimeragaming/pixelnavigator/GameProfile;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;ZLkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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
.field final synthetic $clockHandler:Landroid/os/Handler;

.field final synthetic $elapsed:Landroid/widget/TextView;

.field final synthetic $screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic $startedAt:J

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;


# direct methods
.method constructor <init>(JLandroid/widget/TextView;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)V
    .locals 0
    .param p1, "$startedAt"    # J
    .param p3, "$elapsed"    # Landroid/widget/TextView;
    .param p4, "$clockHandler"    # Landroid/os/Handler;
    .param p5, "$screenActive"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p6, "$receiver"    # Lcom/chimeragaming/pixelnavigator/MainActivity;

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$startedAt:J

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$elapsed:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$clockHandler:Landroid/os/Handler;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    .line 1565
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1567
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$canUpdateInstaller(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1568
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$startedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 1569
    .local v0, "seconds":J
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$elapsed:Landroid/widget/TextView;

    const-wide/16 v5, 0x3c

    div-long v7, v0, v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    rem-long v5, v0, v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v7, v5}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Elapsed %02d:%02d"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "format(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1570
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;->$clockHandler:Landroid/os/Handler;

    move-object v5, p0

    check-cast v5, Ljava/lang/Runnable;

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1571
    return-void
.end method
