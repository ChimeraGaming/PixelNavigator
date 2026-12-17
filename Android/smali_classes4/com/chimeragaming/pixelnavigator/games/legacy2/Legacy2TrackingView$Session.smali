.class final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;
.super Ljava/lang/Object;
.source "Legacy2TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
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

.field volatile client:Ljava/lang/Object;

.field final doors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;",
            ">;"
        }
    .end annotation
.end field

.field final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;",
            ">;"
        }
    .end annotation
.end field

.field volatile lastValid:J

.field loaded:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

.field map:Landroid/graphics/Bitmap;

.field final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;",
            ">;"
        }
    .end annotation
.end field

.field final palette:[I

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field reader:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 5

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 283
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 284
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->maps:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->frames:Ljava/util/Map;

    .line 285
    const/16 v0, 0x100

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->palette:[I

    .line 286
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session$1;

    const/16 v2, 0x20

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x1

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;IFZ)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->doors:Ljava/util/Map;

    .line 289
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session$2;

    invoke-direct {v1, p0, v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;IFZ)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->cache:Ljava/util/Map;

    .line 292
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;)V
    .locals 0

    .line 282
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 5

    .line 298
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 299
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->client:Ljava/lang/Object;

    .line 300
    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "close"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 301
    :cond_0
    :goto_0
    return-void
.end method
