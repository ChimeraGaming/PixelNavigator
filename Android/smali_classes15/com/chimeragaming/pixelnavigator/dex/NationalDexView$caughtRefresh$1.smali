.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;
.super Ljava/lang/Object;
.source "NationalDexView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)V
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
        "com/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1",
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
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;


# direct methods
.method public static synthetic $r8$lambda$IgJ0rTjcmdAZEqmOOqqTPqzAQME(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->run$lambda$2(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$K3z4KtcPr4yrWeb0f25p-EREgYI(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->run$lambda$2$lambda$1$lambda$0(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$2(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;)V
    .locals 3
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
    .param p1, "this$1"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;

    .line 44
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCaughtReader$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;

    move-result-object v0

    :caught_read_start
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->read()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    move-result-object v0
    :caught_read_end
    .catch Ljava/io/IOException; {:caught_read_start .. :caught_read_end} :caught_read_unavailable
    goto :caught_read_ready

    :caught_read_unavailable
    move-exception v0
    goto :cond_0

    :caught_read_ready

    if-eqz v0, :cond_0

    .local v0, "snapshot":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    const/4 v1, 0x0

    .line 45
    .local v1, "$i$a$-let-NationalDexView$caughtRefresh$1$run$1$1":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->post(Ljava/lang/Runnable;)Z

    .line 48
    nop

    .line 44
    .end local v0    # "snapshot":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .end local v1    # "$i$a$-let-NationalDexView$caughtRefresh$1$run$1$1":I
    nop

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 51
    :cond_1
    return-void
.end method

.method private static final run$lambda$2$lambda$1$lambda$0(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
    .param p1, "$snapshot"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    .line 46
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$setCaught$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V

    .line 47
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getActiveAdapter$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->notifyDataSetChanged()V

    .line 48
    :cond_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCaughtExecutor$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCaughtExecutor$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;)V

    :caught_submit_start
    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :caught_submit_end
    .catch Ljava/util/concurrent/RejectedExecutionException; {:caught_submit_start .. :caught_submit_end} :caught_executor_closed
    return-void

    :caught_executor_closed
    move-exception v0
    return-void

    .line 42
    :cond_1
    :goto_0
    return-void
.end method
