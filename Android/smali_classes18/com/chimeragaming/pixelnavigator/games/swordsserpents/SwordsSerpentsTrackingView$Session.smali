.class final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;
.super Ljava/lang/Object;
.source "SwordsSerpentsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field client:Ljava/lang/Object;

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

.field final posted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field volatile read:J

.field reader:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;

.field volatile sampled:J

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->client:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method
