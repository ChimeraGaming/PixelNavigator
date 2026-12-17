.class final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;
.super Ljava/lang/Object;
.source "PoolRadianceTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field volatile analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

.field final analysisWorker:Ljava/util/concurrent/ExecutorService;

.field final analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field client:Ljava/lang/Object;

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

.field final posted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field volatile read:J

.field reader:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;

.field final readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

.field volatile sampled:J

.field volatile signature:J


# direct methods
.method constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->signature:J

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->client:Ljava/lang/Object;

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
