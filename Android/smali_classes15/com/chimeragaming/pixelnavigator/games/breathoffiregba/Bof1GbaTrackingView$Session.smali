.class final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;
.super Ljava/lang/Object;
.source "Bof1GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field final areas:[Lorg/json/JSONObject;

.field final banks:[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

.field battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

.field battleScene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

.field client:Ljava/lang/Object;

.field final counts:[I

.field detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

.field detailLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

.field final dex:[Lorg/json/JSONObject;

.field last:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

.field lastValid:J

.field final opened:[I

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

.field final pointers:[[J

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field reader:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

.field scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

.field templates:[B

.field final treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 378
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 379
    const/16 v0, 0x9

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->banks:[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->counts:[I

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x1

    const/4 v3, 0x4

    aput v3, v1, v2

    const/4 v2, 0x0

    aput v0, v1, v2

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->pointers:[[J

    const/16 v0, 0x1f0

    new-array v1, v0, [Lorg/json/JSONObject;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->areas:[Lorg/json/JSONObject;

    .line 380
    new-array v0, v0, [[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    new-array v0, v3, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->opened:[I

    .line 381
    const/16 v0, 0x80

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->dex:[Lorg/json/JSONObject;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$1;)V
    .locals 0

    .line 377
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 383
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->client:Ljava/lang/Object;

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
