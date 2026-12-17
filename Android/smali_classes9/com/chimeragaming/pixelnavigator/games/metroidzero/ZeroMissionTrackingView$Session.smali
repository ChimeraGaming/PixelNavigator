.class final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;
.super Ljava/lang/Object;
.source "ZeroMissionTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field blocks:[B

.field volatile client:Ljava/lang/Object;

.field entities:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;

.field volatile lastValid:J

.field map:Landroid/graphics/Bitmap;

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field room:Ljava/lang/String;

.field rooms:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms;

.field sprites:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 157
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->room:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 158
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->client:Ljava/lang/Object;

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
