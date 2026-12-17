.class final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;
.super Ljava/lang/Object;
.source "ClassicMetroidTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field bank:I

.field volatile client:Ljava/lang/Object;

.field mapA:Landroid/graphics/Bitmap;

.field mapB:Landroid/graphics/Bitmap;

.field next:J

.field oldA:[B

.field oldB:[B

.field palette:[B

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field reader:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;

.field final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->sprites:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 124
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->client:Ljava/lang/Object;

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
