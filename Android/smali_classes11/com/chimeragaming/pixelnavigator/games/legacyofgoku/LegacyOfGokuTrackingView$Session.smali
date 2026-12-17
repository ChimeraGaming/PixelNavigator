.class final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;
.super Ljava/lang/Object;
.source "LegacyOfGokuTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;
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

.field final effects:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;",
            ">;"
        }
    .end annotation
.end field

.field final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;",
            ">;"
        }
    .end annotation
.end field

.field volatile lastValid:J

.field loaded:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

.field map:Landroid/graphics/Bitmap;

.field final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;",
            ">;"
        }
    .end annotation
.end field

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;

.field final props:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;",
            ">;"
        }
    .end annotation
.end field

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field reader:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;

.field final tables:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[J>;"
        }
    .end annotation
.end field

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 277
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->maps:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->frames:Ljava/util/Map;

    .line 278
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->tables:Ljava/util/Map;

    .line 279
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->props:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->effects:Ljava/util/Map;

    .line 280
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x100

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->cache:Ljava/util/Map;

    .line 283
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$1;)V
    .locals 0

    .line 275
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 5

    .line 289
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 290
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->client:Ljava/lang/Object;

    .line 291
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

    .line 292
    :cond_0
    :goto_0
    return-void
.end method
