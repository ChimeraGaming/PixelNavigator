.class public final Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
.super Ljava/lang/Object;
.source "GameAssetPackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InstallTask"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameAssetPackManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameAssetPackManager.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,543:1\n1863#2:544\n1864#2:546\n1#3:545\n*S KotlinDebug\n*F\n+ 1 GameAssetPackManager.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask\n*L\n73#1:544\n73#1:546\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u000c\u0018\u00002\u00020\u0001B\t\u0008\u0000\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0017\u001a\u00020\u0018J\r\u0010\u0019\u001a\u00020\u0018H\u0000\u00a2\u0006\u0002\u0008\u001aJ\r\u0010\u001b\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\u001cJ\u0015\u0010\u001d\u001a\u00020\u00182\u0006\u0010\u001e\u001a\u00020\u0014H\u0000\u00a2\u0006\u0002\u0008\u001fJ\u0015\u0010 \u001a\u00020\u00182\u0006\u0010\u001e\u001a\u00020\u0014H\u0000\u00a2\u0006\u0002\u0008!J\r\u0010\"\u001a\u00020\u0018H\u0000\u00a2\u0006\u0002\u0008#R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001c\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011RP\u0010\u0012\u001aB\u0012\u000c\u0012\n \u0015*\u0004\u0018\u00010\u00140\u0014\u0012\u000c\u0012\n \u0015*\u0004\u0018\u00010\u00050\u0005 \u0015* \u0012\u000c\u0012\n \u0015*\u0004\u0018\u00010\u00140\u0014\u0012\u000c\u0012\n \u0015*\u0004\u0018\u00010\u00050\u0005\u0018\u00010\u00130\u0013X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016\u00a8\u0006$"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;",
        "",
        "<init>",
        "()V",
        "cancelled",
        "",
        "worker",
        "Ljava/lang/Thread;",
        "getWorker$app_debug",
        "()Ljava/lang/Thread;",
        "setWorker$app_debug",
        "(Ljava/lang/Thread;)V",
        "pool",
        "Ljava/util/concurrent/ExecutorService;",
        "getPool$app_debug",
        "()Ljava/util/concurrent/ExecutorService;",
        "setPool$app_debug",
        "(Ljava/util/concurrent/ExecutorService;)V",
        "activeConnections",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "Ljava/net/HttpURLConnection;",
        "kotlin.jvm.PlatformType",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "cancel",
        "",
        "ensureActive",
        "ensureActive$app_debug",
        "isCancelled",
        "isCancelled$app_debug",
        "registerConnection",
        "connection",
        "registerConnection$app_debug",
        "releaseConnection",
        "releaseConnection$app_debug",
        "stopNetworkWork",
        "stopNetworkWork$app_debug",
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
.field private final activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/net/HttpURLConnection;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private volatile cancelled:Z

.field private volatile pool:Ljava/util/concurrent/ExecutorService;

.field private volatile worker:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 35
    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    .line 42
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->cancelled:Z

    .line 43
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->stopNetworkWork$app_debug()V

    .line 44
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 45
    :cond_0
    return-void
.end method

.method public final ensureActive$app_debug()V
    .locals 1

    .line 48
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->cancelled:Z

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    return-void

    .line 48
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException;-><init>()V

    throw v0
.end method

.method public final getPool$app_debug()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->pool:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public final getWorker$app_debug()Ljava/lang/Thread;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->worker:Ljava/lang/Thread;

    return-object v0
.end method

.method public final isCancelled$app_debug()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->cancelled:Z

    return v0
.end method

.method public final registerConnection$app_debug(Ljava/net/HttpURLConnection;)V
    .locals 3
    .param p1, "connection"    # Ljava/net/HttpURLConnection;

    const-string v0, "connection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v1, "activeConnections"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 55
    nop

    .line 56
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V
    :try_end_0
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    return-void

    .line 57
    :catch_0
    move-exception v0

    .line 58
    .local v0, "error":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException;
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    .line 59
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 60
    throw v0
.end method

.method public final releaseConnection$app_debug(Ljava/net/HttpURLConnection;)V
    .locals 2
    .param p1, "connection"    # Ljava/net/HttpURLConnection;

    const-string v0, "connection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v1, "activeConnections"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    .line 66
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 67
    return-void
.end method

.method public final setPool$app_debug(Ljava/util/concurrent/ExecutorService;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/util/concurrent/ExecutorService;

    .line 38
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->pool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public final setWorker$app_debug(Ljava/lang/Thread;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Thread;

    .line 37
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->worker:Ljava/lang/Thread;

    return-void
.end method

.method public final stopNetworkWork$app_debug()V
    .locals 8

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v1, "activeConnections"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 544
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Ljava/net/HttpURLConnection;

    .local v4, "connection":Ljava/net/HttpURLConnection;
    const/4 v5, 0x0

    .line 74
    .local v5, "$i$a$-forEach-GameAssetPackManager$InstallTask$stopNetworkWork$1":I
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    .line 545
    .local v6, "$this$stopNetworkWork_u24lambda_u241_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    const/4 v7, 0x0

    .line 74
    .local v7, "$i$a$-runCatching-GameAssetPackManager$InstallTask$stopNetworkWork$1$1":I
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v6    # "$this$stopNetworkWork_u24lambda_u241_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .end local v7    # "$i$a$-runCatching-GameAssetPackManager$InstallTask$stopNetworkWork$1$1":I
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v6

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v6}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :goto_1
    nop

    .line 544
    .end local v4    # "connection":Ljava/net/HttpURLConnection;
    .end local v5    # "$i$a$-forEach-GameAssetPackManager$InstallTask$stopNetworkWork$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 546
    :cond_0
    nop

    .line 76
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->pool:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 77
    :cond_1
    return-void
.end method
