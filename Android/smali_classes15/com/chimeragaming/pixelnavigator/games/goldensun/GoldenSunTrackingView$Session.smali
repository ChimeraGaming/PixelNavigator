.class final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;
.super Ljava/lang/Object;
.source "GoldenSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field final area:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

.field battleReader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;

.field final cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field catalog:Lorg/json/JSONObject;

.field chestClosed:Landroid/graphics/Bitmap;

.field chestOpen:Landroid/graphics/Bitmap;

.field client:Ljava/lang/Object;

.field final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field installed:Z

.field lastValid:J

.field open:Ljava/lang/reflect/Method;

.field pack:Ljava/lang/Object;

.field palette:[I

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

.field final pickupCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;",
            ">;"
        }
    .end annotation
.end field

.field pickupTerrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

.field planes:[[B

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field reader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;

.field scene:Landroid/graphics/Bitmap;

.field signature:I

.field store:Ljava/lang/Object;

.field swaps:[B

.field terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

.field waiting:Z

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field worldMap:Landroid/graphics/Bitmap;

.field final worldMarkers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;",
            ">;"
        }
    .end annotation
.end field

.field worldPlayer:Landroid/graphics/Bitmap;

.field worldReader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 439
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 440
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 441
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->frames:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->area:Ljava/util/Map;

    .line 442
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x100

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->cache:Ljava/util/Map;

    .line 443
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pickupCache:Ljava/util/Map;

    .line 444
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMarkers:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;)V
    .locals 0

    .line 439
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 446
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->client:Ljava/lang/Object;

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
